# CINEMORA 幕光 · 数据库设计图（5.2）

> 影院购票系统 · 数据库概念模型（E-R 结构图，Chen 表示法）与逻辑设计图（关系模式 / 物理表结构 + 外键乌鸦脚）  
> MySQL 8.0 InnoDB · utf8mb4 · 实测库 `cinemora`：**12 张表 · 144 列 · 18 条外键 · 28 条 CHECK · 45 个索引**

![数据库 E-R 结构图](previews/预览-E-R结构图.jpg)

![数据库逻辑设计图](previews/预览-逻辑设计图.jpg)

## 这套图包含什么

### 1. E-R 结构图（概念模型 · Chen 表示法）
按经典陈氏图例绘制：**矩形 = 实体、椭圆 = 属性、菱形 = 联系、连线两端 1 / N / 0..N**；主码加下划线（金色椭圆），候选键标注（UQ）。

- **12 个实体**：用户 `users`、认证会话 `auth_sessions`、钱包流水 `wallet_transactions`、影评 `reviews`、影片 `movies`、影院 `cinemas`、影厅 `halls`、场次 `showtimes`、座位库存 `showtime_seats`、订单 `orders`、订单座位 `order_seats`、电子票 `tickets`
- **71 个核心属性**（各实体主码 + 主要业务属性；完整 144 列见逻辑设计图）
- **16 条核心联系**：会话、发表、评论、下单、持票、记账、对应场次、出票、收付（0..N，可空虚线）、排映、排片、拥有、售票、明细归属、生成、包含
- 另 2 条外键（`showtimes.cinema_id` 冗余保护、`showtime_seats.order_id` 可空占用）在图注说明并在逻辑图完整保留；概念 M:N 的消解（评论→影评、订单—座位→订单座位/电子票/座位库存）亦在图注说明
- 五个业务域配色：用户/账户（墨绿）· 内容/口碑（赭红）· 影院/影厅（靛蓝）· 场次/座位（黄铜）· 订单/票务（祖母绿）

### 2. 逻辑设计图（关系模式 · 乌鸦脚）
4×3 分区排布 12 张表，完整列出 **144 列**的列名、类型（`bigint` / `varchar(32)` / `decimal(10,2)` …）、`PK` / `FK` / `UQ` 徽标、`NULL` 可空标记与 `→ 父表.列` 外键目标；表底脚注给出每表索引数、CHECK 数、复合唯一约束；表间用 **Crow's Foot** 连线（乌鸦脚 = 多端子表，单横线 = 一端父表，虚线 + 空心圆 = 可空外键）；右下「18 FOREIGN KEYS」逐条列出外键与 ON DELETE 规则；顶部虚线通道表示 `showtime_seats.order_id → orders.id` 可空外键。

## 文件

| 文件 | 说明 |
|---|---|
| `diagrams/CINEMORA-数据库E-R结构图.png` | E-R 结构图 6400×4525 高清位图 |
| `diagrams/CINEMORA-数据库E-R结构图.pdf` | E-R 结构图 A2 横向矢量 PDF（单页） |
| `diagrams/CINEMORA-数据库E-R结构图.svg` | E-R 结构图 SVG 矢量源 |
| `diagrams/CINEMORA-数据库逻辑设计图.png` | 逻辑设计图 6400×4525 高清位图 |
| `diagrams/CINEMORA-数据库逻辑设计图.pdf` | 逻辑设计图 A2 横向矢量 PDF（单页） |
| `diagrams/CINEMORA-数据库逻辑设计图.svg` | 逻辑设计图 SVG 矢量源 |
| `docs/数据库设计图-说明.md` | 完整交付说明：图例、读图方法、18 条外键清单、12 表关系模式文本版、校验值与生成方法 |
| `schema/cinemora_schema.json` | 从 `information_schema` 采集的结构化元数据（表 / 列 / 主外键 / 唯一 / 索引 / CHECK） |
| `schema/cinemora_schema.sql` | `mysqldump --no-data` 导出的建表 DDL（12 张表 + 约束 + 索引） |
| `previews/` | 两张图的 2200 px 宽轻量预览（README 展示用） |

## 数据来源与校验

- 实测库：`cinemora`（MySQL 8.0 InnoDB / utf8mb4，127.0.0.1:3307）；采集时间 2026-12-31，数据来自 `information_schema`（TABLES / COLUMNS / KEY_COLUMN_USAGE / REFERENTIAL_CONSTRAINTS / TABLE_CONSTRAINTS / CHECK_CONSTRAINTS / STATISTICS）。
- 自动校验：E-R 图 71/71 属性椭圆全部落位、16 个联系菱形；逻辑图 144/144 列名、18/18 外键全部渲染；两图 PNG 6400×4525、PDF 单页 A2 横向（594×420 mm）。详见 `docs/数据库设计图-说明.md`。
- 本次为只读查询，未修改数据库；图表与项目仓库已交付的 5.2 源码/数据库口径一致（12 表 / 144 列 / 18 外键 / 28 CHECK / 45 索引）。

## 使用与许可

- 适合插入课程《项目实训报告》/《数据库设计说明书》/答辩 PPT；Word 横向页面建议 PNG 宽 25–26 cm；打印建议 A2/A3 横向 PDF；SVG 可在 Inkscape / Illustrator 中二次编辑。
- 本项目为课程项目材料，版权归作者所有；仅供学习、答辩与展示使用。图中数据不含真实用户隐私信息（演示库数据）。

## 备注

- 这是数据库设计图专用仓库；项目其它材料（答辩 PPT、演示视频、实训报告等）未包含在本仓库。如需要可另行整理。
