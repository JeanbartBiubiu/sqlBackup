-- 当前管理数据：38 张业务逻辑表；结构化内容由服务聚合校验。

CREATE TABLE public.games (
    game_id varchar(64) PRIMARY KEY,
    game_name varchar(100) NOT NULL,
    created_at timestamp DEFAULT NOW(),
    CONSTRAINT ck_games_game_id_format CHECK (game_id ~ '^[a-z0-9_]+$')
);

COMMENT ON TABLE public.games IS '游戏信息表';
COMMENT ON COLUMN public.games.game_id IS '游戏唯一标识（小写字母/数字/下划线；用于分区表命名）';

CREATE TABLE public.attributes (
    game_id varchar(64) NOT NULL,
    attribute_key varchar(64) NOT NULL,
    name varchar(100) NOT NULL,
    value_type varchar(16) NOT NULL,
    calculation jsonb,
    min_value numeric,
    max_value numeric,
    description text,
    status varchar(16) NOT NULL DEFAULT 'ENABLED',
    sort_order integer NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_attributes
        PRIMARY KEY (game_id, attribute_key),
    CONSTRAINT fk_attributes_game
        FOREIGN KEY (game_id) REFERENCES public.games (game_id),
    CONSTRAINT ck_attributes_key
        CHECK (attribute_key ~ '^[a-z][a-z0-9_]{0,63}$'),
    CONSTRAINT ck_attributes_name
        CHECK (btrim(name) <> ''),
    CONSTRAINT ck_attributes_value_type
        CHECK (value_type IN ('DECIMAL', 'INTEGER')),
    CONSTRAINT ck_attributes_calculation CHECK (calculation IS NULL OR (
        attribute_key <> 'hp' AND jsonb_typeof(calculation) = 'object'
        AND calculation ?& ARRAY['beforeModifiers', 'finalMultiplier']
        AND calculation - ARRAY['beforeModifiers', 'finalMultiplier'] = '{}'::jsonb
        AND jsonb_typeof(calculation->'beforeModifiers') IN ('object', 'null')
        AND jsonb_typeof(calculation->'finalMultiplier') IN ('object', 'null')
        AND (jsonb_typeof(calculation->'beforeModifiers') = 'object'
            OR jsonb_typeof(calculation->'finalMultiplier') = 'object')
    )),
    CONSTRAINT ck_attributes_status
        CHECK (status IN ('ENABLED', 'DISABLED')),
    CONSTRAINT ck_attributes_bounds
        CHECK (min_value IS NULL OR max_value IS NULL OR min_value <= max_value),
    CONSTRAINT ck_attributes_sort_order
        CHECK (sort_order >= 0)
);

CREATE UNIQUE INDEX uq_attributes_name
    ON public.attributes (game_id, lower(btrim(name)));

COMMENT ON TABLE public.attributes IS '属性';
COMMENT ON COLUMN public.attributes.calculation IS '属性所属的修正前值公式及末尾倍率公式；空列为直接属性';

CREATE TABLE public.game_rules (
    game_id       varchar(64) NOT NULL,
    rule_key      varchar(64) NOT NULL,
    configuration jsonb       NOT NULL,
    updated_at    timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_game_rules PRIMARY KEY (game_id, rule_key),
    CONSTRAINT fk_game_rules_game
        FOREIGN KEY (game_id) REFERENCES public.games (game_id),
    CONSTRAINT ck_game_rules_key
        CHECK (rule_key ~ '^[a-z][a-z0-9_]{0,63}$'),
    CONSTRAINT ck_game_rules_object
        CHECK (jsonb_typeof(configuration) = 'object'),
    CONSTRAINT ck_game_rules_calculation CHECK (
        rule_key <> 'calculation' OR (
            configuration ?& ARRAY[
                'attackSpeedAttributeKey', 'basicAttackCategoryKey',
                'equipmentPassiveCategoryKey', 'ignorableCastCostAttributeKeys'
            ]
            AND configuration - ARRAY[
                'attackSpeedAttributeKey', 'basicAttackCategoryKey',
                'equipmentPassiveCategoryKey', 'ignorableCastCostAttributeKeys'
            ] = '{}'::jsonb
            AND jsonb_typeof(configuration -> 'attackSpeedAttributeKey') IN ('string', 'null')
            AND jsonb_typeof(configuration -> 'basicAttackCategoryKey') IN ('string', 'null')
            AND jsonb_typeof(configuration -> 'equipmentPassiveCategoryKey') IN ('string', 'null')
            AND CASE WHEN jsonb_typeof(configuration -> 'ignorableCastCostAttributeKeys') = 'array'
                     THEN jsonb_array_length(configuration -> 'ignorableCastCostAttributeKeys') <= 32
                     ELSE false END
        )
    ),
    CONSTRAINT ck_game_rules_adaptive_force CHECK (
        rule_key <> 'adaptive_force' OR (
            configuration ?& ARRAY[
                'adaptiveForceAttributeKey', 'physicalAttributeKey', 'physicalRatio',
                'physicalDamageTypeKey', 'magicAttributeKey', 'magicRatio',
                'magicDamageTypeKey', 'defaultBranchAttributeKey'
            ]
            AND configuration - ARRAY[
                'adaptiveForceAttributeKey', 'physicalAttributeKey', 'physicalRatio',
                'physicalDamageTypeKey', 'magicAttributeKey', 'magicRatio',
                'magicDamageTypeKey', 'defaultBranchAttributeKey'
            ] = '{}'::jsonb
            AND jsonb_typeof(configuration -> 'adaptiveForceAttributeKey') = 'string'
            AND jsonb_typeof(configuration -> 'physicalAttributeKey') = 'string'
            AND jsonb_typeof(configuration -> 'physicalRatio') IN ('string', 'number')
            AND jsonb_typeof(configuration -> 'physicalDamageTypeKey') = 'string'
            AND jsonb_typeof(configuration -> 'magicAttributeKey') = 'string'
            AND jsonb_typeof(configuration -> 'magicRatio') IN ('string', 'number')
            AND jsonb_typeof(configuration -> 'magicDamageTypeKey') = 'string'
            AND jsonb_typeof(configuration -> 'defaultBranchAttributeKey') = 'string'
        )
    ),
    CONSTRAINT ck_game_rules_attribute_pricing CHECK (
        rule_key <> 'attribute_pricing' OR (
            configuration ?& ARRAY['referenceGoldUnit', 'entries']
            AND configuration - ARRAY['referenceGoldUnit', 'entries'] = '{}'::jsonb
            AND jsonb_typeof(configuration -> 'referenceGoldUnit') IN ('string', 'number')
            AND CASE WHEN jsonb_typeof(configuration -> 'entries') = 'array'
                     THEN jsonb_array_length(configuration -> 'entries') BETWEEN 1 AND 64
                     ELSE false END
        )
    )
);

COMMENT ON TABLE public.game_rules IS '游戏规则，每个游戏每种规则至多一行';
COMMENT ON COLUMN public.game_rules.rule_key IS '使用项目已登记的规则标识';
COMMENT ON COLUMN public.game_rules.configuration IS '单项规则正文，按规则标识校验字段和引用';

CREATE TABLE public.game_level_configs (
    game_id varchar(64) NOT NULL,
    min_level integer NOT NULL,
    max_level integer NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_game_level_configs PRIMARY KEY (game_id),
    CONSTRAINT fk_game_level_configs_game
        FOREIGN KEY (game_id) REFERENCES public.games (game_id),
    CONSTRAINT ck_game_level_configs_range
        CHECK (min_level >= 1 AND max_level >= min_level AND max_level <= 100)
);

COMMENT ON TABLE public.game_level_configs IS '游戏等级范围配置';

CREATE TABLE public.characters (
    game_id varchar(64) NOT NULL,
    character_key varchar(64) NOT NULL,
    name varchar(100) NOT NULL,
    description text,
    enabled boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_characters PRIMARY KEY (game_id, character_key),
    CONSTRAINT fk_characters_game
        FOREIGN KEY (game_id) REFERENCES public.games (game_id),
    CONSTRAINT ck_characters_key
        CHECK (character_key ~ '^[a-z][a-z0-9_]{0,63}$'),
    CONSTRAINT ck_characters_name
        CHECK (btrim(name) <> '')
);

CREATE UNIQUE INDEX uq_characters_name
    ON public.characters (game_id, lower(btrim(name)));

COMMENT ON TABLE public.characters IS '角色';
COMMENT ON COLUMN public.characters.enabled IS '角色启用标志，由维护者设置，不代表正式计算验证结果';

CREATE TABLE public.character_attributes (
    game_id varchar(64) NOT NULL,
    character_key varchar(64) NOT NULL,
    level_values jsonb NOT NULL,
    resource_profile jsonb NOT NULL DEFAULT '{"noManaAttributeKey":null,"extraSlots":[]}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_character_attributes PRIMARY KEY (game_id, character_key),
    CONSTRAINT fk_character_attributes_character
        FOREIGN KEY (game_id, character_key)
        REFERENCES public.characters (game_id, character_key)
        ON DELETE CASCADE,
    CONSTRAINT ck_character_attributes_level_values
        CHECK (jsonb_typeof(level_values) = 'object'),
    CONSTRAINT ck_character_attributes_resource_profile
        CHECK (
            CASE
                WHEN jsonb_typeof(resource_profile) = 'object' THEN
                    (resource_profile ?& ARRAY['noManaAttributeKey', 'extraSlots'])
                    AND (resource_profile - 'noManaAttributeKey' - 'extraSlots' = '{}'::jsonb)
                    AND jsonb_typeof(resource_profile -> 'noManaAttributeKey') IN ('string', 'null')
                    AND CASE
                        WHEN jsonb_typeof(resource_profile -> 'extraSlots') = 'array'
                            THEN jsonb_array_length(resource_profile -> 'extraSlots') <= 2
                        ELSE false
                    END
                ELSE false
            END
        )
);

COMMENT ON TABLE public.character_attributes IS '角色各等级属性';
COMMENT ON COLUMN public.character_attributes.resource_profile IS '角色资源配置对象，仅含 noManaAttributeKey 与 extraSlots（最多 2 个通用槽位），详细语义由服务与配置校验器校验';

CREATE TABLE public.equipment (
    game_id varchar(64) NOT NULL,
    equipment_key varchar(64) NOT NULL,
    name varchar(100) NOT NULL,
    description text,
    gold_cost integer,
    enabled boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_equipment PRIMARY KEY (game_id, equipment_key),
    CONSTRAINT fk_equipment_game
        FOREIGN KEY (game_id) REFERENCES public.games (game_id),
    CONSTRAINT ck_equipment_key
        CHECK (equipment_key ~ '^[a-z][a-z0-9_]{0,63}$'),
    CONSTRAINT ck_equipment_name
        CHECK (btrim(name) <> ''),
    CONSTRAINT ck_equipment_gold_cost
        CHECK (gold_cost IS NULL OR (gold_cost >= 0 AND gold_cost <= 1000000000))
);

CREATE UNIQUE INDEX uq_equipment_name
    ON public.equipment (game_id, lower(btrim(name)));

COMMENT ON TABLE public.equipment IS '装备';
COMMENT ON COLUMN public.equipment.gold_cost IS '装备参考金币价格（非负整数）；NULL 表示未维护价格，禁止以 0 代替缺失';
COMMENT ON COLUMN public.equipment.enabled IS '装备启用标志，由维护者设置，不代表正式计算验证结果';

CREATE TABLE public.equipment_attributes (
    game_id varchar(64) NOT NULL,
    equipment_key varchar(64) NOT NULL,
    attribute_values jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_equipment_attributes PRIMARY KEY (game_id, equipment_key),
    CONSTRAINT fk_equipment_attributes_equipment
        FOREIGN KEY (game_id, equipment_key)
        REFERENCES public.equipment (game_id, equipment_key)
        ON DELETE CASCADE,
    CONSTRAINT ck_equipment_attributes_values
        CHECK (jsonb_typeof(attribute_values) = 'object')
);

COMMENT ON TABLE public.equipment_attributes IS '装备直接属性';

CREATE TABLE public.game_categories (
    game_id      varchar(64)  NOT NULL,
    target_kind  varchar(16)  NOT NULL,
    category_key varchar(64)  NOT NULL,
    name         varchar(100) NOT NULL,
    description  text,
    sort_order   integer      NOT NULL DEFAULT 0,
    CONSTRAINT pk_game_categories
        PRIMARY KEY (game_id, target_kind, category_key),
    CONSTRAINT fk_game_categories_game
        FOREIGN KEY (game_id) REFERENCES public.games (game_id) ON DELETE RESTRICT,
    CONSTRAINT ck_game_categories_kind
        CHECK (target_kind IN ('CHARACTER', 'EQUIPMENT')),
    CONSTRAINT ck_game_categories_key
        CHECK (category_key ~ '^[a-z][a-z0-9_]{0,63}$'),
    CONSTRAINT ck_game_categories_name
        CHECK (name = btrim(name) AND name <> ''),
    CONSTRAINT ck_game_categories_sort
        CHECK (sort_order >= 0)
);

CREATE UNIQUE INDEX uq_game_categories_name
    ON public.game_categories (game_id, target_kind, lower(btrim(name)));

COMMENT ON TABLE public.game_categories IS '按游戏和适用对象种类（CHARACTER / EQUIPMENT）维护的分类定义';

CREATE TABLE public.character_category_relations (
    game_id       varchar(64) NOT NULL,
    character_key varchar(64) NOT NULL,
    category_key  varchar(64) NOT NULL,
    target_kind   varchar(16) NOT NULL DEFAULT 'CHARACTER',
    CONSTRAINT pk_character_category_relations
        PRIMARY KEY (game_id, character_key, category_key),
    CONSTRAINT ck_character_category_kind
        CHECK (target_kind = 'CHARACTER'),
    CONSTRAINT fk_character_category_character
        FOREIGN KEY (game_id, character_key)
        REFERENCES public.characters (game_id, character_key) ON DELETE RESTRICT,
    CONSTRAINT fk_character_category_definition
        FOREIGN KEY (game_id, target_kind, category_key)
        REFERENCES public.game_categories (game_id, target_kind, category_key)
        ON DELETE RESTRICT
);

CREATE INDEX ix_character_category_members
    ON public.character_category_relations (game_id, category_key, character_key);

COMMENT ON TABLE public.character_category_relations IS '角色与角色分类多对多归属关系';

CREATE TABLE public.equipment_category_relations (
    game_id       varchar(64) NOT NULL,
    equipment_key varchar(64) NOT NULL,
    category_key  varchar(64) NOT NULL,
    target_kind   varchar(16) NOT NULL DEFAULT 'EQUIPMENT',
    CONSTRAINT pk_equipment_category_relations
        PRIMARY KEY (game_id, equipment_key, category_key),
    CONSTRAINT ck_equipment_category_kind
        CHECK (target_kind = 'EQUIPMENT'),
    CONSTRAINT fk_equipment_category_equipment
        FOREIGN KEY (game_id, equipment_key)
        REFERENCES public.equipment (game_id, equipment_key) ON DELETE RESTRICT,
    CONSTRAINT fk_equipment_category_definition
        FOREIGN KEY (game_id, target_kind, category_key)
        REFERENCES public.game_categories (game_id, target_kind, category_key)
        ON DELETE RESTRICT
);

CREATE INDEX ix_equipment_category_members
    ON public.equipment_category_relations (game_id, category_key, equipment_key);

COMMENT ON TABLE public.equipment_category_relations IS '装备与装备分类多对多归属关系';

CREATE TABLE public.skill_categories (
    game_id varchar(64) NOT NULL,
    skill_category_key varchar(64) NOT NULL,
    name varchar(100) NOT NULL,
    description text,
    status varchar(16) NOT NULL DEFAULT 'ENABLED',
    sort_order integer NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_skill_categories PRIMARY KEY (game_id, skill_category_key),
    CONSTRAINT fk_skill_categories_game
        FOREIGN KEY (game_id) REFERENCES public.games (game_id),
    CONSTRAINT ck_skill_categories_key
        CHECK (skill_category_key ~ '^[a-z][a-z0-9_]{0,63}$'),
    CONSTRAINT ck_skill_categories_name
        CHECK (btrim(name) <> ''),
    CONSTRAINT ck_skill_categories_status
        CHECK (status IN ('ENABLED', 'DISABLED')),
    CONSTRAINT ck_skill_categories_sort_order
        CHECK (sort_order >= 0)
);

CREATE UNIQUE INDEX uq_skill_categories_name
    ON public.skill_categories (game_id, lower(btrim(name)));

COMMENT ON TABLE public.skill_categories IS '技能分类';

CREATE TABLE public.skills (
    game_id varchar(64) NOT NULL,
    skill_key varchar(64) NOT NULL,
    name varchar(100) NOT NULL,
    description varchar(2000),
    max_level integer NOT NULL,
    status varchar(16) NOT NULL,
    sort_order integer NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_skills PRIMARY KEY (game_id, skill_key),
    CONSTRAINT fk_skills_game
        FOREIGN KEY (game_id) REFERENCES public.games (game_id),
    CONSTRAINT ck_skills_key
        CHECK (skill_key ~ '^[a-z][a-z0-9_]{0,63}$'),
    CONSTRAINT ck_skills_name
        CHECK (btrim(name) <> ''),
    CONSTRAINT ck_skills_max_level
        CHECK (max_level >= 1),
    CONSTRAINT ck_skills_status
        CHECK (status IN ('ENABLED', 'DISABLED')),
    CONSTRAINT ck_skills_sort_order
        CHECK (sort_order >= 0)
);

CREATE INDEX ix_skills_list
    ON public.skills (game_id, status, sort_order, name, skill_key);

COMMENT ON TABLE public.skills IS '技能';

CREATE TABLE public.skill_category_relations (
    game_id varchar(64) NOT NULL,
    skill_key varchar(64) NOT NULL,
    skill_category_key varchar(64) NOT NULL,
    CONSTRAINT pk_skill_category_relations PRIMARY KEY (game_id, skill_key, skill_category_key),
    CONSTRAINT fk_skill_category_relations_skill
        FOREIGN KEY (game_id, skill_key)
        REFERENCES public.skills (game_id, skill_key)
        ON DELETE CASCADE,
    CONSTRAINT fk_skill_category_relations_category
        FOREIGN KEY (game_id, skill_category_key)
        REFERENCES public.skill_categories (game_id, skill_category_key)
        ON DELETE RESTRICT
);

CREATE INDEX ix_skill_category_relations_category
    ON public.skill_category_relations (game_id, skill_category_key, skill_key);

COMMENT ON TABLE public.skill_category_relations IS '技能与技能分类多对多关系';

CREATE TABLE public.skill_parameters (
    game_id varchar(64) NOT NULL,
    skill_key varchar(64) NOT NULL,
    parameter_key varchar(64) NOT NULL,
    name varchar(100) NOT NULL,
    value_type varchar(16) NOT NULL,
    value_mode varchar(24) NOT NULL,
    fixed_value numeric,
    level_values jsonb,
    description varchar(2000),
    sort_order integer NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_skill_parameters
        PRIMARY KEY (game_id, skill_key, parameter_key),
    CONSTRAINT fk_skill_parameters_skill
        FOREIGN KEY (game_id, skill_key)
        REFERENCES public.skills (game_id, skill_key),
    CONSTRAINT ck_skill_parameters_key
        CHECK (parameter_key ~ '^[a-z][a-z0-9_]{0,63}$'),
    CONSTRAINT ck_skill_parameters_name
        CHECK (btrim(name) <> ''),
    CONSTRAINT ck_skill_parameters_value_type
        CHECK (value_type IN ('DECIMAL', 'INTEGER')),
    CONSTRAINT ck_skill_parameters_value_mode
        CHECK (value_mode IN (
            'FIXED', 'SKILL_LEVEL', 'CHARACTER_LEVEL', 'RUNTIME_INPUT'
        )),
    CONSTRAINT ck_skill_parameters_value_shape
        CHECK (
            (value_mode = 'FIXED'
                AND fixed_value IS NOT NULL
                AND level_values IS NULL)
            OR
            (value_mode IN ('SKILL_LEVEL', 'CHARACTER_LEVEL')
                AND fixed_value IS NULL
                AND level_values IS NOT NULL
                AND jsonb_typeof(level_values) = 'object')
            OR
            (value_mode = 'RUNTIME_INPUT'
                AND fixed_value IS NULL
                AND level_values IS NULL)
        ),
    CONSTRAINT ck_skill_parameters_sort_order
        CHECK (sort_order >= 0)
);

CREATE INDEX ix_skill_parameters_list
    ON public.skill_parameters
    (game_id, skill_key, sort_order, name, parameter_key);

CREATE INDEX ix_skill_parameters_character_level
    ON public.skill_parameters
    (game_id, skill_key, parameter_key)
    WHERE value_mode = 'CHARACTER_LEVEL';

COMMENT ON TABLE public.skill_parameters IS '技能参数';

CREATE TABLE public.skill_formulas (
    expression jsonb NOT NULL,
    game_id varchar(64) NOT NULL,
    skill_key varchar(64) NOT NULL,
    formula_key varchar(64) NOT NULL,
    name varchar(100) NOT NULL,
    description varchar(2000),
    sort_order integer NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_skill_formulas
        PRIMARY KEY (game_id, skill_key, formula_key),
    CONSTRAINT fk_skill_formulas_skill
        FOREIGN KEY (game_id, skill_key)
        REFERENCES public.skills (game_id, skill_key),
    CONSTRAINT ck_skill_formulas_key
        CHECK (formula_key ~ '^[a-z][a-z0-9_]{0,63}$'),
    CONSTRAINT ck_skill_formulas_name
        CHECK (btrim(name) <> ''),
    CONSTRAINT ck_skill_formulas_sort_order
        CHECK (sort_order >= 0)
);

CREATE INDEX ix_skill_formulas_list
    ON public.skill_formulas
    (game_id, skill_key, sort_order, name, formula_key);

COMMENT ON TABLE public.skill_formulas IS '技能公式';

CREATE TABLE public.damage_types (
    game_id varchar(64) NOT NULL,
    damage_type_key varchar(64) NOT NULL,
    name varchar(100) NOT NULL,
    description text,
    status varchar(16) NOT NULL DEFAULT 'ENABLED',
    sort_order integer NOT NULL DEFAULT 0,
    calculation_formula jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_damage_types PRIMARY KEY (game_id, damage_type_key),
    CONSTRAINT fk_damage_types_game
        FOREIGN KEY (game_id) REFERENCES public.games (game_id),
    CONSTRAINT ck_damage_types_key
        CHECK (damage_type_key ~ '^[a-z][a-z0-9_]{0,63}$'),
    CONSTRAINT ck_damage_types_name
        CHECK (btrim(name) <> ''),
    CONSTRAINT ck_damage_types_status
        CHECK (status IN ('ENABLED', 'DISABLED')),
    CONSTRAINT ck_damage_types_sort_order
        CHECK (sort_order >= 0),
    CONSTRAINT ck_damage_types_calculation_formula
        CHECK (calculation_formula IS NULL OR jsonb_typeof(calculation_formula) = 'object')
);

CREATE UNIQUE INDEX uq_damage_types_name
    ON public.damage_types (game_id, lower(btrim(name)));

COMMENT ON TABLE public.damage_types IS '伤害类型';
COMMENT ON COLUMN public.damage_types.calculation_formula IS '伤害类型共同结算公式；NULL 表示未配置，非空仅要求 JSON 对象，共同结构及授权绑定由服务层校验';

CREATE TABLE public.modifier_zones (
    game_id varchar(64) NOT NULL,
    modifier_zone_key varchar(64) NOT NULL,
    name varchar(100) NOT NULL,
    domain varchar(16) NOT NULL,
    calculation_mode varchar(32) NOT NULL,
    application_stage varchar(32),
    calculation jsonb,
    description text,
    status varchar(16) NOT NULL DEFAULT 'ENABLED',
    sort_order integer NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_modifier_zones PRIMARY KEY (game_id, modifier_zone_key),
    CONSTRAINT fk_modifier_zones_game
        FOREIGN KEY (game_id) REFERENCES public.games (game_id),
    CONSTRAINT ck_modifier_zones_key
        CHECK (modifier_zone_key ~ '^[a-z][a-z0-9_]{0,63}$'),
    CONSTRAINT ck_modifier_zones_name
        CHECK (btrim(name) <> ''),
    CONSTRAINT ck_modifier_zones_domain
        CHECK (domain IN ('ATTRIBUTE', 'DAMAGE', 'HEALING', 'SHIELD')),
    CONSTRAINT ck_modifier_zones_calculation_mode
        CHECK (calculation_mode IN ('FLAT_ADD', 'RATIO_ADD', 'RATIO_MULTIPLY', 'RATIO_COMPLEMENT_MULTIPLY',
            'RATIO_MAX', 'RATIO_GROUP_ADD', 'DAMAGE_COMPONENT_GENERATION', 'DAMAGE_AFFINE')),
    CONSTRAINT ck_modifier_zones_application_stage
        CHECK (application_stage IN (
            'ATTRIBUTE_FLAT', 'ATTRIBUTE_PERCENT',
            'DAMAGE_PRE_DEFENSE', 'DAMAGE_POST_DEFENSE', 'HEALING_RESULT', 'SHIELD_RESULT'
        )),
    CONSTRAINT ck_modifier_zones_combination
        CHECK (
            (domain = 'ATTRIBUTE' AND calculation_mode = 'FLAT_ADD'
                AND application_stage = 'ATTRIBUTE_FLAT')
            OR (domain = 'ATTRIBUTE' AND calculation_mode IN ('RATIO_ADD', 'RATIO_MULTIPLY', 'RATIO_COMPLEMENT_MULTIPLY', 'RATIO_GROUP_ADD')
                AND application_stage = 'ATTRIBUTE_PERCENT')
            OR (domain = 'DAMAGE' AND calculation_mode IN ('RATIO_ADD', 'RATIO_GROUP_ADD')
                AND application_stage IN ('DAMAGE_PRE_DEFENSE', 'DAMAGE_POST_DEFENSE'))
            OR (domain = 'DAMAGE' AND calculation_mode = 'RATIO_MULTIPLY'
                AND application_stage = 'DAMAGE_POST_DEFENSE')
            OR (domain = 'DAMAGE' AND calculation_mode IN ('DAMAGE_COMPONENT_GENERATION', 'DAMAGE_AFFINE')
                AND application_stage IS NULL)
            OR (domain = 'HEALING' AND calculation_mode = 'RATIO_ADD'
                AND application_stage = 'HEALING_RESULT')
            OR (domain = 'HEALING' AND calculation_mode = 'RATIO_MAX'
                AND application_stage = 'HEALING_RESULT')
            OR (domain = 'SHIELD' AND calculation_mode = 'RATIO_ADD'
                AND application_stage = 'SHIELD_RESULT')
        ),
    CONSTRAINT ck_modifier_zones_calculation CHECK (
        CASE calculation_mode
            WHEN 'DAMAGE_COMPONENT_GENERATION' THEN application_stage IS NULL AND modifier_zone_key <> 'base'
                AND calculation IS NOT NULL AND jsonb_typeof(calculation) = 'object'
                AND calculation ?& ARRAY['inputs', 'generation']
                AND calculation - ARRAY['inputs', 'generation'] = '{}'::jsonb
                AND jsonb_typeof(calculation->'inputs') = 'array'
                AND jsonb_typeof(calculation->'generation') = 'array'
            WHEN 'DAMAGE_AFFINE' THEN application_stage IS NULL AND modifier_zone_key <> 'base'
                AND calculation IS NOT NULL AND jsonb_typeof(calculation) = 'object'
                AND calculation ?& ARRAY['inputs', 'affine']
                AND calculation - ARRAY['inputs', 'affine'] = '{}'::jsonb
                AND jsonb_typeof(calculation->'inputs') = 'array'
                AND jsonb_typeof(calculation->'affine') = 'object'
            ELSE calculation IS NULL AND application_stage IS NOT NULL
        END
    ),
    CONSTRAINT ck_modifier_zones_status
        CHECK (status IN ('ENABLED', 'DISABLED')),
    CONSTRAINT ck_modifier_zones_sort_order
        CHECK (sort_order >= 0)
);

CREATE UNIQUE INDEX uq_modifier_zones_name
    ON public.modifier_zones (game_id, lower(btrim(name)));

COMMENT ON TABLE public.modifier_zones IS '属性、伤害、治疗与收到护盾修正乘区';

CREATE TABLE public.status_categories (
    game_id varchar(64) NOT NULL,
    status_category_key varchar(64) NOT NULL,
    parent_category_key varchar(64),
    name varchar(100) NOT NULL,
    description text,
    status varchar(16) NOT NULL DEFAULT 'ENABLED',
    sort_order integer NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_status_categories PRIMARY KEY (game_id, status_category_key),
    CONSTRAINT fk_status_categories_game
        FOREIGN KEY (game_id) REFERENCES public.games (game_id),
    CONSTRAINT fk_status_categories_parent
        FOREIGN KEY (game_id, parent_category_key)
        REFERENCES public.status_categories (game_id, status_category_key)
        ON DELETE RESTRICT,
    CONSTRAINT ck_status_categories_key
        CHECK (status_category_key ~ '^[a-z][a-z0-9_]{0,63}$'),
    CONSTRAINT ck_status_categories_no_self_parent
        CHECK (parent_category_key IS NULL OR parent_category_key <> status_category_key),
    CONSTRAINT ck_status_categories_name
        CHECK (btrim(name) <> ''),
    CONSTRAINT ck_status_categories_status
        CHECK (status IN ('ENABLED', 'DISABLED')),
    CONSTRAINT ck_status_categories_sort_order
        CHECK (sort_order >= 0)
);

CREATE UNIQUE INDEX uq_status_categories_name
    ON public.status_categories (game_id, lower(btrim(name)));

CREATE INDEX ix_status_categories_parent
    ON public.status_categories (game_id, parent_category_key, status_category_key);

COMMENT ON TABLE public.status_categories IS '状态分类；支持同游戏单亲无环层级关系，最大深度由服务校验';
COMMENT ON COLUMN public.status_categories.parent_category_key IS '可选父状态分类标识；为空表示顶层分类，无环与深度上限由服务写锁内校验';

CREATE TABLE public.statuses (
    game_id varchar(64) NOT NULL,
    status_key varchar(64) NOT NULL,
    value_mode varchar(32) NOT NULL,
    interception_rules jsonb NOT NULL DEFAULT '[]'::jsonb,
    name varchar(100) NOT NULL,
    description varchar(2000),
    status varchar(16) NOT NULL DEFAULT 'ENABLED',
    sort_order integer NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_statuses PRIMARY KEY (game_id, status_key),
    CONSTRAINT fk_statuses_game FOREIGN KEY (game_id) REFERENCES public.games (game_id),
    CONSTRAINT ck_statuses_key CHECK (status_key ~ '^[a-z][a-z0-9_]{0,63}$'),
    CONSTRAINT ck_statuses_value_mode CHECK (value_mode IN ('FLAG', 'STRENGTH_RATIO')),
    CONSTRAINT ck_statuses_interception_rules CHECK (
        jsonb_typeof(interception_rules) = 'array'
        AND jsonb_array_length(interception_rules) <= 16
    ),
    CONSTRAINT ck_statuses_name CHECK (btrim(name) <> ''),
    CONSTRAINT ck_statuses_status CHECK (status IN ('ENABLED', 'DISABLED')),
    CONSTRAINT ck_statuses_sort_order CHECK (sort_order >= 0)
);

CREATE UNIQUE INDEX uq_statuses_name
    ON public.statuses (game_id, lower(btrim(name)));

COMMENT ON TABLE public.statuses IS '状态';
COMMENT ON COLUMN public.statuses.value_mode IS '状态数值模式：FLAG（标记型）或 STRENGTH_RATIO（强度比例型）；创建后不可改';
COMMENT ON COLUMN public.statuses.interception_rules IS '状态拦截规则数组（上限16条）；数据库只检查顶层为数组及长度上限，门禁与范围语义由服务与校验器校验';

CREATE TABLE public.status_category_relations (
    game_id varchar(64) NOT NULL,
    status_key varchar(64) NOT NULL,
    status_category_key varchar(64) NOT NULL,
    CONSTRAINT pk_status_category_relations PRIMARY KEY (game_id, status_key, status_category_key),
    CONSTRAINT fk_status_category_relations_status
        FOREIGN KEY (game_id, status_key)
        REFERENCES public.statuses (game_id, status_key)
        ON DELETE CASCADE,
    CONSTRAINT fk_status_category_relations_category
        FOREIGN KEY (game_id, status_category_key)
        REFERENCES public.status_categories (game_id, status_category_key)
        ON DELETE RESTRICT
);

CREATE INDEX ix_status_category_relations_category
    ON public.status_category_relations (game_id, status_category_key, status_key);

COMMENT ON TABLE public.status_category_relations IS '状态与状态分类多对多关系';

CREATE TABLE public.skill_effects (
    results jsonb NOT NULL DEFAULT '[]'::jsonb,
    lifecycle jsonb,
    game_id varchar(64) NOT NULL,
    skill_key varchar(64) NOT NULL,
    effect_key varchar(64) NOT NULL,
    name varchar(100) NOT NULL,
    description varchar(2000),
    sort_order integer NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_skill_effects
        PRIMARY KEY (game_id, skill_key, effect_key),
    CONSTRAINT fk_skill_effects_skill
        FOREIGN KEY (game_id, skill_key)
        REFERENCES public.skills (game_id, skill_key),
    CONSTRAINT ck_skill_effects_key
        CHECK (effect_key ~ '^[a-z][a-z0-9_]{0,63}$'),
    CONSTRAINT ck_skill_effects_name
        CHECK (btrim(name) <> ''),
    CONSTRAINT ck_skill_effects_sort_order
        CHECK (sort_order >= 0)
);

CREATE INDEX ix_skill_effects_list
    ON public.skill_effects (game_id, skill_key, sort_order, effect_key);

COMMENT ON TABLE public.skill_effects IS '技能效果';

CREATE TABLE public.skill_internal_states (
    detail jsonb NOT NULL,
    game_id varchar(64) NOT NULL,
    skill_key varchar(64) NOT NULL,
    state_key varchar(64) NOT NULL,
    name varchar(100) NOT NULL,
    state_type varchar(24) NOT NULL,
    scope varchar(16) NOT NULL,
    description varchar(2000),
    sort_order integer NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_skill_internal_states
        PRIMARY KEY (game_id, skill_key, state_key),
    CONSTRAINT fk_skill_internal_states_skill
        FOREIGN KEY (game_id, skill_key)
        REFERENCES public.skills (game_id, skill_key),
    CONSTRAINT ck_skill_internal_states_key
        CHECK (state_key ~ '^[a-z][a-z0-9_]{0,63}$'),
    CONSTRAINT ck_skill_internal_states_name
        CHECK (btrim(name) <> ''),
    CONSTRAINT ck_skill_internal_states_type
        CHECK (state_type IN (
            'COUNTER', 'AMMO', 'MODE', 'FLAG', 'INTERNAL_COOLDOWN'
        )),
    CONSTRAINT ck_skill_internal_states_scope
        CHECK (scope IN ('SKILL', 'TARGET')),
    CONSTRAINT ck_skill_internal_states_scope_type
        CHECK (state_type = 'COUNTER' OR scope = 'SKILL'),
    CONSTRAINT ck_skill_internal_states_sort_order
        CHECK (sort_order >= 0)
);

CREATE INDEX ix_skill_internal_states_list
    ON public.skill_internal_states (game_id, skill_key, sort_order, state_key);

COMMENT ON TABLE public.skill_internal_states IS '技能内部状态';

CREATE TABLE public.skill_processes (
    steps jsonb NOT NULL DEFAULT '[]'::jsonb,
    cooldown jsonb,
    effect_bindings jsonb NOT NULL DEFAULT '[]'::jsonb,
    state_operations jsonb NOT NULL DEFAULT '[]'::jsonb,
    ignore_control_scope jsonb,
    game_id varchar(64) NOT NULL,
    skill_key varchar(64) NOT NULL,
    process_key varchar(64) NOT NULL,
    name varchar(100) NOT NULL,
    activation_type varchar(16) NOT NULL,
    description varchar(2000),
    sort_order integer NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_skill_processes
        PRIMARY KEY (game_id, skill_key, process_key),
    CONSTRAINT fk_skill_processes_skill
        FOREIGN KEY (game_id, skill_key)
        REFERENCES public.skills (game_id, skill_key),
    CONSTRAINT ck_skill_processes_key
        CHECK (process_key ~ '^[a-z][a-z0-9_]{0,63}$'),
    CONSTRAINT ck_skill_processes_name
        CHECK (btrim(name) <> ''),
    CONSTRAINT ck_skill_processes_activation
        CHECK (activation_type IN ('ACTIVE', 'PASSIVE', 'CONSUMABLE')),
    CONSTRAINT ck_skill_processes_ignore_control_scope
        CHECK (ignore_control_scope IS NULL OR (activation_type = 'ACTIVE' AND jsonb_typeof(ignore_control_scope) = 'object')),
    CONSTRAINT ck_skill_processes_sort_order
        CHECK (sort_order >= 0)
);

CREATE INDEX ix_skill_processes_list
    ON public.skill_processes (game_id, skill_key, sort_order, process_key);

COMMENT ON TABLE public.skill_processes IS '技能过程';
COMMENT ON COLUMN public.skill_processes.ignore_control_scope IS '主动过程可选穿透控制的状态匹配范围对象；仅 activation_type = ACTIVE 允许非空，详细字段语义由服务与校验器校验';

CREATE TABLE public.skill_trigger_rules (
    event_source jsonb NOT NULL,
    condition_groups jsonb NOT NULL DEFAULT '[]'::jsonb,
    actions jsonb NOT NULL DEFAULT '[]'::jsonb,
    limits jsonb NOT NULL DEFAULT '{}'::jsonb,
    game_id varchar(64) NOT NULL,
    skill_key varchar(64) NOT NULL,
    rule_key varchar(64) NOT NULL,
    name varchar(100) NOT NULL,
    description varchar(1000),
    sort_order integer NOT NULL DEFAULT 0,
    event_type varchar(32) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_skill_trigger_rules
        PRIMARY KEY (game_id, skill_key, rule_key),
    CONSTRAINT fk_skill_trigger_rules_skill
        FOREIGN KEY (game_id, skill_key)
        REFERENCES public.skills (game_id, skill_key),
    CONSTRAINT ck_skill_trigger_rules_key
        CHECK (rule_key ~ '^[a-z][a-z0-9_]{0,63}$'),
    CONSTRAINT ck_skill_trigger_rules_name
        CHECK (btrim(name) <> ''),
    CONSTRAINT ck_skill_trigger_rules_sort_order
        CHECK (sort_order >= 0 AND sort_order <= 999999),
    CONSTRAINT ck_skill_trigger_rules_event_type
        CHECK (event_type IN (
            'SOURCE_INITIALIZED', 'SKILL_USED', 'BASIC_ATTACK_START', 'BASIC_ATTACK_HIT', 'BASIC_ATTACK_RECEIVED', 'SKILL_HIT',
            'PROCESS_MOMENT', 'PROCESS_RESOLVED', 'RESULT_AVAILABLE', 'LIFECYCLE_MOMENT',
            'DAMAGE_PENDING', 'DAMAGE_DEALT', 'DAMAGE_TAKEN', 'STATUS_CHANGED',
            'HEALTH_THRESHOLD_CROSSED', 'INTERNAL_STATE_CHANGED',
            'CONTROL_RECEIVED', 'ENTITY_DIED', 'ENTITY_UNTARGETABLE',
            'KILL', 'TAKEDOWN', 'PROCESS_CANCEL_REQUESTED', 'SPELL_SHIELD_BLOCKED',
            'HIT_LINK_APPLIED', 'ATTACK_LINK_APPLIED', 'SHIELD_GAINED'
        ))
);

CREATE INDEX ix_skill_trigger_rules_list
    ON public.skill_trigger_rules (game_id, skill_key, sort_order, rule_key);

CREATE INDEX ix_skill_trigger_rules_event_type
    ON public.skill_trigger_rules (game_id, skill_key, event_type, rule_key);

COMMENT ON TABLE public.skill_trigger_rules IS '技能触发规则';

CREATE TABLE public.images (
    game_id varchar(64) NOT NULL,
    image_key varchar(128) NOT NULL,
    name varchar(100) NOT NULL,
    description varchar(2000),
    image_base64 text NOT NULL,
    mime_type varchar(32) NOT NULL,
    byte_size integer NOT NULL,
    width smallint NOT NULL,
    height smallint NOT NULL,
    enabled boolean NOT NULL DEFAULT TRUE,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_images PRIMARY KEY (game_id, image_key),
    CONSTRAINT fk_images_game FOREIGN KEY (game_id) REFERENCES public.games(game_id),
    CONSTRAINT ck_images_key CHECK (
        image_key ~ '^[A-Za-z0-9][A-Za-z0-9._-]{0,127}$'
    ),
    CONSTRAINT ck_images_name CHECK (btrim(name) <> ''),
    CONSTRAINT ck_images_mime_type CHECK (mime_type IN ('image/png', 'image/jpeg')),
    CONSTRAINT ck_images_byte_size CHECK (byte_size BETWEEN 1 AND 262144),
    CONSTRAINT ck_images_width CHECK (width BETWEEN 1 AND 64),
    CONSTRAINT ck_images_height CHECK (height BETWEEN 1 AND 64)
) PARTITION BY LIST (game_id);

CREATE UNIQUE INDEX uq_images_name
    ON public.images (game_id, lower(btrim(name)));

COMMENT ON TABLE public.images IS '图片资源表（保存最大64x64的Base64图片，不纳入版本管理）';
COMMENT ON COLUMN public.images.image_key IS '同一游戏内稳定且不可修改的图片标识';
COMMENT ON COLUMN public.images.name IS '同一游戏内忽略大小写唯一的图片名称';
COMMENT ON COLUMN public.images.image_base64 IS '已由客户端处理且通过后端校验的PNG或JPEG数据地址';
COMMENT ON COLUMN public.images.mime_type IS '后端从图片内容识别的真实媒体类型';
COMMENT ON COLUMN public.images.byte_size IS 'Base64解码后的文件字节数';

-- 阶段 9：角色、装备的技能挂载和七类代表图片。
CREATE TABLE public.character_skill_relations (
    game_id varchar(64) NOT NULL,
    character_key varchar(64) NOT NULL,
    skill_key varchar(64) NOT NULL,
    sort_order integer NOT NULL DEFAULT 0,
    CONSTRAINT pk_character_skill_relations PRIMARY KEY (game_id, character_key, skill_key),
    CONSTRAINT fk_character_skill_relations_character FOREIGN KEY (game_id, character_key)
        REFERENCES public.characters (game_id, character_key) ON DELETE CASCADE,
    CONSTRAINT fk_character_skill_relations_skill FOREIGN KEY (game_id, skill_key)
        REFERENCES public.skills (game_id, skill_key) ON DELETE RESTRICT,
    CONSTRAINT ck_character_skill_relations_sort_order CHECK (sort_order >= 0)
);
CREATE INDEX ix_character_skill_relations_skill
    ON public.character_skill_relations (skill_key, game_id, character_key);
COMMENT ON TABLE public.character_skill_relations IS '角色挂载技能';

CREATE TABLE public.equipment_skill_relations (
    game_id varchar(64) NOT NULL,
    equipment_key varchar(64) NOT NULL,
    skill_key varchar(64) NOT NULL,
    sort_order integer NOT NULL DEFAULT 0,
    CONSTRAINT pk_equipment_skill_relations PRIMARY KEY (game_id, equipment_key, skill_key),
    CONSTRAINT fk_equipment_skill_relations_equipment FOREIGN KEY (game_id, equipment_key)
        REFERENCES public.equipment (game_id, equipment_key) ON DELETE CASCADE,
    CONSTRAINT fk_equipment_skill_relations_skill FOREIGN KEY (game_id, skill_key)
        REFERENCES public.skills (game_id, skill_key) ON DELETE RESTRICT,
    CONSTRAINT ck_equipment_skill_relations_sort_order CHECK (sort_order >= 0)
);
CREATE INDEX ix_equipment_skill_relations_skill
    ON public.equipment_skill_relations (skill_key, game_id, equipment_key);
COMMENT ON TABLE public.equipment_skill_relations IS '装备挂载技能';

CREATE TABLE public.game_skill_relations (
    game_id varchar(64) NOT NULL,
    skill_key varchar(64) NOT NULL,
    skill_level integer NOT NULL,
    enabled boolean NOT NULL,
    CONSTRAINT pk_game_skill_relations PRIMARY KEY (game_id, skill_key),
    CONSTRAINT fk_game_skill_relations_skill FOREIGN KEY (game_id, skill_key)
        REFERENCES public.skills (game_id, skill_key) ON DELETE RESTRICT,
    CONSTRAINT ck_game_skill_relations_level CHECK (skill_level >= 1)
);
COMMENT ON TABLE public.game_skill_relations IS '游戏向自然参战角色统一授予的被动技能';

CREATE TABLE public.image_relations (
    game_id varchar(64) NOT NULL,
    source_type varchar(16) NOT NULL,
    source_parent_key varchar(64) NOT NULL,
    source_key varchar(64) NOT NULL,
    image_key varchar(128) NOT NULL,
    CONSTRAINT pk_image_relations PRIMARY KEY (game_id, source_type, source_parent_key, source_key),
    CONSTRAINT ck_image_relations_source_type
        CHECK (source_type IN ('GAME', 'CHARACTER', 'ATTRIBUTE', 'EQUIPMENT', 'SKILL', 'SKILL_EFFECT', 'STATUS', 'BUILD_OPTION', 'BUILD_GROUP')),
    CONSTRAINT ck_image_relations_parent
        CHECK ((source_type IN ('SKILL_EFFECT', 'BUILD_OPTION', 'BUILD_GROUP') AND btrim(source_parent_key) <> '')
            OR (source_type NOT IN ('SKILL_EFFECT', 'BUILD_OPTION', 'BUILD_GROUP') AND source_parent_key = '')),
    CONSTRAINT ck_image_relations_source_key CHECK (btrim(source_key) <> ''),
    CONSTRAINT ck_image_relations_game CHECK (source_type <> 'GAME' OR source_key = game_id),
    CONSTRAINT ck_image_relations_image_key CHECK (btrim(image_key) <> '')
);
CREATE INDEX ix_image_relations_image ON public.image_relations (game_id, image_key, source_type);
COMMENT ON TABLE public.image_relations IS '代表图片关联；无外键，由后端校验存在性并在来源删除时清理';

ALTER TABLE public.skill_formulas ADD CONSTRAINT ck_skill_formulas_expression CHECK (jsonb_typeof(expression) = 'object');
ALTER TABLE public.skill_effects ADD CONSTRAINT ck_skill_effects_results_array CHECK (jsonb_typeof(results) = 'array');
ALTER TABLE public.skill_effects ADD CONSTRAINT ck_skill_effects_lifecycle_object CHECK (lifecycle IS NULL OR jsonb_typeof(lifecycle) = 'object');
ALTER TABLE public.skill_internal_states ADD CONSTRAINT ck_skill_internal_states_detail_object
    CHECK (jsonb_typeof(detail) = 'object');
ALTER TABLE public.skill_processes ADD CONSTRAINT ck_skill_processes_steps_array CHECK (jsonb_typeof(steps) = 'array');
ALTER TABLE public.skill_processes ADD CONSTRAINT ck_skill_processes_cooldown_object CHECK (cooldown IS NULL OR jsonb_typeof(cooldown) = 'object');
ALTER TABLE public.skill_processes ADD CONSTRAINT ck_skill_processes_bindings_array CHECK (jsonb_typeof(effect_bindings) = 'array');
ALTER TABLE public.skill_processes ADD CONSTRAINT ck_skill_processes_operations_array CHECK (jsonb_typeof(state_operations) = 'array');
ALTER TABLE public.skill_trigger_rules ADD CONSTRAINT ck_skill_trigger_rules_event_source_object CHECK (jsonb_typeof(event_source) = 'object');
ALTER TABLE public.skill_trigger_rules ADD CONSTRAINT ck_skill_trigger_rules_condition_groups_array CHECK (jsonb_typeof(condition_groups) = 'array');
ALTER TABLE public.skill_trigger_rules ADD CONSTRAINT ck_skill_trigger_rules_actions_array CHECK (jsonb_typeof(actions) = 'array');
ALTER TABLE public.skill_trigger_rules ADD CONSTRAINT ck_skill_trigger_rules_limits_object CHECK (jsonb_typeof(limits) = 'object');

-- 系统派生的引用明细，没有独立业务编辑入口；由游戏配置写事务按实际变更来源替换。
CREATE TABLE public.skill_object_references (
    game_id varchar(64) NOT NULL,
    source_skill_key varchar(64) NOT NULL,
    source_type varchar(16) NOT NULL,
    source_key varchar(64) NOT NULL,
    source_owner_skill_key varchar(64) GENERATED ALWAYS AS
        (CASE WHEN source_type IN ('FORMULA', 'EFFECT', 'STATE', 'PROCESS', 'TRIGGER') THEN source_skill_key END) STORED,
    source_owner_damage_type_key varchar(64) GENERATED ALWAYS AS
        (CASE WHEN source_type = 'DAMAGE_TYPE' THEN source_key END) STORED,
    source_owner_attribute_key varchar(64) GENERATED ALWAYS AS
        (CASE WHEN source_type = 'ATTRIBUTE' THEN source_key END) STORED,
    source_owner_modifier_zone_key varchar(64) GENERATED ALWAYS AS
        (CASE WHEN source_type = 'MODIFIER_ZONE' THEN source_key END) STORED,
    source_owner_status_key varchar(64) GENERATED ALWAYS AS
        (CASE WHEN source_type = 'STATUS' THEN source_key END) STORED,
    field_path text NOT NULL,
    reference_kind varchar(16) NOT NULL,
    target_type varchar(32) NOT NULL,
    target_skill_key varchar(64) NOT NULL,
    target_key varchar(64) NOT NULL,
    target_sub_key varchar(64) NOT NULL,
    target_input_key varchar(64) NOT NULL DEFAULT '',
    CONSTRAINT pk_skill_object_references PRIMARY KEY (
        game_id, source_skill_key, source_type, source_key, field_path, reference_kind,
        target_type, target_skill_key, target_key, target_sub_key, target_input_key
    ),
    CONSTRAINT fk_skill_object_references_game FOREIGN KEY (game_id)
        REFERENCES public.games (game_id) ON DELETE CASCADE,
    CONSTRAINT fk_skill_object_references_skill FOREIGN KEY (game_id, source_owner_skill_key)
        REFERENCES public.skills (game_id, skill_key) ON DELETE CASCADE,
    CONSTRAINT fk_skill_object_references_damage_type FOREIGN KEY (game_id, source_owner_damage_type_key)
        REFERENCES public.damage_types (game_id, damage_type_key) ON DELETE CASCADE,
    CONSTRAINT fk_skill_object_references_attribute FOREIGN KEY (game_id, source_owner_attribute_key)
        REFERENCES public.attributes (game_id, attribute_key) ON DELETE CASCADE,
    CONSTRAINT fk_skill_object_references_modifier_zone FOREIGN KEY (game_id, source_owner_modifier_zone_key)
        REFERENCES public.modifier_zones (game_id, modifier_zone_key) ON DELETE CASCADE,
    CONSTRAINT fk_skill_object_references_status FOREIGN KEY (game_id, source_owner_status_key)
        REFERENCES public.statuses (game_id, status_key) ON DELETE CASCADE,
    CONSTRAINT ck_skill_object_references_source_type CHECK (
        source_type IN ('FORMULA', 'EFFECT', 'STATE', 'PROCESS', 'TRIGGER', 'DAMAGE_TYPE', 'ATTRIBUTE', 'MODIFIER_ZONE', 'STATUS')
    ),
    CONSTRAINT ck_skill_object_references_kind CHECK (reference_kind IN ('EXECUTION', 'MATCH', 'DEFINITION')),
    CONSTRAINT ck_skill_object_references_source_shape CHECK (
        btrim(source_key) <> '' AND (
            (source_type IN ('DAMAGE_TYPE', 'ATTRIBUTE', 'MODIFIER_ZONE', 'STATUS') AND source_skill_key = '')
            OR (source_type IN ('FORMULA', 'EFFECT', 'STATE', 'PROCESS', 'TRIGGER') AND btrim(source_skill_key) <> '')
        )
    ),
    CONSTRAINT ck_skill_object_references_target_type CHECK (
        target_type IN ('ATTRIBUTE', 'PARAMETER', 'FORMULA', 'SKILL', 'CATEGORY', 'DAMAGE_TYPE',
            'MODIFIER_ZONE', 'STATUS', 'STATUS_CATEGORY', 'EFFECT', 'RESULT', 'LIFECYCLE', 'STATE', 'OPTION',
            'PROCESS', 'STEP', 'ACTION', 'DAMAGE_COMPONENT', 'DAMAGE_ZONE_INPUT', 'DAMAGE_RESPONSE_INPUT')
    ),
    CONSTRAINT ck_skill_object_references_target_input CHECK (
        (target_type = 'DAMAGE_RESPONSE_INPUT' AND reference_kind = 'DEFINITION'
            AND btrim(target_skill_key) <> '' AND btrim(target_sub_key) <> '' AND btrim(target_input_key) <> '')
        OR (target_type <> 'DAMAGE_RESPONSE_INPUT' AND target_input_key = '')
    ),
    CONSTRAINT ck_skill_object_references_path CHECK (btrim(field_path) <> ''),
    CONSTRAINT ck_skill_object_references_target CHECK (btrim(target_key) <> '')
);

CREATE INDEX ix_skill_object_references_target ON public.skill_object_references
    (game_id, target_type, target_skill_key, target_key, target_sub_key, target_input_key, reference_kind);

COMMENT ON TABLE public.skill_object_references IS '从技能组成及属性、伤害类型、修正区域、状态定义提取的系统引用明细';

CREATE TABLE public.build_systems (
    game_id varchar(64) NOT NULL,
    system_key varchar(64) NOT NULL,
    name varchar(100) NOT NULL,
    description text,
    configuration_mode varchar(16) NOT NULL,
    sort_order integer NOT NULL,
    selection_rules jsonb NOT NULL,
    presentation jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_build_systems PRIMARY KEY (game_id, system_key),
    CONSTRAINT fk_build_systems_game FOREIGN KEY (game_id) REFERENCES public.games (game_id),
    CONSTRAINT ck_build_systems_key CHECK (system_key ~ '^[a-z][a-z0-9_]{0,63}$'),
    CONSTRAINT ck_build_systems_name CHECK (char_length(name) <= 100 AND btrim(name) <> ''),
    CONSTRAINT ck_build_systems_description CHECK (description IS NULL OR char_length(description) <= 2000),
    CONSTRAINT ck_build_systems_mode CHECK (configuration_mode IN ('SLOT_SELECTION', 'POINT_ALLOCATION')),
    CONSTRAINT ck_build_systems_sort_order CHECK (sort_order >= 0),
    CONSTRAINT ck_build_systems_selection_rules CHECK (jsonb_typeof(selection_rules) = 'object'),
    CONSTRAINT ck_build_systems_presentation CHECK (presentation IS NULL OR jsonb_typeof(presentation) = 'object')
);
CREATE UNIQUE INDEX uq_build_systems_name ON public.build_systems (game_id, lower(btrim(name)));
COMMENT ON TABLE public.build_systems IS '构筑系统；选择规则只保存有限结构，不保存玩家方案';
COMMENT ON COLUMN public.build_systems.selection_rules IS '选择规则对象；数据库只检查顶层为对象，字段语义由服务校验';
COMMENT ON COLUMN public.build_systems.presentation IS '可选展示元数据对象；为空按规则自动推导，数据库只检查顶层为对象，字段语义由服务校验';

CREATE TABLE public.build_options (
    game_id varchar(64) NOT NULL,
    system_key varchar(64) NOT NULL,
    option_key varchar(64) NOT NULL,
    name varchar(100) NOT NULL,
    description text,
    max_rank integer NOT NULL,
    rank_costs jsonb NOT NULL,
    enabled boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_build_options PRIMARY KEY (game_id, system_key, option_key),
    CONSTRAINT fk_build_options_system FOREIGN KEY (game_id, system_key)
        REFERENCES public.build_systems (game_id, system_key) ON DELETE CASCADE,
    CONSTRAINT ck_build_options_key CHECK (option_key ~ '^[a-z][a-z0-9_]{0,63}$'),
    CONSTRAINT ck_build_options_name CHECK (char_length(name) <= 100 AND btrim(name) <> ''),
    CONSTRAINT ck_build_options_description CHECK (description IS NULL OR char_length(description) <= 2000),
    CONSTRAINT ck_build_options_max_rank CHECK (max_rank >= 1),
    CONSTRAINT ck_build_options_rank_costs CHECK (jsonb_typeof(rank_costs) = 'array')
);
CREATE UNIQUE INDEX uq_build_options_name
    ON public.build_options (game_id, system_key, lower(btrim(name)));
COMMENT ON TABLE public.build_options IS '构筑可选项；删除系统时级联删除，不删除共享技能';
COMMENT ON COLUMN public.build_options.rank_costs IS '从第 1 级到最大等级的成本数组；数据库只检查顶层为数组';
COMMENT ON COLUMN public.build_options.enabled IS '构筑可选项启用标志，由维护者通过专用接口设置，不代表正式计算验证结果';

CREATE TABLE public.build_groups (
    game_id varchar(64) NOT NULL,
    system_key varchar(64) NOT NULL,
    group_key varchar(64) NOT NULL,
    name varchar(100) NOT NULL,
    description text,
    sort_order integer NOT NULL,
    slots jsonb NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_build_groups PRIMARY KEY (game_id, system_key, group_key),
    CONSTRAINT fk_build_groups_system FOREIGN KEY (game_id, system_key)
        REFERENCES public.build_systems (game_id, system_key) ON DELETE CASCADE,
    CONSTRAINT ck_build_groups_key CHECK (group_key ~ '^[a-z][a-z0-9_]{0,63}$'),
    CONSTRAINT ck_build_groups_name CHECK (char_length(name) <= 100 AND btrim(name) <> ''),
    CONSTRAINT ck_build_groups_description CHECK (description IS NULL OR char_length(description) <= 2000),
    CONSTRAINT ck_build_groups_sort_order CHECK (sort_order >= 0),
    CONSTRAINT ck_build_groups_slots CHECK (jsonb_typeof(slots) = 'array')
);
CREATE UNIQUE INDEX uq_build_groups_name
    ON public.build_groups (game_id, system_key, lower(btrim(name)));
COMMENT ON TABLE public.build_groups IS '构筑分组；slots 为有序位置数组，数组顺序是唯一显示顺序';
COMMENT ON COLUMN public.build_groups.slots IS '位置数组；数据库只检查顶层为数组，位置字段由服务校验';

CREATE TABLE public.build_option_skill_relations (
    game_id varchar(64) NOT NULL,
    system_key varchar(64) NOT NULL,
    option_key varchar(64) NOT NULL,
    skill_key varchar(64) NOT NULL,
    activation_rank integer NOT NULL,
    skill_level_mode varchar(16) NOT NULL,
    fixed_skill_level integer,
    sort_order integer NOT NULL DEFAULT 0,
    CONSTRAINT pk_build_option_skill_relations PRIMARY KEY (game_id, system_key, option_key, skill_key),
    CONSTRAINT fk_build_option_skill_relations_option FOREIGN KEY (game_id, system_key, option_key)
        REFERENCES public.build_options (game_id, system_key, option_key) ON DELETE CASCADE,
    CONSTRAINT fk_build_option_skill_relations_skill FOREIGN KEY (game_id, skill_key)
        REFERENCES public.skills (game_id, skill_key) ON DELETE RESTRICT,
    CONSTRAINT ck_build_option_skill_relations_activation_rank CHECK (activation_rank >= 1),
    CONSTRAINT ck_build_option_skill_relations_sort_order CHECK (sort_order >= 0),
    CONSTRAINT ck_build_option_skill_relations_level_mode CHECK (
        (skill_level_mode = 'FIXED' AND fixed_skill_level IS NOT NULL AND fixed_skill_level >= 1)
        OR (skill_level_mode = 'SAME_AS_OPTION' AND fixed_skill_level IS NULL)
    )
);
CREATE INDEX ix_build_option_skill_relations_skill
    ON public.build_option_skill_relations (game_id, skill_key, system_key, option_key);
COMMENT ON TABLE public.build_option_skill_relations IS '构筑可选项授予技能；删除可选项只清授予，删除技能受保护';

CREATE TABLE public.skill_templates (
    game_id varchar(64) NOT NULL,
    template_key varchar(64) NOT NULL,
    name varchar(100) NOT NULL,
    category_label varchar(64),
    description text,
    sort_order integer NOT NULL DEFAULT 0,
    payload jsonb NOT NULL,
    clear_on_apply_parameter_keys jsonb NOT NULL DEFAULT '[]'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_skill_templates PRIMARY KEY (game_id, template_key),
    CONSTRAINT fk_skill_templates_game FOREIGN KEY (game_id) REFERENCES public.games (game_id),
    CONSTRAINT ck_skill_templates_key CHECK (template_key ~ '^[a-z][a-z0-9_]{0,63}$'),
    CONSTRAINT ck_skill_templates_name CHECK (btrim(name) <> ''),
    CONSTRAINT ck_skill_templates_category_label CHECK (category_label IS NULL OR btrim(category_label) <> ''),
    CONSTRAINT ck_skill_templates_description CHECK (description IS NULL OR char_length(description) <= 2000),
    CONSTRAINT ck_skill_templates_sort_order CHECK (sort_order >= 0),
    CONSTRAINT ck_skill_templates_payload CHECK (
        jsonb_typeof(payload) = 'object'
        AND payload ?& ARRAY['skill', 'changes']
        AND payload - ARRAY['skill', 'changes'] = '{}'::jsonb
        AND jsonb_typeof(payload->'skill') = 'object'
        AND jsonb_typeof(payload->'changes') = 'array'
    ),
    CONSTRAINT ck_skill_templates_clear_params CHECK (
        jsonb_typeof(clear_on_apply_parameter_keys) = 'array'
    )
);

CREATE UNIQUE INDEX uq_skill_templates_name
    ON public.skill_templates (game_id, lower(btrim(name)));

CREATE INDEX ix_skill_templates_list
    ON public.skill_templates (game_id, sort_order, template_key);

COMMENT ON TABLE public.skill_templates IS '按游戏维护的私有技能模板；不纳入维护基线摘要与技能引用索引，不开放公网读取';
COMMENT ON COLUMN public.skill_templates.payload IS '与 CreateSkillConfigurationRequest 同构的规范模板载荷，自引用统一归一化为 $SELF$';
COMMENT ON COLUMN public.skill_templates.clear_on_apply_parameter_keys IS '实例化新建技能时需清空数值的非 RUNTIME_INPUT 参数键数组';

CREATE TABLE public.game_releases (
    game_id varchar(64) NOT NULL,
    release_number integer NOT NULL,
    release_label varchar(64) NOT NULL,
    package_schema_version integer NOT NULL,
    workspace_digest char(64) NOT NULL,
    package_digest char(64) NOT NULL,
    package_bytes_size integer NOT NULL,
    package_gzip bytea NOT NULL,
    availability_rows_gzip bytea NOT NULL,
    referenced_image_keys jsonb NOT NULL,
    notes text,
    published_by_label varchar(64) NOT NULL,
    published_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_game_releases PRIMARY KEY (game_id, release_number),
    CONSTRAINT fk_game_releases_game FOREIGN KEY (game_id) REFERENCES public.games (game_id) ON DELETE RESTRICT,
    CONSTRAINT uq_game_releases_label UNIQUE (game_id, release_label),
    CONSTRAINT ck_game_releases_number CHECK (release_number >= 1),
    CONSTRAINT ck_game_releases_label CHECK (release_label ~ '^[A-Za-z0-9][A-Za-z0-9._-]{0,63}$'),
    CONSTRAINT ck_game_releases_schema CHECK (package_schema_version >= 1),
    CONSTRAINT ck_game_releases_digests CHECK (workspace_digest ~ '^[0-9a-f]{64}$' AND package_digest ~ '^[0-9a-f]{64}$'),
    CONSTRAINT ck_game_releases_payload CHECK (package_bytes_size > 0 AND octet_length(package_gzip) > 0 AND octet_length(availability_rows_gzip) > 0),
    CONSTRAINT ck_game_releases_images CHECK (jsonb_typeof(referenced_image_keys) = 'array'),
    CONSTRAINT ck_game_releases_notes CHECK (notes IS NULL OR char_length(notes) <= 2000),
    CONSTRAINT ck_game_releases_publisher CHECK (btrim(published_by_label) <> '')
);
ALTER TABLE public.game_releases ALTER COLUMN package_gzip SET STORAGE EXTERNAL;
ALTER TABLE public.game_releases ALTER COLUMN availability_rows_gzip SET STORAGE EXTERNAL;
COMMENT ON TABLE public.game_releases IS '按游戏永久留存的不可变配置发布包与服务端原始可用性行快照；不纳入维护基线摘要';
COMMENT ON COLUMN public.game_releases.package_gzip IS '规范化 GameReleasePackage UTF-8 JSON 的 GZIP 压缩载荷';
COMMENT ON COLUMN public.game_releases.availability_rows_gzip IS '发布瞬间服务端原始业务行 GZIP 快照，仅服务端计算可用性与公网快照原始属性核对使用，绝不向公网下发';
COMMENT ON COLUMN public.game_releases.referenced_image_keys IS '发布包 imageRelations 实际引用的去重排序图片键数组，用于阻止删除活跃发布引用图片';

CREATE TABLE public.game_release_active (
    game_id varchar(64) PRIMARY KEY,
    active_release_number integer NOT NULL,
    activation_seq bigint NOT NULL,
    activated_at timestamptz NOT NULL DEFAULT now(),
    activated_by_label varchar(64) NOT NULL,
    activation_reason text,
    CONSTRAINT fk_game_release_active_release FOREIGN KEY (game_id, active_release_number)
        REFERENCES public.game_releases (game_id, release_number) ON DELETE RESTRICT,
    CONSTRAINT ck_game_release_active_seq CHECK (activation_seq >= 1),
    CONSTRAINT ck_game_release_active_actor CHECK (btrim(activated_by_label) <> ''),
    CONSTRAINT ck_game_release_active_reason CHECK (activation_reason IS NULL OR char_length(activation_reason) <= 500)
);
COMMENT ON TABLE public.game_release_active IS '游戏当前线上活跃发布版本指针与严格单调激活序号；不纳入维护基线摘要';
