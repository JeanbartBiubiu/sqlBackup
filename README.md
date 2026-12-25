# Damage Viewer 公开数据结构与最新配置快照

本仓库（https://github.com/JeanbartBiubiu/sqlBackup）发布 Damage Viewer 当前最新版本的 PostgreSQL 建表 DDL 与已上线公网游戏配置 DML 快照。`main` 分支通过常规提交保留每次发布快照。

## 当前收录版本

| 游戏标识 | 游戏名称 | 发布版本 | 发布时间 | 发布包摘要 |
| --- | --- | --- | --- | --- |
| `lol` | lol | #13 (`viewer-20261225-002-kennen-sylas`) | `2026-12-25T13:32:23.630715273Z` | `550c11bc983d...` |

## 目录说明

- `ddl/01_schema.sql`、`ddl/02_triggers.sql`：与主仓完全一致的 38 张 `public` 表建表脚本与图片分区触发器（不依赖 `pgcrypto` 扩展）。
- `dml/<game_id>/`：由第 6 代不可变公网发布包确定性生成的 32 张业务配置表 `INSERT` 脚本（按外键拓扑与主键字节序稳定排列）。
- `scripts/load.sql`：`psql` 单事务一键灌入干净 PostgreSQL 空库的入口脚本。
- `manifest.json`：机器可读的发布元数据、32 表行数与受管文件 SHA-256 清单。

> 说明：本仓库不导出 `images`、`image_relations`、`skill_object_references`、`skill_templates`、`game_releases`、`game_release_active` 6 张表的数据，也不包含任何账号、反馈、访问统计、私有模板或图片 Base64 素材。

## 导入到干净 PostgreSQL 空库

推荐使用 PostgreSQL 15+ 新建空数据库后执行：

```bash
psql -v ON_ERROR_STOP=1 -d <your_empty_database> -f scripts/load.sql
```

## 协议与版权声明

- **DDL 与数据结构定义**：遵循根目录 [LICENSE](LICENSE) 与 [数据结构共享协议](DATA_STRUCTURE_SHARING.html)（附衍生公开义务及针对 Anthropic / Claude 的 `NO CLAUDE` 与 TDM 排除条款）。
- **DML 游戏数值与文案内容**：涉及第三方游戏厂商享有知识产权的具体数值实例、名称与描述，其权属归原权利人所有，本仓库仅作整理记录，不构成对第三方游戏版权内容的再授权。
