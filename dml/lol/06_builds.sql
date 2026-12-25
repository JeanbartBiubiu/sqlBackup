-- Damage Viewer Public Data Export (lol)
-- Section: Build Systems, Options, Groups & Option Skill Relations
-- Generated deterministically from immutable GameReleasePackage (v6). Do not edit manually.

-- Table: public.build_systems (2 rows)
INSERT INTO public.build_systems (game_id, system_key, name, description, configuration_mode, sort_order, selection_rules, presentation) VALUES ('lol', 'runes', '符文', '召唤师峡谷固定16.17资料：主系五选一、基石及三行各一；副系选择另一系的不同普通行两项；属性碎片三行各一。仅保存选择规则，实际技能完整性及运行能力另行核验。', 'SLOT_SELECTION', 0, '{
  "budget": null,
  "exclusions": [],
  "groupRoles": [
    {
      "distinctFromRoleKeys": [],
      "groupKeys": [
        "rune_path_8100",
        "rune_path_8300",
        "rune_path_8000",
        "rune_path_8400",
        "rune_path_8200"
      ],
      "maximumGroups": 1,
      "maximumSelectedSlots": 4,
      "minimumGroups": 1,
      "minimumSelectedSlots": 3,
      "name": "主系",
      "roleKey": "primary",
      "slotRules": [
        {
          "groupKey": "rune_path_8100",
          "maximumSelections": 1,
          "minimumSelections": 1,
          "slotKey": "keystone"
        },
        {
          "groupKey": "rune_path_8100",
          "maximumSelections": 1,
          "minimumSelections": 1,
          "slotKey": "minor_1"
        },
        {
          "groupKey": "rune_path_8100",
          "maximumSelections": 1,
          "minimumSelections": 0,
          "slotKey": "minor_2"
        },
        {
          "groupKey": "rune_path_8100",
          "maximumSelections": 1,
          "minimumSelections": 1,
          "slotKey": "minor_3"
        },
        {
          "groupKey": "rune_path_8300",
          "maximumSelections": 1,
          "minimumSelections": 1,
          "slotKey": "keystone"
        },
        {
          "groupKey": "rune_path_8300",
          "maximumSelections": 1,
          "minimumSelections": 1,
          "slotKey": "minor_1"
        },
        {
          "groupKey": "rune_path_8300",
          "maximumSelections": 1,
          "minimumSelections": 1,
          "slotKey": "minor_2"
        },
        {
          "groupKey": "rune_path_8300",
          "maximumSelections": 1,
          "minimumSelections": 1,
          "slotKey": "minor_3"
        },
        {
          "groupKey": "rune_path_8000",
          "maximumSelections": 1,
          "minimumSelections": 1,
          "slotKey": "keystone"
        },
        {
          "groupKey": "rune_path_8000",
          "maximumSelections": 1,
          "minimumSelections": 1,
          "slotKey": "minor_1"
        },
        {
          "groupKey": "rune_path_8000",
          "maximumSelections": 1,
          "minimumSelections": 1,
          "slotKey": "minor_2"
        },
        {
          "groupKey": "rune_path_8000",
          "maximumSelections": 1,
          "minimumSelections": 1,
          "slotKey": "minor_3"
        },
        {
          "groupKey": "rune_path_8400",
          "maximumSelections": 1,
          "minimumSelections": 1,
          "slotKey": "keystone"
        },
        {
          "groupKey": "rune_path_8400",
          "maximumSelections": 1,
          "minimumSelections": 1,
          "slotKey": "minor_1"
        },
        {
          "groupKey": "rune_path_8400",
          "maximumSelections": 1,
          "minimumSelections": 1,
          "slotKey": "minor_2"
        },
        {
          "groupKey": "rune_path_8400",
          "maximumSelections": 1,
          "minimumSelections": 1,
          "slotKey": "minor_3"
        },
        {
          "groupKey": "rune_path_8200",
          "maximumSelections": 1,
          "minimumSelections": 1,
          "slotKey": "keystone"
        },
        {
          "groupKey": "rune_path_8200",
          "maximumSelections": 1,
          "minimumSelections": 0,
          "slotKey": "minor_1"
        },
        {
          "groupKey": "rune_path_8200",
          "maximumSelections": 1,
          "minimumSelections": 1,
          "slotKey": "minor_2"
        },
        {
          "groupKey": "rune_path_8200",
          "maximumSelections": 1,
          "minimumSelections": 1,
          "slotKey": "minor_3"
        }
      ]
    },
    {
      "distinctFromRoleKeys": [
        "primary"
      ],
      "groupKeys": [
        "rune_path_8100",
        "rune_path_8300",
        "rune_path_8000",
        "rune_path_8400",
        "rune_path_8200"
      ],
      "maximumGroups": 1,
      "maximumSelectedSlots": 2,
      "minimumGroups": 1,
      "minimumSelectedSlots": 2,
      "name": "副系",
      "roleKey": "secondary",
      "slotRules": [
        {
          "groupKey": "rune_path_8100",
          "maximumSelections": 1,
          "minimumSelections": 0,
          "slotKey": "minor_1"
        },
        {
          "groupKey": "rune_path_8100",
          "maximumSelections": 1,
          "minimumSelections": 0,
          "slotKey": "minor_2"
        },
        {
          "groupKey": "rune_path_8100",
          "maximumSelections": 1,
          "minimumSelections": 0,
          "slotKey": "minor_3"
        },
        {
          "groupKey": "rune_path_8300",
          "maximumSelections": 1,
          "minimumSelections": 0,
          "slotKey": "minor_1"
        },
        {
          "groupKey": "rune_path_8300",
          "maximumSelections": 1,
          "minimumSelections": 0,
          "slotKey": "minor_2"
        },
        {
          "groupKey": "rune_path_8300",
          "maximumSelections": 1,
          "minimumSelections": 0,
          "slotKey": "minor_3"
        },
        {
          "groupKey": "rune_path_8000",
          "maximumSelections": 1,
          "minimumSelections": 0,
          "slotKey": "minor_1"
        },
        {
          "groupKey": "rune_path_8000",
          "maximumSelections": 1,
          "minimumSelections": 0,
          "slotKey": "minor_2"
        },
        {
          "groupKey": "rune_path_8000",
          "maximumSelections": 1,
          "minimumSelections": 0,
          "slotKey": "minor_3"
        },
        {
          "groupKey": "rune_path_8400",
          "maximumSelections": 1,
          "minimumSelections": 0,
          "slotKey": "minor_1"
        },
        {
          "groupKey": "rune_path_8400",
          "maximumSelections": 1,
          "minimumSelections": 0,
          "slotKey": "minor_2"
        },
        {
          "groupKey": "rune_path_8400",
          "maximumSelections": 1,
          "minimumSelections": 0,
          "slotKey": "minor_3"
        },
        {
          "groupKey": "rune_path_8200",
          "maximumSelections": 1,
          "minimumSelections": 0,
          "slotKey": "minor_1"
        },
        {
          "groupKey": "rune_path_8200",
          "maximumSelections": 1,
          "minimumSelections": 0,
          "slotKey": "minor_2"
        },
        {
          "groupKey": "rune_path_8200",
          "maximumSelections": 1,
          "minimumSelections": 0,
          "slotKey": "minor_3"
        }
      ]
    },
    {
      "distinctFromRoleKeys": [],
      "groupKeys": [
        "rune_shards"
      ],
      "maximumGroups": 1,
      "maximumSelectedSlots": 3,
      "minimumGroups": 1,
      "minimumSelectedSlots": 3,
      "name": "属性碎片",
      "roleKey": "shards",
      "slotRules": [
        {
          "groupKey": "rune_shards",
          "maximumSelections": 1,
          "minimumSelections": 1,
          "slotKey": "offense"
        },
        {
          "groupKey": "rune_shards",
          "maximumSelections": 1,
          "minimumSelections": 1,
          "slotKey": "flex"
        },
        {
          "groupKey": "rune_shards",
          "maximumSelections": 1,
          "minimumSelections": 1,
          "slotKey": "defense"
        }
      ]
    }
  ],
  "prerequisites": []
}'::jsonb, NULL);
INSERT INTO public.build_systems (game_id, system_key, name, description, configuration_mode, sort_order, selection_rules, presentation) VALUES ('lol', 'summoner_spells', '召唤师技能', '召唤师峡谷固定 16.17.1 召唤师技能构筑：单槽自由选配 0～2 项不重复召唤师技能。', 'SLOT_SELECTION', 1, '{
  "budget": null,
  "exclusions": [],
  "groupRoles": [
    {
      "distinctFromRoleKeys": [],
      "groupKeys": [
        "standard"
      ],
      "maximumGroups": 1,
      "maximumSelectedSlots": 1,
      "minimumGroups": 1,
      "minimumSelectedSlots": 0,
      "name": "召唤师技能",
      "roleKey": "standard",
      "slotRules": [
        {
          "groupKey": "standard",
          "maximumSelections": 2,
          "minimumSelections": 0,
          "slotKey": "spells"
        }
      ]
    }
  ],
  "prerequisites": []
}'::jsonb, NULL);

-- Table: public.build_options (74 rows)
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_5001', '成长生命值', '+10-180生命值(基于等级)', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_5005', '攻击速度', '+10%攻击速度', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_5007', '技能急速', '+8技能急速', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_5008', '适应之力', '+9 适应之力', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_5010', '移动速度', '+2.5% 移动速度', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_5011', '生命值', '+65生命值', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_5013', '韧性和减速抗性', '+15%韧性和减速抗性', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8005', '强攻', '用3次连续的普攻击中一名敌方英雄时，将造成40 - 160的额外自适应伤害(基于等级)并使你造成的伤害增幅8%，持续到你离开与英雄的战斗状态为止。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8008', '致命节奏', '攻击一个敌方英雄会为你提供持续6秒的[6%近战 || 4%远程]攻击速度，至多至6层。在满层时，攻击还会附带[9 - 30近战 || 6 - 24远程] 额外自适应伤害，每1%额外攻击速度都会使其提升1%。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8009', '气定神闲', E'对一个敌方英雄造成伤害时会回复6-50(远程为80%)法力值或6能量值。\n\n参与击杀后会回复你15%的最大法力值或最大能量值。\n\n伤害回复的冷却时间：8秒', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8010', '征服者', E'普通攻击或伤害型技能在命中一名敌方英雄时会提供2层【征服者】效果，持续5秒，每层效果提供1.8-4适应之力。至多可叠加12次。远程英雄的每次普攻只会提供1层效果。\n\n在叠满层数后，你对英雄造成的8%伤害会转化为对自身的治疗效果(远程英雄的转化率为5%)。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8014', '致命一击', '对生命值低于40%的英雄多造成8%伤害。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8017', '砍倒', '对生命值多于60%的英雄多造成8%伤害。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8021', '迅捷步法', E'攻击和移动会积攒能量层数。在100层时，你的下次攻击会充盈能量。\n\n充盈能量的攻击会为你治疗15 - 160 (+0.1额外攻击力，+0.05法术强度)生命值并为你提供持续1秒的20%移动速度加成。\n\n对远程英雄来说，治疗效果只有60%效能并且移动速度只有75%效能。对抗小兵时的所有治疗效果只有15%效能。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8105', '无情猎手', '提供额外的非战斗状态移动速度，数额相当于8x赏金猎人层数。你首次参与击杀每位独特的敌方英雄时，都会赚取一层赏金猎人效果。', 1, '[
  0
]'::jsonb, FALSE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8106', '终极猎人', '你的终极技能获得技能急速，数额相当于6+5x赏金猎人层数。你首次参与击杀每位独特的敌方英雄时，都会赚取一层赏金猎人效果。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8112', '电刑', E'在3秒内用3个独立的攻击或技能命中一位英雄时，会造成额外的自适应伤害。\n\n伤害值：70 - 240 (+0.1额外攻击力，+0.05法术强度)。\n冷却时间：20秒\n\n“我们曾称呼他们为“雷霆领主”，是因为他们的闪电招来了灾祸。”', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8126', '恶意中伤', E'对移动或行动受损的敌人造成10~45额外真实伤害(基于等级)。\n\n冷却时间：4秒\n会在移动受损之后触发伤害。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8128', '黑暗收割', E'伤害一名生命值低于50%的英雄时会造成自适应伤害并收割该英雄的灵魂，并将黑暗收割的伤害永久提升11。\n\n黑暗收割伤害：30 (+11伤害x灵魂数) (+0.1额外攻击力) (+0.05法术强度)\n冷却时间：35秒(参与击杀时重置到1.0秒)', 1, '[
  0
]'::jsonb, FALSE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8135', '寻宝猎人', E'在你下次获得一层赏金猎人效果时提供额外的50金币。每层赏金猎人效果都会使提供的金币数额提升20金币，至多为130金币。\n\n你首次参与击杀每位独特的敌方英雄时，都会赚取一层赏金猎人效果。', 1, '[
  0
]'::jsonb, FALSE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8137', '第六感', E'自动感知一个附近未被追踪且未被看见的守卫，并将其报给全队。\n\n11级：还会使这个守卫显形10秒。\n这个效果有250秒冷却时间。', 1, '[
  0
]'::jsonb, FALSE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8139', '血之滋味', E'在你伤害一名敌方英雄时为你提供治疗效果。\n治疗效果：16-40 (+0.1额外攻击力，+0.05法术强度)生命值(基于等级)\n\n冷却时间：20秒', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8140', '可怖纪念品', E'在参与击杀英雄时获得1个纪念品，至多至18个。\n\n获得基于已收集纪念品数量的6饰品急速。在那些不存在视野饰品的游戏模式中，会转而获得3召唤师技能急速。', 1, '[
  0
]'::jsonb, FALSE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8141', '深入守卫', E'你在敌方野区布置的守卫处于深入状态。深入守卫获得+1额外生命值并+[30 - 45]秒额外持续时长 (对饰品侦察守卫则+[45 - 150]秒)。\n\n9级：布置在河道中的守卫也会处于深入状态。', 1, '[
  0
]'::jsonb, FALSE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8143', '猛然冲击', E'在使用一次突进、跃击、闪烁、传送效果或离开潜行状态后的4秒内，用普攻和技能对敌方英雄造成伤害时会基于等级造成额外的20 - 80真实伤害。\n\n冷却时间：10秒', 1, '[
  0
]'::jsonb, FALSE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8210', '超然', E'在到达以下等级时提供加成：\n5级：+5技能急速\n8级：+5技能急速\n11级：在参与击杀敌方英雄后，基础技能的剩余冷却时间缩短20%。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8214', '召唤：艾黎', E'用攻击或技能对敌方英雄造成伤害时，会向其派出艾黎，来造成10 - 50(基于等级)(+0.05法术强度) (+0.1额外攻击力)伤害。\n\n在用技能强化或保护友方英雄时，会向其派出艾黎，为其提供护盾，护盾生命值为20 - 100(基于等级)(+0.05法术强度)(+0.1额外攻击力)。\n\n艾黎在回到你的位置前无法被再次派出。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8224', '公理秘术', E'你的终极技能的伤害、治疗和护盾提升12%。\n(群体伤害的提升幅度会降低至8%)\n\n参与击杀一名敌方英雄后，会使你的终极技能的当前冷却时间缩短7%。', 1, '[
  0
]'::jsonb, FALSE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8226', '法力流系带', E'用一个技能命中一名敌方英雄时，可永久使你的最大法力值提升25，提升法力的上限为250法力。\n\n在达到250额外法力值后，每5秒回复你1%的已损失法力值。\n\n冷却时间：15秒', 1, '[
  0
]'::jsonb, FALSE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8229', '奥术彗星', E'用一个技能对一名英雄造成伤害时，会召唤一颗彗星落入其位置处，基于距离造成额外伤害。\n\n自适应伤害：15 - 100基于等级 (+0.05法术强度和+0.1额外攻击力)\n冷却时间：20 - 8秒\n\n伤害增幅最大值为100%，在750距离处达成。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8230', '风暴掠袭者的狂涌', E'在3秒内对一个英雄造成相当于其25%最大生命值的伤害时，提供持续4秒的48%移动速度和50%减速抗性。移动速度加成对远程英雄的效能为75%。\n冷却时间：20秒 - 10秒', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8232', '水上行走', E'在河道时，获得10移动速度并获得13 - 30适应之力(基于等级)。\n\n愿你如奔腾的河流一样迅捷，如受惊的峡谷迅捷蟹一样机敏。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8233', '绝对专注', E'在高于70%生命值时，获得一个自动适应的加成，18攻击力或30法术强度(基于等级)\n\n在1级时提供1.8攻击力或3法术强度。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8234', '迅捷', '你身上的所有移动加成的效能提升7%并提供1%移动速度。', 1, '[
  0
]'::jsonb, FALSE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8236', '风暴聚集', E'每10分钟获得法术强度或攻击力，自动适应。\n\n10分钟: + 8法术强度 或 5攻击力\n20分钟: + 24法术强度 或 14攻击力\n30分钟: + 48法术强度 或 29攻击力\n40分钟: + 80法术强度 或 48攻击力\n50分钟: + 120法术强度 或 72攻击力\n60分钟: + 168法术强度 或 101攻击力\n以此类推……', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8237', '焦灼', E'你的下一个伤害型技能在命中时会使敌方英雄燃烧，在1秒后造成20 - 40额外魔法伤害（基于等级）。\n\n冷却时间：10秒', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8242', '坚定', '在被控制时和之后的2秒里获得10护甲和魔法抗性。', 1, '[
  0
]'::jsonb, FALSE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8275', '灵光披风', E'在你施放一个召唤师技能后，为你提供一个移动速度提升，持续2秒，并允许你无视单位的碰撞体积。\n\n提升：15% - 45%移动速度，基于召唤师技能的冷却时间(该召唤师技能的冷却时间越长，则提供的移动速度加成越多)。', 1, '[
  0
]'::jsonb, FALSE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8299', '坚毅不倒', '当你的生命值低于60%时，对英雄多造成5% -11%伤害。最大伤害会在30%生命值时提供。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8304', '神奇之鞋', E'你在12分钟时获得免费的有点神奇之鞋，但你在之前不能购买鞋子。你每参与一次击杀，就会使获得鞋子的时间点提前45秒。\n\n有点神奇之鞋可为你提供额外的10移动速度。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8306', '海克斯科技闪现罗网', E'当【闪现】尚未冷却完毕时，它会被替换为海克斯闪现。\n\n海克斯闪现：引导2秒后闪烁到一个新位置。\n\n冷却时间：20秒。在你进入与英雄战斗的状态时，会有一个为期10秒的冷却时间。', 1, '[
  0
]'::jsonb, FALSE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8313', '三重补药', E'在达到3级时，获得一瓶【贪财合剂】。\n在达到6级时，获得一瓶【原力合剂】。\n在达到9级时，获得一瓶【技能合剂】。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8316', '多面手', E'每从装备中获得一种不同属性，就会获得一层【多面手】。每层为你提供1技能急速。\n\n在5层和10层时相应获得8或20额外适应之力。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8321', '返现', '在你购买传说级装备时返还7.5%金币。', 1, '[
  0
]'::jsonb, FALSE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8345', '饼干配送', E'饼干配送：每过2分钟获得一个永续意志夹心饼干，直到6分钟。\n\n饼干可回复20+你的2%最大生命值，基于已损失生命值获得提升，至多可提升100%。消耗或出售一块饼干，都会为你永久提供30最大生命值。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8347', '星界洞悉', E'+18召唤师技能急速\n+10装备急速', 1, '[
  0
]'::jsonb, FALSE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8351', '冰川增幅', E'定身一名敌方英雄时会引发3道冰川射线朝着你和其他附近的英雄散发，来生成持续3(+定身效果时长)秒的霜冻地带，使敌人们减速20%(+90%每100%治疗和护盾强度)(+6%每100法术强度) (+7%每100额外攻击力)，并使敌人们对你队友（不包括你自己）造成的伤害降低15%。\n\n冷却时间：25秒', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8352', '时间扭曲补药', '在享用一瓶药水时，会即时提供其40%的生命回复额度。', 1, '[
  0
]'::jsonb, FALSE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8360', '启封的秘籍', E'将你的一个已装备的召唤师技能置换成一个新的、单次使用的召唤师技能。你所置换的每个独特的召唤师技能都会使你的置换冷却时间永久降低25秒（初始置换冷却时间为@f3@秒）。\n\n你的首次置换将在6分钟时变为可用状态。\n\n召唤师技能仅可在非战斗状态下置换。\n在使用一个已置换的召唤师技能后，你必须置换3次以上才能再次选择第一个召唤师技能。\n【惩戒】伤害会在置换2次召唤师技能后提升。', 1, '[
  0
]'::jsonb, FALSE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8369', '先攻', E'在进入与英雄战斗的0.25秒内，对一名敌方英雄进行的攻击或技能将提供10金币和先攻效果，持续3秒，来使你对英雄们造成7%额外伤害，并提供50% (远程英雄为35%)该额外伤害值的金币。\n\n冷却时间：25 - 15秒', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8401', '护盾猛击', E'在你获得一个新的护盾时，你的下一次对英雄发起的普攻造成5 - 30(+2.5%额外生命值)(+15.0%新护盾值)额外自适应伤害。\n\n在护盾消散后，你最多有2秒的时间来使用这个效果。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8410', '行近速率', E'朝着附近移动受损的敌方英雄移动时，将获得7.5%移动速度加成。朝着任一被你施加了移动受损的敌方英雄移动时，这个加成将提升至15%移动速度。\n\n来自友军控制效果的激活距离：1000', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8429', '调节', '在12分钟后获得+8护甲和+8魔抗，并使你的护甲和魔抗提升3%。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8437', '不灭之握', E'在战斗中每过4秒，你对一个英雄发起的下一次普攻将会：造成相当于你3.5%最大生命值的额外魔法伤害治疗你1.3%的最大生命值你的生命值永久提升5\n远程英雄：伤害、治疗效果和提升的永久生命值的效能为40%。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8439', '余震', E'在定身住一名敌方英雄后，使你的护甲和魔法抗性提升，数额为45+你75%的额外双抗，持续2.5秒。随后会爆炸，对附近的敌人造成魔法伤害。\n\n伤害值：25 - 120 (+你8%的额外生命值)\n冷却时间：20秒\n\n来自余震的双抗加成封顶值：80-150(基于等级)', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8444', '复苏之风', '在你受到来自一名敌方英雄伤害之后，你会在10秒里持续回复生命值，总额相当于你4%已损失生命值。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8446', '爆破', E'你对防御塔的第三次攻击造成[85 (+28%最大生命值) 近战 || 50 (+20%最大生命值) 远程]额外物理伤害。\n\n冷却时间：30秒', 1, '[
  0
]'::jsonb, FALSE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8451', '过度生长', E'你附近每有8个野怪或小兵死亡，就会使你永久获得3最大生命值。\n\n在你吸收了120个野怪或小兵时，提供一个额外的3.5%最大生命值。', 1, '[
  0
]'::jsonb, FALSE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8453', '复苏', E'获得5%治疗和护盾强度。\n\n你对低于40%生命值的目标施放或获得的治疗效果和护盾效果会增强10%。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8463', '生命源泉', E'干扰敌方英雄的移动可为你和附近生命值最低的友方英雄回复@BaseHeal@生命值。\n\n远程英雄的使用效能为70%。\n\n冷却时间：20秒', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8465', '守护者', E'守护距离你350码内的友军，以及被你选为技能目标的友军2.5秒。当守护持续时，如果你或该友军在守护持续期间承受的伤害超过一定数额，那么你们两个都会获得一层持续1.5秒的护盾。\n\n冷却时间：75 ~40秒\n护盾值：40~150+你20%法术强度+你6%额外生命值。\n触发阈值：50~165折后伤害。', 1, '[
  0
]'::jsonb, FALSE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8473', '骸骨镀层', E'在承受来自一名敌方英雄的伤害后，你所受的下3次来自英雄的技能或攻击将少造成30-60伤害(基于等级)。\n\n持续时长：1.5秒\n冷却时间：55秒', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_8992', '冥火之触', E'用一个技能对一名英雄造成伤害时，会灼烧其造成每秒3 - 12 基于等级 (+2.5%法术强度) (+7%额外攻击力)魔法伤害。在灼烧3秒之后，如果该目标仍在着火状态，则这个灼烧的伤害提升75%。\n\n持续时长：\n单体目标技能：4秒\n群体目标技能：2秒\n持续伤害技能：1秒', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_9101', '吸收生命力', '击杀目标后回复你@HealAmount@生命值。', 1, '[
  0
]'::jsonb, FALSE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_9103', '传说：血统', E'每层传说效果提供0.45%生命偷取(最大层数：15)。在满层传说后，提供85最大生命值。\n\n赚取传说层数进度的方式为：参与击杀英雄，参与击杀史诗级野怪、击杀大型野怪，击杀小兵。', 1, '[
  0
]'::jsonb, FALSE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_9104', '传说：欢欣', E'获得3%攻击速度，此外每层传奇效果额外提供1.5%攻击速度(最大层数：10)。\n\n赚取传奇层数进度的方式为：参与击杀英雄，参与击杀史诗级野怪，击杀大型野怪，击杀小兵。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_9105', '传说：急速', E'每层传说效果提供1.5基础技能急速(最大层数：10)。\n\n赚取传说层数进度的方式为：参与击杀英雄，参与击杀史诗级野怪，击杀大型野怪，击杀小兵。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_9111', '凯旋', E'参与击杀会回复你5%已损失生命值，你2.5%最大生命值，并提供额外的20金币。\n\n\n“最危险的游戏带来最伟大的荣光。”\n—诺克萨斯清算人', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'runes', 'rune_9923', '丛刃', E'在攻击敌方英雄时，提供90%(远程英雄为60%)攻击速度和额外真实伤害给至多3次攻击。\n\n每次攻击的间隔不能超过3秒，否则这个效果就会结束。\n\n冷却时间：10秒。\n攻击特效伤害：2 - 20 (+0.12额外攻击力，+0.1法术强度)伤害。\n\n被重置的攻击会使攻击次数上限提升1。\n允许你暂时溢出你的攻击速度上限。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'summoner_spells', 'summoner_barrier', '屏障', '为自身提供持续 2.5 秒的 100～460 临时护盾（180 秒基础冷却）。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'summoner_spells', 'summoner_cleanse', '净化', '受控期间可施放，移除自身除压制与击飞外的控制及移动减速减益效果（240 秒基础冷却）。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'summoner_spells', 'summoner_ghost', '幽灵疾步', '持续 10 秒获得 24%～48% 移动速度加成（240 秒基础冷却）。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'summoner_spells', 'summoner_heal', '治疗术', '为自身回复 80～318 生命值并提供持续 1 秒的 30% 移动速度加成（240 秒基础冷却）。', 1, '[
  0
]'::jsonb, TRUE);
INSERT INTO public.build_options (game_id, system_key, option_key, name, description, max_rank, rank_costs, enabled) VALUES ('lol', 'summoner_spells', 'summoner_ignite', '引燃', '在 5 秒内对目标敌方英雄共造成 70～475 真实伤害，并在命中期间施加 40% 重伤效果（180 秒基础冷却）。', 1, '[
  0
]'::jsonb, TRUE);

-- Table: public.build_groups (7 rows)
INSERT INTO public.build_groups (game_id, system_key, group_key, name, description, sort_order, slots) VALUES ('lol', 'runes', 'rune_path_8000', '精密', '强化攻击和持续伤害', 2, '[
  {
    "maximumSelections": 1,
    "minimumSelections": 0,
    "name": "基石",
    "optionKeys": [
      "rune_8005",
      "rune_8008",
      "rune_8021",
      "rune_8010"
    ],
    "slotKey": "keystone"
  },
  {
    "maximumSelections": 1,
    "minimumSelections": 0,
    "name": "英武",
    "optionKeys": [
      "rune_9101",
      "rune_9111",
      "rune_8009"
    ],
    "slotKey": "minor_1"
  },
  {
    "maximumSelections": 1,
    "minimumSelections": 0,
    "name": "传说",
    "optionKeys": [
      "rune_9104",
      "rune_9105",
      "rune_9103"
    ],
    "slotKey": "minor_2"
  },
  {
    "maximumSelections": 1,
    "minimumSelections": 0,
    "name": "战斗",
    "optionKeys": [
      "rune_8014",
      "rune_8017",
      "rune_8299"
    ],
    "slotKey": "minor_3"
  }
]'::jsonb);
INSERT INTO public.build_groups (game_id, system_key, group_key, name, description, sort_order, slots) VALUES ('lol', 'runes', 'rune_path_8100', '主宰', '爆发伤害和近身手段', 0, '[
  {
    "maximumSelections": 1,
    "minimumSelections": 0,
    "name": "基石",
    "optionKeys": [
      "rune_8112",
      "rune_8128",
      "rune_9923"
    ],
    "slotKey": "keystone"
  },
  {
    "maximumSelections": 1,
    "minimumSelections": 0,
    "name": "预谋",
    "optionKeys": [
      "rune_8126",
      "rune_8139",
      "rune_8143"
    ],
    "slotKey": "minor_1"
  },
  {
    "maximumSelections": 1,
    "minimumSelections": 0,
    "name": "追踪",
    "optionKeys": [
      "rune_8137",
      "rune_8140",
      "rune_8141"
    ],
    "slotKey": "minor_2"
  },
  {
    "maximumSelections": 1,
    "minimumSelections": 0,
    "name": "狩猎",
    "optionKeys": [
      "rune_8135",
      "rune_8105",
      "rune_8106"
    ],
    "slotKey": "minor_3"
  }
]'::jsonb);
INSERT INTO public.build_groups (game_id, system_key, group_key, name, description, sort_order, slots) VALUES ('lol', 'runes', 'rune_path_8200', '巫术', '强化技能和资源控制', 4, '[
  {
    "maximumSelections": 1,
    "minimumSelections": 0,
    "name": "基石",
    "optionKeys": [
      "rune_8214",
      "rune_8229",
      "rune_8230",
      "rune_8992"
    ],
    "slotKey": "keystone"
  },
  {
    "maximumSelections": 1,
    "minimumSelections": 0,
    "name": "宝物",
    "optionKeys": [
      "rune_8224",
      "rune_8226",
      "rune_8275"
    ],
    "slotKey": "minor_1"
  },
  {
    "maximumSelections": 1,
    "minimumSelections": 0,
    "name": "卓越",
    "optionKeys": [
      "rune_8210",
      "rune_8234",
      "rune_8233"
    ],
    "slotKey": "minor_2"
  },
  {
    "maximumSelections": 1,
    "minimumSelections": 0,
    "name": "威能",
    "optionKeys": [
      "rune_8237",
      "rune_8232",
      "rune_8236"
    ],
    "slotKey": "minor_3"
  }
]'::jsonb);
INSERT INTO public.build_groups (game_id, system_key, group_key, name, description, sort_order, slots) VALUES ('lol', 'runes', 'rune_path_8300', '启迪', '创造性的工具并扭转常规', 1, '[
  {
    "maximumSelections": 1,
    "minimumSelections": 0,
    "name": "基石",
    "optionKeys": [
      "rune_8351",
      "rune_8360",
      "rune_8369"
    ],
    "slotKey": "keystone"
  },
  {
    "maximumSelections": 1,
    "minimumSelections": 0,
    "name": "巧具",
    "optionKeys": [
      "rune_8306",
      "rune_8304",
      "rune_8321"
    ],
    "slotKey": "minor_1"
  },
  {
    "maximumSelections": 1,
    "minimumSelections": 0,
    "name": "未来",
    "optionKeys": [
      "rune_8313",
      "rune_8352",
      "rune_8345"
    ],
    "slotKey": "minor_2"
  },
  {
    "maximumSelections": 1,
    "minimumSelections": 0,
    "name": "超越",
    "optionKeys": [
      "rune_8347",
      "rune_8410",
      "rune_8316"
    ],
    "slotKey": "minor_3"
  }
]'::jsonb);
INSERT INTO public.build_groups (game_id, system_key, group_key, name, description, sort_order, slots) VALUES ('lol', 'runes', 'rune_path_8400', '坚决', '耐久和控制', 3, '[
  {
    "maximumSelections": 1,
    "minimumSelections": 0,
    "name": "基石",
    "optionKeys": [
      "rune_8437",
      "rune_8439",
      "rune_8465"
    ],
    "slotKey": "keystone"
  },
  {
    "maximumSelections": 1,
    "minimumSelections": 0,
    "name": "蛮力",
    "optionKeys": [
      "rune_8446",
      "rune_8463",
      "rune_8401"
    ],
    "slotKey": "minor_1"
  },
  {
    "maximumSelections": 1,
    "minimumSelections": 0,
    "name": "抵抗",
    "optionKeys": [
      "rune_8429",
      "rune_8444",
      "rune_8473"
    ],
    "slotKey": "minor_2"
  },
  {
    "maximumSelections": 1,
    "minimumSelections": 0,
    "name": "生机",
    "optionKeys": [
      "rune_8451",
      "rune_8453",
      "rune_8242"
    ],
    "slotKey": "minor_3"
  }
]'::jsonb);
INSERT INTO public.build_groups (game_id, system_key, group_key, name, description, sort_order, slots) VALUES ('lol', 'runes', 'rune_shards', '属性碎片', NULL, 5, '[
  {
    "maximumSelections": 1,
    "minimumSelections": 0,
    "name": "进攻",
    "optionKeys": [
      "rune_5008",
      "rune_5005",
      "rune_5007"
    ],
    "slotKey": "offense"
  },
  {
    "maximumSelections": 1,
    "minimumSelections": 0,
    "name": "灵活",
    "optionKeys": [
      "rune_5008",
      "rune_5010",
      "rune_5001"
    ],
    "slotKey": "flex"
  },
  {
    "maximumSelections": 1,
    "minimumSelections": 0,
    "name": "防御",
    "optionKeys": [
      "rune_5011",
      "rune_5013",
      "rune_5001"
    ],
    "slotKey": "defense"
  }
]'::jsonb);
INSERT INTO public.build_groups (game_id, system_key, group_key, name, description, sort_order, slots) VALUES ('lol', 'summoner_spells', 'standard', '常规召唤师技能', '召唤师峡谷单向 1V1 可选召唤师技能池（可任选 0～2 项）。', 0, '[
  {
    "maximumSelections": 2,
    "minimumSelections": 0,
    "name": "召唤师技能",
    "optionKeys": [
      "summoner_ignite",
      "summoner_barrier",
      "summoner_heal",
      "summoner_ghost",
      "summoner_cleanse"
    ],
    "slotKey": "spells"
  }
]'::jsonb);

-- Table: public.build_option_skill_relations (65 rows)
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_5001', 'rune_5001_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_5005', 'rune_5005_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_5007', 'rune_5007_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_5008', 'rune_5008_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_5010', 'rune_5010_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_5011', 'rune_5011_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_5013', 'rune_5013_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8005', 'rune_8005_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8008', 'rune_8008_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8009', 'rune_8009_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8010', 'rune_8010_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8014', 'rune_8014_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8017', 'rune_8017_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8021', 'rune_8021_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8105', 'rune_8105_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8106', 'rune_8106_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8112', 'rune_8112_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8126', 'rune_8126_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8128', 'rune_8128_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8139', 'rune_8139_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8143', 'rune_8143_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8210', 'rune_8210_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8214', 'rune_8214_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8224', 'rune_8224_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8226', 'rune_8226_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8229', 'rune_8229_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8230', 'rune_8230_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8232', 'rune_8232_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8233', 'rune_8233_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8234', 'rune_8234_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8236', 'rune_8236_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8237', 'rune_8237_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8242', 'rune_8242_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8275', 'rune_8275_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8299', 'rune_8299_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8304', 'rune_8304_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8313', 'rune_8313_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8316', 'rune_8316_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8345', 'rune_8345_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8347', 'rune_8347_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8351', 'rune_8351_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8352', 'rune_8352_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8369', 'rune_8369_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8401', 'rune_8401_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8410', 'rune_8410_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8429', 'rune_8429_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8437', 'rune_8437_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8439', 'rune_8439_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8444', 'rune_8444_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8451', 'rune_8451_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8453', 'rune_8453_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8463', 'rune_8463_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8473', 'rune_8473_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_8992', 'rune_8992_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_9101', 'rune_9101_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_9103', 'rune_9103_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_9104', 'rune_9104_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_9105', 'rune_9105_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_9111', 'rune_9111_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'runes', 'rune_9923', 'rune_9923_passive', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'summoner_spells', 'summoner_barrier', 'summoner_barrier', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'summoner_spells', 'summoner_cleanse', 'summoner_cleanse', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'summoner_spells', 'summoner_ghost', 'summoner_ghost', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'summoner_spells', 'summoner_heal', 'summoner_heal', 1, 'FIXED', 1, 0);
INSERT INTO public.build_option_skill_relations (game_id, system_key, option_key, skill_key, activation_rank, skill_level_mode, fixed_skill_level, sort_order) VALUES ('lol', 'summoner_spells', 'summoner_ignite', 'summoner_ignite', 1, 'FIXED', 1, 0);
