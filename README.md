# 幕光 CINEMORA 5.1 · 站长与票根管理

> **今晚，看一场好电影。**  
> *A picture house with a printed programme.*

一座藏在重庆水岸与旧城之间的策展型精品影院——一个**可以真正跑起来、买得成票**的课程交付级全栈工程。  
1.0 打下真实交易内核（防超卖、幂等支付、退款、越权、事务与并发证据）；2.0 把它做成“**一家有节目单的电影院**”（墨绿丝绒、暖纸票根、朱砂、黄铜、艺术字英文；悬停预览、自选头像、DeepSeek 插件、百度地图、HoverFx）；**3.0 把“票”和“会员”做成真的**：纯 DOM/CSS 的真实感 **3D 电影票**（金属厚边、渐变淡化底纹、云端/星空/花海纹理、防伪团花、箔面高光）、**待支付 → 待出票 → 已出票**三态流转、**VIP 钻石银白蓝金**（钱包模拟支付 ¥99/年，购票 9 折）与**学生绿色青春五彩花海**（课程演示认证，购票 8 折）两套会员体系与界面主题；**4.0「四片特映」**把首页升级为暗场里的 **20:9 宽银幕 + 首页日场/夜场界面切换 + 花海/星空/花瓣背景图案**，播放用户提供的四段概念动画（《风穿过麦田》夏日特映 54.6s、《月背回声》科幻特映 28.5s、《山海之间》山海特映 18.3s、《白昼失眠》花海特映 28.2s），可点击片单切换/重播、播完自动换卷，去掉大片暗色遮罩、视频更清楚，含原声/暂停/进度控件；下方继续「今晚，看一场好电影。」与下一场纸票，NowShowing《风穿过麦田》卡加金色「夏日特映」印章与预览提示，把片库从 8 部扩到 **12 部**（4 部原创加映片），并新增**选座「黄金观影区/一键选黄金位」**、**已出票订单「加入日历」(.ics)**、**英文连笔艺术字**、**前后端钱包演示充值渠道**（模拟入账、不接真实支付）、**流动玻璃光幕与整体动态背景**、**3D 书册翻转后打开影片详情**、**重庆地图与三区影院**、**VIP 璀璨星空界面**与**电影票双线框/箔光细化**。  
**5.1「红裙站长与票根管理」是当前版本**（2026-12-30 追加需求，建立在 5.0 之上）：① **站长形象更换为用户提供的红裙银发角色立绘**（`public/stationmaster/qinglan-red.png` 369×656，保留原图「新图网 69pic.com」水印、未清除/未遮盖；仅裁最左 1px 截图边线；emblem 为脸部/上肩正常头像裁切；原图备份 `qinglan-red-source.png`）——`Stationmaster.tsx` 改为图片版，保留 full/emblem 与 data-ip；旧 1,351 行原创矢量站长退役、不再渲染。② **角色动态效果**：拱形画框肖像 + 旋转聚光/呼吸光晕/两道星环/7 枚花瓣/4 枚星屑/扫光，徽章旋转光环与星点；`prefers-reduced-motion` 全部停止（实测 0 动画）。③ **站长对话框** `StationmasterDialogue`：逐字对白 + 「下一句」+ 页码，按场景预设原创台词，接入 Auth 桌面舞台、首页实验室导览、Atelier 页首、Dock 面板；读屏器整句播报，reduced-motion 直接显示整句。④ **票根删除**：真实 `DELETE /api/orders/{orderNo}/stub` + `orders.stub_deleted_at` 幂等迁移（表 143→144 列）；软删除仅从用户票夹隐藏，订单/票/钱包/支付记录保留、不退款、不可自行恢复；仅历史票根（已退款/取消/过期）与已全部核销/作废的已出票票根可删；有效票根/待支付/待出票 UI 无入口、后端 409；未登录 401、他人 403、重复 409；确认对话框（danger）+ 成功 toast + 光影护照联动（删已核销票会撤下对应印章）。⑤ **4 部影片详情页片头动画** `FilmOpeningScene`：风穿过麦田（麦浪/纸飞机）、月背回声（月背/轨道/回声天线）、山海之间（山峦/海面/日出）、潮汐档案（月相轮盘/潮汐），约 6.2s 编排后 settled 并保留环境动效，可「重播片头」；其余 8 部不渲染；reduced-motion 静态、无重播。**5.1 后端仅新增 1 列 + 1 个 DELETE 路由 + 6 个测试用例；其余业务逻辑仍为 4.2 内核**：jar `6,097,968 B @ 2026-12-30 09:30:39`，SHA-256 `81F1066F…9B7D`；JUnit **84/84**；前端构建 `2026-12-30 09:31:26`（`/assets/index-BWaU7FiE.js` 494,812 B / `/assets/index-BttkobVC.css` 683,920 B）。**5.1 专项 33/33 PASS**（133s、0 未豁免错误、19 张截图，真实 Edge；`docs/evidence/V51_FEATURES_RESULTS.json`、`docs/screenshots-v51/INDEX.md`）。**按用户 2026-12-30 指示：本轮未重建 PPT/Word、未重跑 verify、未重新打包 zip；`docs/deliverables/` 与 `cinemora-release/` 仍为 5.0 口径，旧文档中的“原创矢量青岚/143 列/v4.2 jar”等描述对本版本已过时。** 新立绘为第三方来源水印素材（用户提供），授权范围请自行核验；详见 `docs/redesign/V51_BUILD_READY`、`UX_V5_1.md`、`QA_REPORT_V5_1.md`。
**5.0「青岚的奇趣光影实验室」是前一版**（4.1 视觉升级 + 5.0 新前端功能；交付物/证据/截图仍保留）：全站极光/虹彩光带/棱镜/胶片盘/星屑与呼吸光幕（SiteAtmosphere / SiteBreath）、（旧）原创矢量站长「青岚」、Auth 欧泊虹彩舞台与 6 类动画、PanelDecor 六变体；新入口 **`/atelier`**：情绪调香台（8 味心情音符/上限 3/真实片库标签）、放映盲签（真实在售场次/可重复摇）、声音明信片（Web Audio 实时合成）、1080×1350 PNG 明信片本地下载；选座页 **SeatViewLab 导演取景框**（本地趣味示意、非工程测量）；票夹页 **CinemaPassport 光影护照**（只读真实已出票/已核销订单，待出票不盖章，12 片 + 3 影院章）。5.0 当时全部前端-only：后端 jar 为 v4.2（6,095,317 B @ 2026-12-28 23:01:35），数据库结构/种子/认证/支付未变；V5 专项 **34/34 PASS**、440s、26 张截图、0 错误（历史证据，5.1 未重跑）。三段参考视频/截图仅气质参考、未插入/未抽帧/未进水印/未进包；调香/盲签为本地趣味逻辑非 AI 预测；声音为浏览器合成非真实片源；明信片本地生成非官方海报；取景框为演示性约数。插件市场与多智能体仅用于开发/验收（见 `docs/deliverables/00_提交清单与答辩指南.md`）。

**5.1 当前**：[V5.1 构建冻结](docs/redesign/V51_BUILD_READY) · [V5.1 设计/交互说明](docs/redesign/UX_V5_1.md) · [V5.1 QA 报告](docs/evidence/QA_REPORT_V5_1.md) · [V5.1 专项证据](docs/evidence/V51_FEATURES_RESULTS.json) · [5.1 截图索引](docs/screenshots-v51/INDEX.md)  
**5.0 历史**：[课程交付物总览](docs/deliverables/README.md) · [提交清单与答辩指南](docs/deliverables/00_提交清单与答辩指南.md) · [UX_V5 设计复盘](docs/redesign/UX_V5.md) · [V5 构建冻结](docs/redesign/V5_BUILD_READY) · [V5 专项证据](docs/evidence/V5_FEATURES_RESULTS.json) · [V5 QA 报告](docs/evidence/QA_REPORT_V5.md) · [5.0 截图](docs/screenshots-v5/INDEX.md) · [插件与多智能体](docs/redesign/V5_PLUGIN_AND_MULTIAGENT.md) · [V5 评审](docs/redesign/V5_REVIEW.md)  
**更早**：[4.0 设计复盘](docs/redesign/UX_V4.md) · [3.0 设计复盘](docs/redesign/UX_V3.md) · [2.0 设计复盘](docs/redesign/UX_V2.md) · [票面纹理](docs/media/TICKET_TEXTURES.md) · [DeepSeek 与百度地图接入](docs/AI_AND_MAP_INTEGRATION.md) · [悬停预览](docs/redesign/PREVIEWS.md) · [视频插入指南](docs/VIDEO_INSERT_GUIDE.md) · [4.0 媒体清单](docs/media/hero-film-manifest.json) · [4.0 验收证据](docs/evidence/QA_REPORT_V4.md) · [4.0 截图](docs/screenshots-v4/INDEX.md)

![幕光 CINEMORA 品牌主视觉](docs/media/og-cover.jpg)

---

## 1. 这是什么

本项目严格对照《软件开发项目实训（一）》指导书中的**影院购票系统**要求实现，并在 2.0、3.0、4.0 依据用户反馈完成产品化升级：

- **实训硬约束**：Java 17、面向对象分层、**Java Swing + JDBC 桌面应用**、**MySQL 8.0** 持久化；完整覆盖注册登录、电影管理、影院基础数据维护、场厅管理、场次/影票管理、观众选片（含影片介绍与评价）、选座购票。
- **1.0 的商业级正确性（保留）**：真实数据库事务与防超卖、重复支付保护、越权校验、钱包余额条件扣减、退款状态机、统一错误信封、幂等演示数据初始化、可配置 AI 适配器与离线兜底、真实构建/并发/浏览器 E2E/Swing 验收。
- **2.0 的产品化改版（保留）**：新艺术方向“一家有节目单的电影院”（墨绿丝绒/暖纸/朱砂/黄铜；Cormorant Garamond + Pinyon Script 本地字体；去编号导航与全大写等宽英文眉题）；**悬停预览**（8 段 4s 竖版程序化概念预览，非电影片段/非外部 AI 视频模型）；**自选头像**（Data URL + 256×256 JPEG + 400KB 校验）；**DeepSeek 接入插件**（`AiProvider` SPI；无 Key → 本地 CURATOR）；**百度地图选区域**（有 AK 加载 BMapGL，无 AK/失败 → 离线示意地图）；**统一 HoverFx** 3D+粒子；3D 木架「帧藏」、Hero 循环视频、选片助手、影评速写。
- **4.0 的银幕与界面（当前）**：
  - **四片特映 · 宽银幕 Hero**：`Hero.tsx` + `HeroMedia.tsx` + `hero-v4.css` + `heroFilms.ts`。暗场云纹中一块 20:9 宽银幕，桌面 1440×900 实测银幕 1290×581、四片片单条 **1082×62**。**01《风穿过麦田》**（夏日特映，源 1600×720/30fps/54.6s；网页 MP4 H.264+AAC **12.83 MiB**、WebM VP9+Opus **8.76 MiB**；`/film/wind-across-the-fields`）；**02《月背回声》**（科幻特映，用户提供的 28.5s 动作动画概念短片；源素材自带生成工具标识，页面标「概念影像 · 非正片片段 · 素材含生成工具标识」；网页 MP4 9,673,673 B / WebM 9,126,655 B；`/film/echoes-from-the-far-side`）；**03《山海之间》**（山海特映，用户提供的 18.3s 草甸/海湾/云海动画素材，1280×576；MP4 4,297,588 B / WebM 3,318,183 B；`/film/between-mountains-and-sea`，note「用户提供动画素材」）；**04《白昼失眠》**（花海特映，用户提供的 28.2s 花海/灯市动画素材，1280×576；MP4 5,178,331 B / WebM 4,529,836 B；`/film/sleepless-in-daylight`，note「用户提供动画素材」）。画面完整呈现（不裁切主体），左下影展式标题/英文/元信息/tagline/CTA。
  - **影片切换/换卷**：银幕下方 `.feature-playlist` 显示四片片单（`[data-testid="hero-film-tab-0"]` 风 / `hero-film-tab-1` 月背 / `hero-film-tab-2` 山海 / `hero-film-tab-3` 白昼失眠）；点击非当前片切换并自动播放，点击当前片重播；切换瞬间银幕显示约 0.88s 的 `.hero__cue`「换卷中 · 科幻特映 / 月背回声」等转场，标题/元信息/CTA/主题强调色（风金 `#f2cc8c`、月背冰蓝 `#a9d5ff`、山海海沫绿 `#a8e0cf`、白昼珊瑚 `#f2b8a6`）同步切换；**单段视频不循环**，播完由 `onEnded` 自动换到下一部（四片循环 01→02→03→04→01，月背播完 → 03《山海之间》已在主 E2E 实测）；底层、纸票与下方「今晚，看一场好电影。」保持不变。1440×900 与 390×844 实测切换、自动换卷、重播均正常；console/网络错误 0。
  - **可控播放**：默认静音自动播放（浏览器策略），银幕右下「暂停/播放」「开启声音/原声播放中」、当前片时间（如 `0:09 / 0:54`、`0:03 / 0:28`、`0:00 / 0:18`）与底部进度条；`[data-testid="hero-video-toggle"]` / `[data-testid="hero-sound-toggle"]` 可测试；失败降级海报；`prefers-reduced-motion` 不渲染 video/控件，仅显示当前片海报，但片单四个 tab 仍在、可切换海报；headless 解锁原声后时间冻结已确认是无声卡环境行为，headed Edge 实测原声连续性正常。
  - **昼夜界面更替（4.0 追加）**：首页银幕右上增加「夜场 / 日场」切换（`[data-testid="hero-daynight-night"]` / `hero-daynight-day`，`aria-pressed`）；只在首页挂载期间设置 `html[data-daynight="day|night"]`，离开首页清除（不污染其它页面），选择写入 localStorage 记忆。夜场=原墨绿丝绒；日场=暖纸日光界面：`body #f6efe1`、Header 浅色玻璃、Hero 晨光暖纸、标题卡改浅色磨砂玻璃（深墨字）、深绿 CTA、片单/今日热映条/正在热映切为暖纸浅色与深墨文字；视频保持**彩色原片**（无灰度滤镜/无黑白叠层，veil 仅 top .18/bottom .26），下方 archive/concierge/venues 保留暗场放映厅。四片切换/自动换卷/原声/暂停/进度在两种界面下均可用；实测日场→其他页属性清空、返回首页恢复日场、再切夜场正常；console/网络 0。
  - **艺术字体（4.0 追加）**：英文片名改用本地打包的 **Pinyon Script** 连笔丝滑书法体——Hero 英文片名（24–30px，随当前片强调色）、NowShowing 卡片英文原名（20px/移动 17px）、影片详情英文原名（29–41px/移动 27–36px）；中文片名仍为 Noto Serif SC，章节英文手写/中文正文各司其职，兼顾艺术感与可读性。Lead 实测：字体计算值含 Pinyon Script、Hero caption 503×266、详情英文 41px、无横向溢出。
  - **花海 / 星空 / 花瓣图案（4.0 最新追加）**：`home-patterns.css` 在 Hero 背景叠加三层原创程序化纹理 `/media/tickets/stars.png`（右上星云星屑）、`flowers.png`（左下花海）、`petals.png`（右下飘瓣）；均为 `pointer-events:none`、位于 `.cinema-hero__ambient` z-index 0，内容层 z-index 2，且不在 `.feature-screen` 内——只在银幕外做气氛，不遮挡视频、不拦截点击；花瓣有轻微漂浮、花海有缓慢呼吸动画，`prefers-reduced-motion` 关闭。日场改为低对比淡水彩混合。「正在热映」`::after` 也在内容之后叠加 stars+petals（容器 z-index 2）。专项 D10 验证三层背景、pointer-events、层级和日夜两态。
  - **移动端**：≤720px 银幕改 16:10（390×844 实测 354×221），桌面 caption 隐藏、银幕下四片片单改 **2×2 网格**（每 tab 167×41，片单 354×102，可切换）与 `.feature-mobile` 独立片名/元信息/tagline/CTA/note；主标题/纸票继续向下排列；无横向溢出；VIP/学生主题仍在银幕与下方文案上生效。
  - **NowShowing 精修**：《风穿过麦田》卡改为金色「夏日特映」印章（`data-feature="summer-special"` / `.film-card__stamp--feature`），其余 11 张仍「热映」；工具条新增「悬停海报，可看动态预览」提示；12 卡/筛选/悬停与键盘预览保持。
  - **片单扩容 8→12（4 部原创加映片）**：新增 09《雾岭慢车》（The Slow Train to Wuling，剧情/家庭，114 分钟，2024，导演沈青禾）、10《白昼失眠》（Sleepless in Daylight，剧情/爱情，102 分钟，2025，导演程见川）、11《盐湖来信》（Letters from the Salt Lake，纪录/自然，88 分钟，2025，导演叶遥）、12《第七码头》（The Seventh Pier，犯罪/剧情，121 分钟，2026，导演贺川）。四片均为**原创虚构**，配原创程序化 SVG/HTML 加映海报 `film-09..12.webp`（`tools/media/posters/build_v4_posters.py`；原 8 张主展海报 `film-01..08` 保留，系列 /08；新 4 张标「加映 0x / 04」）；种子影评 16→**24** 条（每部新片 2 条）。原 8 部保留 4 秒悬停预览，新 4 部为静态海报（无预览短片，卡片不显示预览徽标）。
  - **旧库可升级**：后端启动时以 slug 幂等执行 `backend/src/main/resources/db/films_v4.sql`（新片 + 影评，按 `movie slug + username` 去重，不写死 id）；自动排片在已有场次的日期**只给当天缺场的新片各补 1 场**（不移动既有场次/订单）。实测 demo/QA 两库各补 **28 场**（4 片 × 7 天），共 **133 场**（原 105 + 28）；全新库生成 **104 场**（今天 10:50 槽已过 30 分钟截止，跳 1 槽；其余 6 天各 15 场，12/12 片均覆盖）。第 2 次重启只检查、不重复插入。
  - **视频来源诚实口径**：四段银幕视频**均由用户提供**，不是本项目程序化渲染或 AI 视频模型生成；本项目做了网页转码、海报截帧、联系表、播放控件与多片切换界面；**都不是电影正片片段**，素材无字幕；01 首帧森林→末帧生日蜡烛、02 是动作蒙太奇、03/04 是用户新提供的两段动画（草甸/海湾/云海与花海/灯市），均不是无缝环；现在单段不循环，由片单播完自动换卷。02 源素材自带的生成工具标识（Opus 5.5 / ChatGPT 6.2 Astra / Feble 5.2 等）会出现在画面中，页面与文档均如实标注，不代表本项目接入或合作；03/04 源文件格式元数据含 DreaminaMetaInfo / LvMetaInfo 标签，抽样帧未见明显画面水印，页面 note 写「用户提供动画素材」，不据此声称工具合作。旧 3.0「琥珀放映室」8s 程序化循环保留为历史：`docs/media/hero-loop-manifest.json` 已标 `legacy`；当前四段素材清单为 `hero-film-manifest.json`、`hero-film-2-manifest.json`、`hero-film-3-manifest.json`、`hero-film-4-manifest.json`（各 12/12）。
  - **后端升级 / 数据库结构不变**：最终 v4.2 jar 为 3.0 业务内核 + 新片入库/补排片 + 充值 `POST /api/wallet/recharge`（**6,095,317 B @ 2026-12-28 23:01:35，SHA-256 `4782BD90…B6687`**）；表结构仍为 **12 表/143 列/18 FK/28 CHECK/45 索引**（仅 `ck_wallet_type` CHECK 子句加入 `TOPUP`，旧库启动自动幂等迁移）；数据由 8 片/16 条种子影评扩为 12 片/24 条，旧库启动自动幂等增补。
  - **新功能①：选座「黄金观影区」+ 一键优选**（`BookingPage.tsx` + `booking.css`，纯前端，不改票务内核）：座位图用金色虚线标记影厅中后段、靠近中轴的 40% 座位（`data-golden-zone="true"`、`.is-golden-zone`），图例增加「黄金观影区」；上方 `.seat-tools` 解释「视野与声场更均衡」并提供 `[data-testid="golden-pick"]`「一键选 2 个黄金位」：自动挑同排相邻的可用黄金座（优先最靠近中轴/理想排；不足则选最近单座），替换当前选座并显示 `.seat-tools__msg`。仍受每单最多 8 座与既有锁座/支付/风控约束；Lead 实测（QA 库 `/book/10`，48 座中 15 个黄金位）选中 D4、D5（优选席，2/8，侧栏同步），POST 锁座成功并取消清理；390×844 无溢出。
  - **新功能②：已出票订单「加入日历」**（`TicketsPage.tsx`，纯前端）：票夹中已出票且含有效票的订单操作区新增「加入日历」按钮（`data-testid="ticket-calendar-<orderNo>"`）；点击下载 `cinemora-<orderNo>.ics`（VCALENDAR/VEVENT、UTC DTSTART/DTEND、SUMMARY「幕光观影 · 《片名》」、LOCATION 影院·厅、DESCRIPTION 订单/影片/座位/到场提示、UID=orderNo@cinemora.local、开映前 30 分钟 VALARM）。Lead 用 QA 用户已出票订单实测：下载 `cinemora-CM20261228DD733C88430AE85B.ics`（529 B），《雾港来信》，DTSTART 20261228T111000Z / DTEND 20261228T132300Z；不含二维码/支付敏感信息。
  - **新功能③：前后端钱包演示充值渠道**（最新需求，`POST /api/wallet/recharge` + `TicketsPage.tsx` + `WalletService.java` + `Database.java`；不是前端假入账）：登录后在「我的票夹 → 钱包明细」打开 `.recharge-panel`，选择固定档位 **¥50 / ¥100 / ¥200 / ¥500 / ¥1000** 和渠道 **支付宝 / 微信支付 / 银行卡（均为演示）**，提交后后端校验白名单，在**单个事务**内锁用户行 → `users.balance` 入账 → 写入 `wallet_transactions`（`txn_type=TOPUP`、正金额、`balance_after`、备注「充值入账 · xx（演示）」）→ 返回新余额与最新流水；前端同步钱包卡、侧栏余额与流水首条「充值入账」并刷新用户。旧库 `ck_wallet_type` 启动时幂等迁移加入 `TOPUP`。面板与按钮明确写「仅演示 / 不连接支付宝、微信或银行 / 不产生真实扣款」；这是**课程演示模拟入账**，不接真实支付网关，无回调/对账/充值单/幂等键（busy 禁用只防普通重复点击）。实测（专项 E01–E05）：新用户 ¥200 → 微信演示充值 ¥200 → ¥400（TOPUP 流水、UI/API 一致）；非法金额 123 或渠道 BITCOIN → 400 `VALIDATION_ERROR`、未登录 401、余额流水不变；390×844 面板无溢出且支付宝演示再充 ¥50 → ¥450；console/网络/HTTP 0。
- **目标对齐追加（4.0 最新）**：
  - **流动玻璃光幕 / 整体动态**：`dynamics.css` + Hero `.cinema-hero__flow` 两层模糊光带（`heroGlassFlowA/B`，青绿/香槟/冰蓝）在银幕外的环境层缓慢流动；NowShowing 的星屑/花瓣层加 `nowPatternDrift` 漂移；配合已有花海/花瓣呼吸、VIP 星点闪烁形成整体动态背景。光幕 `pointer-events:none`、位于内容层之下且不在 `.feature-screen` 内；日场改浅色光幕，`prefers-reduced-motion` 全部关闭。
  - **书册翻转后打开详情**：`shelfScene.ts` 新增 `onOpen`（仅点击、非拖动）与 `flipSelected`；`FilmShelf` 的 `openFilm` 让当前书册绕 Y 轴翻转约 0.72s，完成后 `/film/<slug>`；Enter、3D 点击、降级封面共用该路径；WebGL 不可用/未就绪时用 620ms 封面翻转过渡，reduced-motion 直接打开，并设 1.6s 兜底。书架 `data-opening=true` 可在翻转时观察到。专项 F01 通过 Enter 触发并验证 URL/详情标题，截图 31 捕获翻转中的背面书册；未对 WebGL 点击命中逐像素自动化，触屏建议人工复核。
  - **重庆地图**：品牌/影院从虚构临川改为重庆；三店为江北区「幕光 · 江岸艺术中心」（北滨一路 18 号，29.575/106.583，023-8800-1024）、渝中区「旧城胶片馆」（较场口老街 7 号，29.563/106.578，023-8800-0717）、南岸区「云上花园」（南滨路 66 号，29.556/106.592，023-8800-0366）；离线 SVG 显示江北区/渝中区/南岸区与嘉陵江。`db/cinemas_chongqing.sql` 启动时只更新城市仍非重庆的三个已知 slug（管理员自定义影院不动）；demo/QA 启动各更新 3 行。种子 SQL/目录/管理端占位/AI 系统提示词同步；专项 F02 校验 API、地图、图钉过滤，截图 32。坐标为地图演示值，不代表真实门店。
  - **VIP 钻石蓝白 + 璀璨星空**：`html[data-member="VIP"] .app-shell::after` 增加 stars.png 星云与 9 处星点，`vipStarTwinkle` 8.5s 闪烁（screen 混合）；Hero 星屑层提升至 0.56 并同频闪烁，NowShowing 星屑加强，VIP 票面增加蓝白外发光与 holo 呼吸亮度。截图 30；专项 F03 新用户开通 VIP 后校验伪元素/动画/无溢出。只改视觉，不改会员权益/折扣，未做帧率审计。
  - **电影票美学细化**：`.ticket3d__frame` 加内层双线框 `::before`、斜向箔光 `::after`（`ticketFoilSweep`、soft-light）与细框影；保留票面纹理、金属厚边、齿孔、二维码与业务状态。专项 C03 在真实已出票订单上断言。票面仍为 DOM/CSS 拟真，不是真实防伪。
- **3.0 的票面与会员体系（保留）**：
  - **真实感 3D 电影票**：`Ticket3D` 纯 DOM/CSS 多层结构（地面投影、金属厚度边、正面渐变、7 张原创程序化纹理、渐变淡化/团花/齿孔/条码/序列号、随指针高光与 tilt）；不是图片/视频冒充 3D。
  - **三态票务**：`待支付`（锁座倒计时、无真实二维码）→ 支付 → `待出票`（支付成功但尚未交付，无真实二维码）→ 点「立即出票」/ `POST /api/orders/{orderNo}/issue` → `已出票`（真实二维码、票号、可核销）；`已核销/已退款/已取消/已过期/已作废` 按真实状态显示。
  - **VIP 会员**：**9 折**；¥99.00/365 天，**钱包模拟支付年费**（`MEMBERSHIP` 流水；续费顺延 365 天；余额不足 400；年费不退）；界面与票面为**钻石银白蓝金**。
  - **学生会员**：**8 折**；填写学校/姓名/学号，**课程演示：格式校验自动通过，不接学信网/权威身份库**；有效期 365 天；界面与票面为**绿色青春五彩花海**。
  - **服务端计价**：`subtotal`（原价，含 PRIME 加价）→ `totalAmount = HALF_UP(subtotal × rate, 2)` → `discountAmount = subtotal − totalAmount`；下单时会员等级快照写入订单；支付/退款/流水/票房仍用实付 `total_amount`。
  - **会员中心**：票夹侧栏的 `MemberPanel`——当前等级/到期/折扣、三档对比、开通/续费 VIP、学生认证、恢复标准（内联确认/错误/成功）；Header 等级徽标与 `data-member` 主题同步。
  - **数据演进**：12 表不变；**143 列**（134 + 9）、**28 CHECK**（+2；钱包 CHECK 增加 `MEMBERSHIP`）、18 FK、45 索引；三库幂等迁移；旧 `PAID/REFUNDED` 订单回填为已出票，新支付的待出票订单重启不被误改。
- **诚实口径（贯穿全部文档）**：**VIP 年费是钱包模拟支付**（非真实支付网关）；**学生认证是课程演示**（格式校验自动通过，不接学信网/权威身份库；`realName` 只校验不落库）；折扣由服务端真实计价并落库，但资金仍是模拟钱包；3D 票与纹理为**纯 DOM/CSS + 程序化纹理的拟真**，非外部票样、非真实防伪；没有真实 DeepSeek Key / 百度地图 AK，**未真实调用 DeepSeek 或百度地图**；8 段悬停预览是离线程序化的“动态海报/概念预览”，**不是电影片段、不是外部 AI 视频模型产出**；**4.0 首页新片由用户提供**，不是本项目/AI 生成，也不是电影正片片段；旧 3.0 琥珀循环才是离线程序化素材（现已历史）；**4.0 新增的 4 部加映片、8 条新影评与 4 张加映海报均为原创虚构/程序化生成，无外部素材或 AI 图像模型**；原 8 部有悬停预览、新 4 部为静态海报；片目、影人、影院、影评、品牌全部为原创虚构内容。

### 界面预览（4.0）

> 4.0 真实截图与索引：**[docs/screenshots-v4/INDEX.md](docs/screenshots-v4/INDEX.md)**（QA v4 在真实浏览器中采集）。  
> 3.0 截图保留在 `docs/screenshots-v3/`（历史）；2.0 截图保留在 `docs/screenshots-v2/`（历史）；1.0 截图保留在 `docs/screenshots/`（仅 before/after 与审计）。

| 4.0 / 3.0 页面 / 主题 | 说明 |
|---|---|
| 4.0 首页银幕 Hero | 暗场里的 20:9 宽银幕 + 四片片单：01《风穿过麦田》夏日特映（金）/ 02《月背回声》科幻特映（冰蓝）/ 03《山海之间》山海特映（海沫绿）/ 04《白昼失眠》花海特映（珊瑚）；切 tab 换视频、换卷转场、播完自动换卷、重播；原声/暂停/进度；左下片名与 CTA；花海/星空/花瓣背景图案；下方「今晚，看一场好电影。」+ 下一场纸票（1440×900） |
| 4.0 移动端 Hero | 银幕 16:10（354×221）；银幕下四片片单 2×2 网格（可切换）+ 当前片独立片名/元信息/note/CTA；无横向溢出（390×844） |
| 4.0 昼夜界面更替 | 首页「夜场/日场」切换：夜场墨绿丝绒；日场暖纸日光、浅色磨砂标题卡、视频保持彩色；Header/Hero/今日热映条/正在热映随模式切换，选择记忆 |
| 4.0 NowShowing | 《风穿过麦田》金色「夏日特映」印章；工具条「悬停海报，可看动态预览」；其余 11 张「热映」 |
| 4.0 片单扩容 | 12 部影片（8 部主展 + 4 部加映）；《雾岭慢车》《白昼失眠》《盐湖来信》《第七码头》海报与详情；筛选/帧藏/场次完整；书册翻转后进入详情；地图/影院改为重庆 |
| 4.0 新功能 | 选座「黄金观影区」金色虚线 + 一键选 2 个黄金位；已出票订单「加入日历」(.ics，含开映前 30 分钟提醒)；我的票夹「演示充值通道」固定档位 + 三种模拟渠道，后端事务入账与 TOPUP 流水 |
| 3D 票 · 标准 / VIP / 学生 | 三种票面（暖纸墨绿 / 午夜蓝银白蓝金 / 奶油绿花海）；金属厚边、星云/云纹/花海、团花、齿孔、高光跟随；双线内框 + 斜向箔光扫过 + VIP 蓝白外发光 |
| 待支付 / 待出票 / 已出票 | 同一订单三态：锁座倒计时 → 支付成功待出票（无真实二维码）→ 立即出票（真实二维码） |
| 会员中心 | 等级卡、三档对比、VIP ¥99 开通/续费、学生认证表单、恢复标准、诚实声明 |
| VIP 界面 | Header 徽标 + 导航/按钮/页脚/票夹/会员卡全部钻石银白蓝金；新增 `app-shell::after` 璀璨星空层与 Hero 星屑闪烁；票面 `VIP MEMBER` + 蓝白外发光 |
| 学生界面 | Header 徽标 + 绿色青春五彩花海主题；票面 `Student Pass`（不接学信网声明可见） |
| 2.0 页面（保留） | 首页（节目单/悬停预览/Hero 视频/3D 帧藏/选片助手/影院地图）、影片页、后台（含「AI 接入」）、移动端、reduced-motion |

### 两个入口，一个业务内核

```text
                    ┌─────────────────────────────────────────────────────┐
                    │  浏览器 · 响应式 Web 购票/展陈端（3.0 新票面/会员主题） │
                    │  React 18 + TS + Three.js + Vite                     │
                    └──────────────────┬──────────────────────────────────┘
                                       │ REST / JSON · 同源 HttpOnly Cookie
┌──────────────────────────┐           ▼
│ Java Swing 桌面端        │   ┌─────────────────────────────────────────────┐
│ 观众：选片/选座/钱包/票夹 │──▶│ Java 17 业务内核 + JDK HttpServer            │
│ 管理员：总览/影片/影院/  │   │ Controller → Service → DAO                   │
│ 场厅/排片/订单与影票     │   │ 纯 JDBC + 显式事务 + 参数化 SQL               │
└──────────────────────────┘   │ 会员/折扣/出票三态（3.0）                     │
                                │ AI：DeepSeek SPI / CURATOR · GEO：百度/离线   │
                                └──────────────────┬──────────────────────────┘
                                                   │ JDBC
                                                   ▼
                                       MySQL 8.0（InnoDB / utf8mb4；12 表 / 143 列）
```

**为什么这样架构？** 指导书明确要求「采用 Java Swing＋JDBC 桌面应用形态」，所以核心业务与桌面端为第一交付；Web 端作为体验/在线购票增强层，与 Swing **复用同一套 Service/DAO 和数据库**。2.0 的 DeepSeek、百度地图、头像、预览、HoverFx 与 3.0 的 3D 票面、会员主题都是**增强层**；3.0 的折扣与出票三态则落在**服务端业务内核**（不是前端装饰）。详见 [技术设计](docs/architecture/TECH_DESIGN.md)、[3.0 设计复盘](docs/redesign/UX_V3.md) 与 [DeepSeek/百度接入说明](docs/AI_AND_MAP_INTEGRATION.md)。

---

## 2. 快速开始（本机）

本机已备好 JDK 17、Maven、Node 与隔离 MySQL 8.0（`127.0.0.1:3307`，数据目录 `C:\Users\charl\.cinemora`）。项目自带 [scripts](scripts) 一键脚本：

```powershell
cd D:\Deepseek工作区\cinemora
powershell -ExecutionPolicy Bypass -File scripts\start-demo.ps1
```

脚本会：启动本机 MySQL（若未运行）→ 如缺依赖/构建产物则构建前后端 → 启动 Java 服务 → 等待 `/api/health` 就绪 → 打开 `http://127.0.0.1:8080`。

4.0 的构建产物（当前本机）：`backend/target/cinemora-server.jar` 为 **v4.2**（2026-12-28 23:01:35，**6,095,317 B**，SHA-256 `4782BD900925BBB256488FB95529467DD22BABE0C801F0CF1C5BFE7F5E1B6687`；3.0 业务内核 + 12 片种子 + 旧库加映片幂等入库 + 缺场新片补排片 + 充值 `TOPUP` 接口与旧库 CHECK 迁移）；`frontend/dist` 为 **2026-12-28 23:01:00** 最终构建（`assets/index-CFczaJFb.js` 270,826 B、`assets/index-D-ybeEML.css` 486,555 B；含四段银幕视频：hero-loop.* 13,455,316 + 9,186,900 B、hero-film-2.* 9,673,673 + 9,126,655 B、hero-film-3.* 4,297,588 + 3,318,183 B、hero-film-4.* 5,178,331 + 4,529,836 B 及各自海报、12 张影片海报、`/media/tickets/*.png`、`/media/previews/*.mp4`）。**交付包 `tools/package_release.py` 会把预构建的 jar 与 `frontend/dist` 一起打包，可免构建启动**；8080（PID 15004）/18080（PID 4340，见 `logs/*.pid`）使用 v4.2 jar 运行，静态前端直读 dist，`/api/health` 200。构建标记 `docs/redesign/V4_BUILD_READY`。

首次启动会自动：创建/连接数据库 → 建 12 张表 → **幂等迁移**（3.0：`users` +5 列、`orders` +4 列、`ck_users_member_tier`/`ck_orders_member_tier`、钱包 CHECK 增加 `MEMBERSHIP`；2.0：`users.avatar_url`、`cinemas.latitude/longitude` 与演示坐标回填；旧库只加列/约束并回填，不覆盖已有值）→ 空库导入种子 → 为今天起 7 天生成排片与座位库存。全部幂等；重复启动不会重复导入。

停止服务（保留 MySQL）：

```powershell
powershell -ExecutionPolicy Bypass -File scripts\stop-demo.ps1
```

### 演示账号

| 角色 | 账号 | 密码 | 说明 |
|---|---|---|---|
| 观众 | `demo` | `Demo@1234` | 新客礼金/演示余额，可直接购票、退款、写影评、更换头像；会员中心可开通 VIP 或做学生认证（演示） |
| 管理员 | `admin` | `Admin@1234` | 可进入 `/admin` 运营后台（含「AI 接入」），也可登录 Swing 运营台；可代出票 |

新注册观众自动获赠 **¥200.00 新客入席礼金**。演示环境为**钱包模拟支付**（含 VIP ¥99 年费），不产生真实扣款。VIP/学生/标准均为真实账户状态，切换会即时改变界面主题与后续订单折扣。

### 手动启动 / 换一台机器

前置：JDK 17+、Maven 3.9+、Node.js 20+、MySQL 8.0（已启动）；数据库账号需具备 `CREATE DATABASE` 权限（或先手工建库并导入 SQL）。

```powershell
# 1. 构建前端（生产产物由 Java 同源托管）
cd frontend
npm install
npm run build

# 2. 构建后端（fat jar）
cd ..\backend
mvn -q -DskipTests package

# 3. 启动（示例：自己的 MySQL 在 3306）
cd ..
$env:CINEMORA_DB_HOST="127.0.0.1"
$env:CINEMORA_DB_PORT="3306"
$env:CINEMORA_DB_USER="root"
$env:CINEMORA_DB_PASSWORD=""
$env:CINEMORA_DB_NAME="cinemora"
$env:CINEMORA_WEB_DIR="frontend\dist"
java -jar backend\target\cinemora-server.jar
# 打开 http://127.0.0.1:8080
```

或手工导入 SQL：

```powershell
mysql -h 127.0.0.1 -P 3306 -u root -p < sql\01_schema.sql
mysql -h 127.0.0.1 -P 3306 -u root -p cinemora < sql\02_seed.sql
```

随后启动后端；应用会检测空库/缺失日期并自动排片；旧库会自动增量迁移（3.0 共 9 个新列 + 2 个 CHECK + 钱包 CHECK 扩充）。`scripts/local-env.ps1` 仅配置本机 JDK/Maven 与隔离数据库路径，不含任何 Key/AK；换机器可删除或修改。

### 前端开发模式

```powershell
cd frontend
npm run dev          # http://127.0.0.1:5173，/api 代理到 8080
npm run typecheck    # tsc --noEmit
npm run build        # tsc --noEmit -p tsconfig.app.json && vite build
```

### 可选配置：DeepSeek 与百度地图

所有凭据只从**进程环境变量**读取，**不入库、不写日志、不回显**。不配置时系统仍完整可用：

| 变量 | 默认 | 说明 |
|---|---|---|
| `DEEPSEEK_API_KEY`（首选）/ `CINEMORA_AI_API_KEY` | 无 | 任一存在即启用 DeepSeek 插件；无 Key → 本地 `CURATOR` |
| `CINEMORA_AI_BASE_URL` | `https://api.deepseek.com` | OpenAI 兼容 base（`/api/ai/status` 只暴露 host） |
| `CINEMORA_AI_MODEL` | `deepseek-chat` | 模型名 |
| `CINEMORA_AI_TIMEOUT_SECONDS` | `25` | 模型请求超时，失败自动降级 CURATOR |
| `CINEMORA_BAIDU_MAP_AK`（优先）/ `BAIDU_MAP_AK` | 无 | 有 AK → 前端加载 BMapGL + 服务端 geocode/search；无 AK → 离线示意地图 |
| `CINEMORA_BAIDU_MAP_API_BASE` | `https://api.map.baidu.com` | 仅服务端代理/测试用 |

启用示例（不要把 Key/AK 写进仓库或文档）：

```powershell
$env:DEEPSEEK_API_KEY = "<你的 DeepSeek Key>"
$env:CINEMORA_BAIDU_MAP_AK = "<你的百度地图浏览器端 AK>"
powershell -ExecutionPolicy Bypass -File scripts\stop-demo.ps1
powershell -ExecutionPolicy Bypass -File scripts\start-demo.ps1
```

验证（只读）：`GET /api/ai/status`、`GET /api/config`、`GET /api/geo/status`；管理端 `/admin → AI 接入 → 测试连接`。**本次交付未配置真实 Key/AK，实际运行 `provider:"local"`、`geoProvider:"offline"`；没有真实调用 DeepSeek 或百度地图。** 完整契约、测试与边界见 [docs/AI_AND_MAP_INTEGRATION.md](docs/AI_AND_MAP_INTEGRATION.md)。

### 3.0 会员/学生认证与测试账户

- **VIP**：登录后进入票夹的会员中心 → 「开通 VIP · ¥99.00/365 天」→ 内联确认（明确钱包模拟支付、立即扣款、年费不退）→ 钱包扣 ¥99，流水类型 `MEMBERSHIP`（note「VIP 会员年费（365 天）」），到期 = 当前有效到期（或 now）+ 365 天；续费同样顺延；余额不足返回 400（message 含所需/当前/差额）。
- **学生认证**：学校 2–40 字、姓名 2–20 字、学号 6–24 位（字母数字/短横线）；**课程演示：格式校验自动通过，不接学信网/权威身份库**；`realName` 只校验不落库；有效期 365 天；有效 VIP 期间申请 → 409 `VIP_ACTIVE`。
- **恢复标准**：会员中心 → 「恢复标准会员」→ 内联确认；清空会员到期/学校/学号，**不退年费**；已下订单的折扣快照不变。
- 想继续用原 `demo`（余额/头像/票夹可能已被历史验收入口改动），可重建演示库或注册新观众（¥200 礼金）。**不要对演示库跑并发/E2E**（使用独立 `cinemora_qa` / `cinemora_test` / `cinemora_desktop`）。

### Swing 桌面端

```powershell
powershell -ExecutionPolicy Bypass -File backend\scripts\run-desktop.ps1
# 真实 Service+JDBC 自测（不打开 GUI；独立库 cinemora_desktop）
powershell -ExecutionPolicy Bypass -File backend\scripts\run-desktop.ps1 -SelfTest
```

桌面端使用 `Services.bootstrap(...)` 直连 MySQL/JDBC（不走 HTTP），启动后按角色进入观众端或运营台。**Swing 仍为 1.0 交付形态；2.0 与 3.0 都未重测/未新增其界面**（3.0 未重拍界面）。新后端上 `--self-test` 于 3.0 复跑 **58 passed / 0 failed**（`logs/swing-selftest-v3.log`）；`Order`/`User` 仅追加字段且桌面端只使用访问器，可正常编译运行。1.0 三张真实截图与限制见 [Swing 验收记录](docs/evidence/SWING_UI.md)。

---

## 3. 能做什么

### 观众（Web · 4.0）

- **首页**：**四片特映宽银幕 Hero**（01《风穿过麦田》夏日特映 + 02《月背回声》科幻特映 + 03《山海之间》山海特映 + 04《白昼失眠》花海特映；四片片单点击切换/重播、播完自动换卷，切视频同时切标题/英文/元信息/tagline/CTA/主题强调色；可暂停/开启原声/看进度；首页花海/星空/花瓣背景图案；下方「今晚，看一场好电影。」+ 票根式下一场推荐）→ 暖纸服务承诺条（在线选座/10 分钟留座/钱包明细/电子票扫码）→ 今日热映滚动条 → **正在热映**（**12 部影片**：8 部主展 + 4 部 4.0 加映片；《风穿过麦田》带金色「夏日特映」印章；工具条提示「悬停海报，可看动态预览」；原 8 部鼠标悬停/键盘聚焦约 320ms 播放静音预览，新 4 部静态海报）→ **片单/3D 木架「帧藏」**（12 册影册）→ **选片助手**（本地智能推荐 / DeepSeek 智能推荐，按真实模式标注）→ **影院**（区域 chips + 地图 + 影院纸卡）。会员登录后，整套界面会按等级换肤（VIP 钻石银白蓝金 / 学生绿色青春五彩花海），银幕与下方文案也随主题变化。
- **选片**：类型筛选；影片档案（剧情、导演/主演、评分、影评、AI 影评速写、7 天场次）；票根/节目单排版；英文艺术字副题。
- **选座**：真实座位图（排/列/过道/银幕/PRIME/已售/锁定），单笔 1–8 座；PRIME +¥12；登录用户可见会员等级与预计优惠（下单后以服务端 `subtotal/discountAmount/totalAmount` 为准）。
- **锁座与支付**：登录后锁座（默认 10 分钟倒计时）→ 钱包支付（只扣实付 `total_amount`）→ 进入 **待出票** → 「立即出票」→ **已出票**；余额不足/超时/被抢/非本人出票均有明确反馈。
- **3D 电子票**：票夹/成功页展示 3D 票面（按标准/VIP/学生三主题），含片名、时间、影院·厅、座位、票号、序列号、条码、状态章、等级章、优惠明细（原价/优惠/实付）与票根；**仅已出票且有效显示真实二维码**；已核销/已作废/已退款/已取消/已过期显示状态章与占位。
- **票夹**：待支付（倒计时 + 继续支付 + 取消）；待出票（立即出票）；已出票（二维码/票号/座位）；已退款/已取消/已过期（灰化 3D 票 + 状态章）；钱包流水（含 `MEMBERSHIP` -¥99 会员年费）；**资料卡更换头像/恢复默认**。
- **会员中心**：当前等级卡（等级、到期、折扣、学校/学号）→ 三档对比 → 开通/续费 VIP（¥99，钱包模拟支付，确认 + 错误内联）→ 学生认证表单（诚实声明）→ 恢复标准（危险确认）；成功后主题、头部徽标、会员卡、票面即时切换。
- **影评**：登录后 1–5 星 + ≤500 字；买过票自动带「已购票」标记；每人每片一条、可修改；上传头像后评价处同步显示头像。
- **选片助手「阿幕」**：自然语言说心情/同行人/时长，返回 1–3 部真实影片与真实可售场次 + 理由 + 追问；无 Key 时本地引擎，界面如实标识 **DeepSeek 智能推荐 / 本地智能推荐**。
- **AI 影评速写**：仅基于该片已发布影评提炼 summary/pros/cons/mood/idealFor；无影评明确提示；LLM 可用时同样受服务端校验/降级保护。
- **悬停与动效**：影片预览、HoverFx 3D 倾斜/浮起/粒子、3D 票 tilt/高光跟随；`prefers-reduced-motion` 与触屏自动降级；Hero 新银幕默认静音循环（可暂停、可开启原声、显示时间/进度），`prefers-reduced-motion` 仅海报；换片方法见 `docs/VIDEO_INSERT_GUIDE.md`。

### 观众（Swing 桌面端 · 1.0 交付形态）

选片列表与详情、场次、座位图、锁座、钱包支付、取消、票夹、写/改影评；与 Web 共用同一 MySQL 与服务规则。2.0/3.0 未重测/未新增 Swing UI 功能（3.0 未重拍界面；新后端 `--self-test` 58/0，见 `SWING_UI.md`）。

### 管理员（Web `/admin` 与 Swing 运营台）

- **总览**：今日/累计票房、订单、票数、未来场次、入座率、会员数、7 天趋势、Top5、最近订单、即将开场。票房按实付 `total_amount` 汇总。
- **电影/影院/影厅/排片**：CRUD；同厅冲突校验、ends_at 自动计算、按厅布局生成座位；已有订单的场次不可改/删；影院数据含演示经纬度（API 与迁移已支持）。
- **订单/影票**：筛选/搜索、查看座位与电子票（含新字段 `ticketState/issuedAt/subtotal/discountAmount/memberTier`）、核销（VALID→USED）、退款；管理员可代出票（`POST /api/orders/{orderNo}/issue`，仅 PAID；幂等）。
- **AI 接入（2.0 第 6 个 tab）**：只读展示 DeepSeek 插件/provider/mode/model/plugins/Key 是否配置；「测试连接」→ `/api/admin/ai/test`；无 Key 时显示未配置/未发起真实请求；不提供写 Key 输入框。
- **地图与区域**：影院数据含 `district` 与演示坐标；重庆三家影院按江北区/渝中区/南岸区筛选并联动地图（离线 SVG 含嘉陵江与三区示意；Baidu 有 AK 时按重庆坐标渲染，无 AK 时离线示意）。
- **主题**：管理后台不渲染 Header/AppShell，**不受 VIP/学生主题影响**。

---

## 4. 关键业务、计价与并发正确性

- **座位预生成**：场次创建时按影厅布局生成 `showtime_seats`；`PRIME` 为去掉最外 25% 行列后的中心矩形，每座 +¥12（价格快照）。
- **锁座不超卖**：单个 JDBC 事务内对每座条件更新 `UPDATE showtime_seats SET status='LOCKED', order_id=?, lock_expires_at=? WHERE showtime_id=? AND seat_no=? AND (status='AVAILABLE' OR (status='LOCKED' AND lock_expires_at < ?))`；影响行数必须等于请求座位数，否则回滚 `409 SEAT_UNAVAILABLE`。
- **3.0 计价（服务端）**：事务内读取用户原始会员字段并按同一 `now` 计算有效等级；`subtotal`=各座原价之和（含 PRIME）；`totalAmount=HALF_UP(subtotal×rate,2)`（STANDARD 1.00 / VIP 0.90 / STUDENT 0.80）；`discountAmount=subtotal−totalAmount`；`discountLabel`（「VIP 会员 9 折」/「学生认证 8 折」/空串）由 `member_tier` 快照派生；`order_seats.unit_price` 保持原价；订单落库 `subtotal/discount_amount/total_amount/member_tier`。**恢复标准或会员到期不改变已下订单**；过期会员下单按 STANDARD 计价。
- **3.0 出票三态**：下单 `PENDING_PAYMENT`；支付 `payOrder` 仍生成 `tickets` 行并 `status=PAID`，但**不写 `orders.issued_at`** → `PENDING_ISSUE`（待出票）；`issueOrder` 在订单行锁内 `UPDATE ... WHERE status='PAID' AND issued_at IS NULL` 写 `issued_at` → `ISSUED`（幂等；非 PAID 409；非本人 403/404；ADMIN 可代出票）；退款沿用 `total_amount`（退回实付），退款后 `REFUNDED`、票 `VOID`、`issuedAt` 保留历史。`ticketState` 由 `status + issued_at` 实时计算，不落库。
- **支付幂等**：订单 `FOR UPDATE` + 状态机 + 条件扣款 `balance >= total`（实付）+ 带前置状态的订单更新 + LOCKED→SOLD 影响行数校验；重复支付被状态拒绝。
- **退款**：仅 PAID 且距开场 ≥2h；原路退回钱包（实付金额）、票 VOID、座位释放；重复退款 409。
- **会员资金**：VIP 开通/续费在单事务内 `SELECT ... FOR UPDATE` 锁用户行 → 条件扣款 → 更新会员字段 → 写 `MEMBERSHIP` 流水（-99.00，note「VIP 会员年费（365 天）」，order_id NULL）；余额不足 400 `WALLET_INSUFFICIENT`（details required/balance/shortfall）；并发开通只成功一次（JUnit 2 并发 → 1×200 + 1×400）；年费不退；`DELETE /api/member` 幂等。
- **权限**：订单 owner 校验；管理写操作 Service 层再次校验 ADMIN；不是只靠前端隐藏按钮；`/api/member*` 与 `issue` 全部需登录（未登录 401）。
- **安全**：PBKDF2-HMAC-SHA256 120,000 次迭代 + 16B 随机盐；会话 token 只存 SHA-256；HttpOnly、SameSite=Lax Cookie；SQL 全参数化；金额服务端计算；错误不暴露栈；AI 不参与定价/库存/支付；**Key/AK 不入库、不日志、不回显**。
- **3.0 新增数据约束**：`users`：`member_tier`（CHECK）、`member_expires_at`、`member_since`、`student_school`、`student_no`；`orders`：`subtotal`、`discount_amount`、`member_tier`（CHECK）、`issued_at`；`wallet_transactions` CHECK 增加 `MEMBERSHIP`；**有意不加** `orders` 金额 CHECK（为兼容旧 jar；金额不变量由服务端 + JUnit 保证）。
- **2.0 数据约束（保留）**：`users.avatar_url`（MEDIUMTEXT，可空，服务端 Data URL/魔数/400KB 校验）；`cinemas.latitude/longitude`（DECIMAL(10,7)，可空，±90/±180 校验，缺省保留原值）。

> **并发/安全证据**：1.0 `docs/evidence/API_CONCURRENCY.json`（80/80，00:55）与 2.0 `API_CONCURRENCY_V2.json`（80/80，03:24，6.657s）保留归档；**3.0 已在 3.0 最终 jar 的独立临时实例 + 独立库 `cinemora_apiv3` 上重跑同一套 80 条断言：`docs/evidence/API_CONCURRENCY_V3.json`（80/80，04:46:35–41，6.234s）**；结果与时间见 [§9](#9-测试与验收)。新增会员/出票接口不在 80 条旧断言内，由 JUnit 新增 8 项（`MemberAndTicketFlowTest` 7、`DatabaseMigrationTest` +1）与 QA v3 覆盖。

---

## 5. AI 能力、DeepSeek 插件与提示词工程

- **插件架构**：`AiProvider` SPI + `DeepSeekProvider`（`META-INF/services/com.cinemora.ai.spi.AiProvider`，ServiceLoader 发现，fat jar 已验证）；复用 `OpenAiCompatibleClient`。
- **可配置、可降级、可审计**：
  - 有 Key：`/api/ai/status` → `provider:"deepseek"`, `mode:"LLM"`, `configured:true`；选片/影评走 DeepSeek；输出仍受 grounding + 服务端 JSON/白名单/场次校验，失败/无效/超时自动回退 `CURATOR`。
  - 无 Key：`provider:"local"`, `mode:"CURATOR"`, `configured:false`, `plugins` 含 `deepseek/false`；不发起外部请求；管理端 `/api/admin/ai/test` 返回 200 `{ok:false, notConfigured:true, ...}`。
- **管理端**：`/admin → AI 接入` 展示状态并测试连接；**不提供 Key 存库**；Key 只读环境变量并重启生效。
- **提示词工程包**：`docs/prompt-engineering/` 01–05 + README（1.0 canonical，哈希不变）；2.0 增补 `06-v2-product-and-copy-principles.md`；3.0 增补 `07-v3-ticket-and-membership-copy.md`；系统提示词与后端 `resources/ai/*` 保持原样。
- **诚实边界**：本次无真实 DeepSeek Key，未真实调用 DeepSeek；LLM 路径仅由本地 mock HTTP server + JUnit 验证；提示词包 04 的 23 个 T/R 评测用例仍未对真实模型执行。配置真实 Key 后需重新评测并如实记录。
- **AI 影评速写**：仍只基于该片已发布影评（最多 20 条）；0 条 → `409 NO_REVIEWS`；不编造观点。

> 完整说明：[docs/AI_AND_MAP_INTEGRATION.md](docs/AI_AND_MAP_INTEGRATION.md) · 提示词包：[docs/prompt-engineering/README.md](docs/prompt-engineering/README.md)

---

## 6. 2.0 视觉：悬停预览、头像与电影感（保留）

- **设计**：墨绿丝绒 `#0F1512`、暖纸 `#F3E9D2`、黄铜 `#E3B266`、朱砂 `#D9553B`、丝绒红 `#5A2024`、鼠尾草绿 `#7E9A86`；Noto Serif SC Variable（中文标题）+ Cormorant Garamond（英文艺术字）+ Pinyon Script（手写英文）+ Manrope（UI/数字），全部本地 `@fontsource` 打包。3.0 的 VIP/学生主题在其上覆盖颜色令牌，STANDARD 保持本风格。
- **去模板化**：导航无编号；移除全大写等宽英文眉题；用中文业务标题 + 少量艺术字副题；服务承诺条与今日热映滚动条让首页先讲业务；`UX_V2.md` 有完整 before/after。
- **3D 木架「帧藏」**：Three.js 实时场景：胡桃木书架、8 本硬壳影册、黄铜胶片盘、暖光、浮尘；拖拽/点击/键盘/时间轴；WebGL 不可用降级为封面轨道；`prefers-reduced-motion` 关闭待机摆动。
- **悬停预览**：8 段 480×720 / 24fps / 4.0s / H.264 High@3.1 / yuv420p / 无音轨 / faststart；总计 1.49MB；per-film 18/18、aggregate 16/16；**程序化动态海报/概念预览，非电影片段、非外部 AI 视频模型**；替换/重生成见 [VIDEO_INSERT_GUIDE 第 8 节](docs/VIDEO_INSERT_GUIDE.md) 与 [PREVIEWS.md](docs/redesign/PREVIEWS.md)。2.0 QA 已实测鼠标悬停与键盘聚焦（F10b 修复复验）。
- **HoverFx**：`data-hoverfx="lift|tilt"` 全局委托；细指针 + 非 reduced-motion 才启用；3D 透视、`--shadow-fx`、暖金/纸尘粒子上限 44（3.0 主题下改为星芒/花瓣并同样受 reduced-motion 约束）；触屏与 reduced-motion 全关。
- **Hero 银幕视频（4.0 当前）**：暗场 20:9 银幕 + 四片片单。01《风穿过麦田》54.6s、1600×720、30fps、含原声，MP4 12.83MiB + WebM 8.76MiB；02《月背回声》28.5s 动作动画、含原声，MP4 9,673,673 B + WebM 9,126,655 B，源素材含生成工具标识（页面明示）；03《山海之间》18.3s 草甸/海湾/云海动画、1280×576，MP4 4,297,588 B + WebM 3,318,183 B；04《白昼失眠》28.2s 花海/灯市动画、1280×576，MP4 5,178,331 B + WebM 4,529,836 B；03/04 为用户新提供的动画素材、页面 note 明示。默认静音自动播放、单段不循环，可暂停/开启原声，显示时间与进度；点击片单切换/重播，播完按 01→02→03→04→01 自动换卷；reduced-motion 仅当前片 poster（片单仍可切海报）；Range 206；四份 manifest 各 12/12。3.0 的 8s「琥珀放映室」程序化循环已归档为 legacy（旧 manifest 16/16），不再作为当前 Hero。
- **头像**：票夹上传/恢复默认；`PUT/DELETE /api/me/avatar`；256×256 JPEG（quality 0.82）；全站同步显示。
- **真实截图**：4.0 → `docs/screenshots-v4/`（QA v4，含新银幕 Hero 桌面/移动/原声或暂停、NowShowing 印章与提示、VIP/学生首页主题及回归）；3.0 → `docs/screenshots-v3/`（历史）；2.0 → `docs/screenshots-v2/`（历史/保留）；1.0 → `docs/screenshots/`（历史）。

---

## 7. 3.0：真实感 3D 票、三态与 VIP / 学生会员

### 7.1 3D 票

- **九层结构**（下→上）：地面投影 → 金属厚度底层 → 正面渐变 → 6–7 张纹理叠加 → 渐隐/团花/齿孔/压印 → 随指针高光/镭射层 → 文字信息层 → 状态章/等级章 → 右侧票根（手写提示/条码/序列号/齿孔）。
- **三等级三主题**：
  - **STANDARD**：暖纸 `#f8f1e0→#ead9ba` + 墨绿带 `#172b21` + 黄铜边/朱砂章；`guilloche/clouds/stars/foil`；票根 `Admit One`。
  - **VIP**：午夜蓝 `#040818→#0a1530→#14294c→#040813` + 铂金银白 `#eef4ff` + 冰蓝 `#b4d4ff` + 香槟金 `#f2d9a8`；`stars/clouds/diamond-lattice/guilloche/foil`；`VIP MEMBER`。
  - **STUDENT**：奶油绿 `#f3fde9→#c4efd2→#c9f2ea` + 草绿带 `#1f8755→#33a36a→#55bd84` + 花海粉/明黄/天蓝/薰衣草/奶白；`clouds/flowers/petals/foil`；`Student Pass`。
- **动态 3D**：复用 HoverFx 的 `--fx-rx/--fx-ry/--fx-mx/--fx-my`；`perspective(900px)` 倾斜、高光/箔面背景随指针移动、投影联动；静置也有厚边/投影/压印；触屏与 reduced-motion 静止但保留层次。
- **二维码**：仅 `ticketState=ISSUED` 且票 `VALID` 时渲染真实二维码（`.ticket__qr`）；待支付/待出票/已核销/已作废/已退款/已取消/已过期用 `.ticket__qr-placeholder`。
- **纹理**：7 张原创透明 RGBA PNG（`stars` 1200×800、`clouds` 1200×800、`guilloche` 1000×640、`diamond-lattice` 1200×800、`flowers` 1200×800、`petals` 1200×800、`foil` 1000×640），合计 **2,087,764 B**，单文件 57,796–394,962 B；`public` 与 `dist` 逐字节一致；`tools/media/tickets/render_ticket_textures.py`（Pillow + numpy、固定种子、无外部素材）；manifest `docs/media/ticket-textures-manifest.json` **12/12** 通过；联系表 `docs/media/ticket-textures-preview.jpg`；说明 `docs/media/TICKET_TEXTURES.md`。

### 7.2 三态与接口

| 状态 | 条件 | 票面 | 二维码 |
|---|---|---|---|
| 待支付 `PENDING_PAYMENT` | 锁座后、未支付 | 待支付章 + 倒计时 + 应付/优惠明细 | 占位 |
| 待出票 `PENDING_ISSUE` | 已支付、`issued_at IS NULL`（票行已生成） | 支付成功，待出票；「立即出票」按钮 | 占位 |
| 已出票 `ISSUED` | 已支付、`issued_at` 非空 | 已出票章、票号、可入场提示 | **真实二维码** |
| 其他 | CANCELLED / REFUNDED / EXPIRED / USED / VOID | 对应状态章，灰化/占位 | 占位，不可复用 |

- `POST /api/orders/{orderNo}/issue`：登录（本人或 ADMIN）；仅 PAID；幂等（已出票再调 200 同一订单）；非 PAID → 409 `ORDER_STATE_INVALID`；非本人 403 / 不存在 404 / 未登录 401。
- 迁移回填：旧 `PAID`/`REFUNDED` → `issued_at=COALESCE(paid_at, created_at)`（视为已出票）；旧订单 `subtotal=total_amount`、`discount_amount=0`、`member_tier='STANDARD'`；只认 `subtotal=0` 旧行，3.0 新待出票订单（`subtotal>0`、`issued_at NULL`）重启不被误改；旧 jar 迁移后新建订单（`subtotal=0`）下次启动自愈回填。

### 7.3 会员、折扣与主题

| 等级 | 折扣 | 价格/有效期 | 认证/开通 | 界面主题 |
|---|---:|---|---|---|
| STANDARD | 1.00 | ¥0 | 默认/恢复标准 | 2.0 墨绿丝绒 + 暖纸 + 朱砂 + 黄铜 |
| VIP | **0.90（9 折）** | **¥99.00 / 365 天**（钱包模拟支付，续费顺延，年费不退） | `POST /api/member/vip`；余额不足 400 `WALLET_INSUFFICIENT` | **钻石银白蓝金**（午夜蓝、铂金银白、冰蓝、香槟金；星芒/钻面） |
| STUDENT | **0.80（8 折）** | ¥0 / 365 天 | `POST /api/member/student`：学校 2–40、姓名 2–20、学号 6–24；**课程演示：格式校验自动通过，不接学信网**；`realName` 不落库；有效 VIP 期间 409 `VIP_ACTIVE` | **绿色青春五彩花海**（草绿/薄荷 + 花海粉/明黄/天蓝/薰衣草/奶白；花瓣/彩虹箔） |

- 其他接口：`GET /api/member`（user/membership/tiers/vipPrice）、`DELETE /api/member`（恢复标准，不退费，清空到期/学校/学号，幂等）；`/api/config` 追加 `memberDiscounts:{"VIP":0.9,"STUDENT":0.8}`、`vipPrice:99.00`。
- 计价样例（JUnit）：学生 `78.66 → −15.73 → 62.93`（标准 33.33 + PRIME 45.33）；VIP `66.66 → 59.99`；VIP `10.05 → 9.05`（HALF_UP）；学生 `66.66 → 53.33`、`33.34 → 26.67`。
- 主题：Header 写入 `document.documentElement.dataset.member`；`member-themes.css` 覆盖令牌与 `.app-shell` 组件（导航/按钮/页脚/票夹/会员卡/票面）；**`/admin` 不渲染 Header/AppShell，不受主题影响**；纹理/样式缺失有 CSS 渐变兜底；`prefers-reduced-motion` 关闭漂浮/高光跟随/倾斜。
- 会员中心（`MemberPanel`）文案与交互见 [UX_V3 §6](docs/redesign/UX_V3.md)；学生表单固定声明「课程演示：学生认证为格式校验自动通过，不接学信网；仅用于本项目折扣演示」。
- **边界**：VIP 年费为钱包模拟支付（非真实网关；到期不自动续费、不退费）；学生认证为演示、非权威认证；会员权益只实现折扣、专属主题/票面与会员卡——**没有**优先购票/专属客服/积分/升级礼包。

---

## 8. 目录结构

```text
cinemora/
├─ frontend/                    React 18 + TS + Vite + Three.js；4.0 宽银幕 Hero + 3.0 Ticket3D/MemberPanel/主题 + 2.0 新视觉/预览/HoverFx/头像/地图/AI 接入
│  ├─ public/media/             海报、Hero 视频、previews/*.mp4、tickets/*.png、logo、分享封面
│  └─ src/                      components / pages / admin / context / three / styles / config / lib
├─ backend/                     Maven：Java 17 + JDBC REST + Swing 桌面端 + DeepSeek SPI + 百度代理 + 会员/出票
│  ├─ src/main/java/com/cinemora/{ai,geo,service,dao,web,desktop,...}
│  ├─ src/main/resources/{db,ai,META-INF/services}
│  └─ src/test/java/            12 个执行测试类（78 项）+ 夹具
├─ sql/                         01_schema.sql（12 表 / 143 列 / 28 CHECK）· 02_seed.sql（含演示坐标）
├─ scripts/                     一键启动、停止、构建、本机工具链配置
├─ tools/
│  ├─ media/motion/             Hero 两段新片转码/manifest（prepare_hero_film.py、prepare_hero_film2.py）+ 3.0 琥珀循环历史脚本 + 8 段影片预览生成脚本
│  ├─ media/tickets/            7 张票面纹理的离线生成脚本（Pillow + numpy）
│  ├─ qa/                       1.0/2.0/3.0/4.0 API 并发与 E2E 脚本、证据
│  ├─ docs/                     课程文档/PPT/图表生成与重开校验
│  └─ package_release.py        交付打包（含预构建 jar 与 dist）
├─ docs/
│  ├─ deliverables/             00–06 + README + assets（4.0 最终课程材料）
│  ├─ redesign/                 DESIGN_BRIEF · PREVIEWS · UX_V2 · UX_V3 · UX_V4 · V3_TICKET_MEMBER_BRIEF · V3_BUILD_READY · V4_BUILD_READY
│  ├─ evidence/                 V4_E2E_RESULTS.json / QA_REPORT_V4.md（4.0）+ V3/API_V3/2.0/1.0 历史证据
│  ├─ screenshots-v4/           4.0 真实截图 + INDEX.md（主视觉）
│  ├─ screenshots-v3/           3.0 真实截图 + INDEX.md（历史）
│  ├─ screenshots-v2/           2.0 真实截图 + INDEX.md（历史/保留）
│  ├─ screenshots/              1.0 历史截图（21 张）
│  ├─ media/                    12 张海报与 posters-preview-12、4.0 两段 hero-film/manifest 与联系表、3.0 hero-loop-manifest（legacy）、previews-manifest、ticket-textures-manifest/预览图
│  ├─ prompt-engineering/       01–05 canonical + 06 2.0 增补 + 07 3.0 增补 + README
│  ├─ architecture/ · product/
│  ├─ AI_AND_MAP_INTEGRATION.md
│  └─ VIDEO_INSERT_GUIDE.md
├─ logs/                        关键执行日志（mvn-test、API/E2E、Swing、V4 QA、3.0/4.0 媒体校验等）
├─ README.md · .env.example
```

---

## 9. 测试与验收

### 4.0 当前状态（以真实执行文件为准）

- **JUnit 78/78 通过**（`logs/mvn-test-backend-v4.log`，2026-12-28 23:00:43，3:05，BUILD SUCCESS）：2.0 的 70 项 + 3.0 的 8 项保持不变；4.0 增加演示充值、`TOPUP` CHECK 与时间敏感断言修正；城市改重庆后 `DatabaseMigrationTest` 校验三家示范影院迁移（含新坐标/三区，旧库自定义影院保留临川），`AvatarAndGeoApiTest`/`BaiduMapClientTest`/`TestCatalog` 同步重庆坐标/区域/城市；学生测试样例改为「山城大学」。78 项计数不变。
- **构建与服务**：最终 `backend/target/cinemora-server.jar` 6,095,317 B @ 2026-12-28 23:01:35，SHA-256 `4782BD900925BBB256488FB95529467DD22BABE0C801F0CF1C5BFE7F5E1B6687`（v4.2：3.0 业务内核 + 12 片/旧库补片/补排片 + 充值 TOPUP/旧库 CHECK 迁移 + 重庆影院迁移 + AI 提示词）；`frontend/dist` 最终构建 **2026-12-28 23:01:00**（`assets/index-CFczaJFb.js` 270,826 B、`assets/index-D-ybeEML.css` 486,555 B；四片银幕 + 花海/星空 + 流动玻璃 + 书册翻转 + 重庆地图 + VIP 星空 + 票面细化 + 充值面板）。8080 PID 15004 / 18080 PID 4340（见 `logs/*.pid`）使用 v4.2 jar，`/api/health` 200；`docs/redesign/V4_BUILD_READY` 与 dist/index.html 一致。
- **数据库**：结构仍为 **12 表 / 143 列 / 18 外键 / 28 CHECK / 45 索引**；`wallet_transactions.ck_wallet_type` 子句加 `TOPUP`（旧库幂等迁移）；`cinemas_chongqing.sql` 在启动时把三个旧城市演示影院更新为重庆三区/新地址/新坐标，只在 `city <> '重庆'` 时执行，因此管理员自定义影院与后续坐标维护不会被覆盖；demo/QA 启动日志均 `rows=3`。旧库数据 12 片/24 条种子影评（QA 含历史 28 条），加映片/补排片 133 场。
- **API 回归（最终 jar）**：同一套 80 条在独立临时实例 18082 + 隔离库 `cinemora_apiv4` 重跑：**80/80 PASS**（`docs/evidence/API_CONCURRENCY_V4.json` / `.md`、`logs/api-concurrency-v4.log`；2026-12-28 23:12:23–23:12:31，8.467s；smoke 6 / auth 8 / race20 11 / doublePay 20 / authz 9 / security 26）。20 并发同座 **1×201 + 19×409**（成功订单 `CM202612286F7B615AE15C2501`），avg 564.4ms / p95 713.9ms；并发双支付订单 `CM20261228C964F85F9BED8B5C`（¥62）**1×200 + 1×409**，余额 200→138，paymentTxnCount 1，退款恢复；越权 9/9、安全 26/26；测试后已停止临时实例并删除该库。新增充值接口不在这 80 条内，由 JUnit 与专项 E01–E05 覆盖。
- **浏览器 E2E（主套件）**：**59/59 PASS**（`docs/evidence/V4_E2E_RESULTS.json`，`tools/qa/logs/v4-e2e-run11.log`，2026-12-28 23:06:14–23:12:05，**350.865s**）：ENV 2 + H 7 + N 2 + A 8 + B 11 + C 10 + D 4 + E 2 + F 12 + G 1 = 59；未豁免 console 0、网络失败 0、HTTP 4xx-5xx 0（预期负向 400×1 及对应资源错误×1 单列；`benignAbortedMedia` 85）。H01 的 CSS 淡入末端 `opacity=0.999999` 已按 >0.99 容差；ENV01 媒体计数为 16；H07 验证四片切换、月背播完自动换到 03 山海之间、tab-2 重播；F07 改用渝中区/重庆地图；P0/P1/P2=0，2 条 P3（h1 排版空格、待支付卡 861 需轻滚）。
- **追加需求专项**：**27/27 PASS**（`docs/evidence/V4_FEATURES_RESULTS.json`、`tools/qa/logs/v4-features-e2e.log`，2026-12-28 23:02–23:05，209.2s；console/网络/HTTP 0）：D01–D10 昼夜/四片/图案/字体；B01–B05 黄金观影区（本次选中 F7/F8）；C01–C02 加入日历；**C03 票面双线框/箔光**；E01–E05 演示充值（¥200 微信→余额 ¥400、UI/API 同步、拒绝 123/BITCOIN/匿名、移动端再充 ¥50→¥450）；**F01 书册翻转后进入详情**、**F02 重庆地图/三区/坐标**、**F03 VIP 璀璨星空**、**F04 流动玻璃/整体动态 + reduced-motion**。主套件 15 张 + 专项 17 张 = **32 张真实截图**（`docs/screenshots-v4/` + INDEX + contact-sheet.jpg）。
- **四片动画与来源**：01 风穿过麦田 54.6s、02 月背回声 28.5s、03 山海之间 18.3s、04 白昼失眠 28.2s；四份 hero manifest 各 12/12（`hero-film-manifest.json`、`hero-film-2-manifest.json`、`hero-film-3-manifest.json`、`hero-film-4-manifest.json`）。两段新素材用户提供、不随包分发；03/04 源格式标签含 DreaminaMetaInfo / LvMetaInfo，抽样帧未见明显画面水印，页面 note 写「用户提供动画素材」；02 源画面自带生成工具标识并在页面明示。全部不是正片、无字幕；单段不循环，四片循环自动换卷。
- **Swing**：较早 v4 后端上 `--self-test` **58/0**（`logs/swing-selftest-v4.log`，2026-12-28 11:56:58）；本轮未改 Swing、未在其上重跑；Swing 仍为 1.0 界面（未移植 Web 4.0 新功能；`AdminView`/`DesktopSelfTest` 默认城市字样已同步重庆）。
- **无真实 Key/AK、无真实支付/身份库**：DeepSeek `provider=local`/`mode=CURATOR`；百度 `geoProvider=offline`；充值、VIP 年费、购票均为钱包模拟入账/扣款；学生认证为格式校验演示；未调用真实上游/支付网关/学信网。充值面板明确「仅演示 / 不连接支付宝、微信或银行 / 不产生真实扣款」。

### 复现命令

```powershell
# 后端全套测试（独立测试库；4.0 预期 78/78；约 3 分钟）
cd backend
$env:JAVA_HOME="D:\Deepseek工作区\.tools\jdk17"
$env:CINEMORA_DB_PORT="3307"; $env:CINEMORA_DB_USER="root"; $env:CINEMORA_DB_PASSWORD=""
& "D:\Deepseek工作区\.tools\maven\bin\mvn.cmd" -s settings.xml "-Dmaven.repo.local=target/m2repo" test

# 前端类型检查/构建（静态 dist 由 8080/18080 直接读取）
cd ..\frontend
& "C:\Program Files\nodejs\npm.cmd" run typecheck
& "C:\Program Files\nodejs\npm.cmd" run build

# 4.0 主 E2E（tools/qa，独立 18080/cinemora_qa；约 8 分钟）
cd ..\tools\qa
node v4-e2e.cjs

# 4.0 专项（昼夜/四片/图案/黄金选座/日历/充值；约 95 秒）
node v4-features-e2e.cjs

# 新动画媒体清单校验（03/04）
cd ..\..
python tools\media\motion\prepare_hero_films_v42.py --mode verify --film all
```

验收阅读顺序：`docs/evidence/QA_REPORT_V4.md` → `V4_E2E_RESULTS.json` → `V4_FEATURES_RESULTS.json` → `docs/screenshots-v4/INDEX.md` → `docs/redesign/V4_BUILD_READY` → 课程文档 `docs/deliverables/03_测试用例与测试记录.docx`。历史：`QA_REPORT_V3.md` / `QA_REPORT_V2.md` / `QA_REPORT.md` / `SWING_UI.md`。

### 2.0 / 1.0 归档证据（保留，不混写）

| 证据 | 结果 | 位置 |
|---|---|---|
| 2.0 JUnit | 70/70（11 个测试类；39 旧 + 31 新） | `logs/mvn-test-backend-v2.log`；本 README 历史版本；03 文档 |
| 2.0 API 回归 | 80/80（03:24，6.657s；20 并发 1×201+19×409，avg 454ms/p95 607.5ms） | `docs/evidence/API_CONCURRENCY_V2.json` / `.md` |
| 2.0 浏览器 E2E | 41/41（run2 40/40 + 最终构建 F10b 键盘预览 1/1；23 张截图；无 P0/P1/P2） | `V2_E2E_RESULTS.json`；`QA_REPORT_V2.md`；`docs/screenshots-v2/` |
| 2.0 数据 | 12 表 / 134 列 / 18 FK / 26 CHECK / 45 索引；三库迁移 | `backend/VERIFICATION.md §8` |
| 2.0 媒体 | 预览 8 段（1,489,863 B；per-film 18/18、aggregate 16/16）；票面纹理 7 张（2,087,764 B；12/12） | `docs/media/previews-manifest.json`；`ticket-textures-manifest.json` |
| 1.0 | API 80/80（00:55）；E2E 24/24；JUnit 39/39；Swing 58/0；21 张截图 | `docs/evidence/API_CONCURRENCY.*` 等 |


---

## 10. 已知边界与后续演进

- **会员与认证是模拟/演示**：VIP 年费走钱包模拟支付（无真实支付网关、不退费、不自动续费）；学生认证仅格式校验自动通过，不接学信网/权威身份库，`realName` 不落库；不得对外称“已真实支付/已实名认证”。到期读取时计算（无定时任务）；没有优惠券、积分、升级礼包、优先购票、专属客服等未实现权益。
- **3D 票是拟真**：纯 DOM/CSS + 程序化纹理，不是图片/视频冒充 3D；纹理为装饰性元素，非真实防伪；不保证所有浏览器像素一致（未做 Safari/Firefox/真机触屏验证，以 QA v4 报告为准）。
- **无真实凭据**：DeepSeek Key 与百度地图 AK 均未配置；真实 LLM 输出质量/配额、真实百度地图渲染/配额/地址真实性未验证；带凭据路径仅本地 mock。上线前需补真实连通性、限流、审计、计费与隐私评估。
- **预览是概念预览**：8 段短片为离线程序化动态海报，不是电影正片片段；没有音轨、没有 WebM 回退；后续可替换为正式预告/授权素材（见 VIDEO_INSERT_GUIDE 第 8 节）。
- **头像**：服务端不解析宽高（由前端裁方 256×256）；仅支持 jpeg/png/webp Data URL，≤400KB；不做图像审核/压缩转码/CDN。
- **地图**：坐标是重庆虚构城市的**演示坐标**（取重庆两江/渝中/南岸一带），不是真实门店地址；无 AK 时为离线示意图；BMapGL 失败/超时自动降级；未做逆地理编码/缓存。
- **后台与桌面**：管理后台未换肤、CRUD 写入/核销/退款 UI 自动化覆盖以 QA v4 报告为准；Swing 仍 1.0 形态（v4 后端 `--self-test` 58/0，`logs/swing-selftest-v4.log`），未运行 Swing GUI 自动化。
- **目标追加验证边界**：F01 通过书架视图 Enter 键验证翻书与打开详情，3D 点击共用 `openFilm` 但未做画布逐像素命中自动化；触摸屏/真机书册命中未测；F03 VIP 星空/F04 流动玻璃仅做计算样式与截图核对，未做 GPU 帧率/性能/对比度工具审计；C03 票面细化是视觉边框与箔光，不影响业务信息，不构成真实防伪。
- **验证边界**：4.0 E2E 以 QA v4 最终报告为准（`QA_REPORT_V4.md` / `V4_E2E_RESULTS.json`；四片切换/换卷 + 12 片/加映片 + 日场/夜场 + 图案 + 目标追加项 + 3.0 功能回归；未覆盖边界见报告）；API V4 已在最终 jar 上重跑 80/80（独立库）；未做容量/长稳压测、跨浏览器矩阵、完整 WCAG 审计、MySQL 5.7 兼容；旧 jar/新 schema 共存仅由设计保障与迁移实测佐证，未做旧/新 jar 并行压测；充值渠道为课程演示、非真实支付。
- **Hero 素材与版权/标识**：两段银幕视频为用户提供，不是本项目/AI 生成；02 源素材自带生成工具标识，页面明示、视频保留原样，项目不声称任何合作；若用于公开发布需由使用者自行确认素材授权与合规性；本项目只对自制海报/预览/纹理声明原创程序化生成。
- **后续**：真实支付网关与退款对账 → 真实身份认证/学籍核验（如产品化）→ 会员权益体系（积分/优惠券/续费提醒）→ 3D 票无障碍/触屏/跨浏览器 → 真实 DeepSeek/百度接入与评测 → CI 回归与压测。

---

## 11. 课程材料、原创性与 AI 使用声明

- **课程材料**：`docs/deliverables/`（00 指南、01 需求、02 数据库、03 测试、04 AI 使用记录、05 总结、06 答辩 PPT、README）。**身份信息（学号/姓名/班级/指导教师/日期）与签名仍为 `（请填写）`/留空**，提交前由本人核对填写。
- **AI 使用如实记录**：见 `docs/deliverables/04_AI使用记录表.docx`。4.0 轮次新增：用户提供两段银幕视频（项目仅转码/海报/控件/多片切换界面，未用 AI 视频模型生成；02 源素材含生成工具标识并已明示）、4 部原创加映片与 4 张程序化加映海报（无外部素材/AI 图像模型）、旧库幂等入库/补排片、QA v4/文档/PPT 更新；3.0 轮次记录（真实感 3D 票面与 7 张程序化纹理、三态出票、VIP/学生认证与折扣、两套会员主题）保留。**纹理由 Pillow/numpy 程序化生成，无外部素材**；**未调用真实外部 LLM、未调用外部视频模型、未代签**；真实 DeepSeek/百度调用未发生（本地 mock）；无真实支付、无学信网/权威身份库调用。
- **原创性与第三方**：
  - 片目、影人、影院、影评、品牌与文案均为原创虚构；8 部主展海报与 4 张 4.0 加映海报、8 段悬停预览、7 张票面纹理为项目内程序化生成（无外部素材/AI 图像或视频模型）；**两段 Hero 视频由用户提供**（非项目/AI 生成，02 含源素材自带的生成工具标识），项目仅做网页转码/海报/控件/界面；3D 票为原创 DOM/CSS 实现；**未使用外部版权素材/票样**（用户提供的银幕视频除外，其授权由使用者自行确认）。
  - 2.0 视觉方向为“有节目单的电影院”，3.0 的 VIP/学生主题为原创设计：VIP 钻石银白蓝金、学生绿色青春五彩花海；页面结构、文案与交互为原创实现。
  - 字体：Noto Serif SC Variable、Instrument Serif、Manrope、Cormorant Garamond、Pinyon Script 经 `@fontsource` 本地打包，遵循各自 OFL 许可。
  - 地图与 AI：百度地图 JS API 仅在配置 AK 后由浏览器加载；DeepSeek 仅在配置 Key 后由后端调用；本次均未实际调用。其它依赖（React、Three.js、Vite、Lucide、qrcode、FlatLaf、MySQL Connector/J、JUnit）遵循各自许可证。
- **压缩包命名**：`软件开发项目实训（一）+学号+姓名.zip`；若平台限制约 100MB，使用同目录轻量版（省略公开媒体副本与旧截图原图等，文档/PPT 内嵌图与运行所需 dist 完整）；**本交付包由 `tools/package_release.py` 生成，包含预构建 `backend/target/cinemora-server.jar`（仅此一个构建文件）与 `frontend/dist`，便于免构建启动**。

---

**今晚，看一场好电影。**  
*SEE YOU IN THE DARK.* — CINEMORA 幕光 4.0 · 2026 冬季影展 · 重庆

---

## 数据库设计图（E-R 结构图与逻辑设计图）

数据库设计资料新增于 `cinemora-database-design/` 目录（MySQL 8.0 实测库 `cinemora`：12 表 / 144 列 / 18 外键 / 28 CHECK / 45 索引）：

- **E-R 结构图（Chen 表示法：矩形实体 / 椭圆属性 / 菱形联系 / 1·N 基数）**：[PNG](cinemora-database-design/diagrams/CINEMORA-数据库E-R结构图.png) · [PDF(A2 单页)](cinemora-database-design/diagrams/CINEMORA-数据库E-R结构图.pdf) · [SVG](cinemora-database-design/diagrams/CINEMORA-数据库E-R结构图.svg)
- **逻辑设计图（12 表 / 144 列 / PK·FK·UQ·NULL / 18 条外键乌鸦脚）**：[PNG](cinemora-database-design/diagrams/CINEMORA-数据库逻辑设计图.png) · [PDF(A2 单页)](cinemora-database-design/diagrams/CINEMORA-数据库逻辑设计图.pdf) · [SVG](cinemora-database-design/diagrams/CINEMORA-数据库逻辑设计图.svg)
- **说明与关系模式文本版**：[数据库设计图-说明.md](cinemora-database-design/docs/数据库设计图-说明.md) · **元数据/DDL**：[cinemora_schema.json](cinemora-database-design/schema/cinemora_schema.json) · [cinemora_schema.sql](cinemora-database-design/schema/cinemora_schema.sql) · **子目录 README**：[cinemora-database-design/README.md](cinemora-database-design/README.md)

![数据库 E-R 结构图](cinemora-database-design/previews/预览-E-R结构图.jpg)

![数据库逻辑设计图](cinemora-database-design/previews/预览-逻辑设计图.jpg)
