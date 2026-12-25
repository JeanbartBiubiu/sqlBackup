-- Damage Viewer Public Data Export (lol)
-- Section: Attributes, Skill Categories, Damage Types, Modifier Zones & Statuses
-- Generated deterministically from immutable GameReleasePackage (v6). Do not edit manually.

-- Table: public.attributes (34 rows)
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'ability_haste', '技能急速', 'DECIMAL', NULL, NULL, NULL, '技能急速的固定数值，10 表示 10 点技能急速。资料：16.17.1 装备说明；不将其直接作为冷却缩减比例。', 'ENABLED', 550);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'ability_power', '法术强度', 'DECIMAL', NULL, 0, NULL, '角色法术强度；基础值为 0，可由装备和效果增加', 'ENABLED', 510);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'adaptive_default_magic', '默认适应偏向（魔法）', 'DECIMAL', NULL, 0, 1, '英雄额外攻击力与额外法术强度相等时的默认适应偏向（0 为物理、1 为魔法），来源为本机 Wiki 16.17.1 依赖数据。', 'ENABLED', 506);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'adaptive_force', '适应之力', 'DECIMAL', NULL, 0, NULL, '通用适应之力属性，由 adaptive_force 游戏规则按攻击力与法术强度额外值对比及英雄默认偏向转换为攻击力或法术强度。', 'ENABLED', 505);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'armor', '护甲', 'DECIMAL', NULL, NULL, NULL, '角色面板护甲', 'ENABLED', 400);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'armor_pen_flat', '固定护甲穿透', 'DECIMAL', NULL, 0, NULL, NULL, 'ENABLED', 200);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'armor_pen_percent', '百分比护甲穿透', 'DECIMAL', NULL, 0, NULL, NULL, 'ENABLED', 210);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'attack_damage', '攻击力', 'DECIMAL', NULL, 0, NULL, '角色面板攻击力；伊泽瑞尔数据按官方 16.17.1 版本录入', 'ENABLED', 500);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'attack_range', '攻击距离', 'DECIMAL', NULL, 0, NULL, '角色普通攻击距离', 'ENABLED', 540);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'attack_speed', '攻击速度', 'DECIMAL', '{
  "beforeModifiers": {
    "inputs": [
      {
        "binding": {
          "attributeKey": "attack_speed",
          "kind": "attribute",
          "object": "source",
          "valueKind": "BASE",
          "view": "current_frame"
        },
        "key": "base"
      },
      {
        "binding": {
          "attributeKey": "attack_speed_ratio",
          "kind": "attribute",
          "object": "source",
          "valueKind": "TOTAL",
          "view": "current_frame"
        },
        "key": "gain"
      },
      {
        "binding": {
          "attributeKey": "bonus_attack_speed_percent",
          "kind": "attribute",
          "object": "source",
          "valueKind": "BONUS",
          "view": "current_frame"
        },
        "key": "bonus"
      }
    ],
    "outputStageKey": "output",
    "stages": [
      {
        "expression": {
          "args": [
            {
              "inputKey": "base",
              "op": "read"
            },
            {
              "args": [
                {
                  "inputKey": "gain",
                  "op": "read"
                },
                {
                  "inputKey": "bonus",
                  "op": "read"
                }
              ],
              "op": "mul"
            }
          ],
          "op": "add"
        },
        "key": "output",
        "name": "基础攻速与额外比例换算"
      }
    ]
  },
  "finalMultiplier": null
}'::jsonb, 0, NULL, '角色每秒攻击次数；等级值已含基础攻速成长', 'ENABLED', 520);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'attack_speed_cap', '攻击速度上限', 'DECIMAL', NULL, 0, NULL, '角色攻击速度上限属性，默认基础值 3.0，由全局授予技能 game_attack_speed_cap 动态约束 attack_speed 终值。', 'ENABLED', 522);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'attack_speed_ratio', '攻速收益系数', 'DECIMAL', NULL, 0, NULL, '攻速百分比加成转化为每秒攻击次数的收益系数。1表示每增加100%额外攻速，每秒攻击次数增加1；缺失时须显式输入，不从一级攻速推断，不提供默认值，也不定义最终攻速上限。', 'ENABLED', 523);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'base_hp_regen_percent', '基础生命回复加成比例', 'DECIMAL', NULL, NULL, NULL, '以角色基础生命回复为基数的加成比例，1 表示 100%，0.5 表示 50%。资料：16.17.1 装备说明。与每5秒固定生命回复分别维护。', 'ENABLED', 306);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'base_mana_regen_percent', '基础法力回复加成比例', 'DECIMAL', NULL, NULL, NULL, '以角色基础法力回复为基数的加成比例，1 表示 100%，0.5 表示 50%。资料：16.17.1 装备说明。与每5秒固定法力回复分别维护。', 'ENABLED', 316);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'bonus_attack_speed_percent', '额外攻击速度比例', 'DECIMAL', NULL, NULL, NULL, '以 1 表示 100%；用于记录等级成长和咒能高涨等效果', 'ENABLED', 521);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'critical_strike_chance', '暴击几率', 'DECIMAL', NULL, 0, 1, '以 1 表示 100% 暴击几率', 'ENABLED', 530);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'critical_strike_damage_bonus_percent', '额外暴击伤害比例', 'DECIMAL', NULL, NULL, NULL, '暴击伤害倍率的额外加成，0.4 表示增加 40 个百分点，不表示最终暴击倍率。资料：16.17.1 装备说明；具体伤害适用范围由效果规则维护。', 'ENABLED', 531);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'energy', '能量值', 'DECIMAL', NULL, 0, NULL, NULL, 'ENABLED', 320);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'heal_shield_power_percent', '治疗和护盾强度比例', 'DECIMAL', NULL, NULL, NULL, '治疗和护盾强度的加成比例，1 表示 100%，0.08 表示 8%。资料：16.17.1 装备说明。具体适用目标和效果由规则维护。', 'ENABLED', 580);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'hp', '生命值', 'DECIMAL', NULL, 0, NULL, NULL, 'ENABLED', 300);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'hp_regen', '每5秒生命回复', 'DECIMAL', NULL, 0, NULL, '角色每5秒生命回复；伊泽瑞尔数据按官方 16.17.1 版本录入', 'ENABLED', 305);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'life_steal_percent', '生命偷取比例', 'DECIMAL', NULL, NULL, NULL, '生命偷取比例，1 表示 100%，0.07 表示 7%。资料：16.17.1 装备说明。具体伤害适用范围由效果规则维护。', 'ENABLED', 560);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'magic_pen_flat', '固定法术穿透', 'DECIMAL', NULL, NULL, NULL, '固定法术穿透的点数，12 表示 12 点法术穿透。资料：16.17.1 装备说明。与百分比法术穿透分别维护。', 'ENABLED', 220);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'magic_pen_percent', '百分比法术穿透', 'DECIMAL', NULL, NULL, NULL, '百分比法术穿透，1 表示 100%，0.4 表示 40%。资料：16.17.1 装备说明。与固定法术穿透分别维护。', 'ENABLED', 230);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'magic_resistance', '魔法抗性', 'DECIMAL', NULL, NULL, NULL, '角色面板魔法抗性', 'ENABLED', 410);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'mana', '法力值', 'DECIMAL', NULL, 0, NULL, NULL, 'ENABLED', 310);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'mana_regen', '每5秒法力回复', 'DECIMAL', NULL, 0, NULL, '角色每5秒法力回复；伊泽瑞尔数据按官方 16.17.1 版本录入', 'ENABLED', 315);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'melee_attack', '近战攻击标记', 'INTEGER', NULL, 0, 1, '当前攻击形态的显式标记：1近战、0远程。用于技能配置的通用来源属性条件；缺值须由角色数据或场景提供，不按英雄名称或攻击距离推断。不模拟形态切换。', 'ENABLED', 541);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'move_speed', '移动速度', 'DECIMAL', NULL, 0, NULL, '角色面板移动速度', 'ENABLED', 100);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'move_speed_percent', '移动速度加成比例', 'DECIMAL', NULL, NULL, NULL, '移动速度加成比例，1 表示 100%，0.04 表示 4%。资料：16.17.1 装备说明。与固定移动速度分别维护。', 'ENABLED', 101);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'omnivamp_percent', '全能吸血比例', 'DECIMAL', NULL, NULL, NULL, '全能吸血比例，1 表示 100%，0.025 表示 2.5%。资料：16.17.1 装备说明。具体伤害适用范围和折减规则由效果规则维护。', 'ENABLED', 570);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'slow_resist_percent', '减速抗性比例', 'DECIMAL', NULL, NULL, NULL, '降低减速幅度的比例，1表示100%，0.25表示25%。客户端16.17装备3009根字段mPercentSlowResistMod=0.25，当前说明将减速效果效能降低25%。与韧性和移动速度分别维护；多个来源的组合规则另行核对。', 'ENABLED', 421);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'summoner_spell_haste', '召唤师技能急速', 'INTEGER', NULL, 0, NULL, '召唤师技能急速的固定数值，10 表示 10 点召唤师技能急速。资料：16.17.1 召唤师技能、明朗之靴与星界洞悉说明；仅缩短召唤师技能冷却，不影响普通技能冷却。', 'ENABLED', 551);
INSERT INTO public.attributes (game_id, attribute_key, name, value_type, calculation, min_value, max_value, description, status, sort_order) VALUES ('lol', 'tenacity_percent', '韧性比例', 'DECIMAL', NULL, NULL, NULL, '韧性比例，1 表示 100%，0.3 表示 30%。资料：16.17.1 装备说明。控制适用范围和多个来源的组合规则由效果规则维护。', 'ENABLED', 420);

-- Table: public.skill_categories (6 rows)
INSERT INTO public.skill_categories (game_id, skill_category_key, name, description, status, sort_order) VALUES ('lol', 'basic_attack', '普通攻击', '普通攻击身份；攻击间隔由所属技能过程的当前总攻速公式保存，不同时归入普通技能或终极技能。常规技能急速和冷却返还按普通技能、终极技能分类选择。泽丽Q按攻击处理，右键电击按普通技能处理。', 'ENABLED', 0);
INSERT INTO public.skill_categories (game_id, skill_category_key, name, description, status, sort_order) VALUES ('lol', 'common', '普通技能', NULL, 'ENABLED', 0);
INSERT INTO public.skill_categories (game_id, skill_category_key, name, description, status, sort_order) VALUES ('lol', 'move_skill', '位移技能', NULL, 'ENABLED', 0);
INSERT INTO public.skill_categories (game_id, skill_category_key, name, description, status, sort_order) VALUES ('lol', 'passive', '被动技能', NULL, 'ENABLED', 0);
INSERT INTO public.skill_categories (game_id, skill_category_key, name, description, status, sort_order) VALUES ('lol', 'summoner_spell', '召唤师技能', '召唤师技能分类，供召唤师技能急速隔离、受控穿透及技能使用事件识别。', 'ENABLED', 60);
INSERT INTO public.skill_categories (game_id, skill_category_key, name, description, status, sort_order) VALUES ('lol', 'ultimate', '终极技能', '用于已确认属于终极技能的技能分类。', 'ENABLED', 0);

-- Table: public.damage_types (3 rows)
INSERT INTO public.damage_types (game_id, damage_type_key, name, description, status, sort_order, calculation_formula) VALUES ('lol', 'magic', '魔法伤害', NULL, 'ENABLED', 0, '{
  "inputs": [
    {
      "binding": {
        "attributeKey": "magic_resistance",
        "kind": "attribute",
        "object": "target",
        "valueKind": "TOTAL",
        "view": "current_frame"
      },
      "key": "attribute_0"
    },
    {
      "binding": {
        "attributeKey": "magic_pen_percent",
        "kind": "attribute",
        "object": "source",
        "valueKind": "TOTAL",
        "view": "current_frame"
      },
      "key": "attribute_1"
    },
    {
      "binding": {
        "attributeKey": "magic_pen_flat",
        "kind": "attribute",
        "object": "source",
        "valueKind": "TOTAL",
        "view": "current_frame"
      },
      "key": "attribute_2"
    }
  ],
  "outputStageKey": "resistanceFactor",
  "stages": [
    {
      "expression": {
        "inputKey": "attribute_0",
        "op": "read"
      },
      "key": "resistanceBeforePenetration",
      "name": "穿透前抗性"
    },
    {
      "expression": {
        "args": [
          {
            "op": "const",
            "value": "0"
          },
          {
            "args": [
              {
                "op": "const",
                "value": "1"
              },
              {
                "inputKey": "attribute_1",
                "op": "read"
              }
            ],
            "op": "min"
          }
        ],
        "op": "max"
      },
      "key": "penetrationPercent",
      "name": "比例穿透"
    },
    {
      "expression": {
        "args": [
          {
            "op": "const",
            "value": "0"
          },
          {
            "inputKey": "attribute_2",
            "op": "read"
          }
        ],
        "op": "max"
      },
      "key": "penetrationFlat",
      "name": "固定穿透"
    },
    {
      "expression": {
        "args": [
          {
            "op": "ref",
            "stageKey": "resistanceBeforePenetration"
          },
          {
            "args": [
              {
                "op": "const",
                "value": "0"
              },
              {
                "args": [
                  {
                    "args": [
                      {
                        "op": "ref",
                        "stageKey": "resistanceBeforePenetration"
                      },
                      {
                        "args": [
                          {
                            "op": "const",
                            "value": "1"
                          },
                          {
                            "op": "ref",
                            "stageKey": "penetrationPercent"
                          }
                        ],
                        "op": "sub"
                      }
                    ],
                    "op": "mul"
                  },
                  {
                    "op": "ref",
                    "stageKey": "penetrationFlat"
                  }
                ],
                "op": "sub"
              }
            ],
            "op": "max"
          }
        ],
        "op": "min"
      },
      "key": "effectiveResistance",
      "name": "有效抗性"
    },
    {
      "expression": {
        "args": [
          {
            "args": [
              {
                "op": "const",
                "value": "100"
              },
              {
                "args": [
                  {
                    "op": "const",
                    "value": "100"
                  },
                  {
                    "args": [
                      {
                        "op": "ref",
                        "stageKey": "effectiveResistance"
                      },
                      {
                        "op": "const",
                        "value": "0"
                      }
                    ],
                    "op": "max"
                  }
                ],
                "op": "add"
              }
            ],
            "op": "div"
          },
          {
            "args": [
              {
                "args": [
                  {
                    "op": "ref",
                    "stageKey": "effectiveResistance"
                  },
                  {
                    "op": "const",
                    "value": "0"
                  }
                ],
                "op": "min"
              },
              {
                "args": [
                  {
                    "op": "const",
                    "value": "100"
                  },
                  {
                    "args": [
                      {
                        "op": "ref",
                        "stageKey": "effectiveResistance"
                      },
                      {
                        "op": "const",
                        "value": "0"
                      }
                    ],
                    "op": "min"
                  }
                ],
                "op": "sub"
              }
            ],
            "op": "div"
          }
        ],
        "op": "sub"
      },
      "key": "resistanceFactor",
      "name": "结算倍率"
    }
  ]
}'::jsonb);
INSERT INTO public.damage_types (game_id, damage_type_key, name, description, status, sort_order, calculation_formula) VALUES ('lol', 'physics', '物理伤害', NULL, 'ENABLED', 0, '{
  "inputs": [
    {
      "binding": {
        "attributeKey": "armor",
        "kind": "attribute",
        "object": "target",
        "valueKind": "TOTAL",
        "view": "current_frame"
      },
      "key": "attribute_0"
    },
    {
      "binding": {
        "attributeKey": "armor_pen_percent",
        "kind": "attribute",
        "object": "source",
        "valueKind": "TOTAL",
        "view": "current_frame"
      },
      "key": "attribute_1"
    },
    {
      "binding": {
        "attributeKey": "armor_pen_flat",
        "kind": "attribute",
        "object": "source",
        "valueKind": "TOTAL",
        "view": "current_frame"
      },
      "key": "attribute_2"
    }
  ],
  "outputStageKey": "resistanceFactor",
  "stages": [
    {
      "expression": {
        "inputKey": "attribute_0",
        "op": "read"
      },
      "key": "resistanceBeforePenetration",
      "name": "穿透前抗性"
    },
    {
      "expression": {
        "args": [
          {
            "op": "const",
            "value": "0"
          },
          {
            "args": [
              {
                "op": "const",
                "value": "1"
              },
              {
                "inputKey": "attribute_1",
                "op": "read"
              }
            ],
            "op": "min"
          }
        ],
        "op": "max"
      },
      "key": "penetrationPercent",
      "name": "比例穿透"
    },
    {
      "expression": {
        "args": [
          {
            "op": "const",
            "value": "0"
          },
          {
            "inputKey": "attribute_2",
            "op": "read"
          }
        ],
        "op": "max"
      },
      "key": "penetrationFlat",
      "name": "固定穿透"
    },
    {
      "expression": {
        "args": [
          {
            "op": "ref",
            "stageKey": "resistanceBeforePenetration"
          },
          {
            "args": [
              {
                "op": "const",
                "value": "0"
              },
              {
                "args": [
                  {
                    "args": [
                      {
                        "op": "ref",
                        "stageKey": "resistanceBeforePenetration"
                      },
                      {
                        "args": [
                          {
                            "op": "const",
                            "value": "1"
                          },
                          {
                            "op": "ref",
                            "stageKey": "penetrationPercent"
                          }
                        ],
                        "op": "sub"
                      }
                    ],
                    "op": "mul"
                  },
                  {
                    "op": "ref",
                    "stageKey": "penetrationFlat"
                  }
                ],
                "op": "sub"
              }
            ],
            "op": "max"
          }
        ],
        "op": "min"
      },
      "key": "effectiveResistance",
      "name": "有效抗性"
    },
    {
      "expression": {
        "args": [
          {
            "args": [
              {
                "op": "const",
                "value": "100"
              },
              {
                "args": [
                  {
                    "op": "const",
                    "value": "100"
                  },
                  {
                    "args": [
                      {
                        "op": "ref",
                        "stageKey": "effectiveResistance"
                      },
                      {
                        "op": "const",
                        "value": "0"
                      }
                    ],
                    "op": "max"
                  }
                ],
                "op": "add"
              }
            ],
            "op": "div"
          },
          {
            "args": [
              {
                "args": [
                  {
                    "op": "ref",
                    "stageKey": "effectiveResistance"
                  },
                  {
                    "op": "const",
                    "value": "0"
                  }
                ],
                "op": "min"
              },
              {
                "args": [
                  {
                    "op": "const",
                    "value": "100"
                  },
                  {
                    "args": [
                      {
                        "op": "ref",
                        "stageKey": "effectiveResistance"
                      },
                      {
                        "op": "const",
                        "value": "0"
                      }
                    ],
                    "op": "min"
                  }
                ],
                "op": "sub"
              }
            ],
            "op": "div"
          }
        ],
        "op": "sub"
      },
      "key": "resistanceFactor",
      "name": "结算倍率"
    }
  ]
}'::jsonb);
INSERT INTO public.damage_types (game_id, damage_type_key, name, description, status, sort_order, calculation_formula) VALUES ('lol', 'real', '真实伤害', NULL, 'ENABLED', 0, '{
  "inputs": [],
  "outputStageKey": "resistanceFactor",
  "stages": [
    {
      "expression": {
        "op": "const",
        "value": "0"
      },
      "key": "resistanceBeforePenetration",
      "name": "穿透前抗性"
    },
    {
      "expression": {
        "op": "const",
        "value": "0"
      },
      "key": "penetrationPercent",
      "name": "比例穿透"
    },
    {
      "expression": {
        "op": "const",
        "value": "0"
      },
      "key": "penetrationFlat",
      "name": "固定穿透"
    },
    {
      "expression": {
        "op": "const",
        "value": "0"
      },
      "key": "effectiveResistance",
      "name": "有效抗性"
    },
    {
      "expression": {
        "op": "const",
        "value": "1"
      },
      "key": "resistanceFactor",
      "name": "结算倍率"
    }
  ]
}'::jsonb);

-- Table: public.modifier_zones (43 rows)
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'ashe_q_flurry_damage_multiplier', '艾希Q飓风箭阵普攻倍率乘区', 'DAMAGE', 'DAMAGE_AFFINE', NULL, '{
  "affine": {
    "amountScope": "PER_COMPONENT",
    "coefficient": {
      "inputs": [
        {
          "binding": {
            "contextKey": "settlement.input.effective.multiplier",
            "kind": "context"
          },
          "key": "multiplier"
        }
      ],
      "outputStageKey": "out",
      "stages": [
        {
          "expression": {
            "inputKey": "multiplier",
            "op": "read"
          },
          "key": "out",
          "name": "普攻伤害倍率"
        }
      ]
    },
    "order": 0,
    "selection": {
      "mode": "ALL"
    },
    "stage": "OUTGOING_PRE_DEFENSE"
  },
  "inputs": [
    {
      "key": "multiplier",
      "maximum": 10,
      "minimum": 0,
      "rangePolicy": "REJECT",
      "valueType": "DECIMAL"
    }
  ]
}'::jsonb, '艾希射手的专注激活期间对艾希自身直接物理普通攻击伤害提供独立防御前乘法倍率（×multiplier，1.10~1.30），不影响装备命中附伤与其他技能。', 'ENABLED', 320);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'attribute_flat_add', '属性固定加算', 'ATTRIBUTE', 'FLAT_ADD', 'ATTRIBUTE_FLAT', NULL, '持续属性的固定值增加或减少；同属性同乘区内按方向加算，先于属性比例修正。比例类属性自身以1表示100%，增加0.6表示增加60个百分点，跨来源韧性组合仍待游戏规则核对。', 'ENABLED', 10);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'attribute_percent_bonus', '属性百分比加成', 'ATTRIBUTE', 'RATIO_ADD', 'ATTRIBUTE_PERCENT', NULL, NULL, 'ENABLED', 0);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'attribute_percent_multiply', '属性比例乘算', 'ATTRIBUTE', 'RATIO_MULTIPLY', 'ATTRIBUTE_PERCENT', NULL, '在属性固定加算之后，对属性整体按比例乘算。增加比例r乘以1+r，减少比例r乘以1-r；减少比例须为0至1，不改变固有值。', 'ENABLED', 0);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'attribute_ratio_complement_multiply', '属性剩余比例连乘', 'ATTRIBUTE', 'RATIO_COMPLEMENT_MULTIPLY', 'ATTRIBUTE_PERCENT', NULL, '对比例属性按剩余比例连乘：1-(1-基础比例)×各(1-增加比例)。输入比例为0至1；由通用乘区声明选择，不按属性、英雄或技能标识分支。', 'ENABLED', 20);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'basic_taken_flat_post_defense', '守望者铠甲坚如磐石防御后平减乘区', 'DAMAGE', 'DAMAGE_AFFINE', NULL, '{
  "affine": {
    "amountScope": "PER_COMPONENT",
    "clampZero": true,
    "constant": {
      "inputs": [
        {
          "binding": {
            "contextKey": "settlement.input.effective.points",
            "kind": "context"
          },
          "key": "points"
        },
        {
          "binding": {
            "contextKey": "settlement.input.effective.cap",
            "kind": "context"
          },
          "key": "cap"
        },
        {
          "binding": {
            "contextKey": "settlement.amount.component",
            "kind": "context"
          },
          "key": "amount"
        }
      ],
      "outputStageKey": "out",
      "stages": [
        {
          "expression": {
            "args": [
              {
                "op": "const",
                "value": "0"
              },
              {
                "args": [
                  {
                    "inputKey": "points",
                    "op": "read"
                  },
                  {
                    "args": [
                      {
                        "inputKey": "cap",
                        "op": "read"
                      },
                      {
                        "inputKey": "amount",
                        "op": "read"
                      }
                    ],
                    "op": "mul"
                  }
                ],
                "op": "min"
              }
            ],
            "op": "sub"
          },
          "key": "out",
          "name": "防御后平减"
        }
      ]
    },
    "order": 10,
    "selection": {
      "mode": "ALL"
    },
    "stage": "POST_DEFENSE_COMPONENT"
  },
  "inputs": [
    {
      "key": "points",
      "maximum": null,
      "minimum": 0,
      "rangePolicy": "REJECT",
      "valueType": "DECIMAL"
    },
    {
      "key": "cap",
      "maximum": 1,
      "minimum": 0,
      "rangePolicy": "REJECT",
      "valueType": "DECIMAL"
    }
  ]
}'::jsonb, '守望者铠甲对承受的基础攻击防御后伤害平减 min(points, cap × 分量金额)，位于 POST_DEFENSE_COMPONENT 阶段 order=10（错开兰顿 order=0）。', 'ENABLED', 330);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'damage_post_defense_ratio_multiply', '防御后承伤比例连乘', 'DAMAGE', 'RATIO_MULTIPLY', 'DAMAGE_POST_DEFENSE', NULL, '承受方向的减少比例r映射为伤害因子1-r，各独立修正相乘；伤害类型资格显式由结果过滤声明。', 'ENABLED', 30);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'expected_hit_components', '伤害的普通与强化分量', 'DAMAGE', 'DAMAGE_COMPONENT_GENERATION', NULL, '{
  "generation": [
    {
      "key": "ordinary",
      "weight": {
        "inputs": [
          {
            "binding": {
              "contextKey": "settlement.input.effective.chance",
              "kind": "context"
            },
            "key": "q"
          }
        ],
        "outputStageKey": "out",
        "stages": [
          {
            "expression": {
              "args": [
                {
                  "op": "const",
                  "value": "1"
                },
                {
                  "inputKey": "q",
                  "op": "read"
                }
              ],
              "op": "sub"
            },
            "key": "out",
            "name": "普通分量权重"
          }
        ]
      }
    },
    {
      "coefficient": {
        "inputs": [
          {
            "binding": {
              "contextKey": "settlement.input.effective.natural_multiplier",
              "kind": "context"
            },
            "key": "multiplier"
          }
        ],
        "outputStageKey": "out",
        "stages": [
          {
            "expression": {
              "inputKey": "multiplier",
              "op": "read"
            },
            "key": "out",
            "name": "分量倍率"
          }
        ]
      },
      "key": "natural",
      "weight": {
        "inputs": [
          {
            "binding": {
              "contextKey": "settlement.input.baseline.chance",
              "kind": "context"
            },
            "key": "p"
          },
          {
            "binding": {
              "contextKey": "settlement.input.effective.chance",
              "kind": "context"
            },
            "key": "q"
          }
        ],
        "outputStageKey": "out",
        "stages": [
          {
            "expression": {
              "args": [
                {
                  "inputKey": "p",
                  "op": "read"
                },
                {
                  "inputKey": "q",
                  "op": "read"
                }
              ],
              "op": "min"
            },
            "key": "out",
            "name": "原有强化分量权重"
          }
        ]
      }
    },
    {
      "coefficient": {
        "inputs": [
          {
            "binding": {
              "contextKey": "settlement.input.effective.additional_multiplier",
              "kind": "context"
            },
            "key": "multiplier"
          }
        ],
        "outputStageKey": "out",
        "stages": [
          {
            "expression": {
              "inputKey": "multiplier",
              "op": "read"
            },
            "key": "out",
            "name": "分量倍率"
          }
        ]
      },
      "key": "additional",
      "weight": {
        "inputs": [
          {
            "binding": {
              "contextKey": "settlement.input.baseline.chance",
              "kind": "context"
            },
            "key": "p"
          },
          {
            "binding": {
              "contextKey": "settlement.input.effective.chance",
              "kind": "context"
            },
            "key": "q"
          }
        ],
        "outputStageKey": "out",
        "stages": [
          {
            "expression": {
              "args": [
                {
                  "op": "const",
                  "value": "0"
                },
                {
                  "args": [
                    {
                      "inputKey": "q",
                      "op": "read"
                    },
                    {
                      "inputKey": "p",
                      "op": "read"
                    }
                  ],
                  "op": "sub"
                }
              ],
              "op": "max"
            },
            "key": "out",
            "name": "额外强化分量权重"
          }
        ]
      }
    }
  ],
  "inputs": [
    {
      "key": "chance",
      "maximum": 1,
      "minimum": 0,
      "rangePolicy": "CLAMP",
      "valueType": "DECIMAL"
    },
    {
      "key": "natural_multiplier",
      "maximum": null,
      "minimum": 1,
      "rangePolicy": "CLAMP",
      "valueType": "DECIMAL"
    },
    {
      "key": "additional_multiplier",
      "maximum": null,
      "minimum": 1,
      "rangePolicy": "CLAMP",
      "valueType": "DECIMAL"
    }
  ]
}'::jsonb, '由本笔结果提供概率系数和倍率，生成普通、原有强化与额外强化分量。', 'ENABLED', 290);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'grievous_wounds', '重伤受到治疗取强', 'HEALING', 'RATIO_MAX', 'HEALING_RESULT', NULL, '重伤降低受到治疗的通用乘区。同组选择最大减少比例；每个来源的持续效果保留自己的期限，强者结束后仍有效的弱者继续生效。', 'ENABLED', 260);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'item_2522_actualizer_amp', '实现器技能伤害增幅', 'DAMAGE', 'DAMAGE_AFFINE', NULL, '{
  "affine": {
    "amountScope": "PER_COMPONENT",
    "coefficient": {
      "inputs": [
        {
          "binding": {
            "contextKey": "settlement.input.effective.amp",
            "kind": "context"
          },
          "key": "amp"
        }
      ],
      "outputStageKey": "out",
      "stages": [
        {
          "expression": {
            "args": [
              {
                "op": "const",
                "value": "1"
              },
              {
                "inputKey": "amp",
                "op": "read"
              }
            ],
            "op": "add"
          },
          "key": "out",
          "name": "增伤倍率"
        }
      ]
    },
    "order": 80,
    "selection": {
      "mode": "ALL"
    },
    "stage": "OUTGOING_PRE_DEFENSE"
  },
  "inputs": [
    {
      "key": "amp",
      "maximum": 5,
      "minimum": 0,
      "rangePolicy": "CLAMP",
      "valueType": "DECIMAL"
    }
  ]
}'::jsonb, '法力成真8秒强化期间按0.01×(15+0.005×来源额外法力)提高技能伤害。', 'ENABLED', 380);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'item_2523_magnification_amp', '海克斯镜片C44高倍望远镜普攻增伤乘区', 'DAMAGE', 'DAMAGE_AFFINE', NULL, '{
  "affine": {
    "amountScope": "PER_COMPONENT",
    "coefficient": {
      "inputs": [
        {
          "binding": {
            "contextKey": "settlement.input.effective.amp",
            "kind": "context"
          },
          "key": "amp"
        }
      ],
      "outputStageKey": "out",
      "stages": [
        {
          "expression": {
            "args": [
              {
                "op": "const",
                "value": "1"
              },
              {
                "inputKey": "amp",
                "op": "read"
              }
            ],
            "op": "add"
          },
          "key": "out",
          "name": "独立防御前增伤倍率"
        }
      ]
    },
    "order": 40,
    "selection": {
      "mode": "ALL"
    },
    "stage": "OUTGOING_PRE_DEFENSE"
  },
  "inputs": [
    {
      "key": "amp",
      "maximum": 1,
      "minimum": 0,
      "rangePolicy": "CLAMP",
      "valueType": "DECIMAL"
    }
  ]
}'::jsonb, '按来源攻击距离0~500线性提供0%~10%普攻独立防御前增伤。', 'ENABLED', 340);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'item_3036_giant_slayer_amp', '多米尼克巨人杀手独立增伤乘区', 'DAMAGE', 'DAMAGE_AFFINE', NULL, '{
  "affine": {
    "amountScope": "PER_COMPONENT",
    "coefficient": {
      "inputs": [
        {
          "binding": {
            "contextKey": "settlement.input.effective.amp",
            "kind": "context"
          },
          "key": "amp"
        }
      ],
      "outputStageKey": "out",
      "stages": [
        {
          "expression": {
            "args": [
              {
                "op": "const",
                "value": "1"
              },
              {
                "inputKey": "amp",
                "op": "read"
              }
            ],
            "op": "add"
          },
          "key": "out",
          "name": "伤害倍率"
        }
      ]
    },
    "order": 20,
    "selection": {
      "mode": "ALL"
    },
    "stage": "OUTGOING_PRE_DEFENSE"
  },
  "inputs": [
    {
      "key": "amp",
      "maximum": 1,
      "minimum": 0,
      "rangePolicy": "CLAMP",
      "valueType": "DECIMAL"
    }
  ]
}'::jsonb, '多米尼克领主的致意按目标额外生命值（0~1500线性映射0~15%）对敌方英雄物理与魔法伤害提供独立乘法增幅（1+amp），位于防御前出手阶段order=20。', 'ENABLED', 310);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'item_3047_basic_damage_reduction', '铁板靴基础攻击伤害减免', 'DAMAGE', 'RATIO_ADD', 'DAMAGE_PRE_DEFENSE', NULL, '铁板靴镀板的10%基础攻击伤害减免独立乘区；与其他来源分乘区相乘，避免在叠加规则未确认时直接相加。', 'ENABLED', 220);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'item_3047_plating_affine', '铁板靴镀板普攻减伤乘区', 'DAMAGE', 'DAMAGE_AFFINE', NULL, '{
  "affine": {
    "amountScope": "PER_COMPONENT",
    "coefficient": {
      "inputs": [
        {
          "binding": {
            "contextKey": "settlement.input.effective.reduction",
            "kind": "context"
          },
          "key": "reduction"
        }
      ],
      "outputStageKey": "out",
      "stages": [
        {
          "expression": {
            "args": [
              {
                "op": "const",
                "value": "1"
              },
              {
                "inputKey": "reduction",
                "op": "read"
              }
            ],
            "op": "sub"
          },
          "key": "out",
          "name": "镀板剩余系数"
        }
      ]
    },
    "order": 10,
    "selection": {
      "mode": "ALL"
    },
    "stage": "INCOMING_PRE_DEFENSE"
  },
  "inputs": [
    {
      "key": "reduction",
      "maximum": 1,
      "minimum": 0,
      "rangePolicy": "CLAMP",
      "valueType": "DECIMAL"
    }
  ]
}'::jsonb, '铁板靴镀板对来自普通攻击技能分类的直接普攻伤害按1-reduction减免（10%减伤），位于防御前承伤阶段order=10（在平减之后）。', 'ENABLED', 320);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'item_3065_received_healing_increase', '振奋盔甲受到治疗增幅', 'HEALING', 'RATIO_ADD', 'HEALING_RESULT', NULL, '振奋盔甲对来源对象受到治疗的25%提高使用独立治疗结果比例乘区；跨来源组合和战斗结算仍需运行验证。', 'ENABLED', 240);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'item_3065_received_shield_increase', '振奋盔甲收到护盾增幅', 'SHIELD', 'RATIO_ADD', 'SHIELD_RESULT', NULL, '振奋盔甲对持有者本次收到的普通护盾量提高25%使用独立护盾结果比例乘区；不修正已有剩余量、期限或法术护盾次数。', 'ENABLED', 250);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'item_3071_armor_reduction', '黑色切割者护甲削减乘区', 'ATTRIBUTE', 'RATIO_MULTIPLY', 'ATTRIBUTE_PERCENT', NULL, '黑色切割者目标护甲百分比削减独立乘区；同效果每层加算，不与其他来源共用同一乘区。', 'ENABLED', 200);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'item_3110_total_attack_speed_reduction', '冰霜之心总攻速削减', 'ATTRIBUTE', 'RATIO_ADD', 'ATTRIBUTE_PERCENT', NULL, '固定16.17.1的凛冬之抚总攻速削减。4B仅单一来源投影到明确确认全程在范围内的对手；在固有攻速与装备攻速派生之后应用。不声明多来源叠加。', 'ENABLED', 0);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'item_3143_critical_damage_reduction', '兰顿暴击伤害减免', 'DAMAGE', 'DAMAGE_AFFINE', NULL, '{
  "affine": {
    "amountScope": "PER_COMPONENT",
    "coefficient": {
      "inputs": [
        {
          "binding": {
            "contextKey": "settlement.input.effective.reduction",
            "kind": "context"
          },
          "key": "reduction"
        }
      ],
      "outputStageKey": "out",
      "stages": [
        {
          "expression": {
            "args": [
              {
                "op": "const",
                "value": "1"
              },
              {
                "inputKey": "reduction",
                "op": "read"
              }
            ],
            "op": "sub"
          },
          "key": "out",
          "name": "强化分量剩余比例"
        }
      ]
    },
    "order": 0,
    "selection": {
      "components": [
        {
          "componentKey": "natural",
          "zoneKey": "expected_hit_components"
        },
        {
          "componentKey": "additional",
          "zoneKey": "expected_hit_components"
        }
      ],
      "mode": "INCLUDE"
    },
    "stage": "POST_DEFENSE_COMPONENT"
  },
  "inputs": [
    {
      "key": "reduction",
      "maximum": 1,
      "minimum": 0,
      "rangePolicy": "CLAMP",
      "valueType": "DECIMAL"
    }
  ]
}'::jsonb, '兰顿之兆复原力的30%暴击伤害减免独立乘区；与其他来源分乘区相乘，避免在叠加规则未确认时直接相加。', 'ENABLED', 230);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'item_3147_madness_group', '幽魂面具癫狂递增增伤组', 'DAMAGE', 'RATIO_GROUP_ADD', 'DAMAGE_PRE_DEFENSE', NULL, '幽魂面具癫狂被动同组加算增伤（每层+2%，3层共+6%），位于防御前出手阶段。', 'ENABLED', 321);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'item_3161_focused_will_amp', '朔极之矛专注意志技能增伤', 'DAMAGE', 'DAMAGE_AFFINE', NULL, '{
  "affine": {
    "amountScope": "PER_COMPONENT",
    "clampZero": false,
    "coefficient": {
      "inputs": [
        {
          "binding": {
            "contextKey": "settlement.input.effective.amp",
            "kind": "context"
          },
          "key": "a"
        }
      ],
      "outputStageKey": "out",
      "stages": [
        {
          "expression": {
            "args": [
              {
                "op": "const",
                "value": "1"
              },
              {
                "inputKey": "a",
                "op": "read"
              }
            ],
            "op": "add"
          },
          "key": "out",
          "name": "专注意志倍率"
        }
      ]
    },
    "order": 90,
    "selection": {
      "mode": "ALL"
    },
    "stage": "OUTGOING_PRE_DEFENSE"
  },
  "inputs": [
    {
      "key": "amp",
      "maximum": 1,
      "minimum": 0,
      "rangePolicy": "CLAMP",
      "valueType": "DECIMAL"
    }
  ]
}'::jsonb, '朔极之矛专注意志技能与被动伤害防御前乘区（纯乘算可共享同序）。', 'ENABLED', 390);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'item_3168_now_and_forever_amp', '不朽之路现在到永远独立增伤乘区', 'DAMAGE', 'DAMAGE_AFFINE', NULL, '{
  "affine": {
    "amountScope": "PER_COMPONENT",
    "coefficient": {
      "inputs": [
        {
          "binding": {
            "contextKey": "settlement.input.effective.amp",
            "kind": "context"
          },
          "key": "amp"
        }
      ],
      "outputStageKey": "out",
      "stages": [
        {
          "expression": {
            "args": [
              {
                "op": "const",
                "value": "1"
              },
              {
                "inputKey": "amp",
                "op": "read"
              }
            ],
            "op": "add"
          },
          "key": "out",
          "name": "伤害倍率"
        }
      ]
    },
    "order": 70,
    "selection": {
      "mode": "ALL"
    },
    "stage": "OUTGOING_PRE_DEFENSE"
  },
  "inputs": [
    {
      "key": "amp",
      "maximum": 1,
      "minimum": 0,
      "rangePolicy": "CLAMP",
      "valueType": "DECIMAL"
    }
  ]
}'::jsonb, '不朽之路生命高于50%时对敌方英雄提供独立4%乘法增幅（1+amp），位于防御前出手阶段order=70。', 'ENABLED', 370);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'item_3168_received_healing_increase', '不朽之路低于半血受到治疗增幅', 'HEALING', 'RATIO_ADD', 'HEALING_RESULT', NULL, '不朽之路低于50%生命时提高12%受到治疗的独立治疗结果比例乘区。', 'ENABLED', 400);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'item_3168_received_shield_increase', '不朽之路低于半血收到护盾增幅', 'SHIELD', 'RATIO_ADD', 'SHIELD_RESULT', NULL, '不朽之路低于50%生命时提高12%收到普通护盾的独立护盾结果比例乘区。', 'ENABLED', 410);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'item_4005_command_amp', '帝国指令命令易损独立增伤乘区', 'DAMAGE', 'DAMAGE_AFFINE', NULL, '{
  "affine": {
    "amountScope": "PER_COMPONENT",
    "coefficient": {
      "inputs": [
        {
          "binding": {
            "contextKey": "settlement.input.effective.amp",
            "kind": "context"
          },
          "key": "amp"
        }
      ],
      "outputStageKey": "out",
      "stages": [
        {
          "expression": {
            "args": [
              {
                "op": "const",
                "value": "1"
              },
              {
                "inputKey": "amp",
                "op": "read"
              }
            ],
            "op": "add"
          },
          "key": "out",
          "name": "易损增伤倍率"
        }
      ]
    },
    "order": 60,
    "selection": {
      "mode": "ALL"
    },
    "stage": "OUTGOING_PRE_DEFENSE"
  },
  "inputs": [
    {
      "key": "amp",
      "maximum": 1,
      "minimum": 0,
      "rangePolicy": "CLAMP",
      "valueType": "DECIMAL"
    }
  ]
}'::jsonb, '帝国指令命令定身敌方英雄后4秒内提供独立7%乘法增幅（1+amp），位于防御前出手阶段order=60。', 'ENABLED', 360);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'item_4628_hypershot_amp', '视界专注高能射击增伤乘区', 'DAMAGE', 'RATIO_GROUP_ADD', 'DAMAGE_PRE_DEFENSE', NULL, '直接技能伤害命中英雄后6秒内提供10%物理与魔法独立防御前增伤。', 'ENABLED', 350);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'item_4633_void_corruption_group', '裂隙制造者虚空腐蚀同组增伤', 'DAMAGE', 'RATIO_GROUP_ADD', 'DAMAGE_PRE_DEFENSE', NULL, '裂隙制造者虚空腐蚀每秒+2%至多4层(+8%)同组加算增伤乘区。', 'ENABLED', 430);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'item_4645_cinderbloom_amp', '影焰余烬绽放独立增伤乘区', 'DAMAGE', 'DAMAGE_AFFINE', NULL, '{
  "affine": {
    "amountScope": "PER_COMPONENT",
    "coefficient": {
      "inputs": [
        {
          "binding": {
            "contextKey": "settlement.input.effective.amp",
            "kind": "context"
          },
          "key": "amp"
        }
      ],
      "outputStageKey": "out",
      "stages": [
        {
          "expression": {
            "args": [
              {
                "op": "const",
                "value": "1"
              },
              {
                "inputKey": "amp",
                "op": "read"
              }
            ],
            "op": "add"
          },
          "key": "out",
          "name": "伤害倍率"
        }
      ]
    },
    "order": 10,
    "selection": {
      "mode": "ALL"
    },
    "stage": "OUTGOING_PRE_DEFENSE"
  },
  "inputs": [
    {
      "key": "amp",
      "maximum": 10,
      "minimum": 0,
      "rangePolicy": "REJECT",
      "valueType": "DECIMAL"
    }
  ]
}'::jsonb, '影焰余烬绽放对低于40%生命目标的魔法与真实伤害提供独立20%乘法增幅（1+amp），位于防御前出手阶段order=10。', 'ENABLED', 300);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'item_6653_suffering_group', '兰德里受苦递增增伤组', 'DAMAGE', 'RATIO_GROUP_ADD', 'DAMAGE_PRE_DEFENSE', NULL, '兰德里的折磨受苦被动同组加算增伤（每层+2%，3层共+6%），位于防御前出手阶段。', 'ENABLED', 316);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'item_8010_magic_resistance_reduction', '放血者的诅咒魔抗削减乘区', 'ATTRIBUTE', 'RATIO_MULTIPLY', 'ATTRIBUTE_PERCENT', NULL, '放血者的诅咒目标魔法抗性百分比削减独立乘区；同效果每层加算，不与其他来源共用同一乘区。', 'ENABLED', 210);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'item_8020_unmake_amp', '深渊面具损毁魔法增伤乘区', 'DAMAGE', 'DAMAGE_AFFINE', NULL, '{
  "affine": {
    "amountScope": "PER_COMPONENT",
    "coefficient": {
      "inputs": [
        {
          "binding": {
            "contextKey": "settlement.input.effective.amp",
            "kind": "context"
          },
          "key": "amp"
        }
      ],
      "outputStageKey": "out",
      "stages": [
        {
          "expression": {
            "args": [
              {
                "op": "const",
                "value": "1"
              },
              {
                "inputKey": "amp",
                "op": "read"
              }
            ],
            "op": "add"
          },
          "key": "out",
          "name": "独立防御前增伤倍率"
        }
      ]
    },
    "order": 30,
    "selection": {
      "mode": "ALL"
    },
    "stage": "OUTGOING_PRE_DEFENSE"
  },
  "inputs": [
    {
      "key": "amp",
      "maximum": 1,
      "minimum": 0,
      "rangePolicy": "CLAMP",
      "valueType": "DECIMAL"
    }
  ]
}'::jsonb, '深渊面具1v1近距损毁光环提供独立防御前12%魔法增伤。', 'ENABLED', 330);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'physical_taken_flat_pre_defense', '承受物理伤害防御前平加区', 'DAMAGE', 'DAMAGE_AFFINE', NULL, '{
  "affine": {
    "amountScope": "PER_COMPONENT",
    "constant": {
      "inputs": [
        {
          "binding": {
            "contextKey": "settlement.input.effective.points",
            "kind": "context"
          },
          "key": "points"
        },
        {
          "binding": {
            "contextKey": "settlement.input.effective.cap",
            "kind": "context"
          },
          "key": "cap"
        },
        {
          "binding": {
            "contextKey": "settlement.amount.component",
            "kind": "context"
          },
          "key": "amount"
        }
      ],
      "outputStageKey": "out",
      "stages": [
        {
          "expression": {
            "args": [
              {
                "op": "const",
                "value": "0"
              },
              {
                "args": [
                  {
                    "inputKey": "points",
                    "op": "read"
                  },
                  {
                    "args": [
                      {
                        "inputKey": "cap",
                        "op": "read"
                      },
                      {
                        "inputKey": "amount",
                        "op": "read"
                      }
                    ],
                    "op": "mul"
                  }
                ],
                "op": "min"
              }
            ],
            "op": "sub"
          },
          "key": "out",
          "name": "按各分量金额封顶的减免"
        }
      ]
    },
    "order": 0,
    "selection": {
      "mode": "ALL"
    },
    "stage": "INCOMING_PRE_DEFENSE"
  },
  "inputs": [
    {
      "key": "points",
      "maximum": null,
      "minimum": 0,
      "rangePolicy": "REJECT",
      "valueType": "DECIMAL"
    },
    {
      "key": "cap",
      "maximum": 1,
      "minimum": 0,
      "rangePolicy": "REJECT",
      "valueType": "DECIMAL"
    }
  ]
}'::jsonb, '受击方在防御结算前平减伤害。各普通、自然暴击和强制暴击分支分别减免并按结果明确给出的比例封顶，再按概率加权。具体伤害类型、点数与最大减免比例由技能结果配置。', 'ENABLED', 40);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'rune_8005_damage_amp', '强攻独立增伤乘区', 'DAMAGE', 'RATIO_ADD', 'DAMAGE_PRE_DEFENSE', NULL, '强攻 3 击触发后对所有直接伤害（含普攻与技能）提供独立防御前 +8% 伤害增幅，与其他独立增幅分区相乘。', 'ENABLED', 290);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'rune_8005_pta_damage_amp', '强攻三击后独立增伤乘区', 'DAMAGE', 'DAMAGE_AFFINE', NULL, '{
  "affine": {
    "amountScope": "PER_COMPONENT",
    "coefficient": {
      "inputs": [
        {
          "binding": {
            "contextKey": "settlement.input.effective.amp_ratio",
            "kind": "context"
          },
          "key": "r"
        }
      ],
      "outputStageKey": "out",
      "stages": [
        {
          "expression": {
            "args": [
              {
                "op": "const",
                "value": "1"
              },
              {
                "inputKey": "r",
                "op": "read"
              }
            ],
            "op": "add"
          },
          "key": "out",
          "name": "独立增伤倍率"
        }
      ]
    },
    "order": 20,
    "selection": {
      "mode": "ALL"
    },
    "stage": "OUTGOING_PRE_DEFENSE"
  },
  "inputs": [
    {
      "key": "amp_ratio",
      "maximum": null,
      "minimum": 0,
      "rangePolicy": "REJECT",
      "valueType": "DECIMAL"
    }
  ]
}'::jsonb, '强攻三击触发后在防御前总伤害阶段（OUTGOING_PRE_DEFENSE）对造成的物理与魔法直接伤害提供独立 ×(1 + amp_ratio) 增幅（+8%）。', 'ENABLED', 291);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'rune_8014_damage_increase', '致命一击独立增伤乘区', 'DAMAGE', 'RATIO_ADD', 'DAMAGE_PRE_DEFENSE', NULL, '致命一击合格伤害的独立增幅；同区比例加算，与其他独立增幅分区相乘。具体伤害资格由引用结果限定。', 'ENABLED', 270);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'rune_8017_damage_increase', '砍倒独立增伤乘区', 'DAMAGE', 'RATIO_ADD', 'DAMAGE_PRE_DEFENSE', NULL, '砍倒合格伤害的独立增幅；同区比例加算，与其他独立增幅分区相乘。具体伤害资格由引用结果限定。', 'ENABLED', 280);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'rune_8299_last_stand_amp', '坚毅不倒低血量增伤乘区', 'DAMAGE', 'DAMAGE_AFFINE', NULL, '{
  "affine": {
    "amountScope": "PER_COMPONENT",
    "coefficient": {
      "inputs": [
        {
          "binding": {
            "contextKey": "settlement.input.effective.amp_ratio",
            "kind": "context"
          },
          "key": "r"
        }
      ],
      "outputStageKey": "out",
      "stages": [
        {
          "expression": {
            "args": [
              {
                "op": "const",
                "value": "1"
              },
              {
                "inputKey": "r",
                "op": "read"
              }
            ],
            "op": "add"
          },
          "key": "out",
          "name": "独立增伤倍率"
        }
      ]
    },
    "order": 100,
    "selection": {
      "mode": "ALL"
    },
    "stage": "OUTGOING_PRE_DEFENSE"
  },
  "inputs": [
    {
      "key": "amp_ratio",
      "maximum": null,
      "minimum": 0,
      "rangePolicy": "REJECT",
      "valueType": "DECIMAL"
    }
  ]
}'::jsonb, '坚毅不倒在持有者生命低于 60% 时于防御前阶段（OUTGOING_PRE_DEFENSE）提供 +5%..+11% 独立增幅。', 'ENABLED', 292);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'rune_8369_first_strike_amp', '先攻防御后增伤乘区', 'DAMAGE', 'DAMAGE_AFFINE', NULL, '{
  "affine": {
    "amountScope": "SELECTED_EXPECTED",
    "coefficient": {
      "inputs": [
        {
          "binding": {
            "contextKey": "settlement.input.effective.amp_ratio",
            "kind": "context"
          },
          "key": "r"
        }
      ],
      "outputStageKey": "out",
      "stages": [
        {
          "expression": {
            "args": [
              {
                "op": "const",
                "value": "1"
              },
              {
                "inputKey": "r",
                "op": "read"
              }
            ],
            "op": "add"
          },
          "key": "out",
          "name": "防御后增伤倍率"
        }
      ]
    },
    "order": 30,
    "selection": {
      "mode": "ALL"
    },
    "stage": "POST_DEFENSE_TOTAL"
  },
  "inputs": [
    {
      "key": "amp_ratio",
      "maximum": null,
      "minimum": 0,
      "rangePolicy": "REJECT",
      "valueType": "DECIMAL"
    }
  ]
}'::jsonb, '先攻 3 秒窗口内在防御后总伤害阶段（POST_DEFENSE_TOTAL）提供 ×(1 + amp_ratio) 额外增伤（+7%）。', 'ENABLED', 293);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'rune_8453_received_healing_increase', '复苏低生命受到治疗增幅', 'HEALING', 'RATIO_ADD', 'HEALING_RESULT', NULL, '复苏在持有者生命严格低于 40% 时使受到的治疗额外增强 10%。', 'ENABLED', 294);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'rune_8453_received_shield_increase', '复苏低生命收到护盾增幅', 'SHIELD', 'RATIO_ADD', 'SHIELD_RESULT', NULL, '复苏在持有者生命严格低于 40% 时使收到的护盾额外增强 10%。', 'ENABLED', 295);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'rune_8473_bone_plating_flat_reduction', '骸骨镀层防御后平减乘区', 'DAMAGE', 'DAMAGE_AFFINE', NULL, '{
  "affine": {
    "amountScope": "SELECTED_EXPECTED",
    "clampZero": true,
    "constant": {
      "inputs": [
        {
          "binding": {
            "contextKey": "settlement.input.effective.points",
            "kind": "context"
          },
          "key": "points"
        }
      ],
      "outputStageKey": "out",
      "stages": [
        {
          "expression": {
            "args": [
              {
                "op": "const",
                "value": "0"
              },
              {
                "inputKey": "points",
                "op": "read"
              }
            ],
            "op": "sub"
          },
          "key": "out",
          "name": "固定平减"
        }
      ]
    },
    "order": 20,
    "selection": {
      "mode": "ALL"
    },
    "stage": "POST_DEFENSE_TOTAL"
  },
  "inputs": [
    {
      "key": "points",
      "maximum": null,
      "minimum": 0,
      "rangePolicy": "REJECT",
      "valueType": "DECIMAL"
    }
  ]
}'::jsonb, '骸骨镀层在防御后总伤害阶段（POST_DEFENSE_TOTAL）对承受的直接伤害（物理/魔法/真实）固定平减 points 点，下限 0。', 'ENABLED', 340);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'shield_reaver_reduction', '掠盾者护盾削减乘区', 'SHIELD', 'RATIO_ADD', 'SHIELD_RESULT', NULL, '巨蛇之牙掠盾者对目标收到非魔法护盾的独立削减比例乘区（近战50%/远程35%），与振奋盔甲等增幅乘区分组相乘。', 'ENABLED', 420);
INSERT INTO public.modifier_zones (game_id, modifier_zone_key, name, domain, calculation_mode, application_stage, calculation, description, status, sort_order) VALUES ('lol', 'vladimir_r_hemoplague_amp', '血之瘟疫易伤增幅组', 'DAMAGE', 'RATIO_GROUP_ADD', 'DAMAGE_PRE_DEFENSE', NULL, '弗拉基米尔血之瘟疫4秒内使自身造成的物理与魔法伤害提高10%。', 'ENABLED', 360);

-- Table: public.status_categories (4 rows)
INSERT INTO public.status_categories (game_id, status_category_key, parent_category_key, name, description, status, sort_order) VALUES ('lol', 'control', NULL, '控制', '控制类状态顶层分类', 'ENABLED', 10);
INSERT INTO public.status_categories (game_id, status_category_key, parent_category_key, name, description, status, sort_order) VALUES ('lol', 'movement_slow_category', NULL, '移动减速', '移动减速类状态分类', 'ENABLED', 40);
INSERT INTO public.status_categories (game_id, status_category_key, parent_category_key, name, description, status, sort_order) VALUES ('lol', 'airborne_cc', 'control', '击飞类控制', '击飞类强控制分类', 'ENABLED', 30);
INSERT INTO public.status_categories (game_id, status_category_key, parent_category_key, name, description, status, sort_order) VALUES ('lol', 'ordinary_cleanseable', 'control', '常规可解控控制', '可被常规解控技能清除的控制分类', 'ENABLED', 20);

-- Table: public.statuses (7 rows)
INSERT INTO public.statuses (game_id, status_key, value_mode, interception_rules, name, description, status, sort_order) VALUES ('lol', 'airborne', 'FLAG', '[
  {
    "actionPhases": [
      "BASIC_ATTACK",
      "INITIAL",
      "RECAST",
      "CHARGE_RELEASE"
    ],
    "gateType": "BLOCK_ACTION",
    "ruleKey": "block_all_actions",
    "skillScope": {
      "excludeCategoryKeys": [],
      "excludeSkillKeys": [],
      "mode": "ALL"
    }
  },
  {
    "gateType": "INTERRUPT_PROCESS",
    "onlyInterruptible": true,
    "ruleKey": "interrupt_channel_and_charge",
    "skillScope": {
      "excludeCategoryKeys": [],
      "excludeSkillKeys": [],
      "mode": "ALL"
    }
  }
]'::jsonb, '击飞', '击飞控制状态身份；具体期限由技能效果生命周期维护，不配置强度、位移距离或方向。', 'ENABLED', 50);
INSERT INTO public.statuses (game_id, status_key, value_mode, interception_rules, name, description, status, sort_order) VALUES ('lol', 'charm', 'FLAG', '[
  {
    "actionPhases": [
      "BASIC_ATTACK",
      "INITIAL",
      "RECAST",
      "CHARGE_RELEASE"
    ],
    "gateType": "BLOCK_ACTION",
    "ruleKey": "block_all_actions",
    "skillScope": {
      "excludeCategoryKeys": [],
      "excludeSkillKeys": [],
      "mode": "ALL"
    }
  },
  {
    "gateType": "INTERRUPT_PROCESS",
    "onlyInterruptible": true,
    "ruleKey": "interrupt_channel_and_charge",
    "skillScope": {
      "excludeCategoryKeys": [],
      "excludeSkillKeys": [],
      "mode": "ALL"
    }
  }
]'::jsonb, '魅惑', '魅惑状态身份：目标被迫接近技能来源；具体期限由效果生命周期维护，本状态不另设强度数值。', 'ENABLED', 40);
INSERT INTO public.statuses (game_id, status_key, value_mode, interception_rules, name, description, status, sort_order) VALUES ('lol', 'frost_shot', 'STRENGTH_RATIO', '[]'::jsonb, '冰霜射击减速', '冰霜射击普通减速的独立状态身份。持续时间和强度由技能效果配置；本批不启用随机暴击强化减速。', 'ENABLED', 60);
INSERT INTO public.statuses (game_id, status_key, value_mode, interception_rules, name, description, status, sort_order) VALUES ('lol', 'movement_slow', 'STRENGTH_RATIO', '[]'::jsonb, '普通移动减速', '普通移动减速状态身份；具体减速比例与持续时间由技能效果维护。', 'ENABLED', 10);
INSERT INTO public.statuses (game_id, status_key, value_mode, interception_rules, name, description, status, sort_order) VALUES ('lol', 'root', 'FLAG', '[]'::jsonb, '禁锢', '禁锢状态身份；具体持续时间由技能效果生命周期维护，本状态不另设强度数值。', 'ENABLED', 20);
INSERT INTO public.statuses (game_id, status_key, value_mode, interception_rules, name, description, status, sort_order) VALUES ('lol', 'silence', 'FLAG', '[
  {
    "actionPhases": [
      "INITIAL",
      "RECAST",
      "CHARGE_RELEASE"
    ],
    "gateType": "BLOCK_ACTION",
    "ruleKey": "block_skill_actions",
    "skillScope": {
      "excludeCategoryKeys": [],
      "excludeSkillKeys": [],
      "mode": "ALL"
    }
  },
  {
    "gateType": "INTERRUPT_PROCESS",
    "onlyInterruptible": true,
    "ruleKey": "interrupt_channel_and_charge",
    "skillScope": {
      "excludeCategoryKeys": [],
      "excludeSkillKeys": [],
      "mode": "ALL"
    }
  }
]'::jsonb, '沉默', '沉默状态身份；具体持续时间由技能效果生命周期维护，本状态不另设强度数值。', 'ENABLED', 30);
INSERT INTO public.statuses (game_id, status_key, value_mode, interception_rules, name, description, status, sort_order) VALUES ('lol', 'vertigo', 'FLAG', '[
  {
    "actionPhases": [
      "BASIC_ATTACK",
      "INITIAL",
      "RECAST",
      "CHARGE_RELEASE"
    ],
    "gateType": "BLOCK_ACTION",
    "ruleKey": "block_all_actions",
    "skillScope": {
      "excludeCategoryKeys": [],
      "excludeSkillKeys": [],
      "mode": "ALL"
    }
  },
  {
    "gateType": "INTERRUPT_PROCESS",
    "onlyInterruptible": true,
    "ruleKey": "interrupt_channel_and_charge",
    "skillScope": {
      "excludeCategoryKeys": [],
      "excludeSkillKeys": [],
      "mode": "ALL"
    }
  }
]'::jsonb, '眩晕', NULL, 'ENABLED', 0);

-- Table: public.status_category_relations (7 rows)
INSERT INTO public.status_category_relations (game_id, status_key, status_category_key) VALUES ('lol', 'airborne', 'airborne_cc');
INSERT INTO public.status_category_relations (game_id, status_key, status_category_key) VALUES ('lol', 'charm', 'ordinary_cleanseable');
INSERT INTO public.status_category_relations (game_id, status_key, status_category_key) VALUES ('lol', 'frost_shot', 'movement_slow_category');
INSERT INTO public.status_category_relations (game_id, status_key, status_category_key) VALUES ('lol', 'movement_slow', 'movement_slow_category');
INSERT INTO public.status_category_relations (game_id, status_key, status_category_key) VALUES ('lol', 'root', 'ordinary_cleanseable');
INSERT INTO public.status_category_relations (game_id, status_key, status_category_key) VALUES ('lol', 'silence', 'ordinary_cleanseable');
INSERT INTO public.status_category_relations (game_id, status_key, status_category_key) VALUES ('lol', 'vertigo', 'ordinary_cleanseable');
