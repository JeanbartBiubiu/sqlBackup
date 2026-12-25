-- Damage Viewer Public Data Export (lol)
-- Section: Game, Level Config, Rules & Categories
-- Generated deterministically from immutable GameReleasePackage (v6). Do not edit manually.

-- Table: public.games (1 rows)
INSERT INTO public.games (game_id, game_name) VALUES ('lol', 'lol');

-- Table: public.game_level_configs (1 rows)
INSERT INTO public.game_level_configs (game_id, min_level, max_level) VALUES ('lol', 1, 18);

-- Table: public.game_rules (4 rows)
INSERT INTO public.game_rules (game_id, rule_key, configuration) VALUES ('lol', 'adaptive_force', '{
  "adaptiveForceAttributeKey": "adaptive_force",
  "defaultBranchAttributeKey": "adaptive_default_magic",
  "magicAttributeKey": "ability_power",
  "magicDamageTypeKey": "magic",
  "magicRatio": "1",
  "physicalAttributeKey": "attack_damage",
  "physicalDamageTypeKey": "physics",
  "physicalRatio": "0.6"
}'::jsonb);
INSERT INTO public.game_rules (game_id, rule_key, configuration) VALUES ('lol', 'attribute_pricing', '{
  "entries": [
    {
      "attributeKey": "ability_haste",
      "goldCost": "50",
      "unitAmount": "1"
    },
    {
      "attributeKey": "ability_power",
      "goldCost": "20",
      "unitAmount": "1"
    },
    {
      "attributeKey": "armor",
      "goldCost": "20",
      "unitAmount": "1"
    },
    {
      "attributeKey": "armor_pen_flat",
      "goldCost": "30",
      "unitAmount": "1"
    },
    {
      "attributeKey": "armor_pen_percent",
      "goldCost": "41.666667",
      "unitAmount": "0.01"
    },
    {
      "attributeKey": "attack_damage",
      "goldCost": "35",
      "unitAmount": "1"
    },
    {
      "attributeKey": "base_hp_regen_percent",
      "goldCost": "3",
      "unitAmount": "0.01"
    },
    {
      "attributeKey": "base_mana_regen_percent",
      "goldCost": "4",
      "unitAmount": "0.01"
    },
    {
      "attributeKey": "bonus_attack_speed_percent",
      "goldCost": "25",
      "unitAmount": "0.01"
    },
    {
      "attributeKey": "critical_strike_chance",
      "goldCost": "40",
      "unitAmount": "0.01"
    },
    {
      "attributeKey": "heal_shield_power_percent",
      "goldCost": "50",
      "unitAmount": "0.01"
    },
    {
      "attributeKey": "hp",
      "goldCost": "2.666667",
      "unitAmount": "1"
    },
    {
      "attributeKey": "life_steal_percent",
      "goldCost": "53.571429",
      "unitAmount": "0.01"
    },
    {
      "attributeKey": "magic_pen_flat",
      "goldCost": "46.666667",
      "unitAmount": "1"
    },
    {
      "attributeKey": "magic_pen_percent",
      "goldCost": "46.153846",
      "unitAmount": "0.01"
    },
    {
      "attributeKey": "magic_resistance",
      "goldCost": "20",
      "unitAmount": "1"
    },
    {
      "attributeKey": "mana",
      "goldCost": "1",
      "unitAmount": "1"
    },
    {
      "attributeKey": "move_speed",
      "goldCost": "12",
      "unitAmount": "1"
    },
    {
      "attributeKey": "move_speed_percent",
      "goldCost": "65.104167",
      "unitAmount": "0.01"
    },
    {
      "attributeKey": "omnivamp_percent",
      "goldCost": "46",
      "unitAmount": "0.01"
    },
    {
      "attributeKey": "tenacity_percent",
      "goldCost": "10.333333",
      "unitAmount": "0.01"
    }
  ],
  "referenceGoldUnit": "100"
}'::jsonb);
INSERT INTO public.game_rules (game_id, rule_key, configuration) VALUES ('lol', 'calculation', '{
  "attackSpeedAttributeKey": "attack_speed",
  "basicAttackCategoryKey": "basic_attack",
  "equipmentPassiveCategoryKey": "passive",
  "ignorableCastCostAttributeKeys": [
    "mana",
    "energy"
  ]
}'::jsonb);
INSERT INTO public.game_rules (game_id, rule_key, configuration) VALUES ('lol', 'equipment_selection', '{
  "allowDuplicateEquipment": false,
  "categoryLimits": [],
  "generalSlots": 6,
  "specialSlots": []
}'::jsonb);

-- Table: public.game_categories (0 rows)
