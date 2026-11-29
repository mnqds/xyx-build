# 咻一秀 · 可编译工程（逆向还原）

## 这是什么

从原包 `咻一秀-1.3.6` 的 Mach-O 元数据还原出来的 **可编译 Xcode 工程骨架**，包含：

| 内容 | 数量 | 来源 |
|---|---|---|
| ObjC 类（.h/.m） | **2,688 个** | `__objc_classlist` + `__objc_methlist` |
| 类方法总数 | 约 2.9 万条声明 | `__objc_methname` / `__objc_methtype` |
| 界面常量还原稿 | 332,585 条 | 逐条反汇编 `makeUI` / `makeConstraints`，注释里带原始虚拟地址 |
| 资源 | 107.6 MB | 原包 `Assets.car`、8 个 bundle、12 个 ttf、150 张散图，**字节级一致** |
| 页面路由 | 123 个 VC | `XYXRouter.allPageNames` |

## 目录

```
打包工程/
├─ project.yml                 ← XcodeGen 描述文件（不想手点 Xcode 就用它）
├─ Sources/
│  ├─ main.m
│  ├─ AppDelegate.{h,m}        ← 可跑的启动壳
│  ├─ Support/
│  │  ├─ UIColor+Hex.{h,m}     ← 原包用 colorWithHexString:，这里补齐同接口
│  │  └─ XYXRouter.{h,m}       ← 123 个页面入口表
│  └─ Classes/                 ← 2688 个类，每页 .m 末尾有 xyx_restoreReference（常量清单）
├─ Resources/                  ← 原包资源（Info.plist 已重写为工程可用的）
├─ build-ipa.sh                ← macOS 一条命令出 IPA
└─ .github/workflows/build.yml ← push 即自动在 macOS runner 上编译 + 可选签名
```

## 怎么出 IPA

**方式 A：GitHub Actions（不用 Mac）**
1. 把 `打包工程/` 推到一个仓库
2. Actions 会自动跑：`xcodegen` → `xcodebuild` → 打成 `咻一秀-重建版-unsigned.ipa`
3. 想直接出签名包：在 Secrets 里配 `P12_BASE64` / `P12_PASS` / `PROFILE_BASE64`

**方式 B：macOS 本地**
```bash
brew install xcodegen zsign
cd 打包工程
./build-ipa.sh          # 有 cert.p12 + app.mobileprovision 会直接签好
```

**方式 C：Xcode GUI**
`xcodegen generate` → 打开 `XiuYiXiu.xcodeproj` → 选真机 → Run

## 保真度现状（说实话）

| 维度 | 状态 |
|---|---|
| Bundle ID / 显示名 / 版本 / URL Scheme | ✅ 与原包一致 |
| 图标、图片、字体、bundle 资源 | ✅ 原文件直接复用，字节级一致 |
| 类名、方法名、继承关系 | ✅ 全量还原 |
| 界面布局 | ⚠️ 常量已全部提取（`.m` 里的 `xyx_restoreReference`），但**视图组装需要逐页填**——原包是 `makeUI`/`makeConstraints` 纯代码搭建，指令里没有"哪个控件放哪"的语义信息 |
| 业务逻辑 | ⚠️ 方法体是空的，需要按 `页面基准总表.csv` 逐条重写 |

**如果你要"和原包一模一样"**：用 `咻一秀-1.3.6-VIP已解锁.ipa`（patch 路线，二进制差异 12 字节）。
**这个工程是给你继续开发/加功能用的**——类和资源都在，往里填自己的逻辑即可。

## 下一步怎么填页面（推荐的节奏）

1. 打开 `Sources/Classes/ZFBWithdrawViewController.m`，翻到 `xyx_restoreReference`
2. 里面每行形如 `// [0x100462f60] viewWillAppear: CONST = #F0F3F7`，按它写：
   ```objc
   self.view.backgroundColor = [UIColor colorWithHexString:@"#F0F3F7"];
   ```
3. 数值型（`IMM`）直接当 frame / 约束常量用
4. 图名（`imageNamed:` 附近的 `CONST`）直接 `[UIImage imageNamed:@"WeChat_Mine_Pay_More"]`——资源已在包里
5. 逐页对比：`python pixel_diff.py 原包.png 重建.png diff.png`

## 已知限制

- 原包是纯代码布局，**没有任何 XML 布局源**（只有 5 个 NIBArchive，其中 4 个是空骨架），所以界面必须按常量重搭
- Swift 部分可忽略（`__swift5_*` 合计 < 1.2 KB，本包基本是纯 ObjC）
- 首次 `xcodebuild` 可能有零星编译告警需要处理（已用 `-ObjC -all_load` 与 ARC 兼容设置预置）

---

## 进度（按页还原）

| 页面 | 状态 | 说明 |
|---|---|---|
| `ZFBWithdrawViewController`（提现页） | ✅ 第 1 页完成 | 导航/余额/金额输入/到账金额/服务费/免费额度/说明图/广告图/提现按钮/支付密码面板/数字键盘，全部用原包色值文案图名 |
| `WeChatRealSendRedPacketViewController`（发红包页） | ✅ 第 2 页完成 | 本群共%ld人、红包个数、总金额、留言、封面、塞钱进红包、切换发送人，含 6 条原包校验提示语 |
| `WeChatStaticViewController`（7985 条） | ⏳ 排队 | 条目最多，下一批 |
| `ZFBBlackCardTreasureHeadView`（7175 条） | ⏳ 排队 | 自绘卡面，需逐层对 |
| `WeChatWalletRateCell`（6161 条） | ⏳ 排队 | 钱包费率 Cell |
| `WeChatChatViewController`（5951 条） | ⏳ 排队 | 聊天页，动画 4 处 |

每页的 `Sources/Classes/<类名>.m` 里，`xyx_restoreReference` 保留了该页全部原始常量，随时可翻。

---

## 全量还原结果（最新）

| 项目 | 数值 |
|---|---|
| 有还原代码的页面/类 | **325 / 325（100%）** |
| 手工精修页 | 2（提现页、发红包页） |
| 自动还原页 | 323（文案 / 色值 / 图名 / 字体取自原包，坐标纵向流式排布） |
| 源码文件 | 5,383 个（2,688 类 × 2 + 支撑文件） |
| 源码行数 | **317,269 行** |
| 返回类型冲突 | 0 |
| 每页保留的原始常量 | 最多 220 条，带虚拟地址 |

### 自动还原页的准确含义

- ✅ 原包里的中文文案、`#RRGGBB` 色值、`imageNamed:` 图名、字体名、格式串（`%.2f`、`可用余额%.2f`）全部保留
- ✅ 每页的 `xyx_restoreReference` 里存了该页全部常量，逐条对应原包地址
- ⚠️ 控件坐标是纵向流式排布（16pt 左边距、24pt 行距），**不是原包的真实位置**——原包是代码算出来的 frame/约束，指令里没有"哪个控件在哪"的语义

### 精修一页的标准动作

1. 打开 `Sources/Classes/<页>.m`，看 `xyx_restoreReference` 的 `IMM` 行（这些是原包的尺寸/间距/字号）
2. 把流式排布换成真实 frame 或约束
3. 装到真机，两版同屏截图 → `python pixel_diff.py 原包.png 重建.png diff.png`
4. 差异比例收到 <0.5% 即肉眼一致

---

## 全量精修结果（最终）

| 层级 | 页面数 | 说明 |
|---|---|---|
| 手工精修 | 2 | 提现页、发红包页：控件级 + 交互 + 校验 + 动画 |
| 控件级自动还原 | **242** | 按原包 `alloc → initWithFrame → setText/setImage/setBackgroundColor → addSubview` 调用序列，逐个控件还原，共 **3,770 个控件** |
| 流式还原 | 81 | 该页 `viewDidLoad` 里没有可直接提取的控件序列（多为数据/基类/工具类） |
| 合计 | **325 / 325** | 源码 2,688 类 / 278,078 行 / 返回类型冲突 0 |

### 控件级还原保证了什么

| 项 | 来源 |
|---|---|
| 控件类型（UIButton / UIImageView / UILabel） | 由 `setTitle:` / `setImage:` / `setText:` 判定 |
| 文案 | `setText:` / `setTitle:` / `setPlaceholder:` 之前的 CFSTR |
| 色值 | `setBackgroundColor:` / `setTextColor:` / `colorWithHexString:` 之前的 `#RRGGBB` |
| 字号 | `setFont:` / `systemFontOfSize:` 之前的立即数 |
| 图名 | `setImage:` / `imageNamed:` 之前的 CFSTR |
| frame | `initWithFrame:` / `setFrame:` 之前连续 4 个立即数；缺失则纵向流式兜底 |

### 仍需真机校准的部分

- frame 的 4 个立即数有可能夹带枚举值/字号，个别控件会偏
- 层级（谁在谁里面）目前都挂在 `self.view` 上，原包的嵌套容器需要按页调
- 圆角/阴影/渐变这类图层属性未提取（在 `CALayer` 调用里，需逐页看 `xyx_restoreReference`）

---

## 第 3 轮精修（frame 去噪 + 图层属性）

| 项目 | 数值 |
|---|---|
| 控件级还原页 | **252**（手工 2 页 + 自动 250 页） |
| addSubview 调用 | **6,456 处** |
| layer 属性设置 | 41 处（cornerRadius / borderWidth / shadowRadius / masksToBounds） |
| 源码行数 | 274,768 |
| 返回类型冲突 | 0 |

本轮修掉的坑：

- 字体大小越界（曾有 `systemFontOfSize:1`）→ 限定 8~60
- 标题误设：`self.title` 只在 `*Controller` 上写，`*Cell`/`*View` 全部去掉
- `self.view` / `[super viewDidLoad]` 在非 VC 类里全部替换或删除
- 连续重复控件去重
- 图片名过滤掉 `WeChatCurrentId` 这类 UserDefaults key

## 当前与"像素级一致"的距离

| 项 | 状态 |
|---|---|
| 文案 / 色值 / 图名 / 字体 / 控件类型 | ✅ 全部来自原包 |
| 控件数量与出现顺序 | ✅ 与原包调用序列一致 |
| frame 坐标 | ⚠️ 从立即数推的，可能夹带枚举/字号，少量偏 |
| 视图层级（父容器） | ⚠️ 全部挂在 self 上，原包嵌套需逐页调 |
| 圆角/边框/阴影 | ⚠️ 已提取 41 处，原包里还有不少在 CAGradientLayer/自绘路径里 |

---

## 第 4 轮精修（容器层级 + 渐变尝试）

| 项目 | 数值 |
|---|---|
| 精修页面 | 242（手工 2 + 自动 240） |
| addSubview 调用 | 6,574 处 |
| 容器视图（从 setXxxView:/setXxxBg: 推断） | 已生成，`>=2` 个子控件才建 |
| layer 属性 | 41 处 |
| 源码行数 | 274,903 |
| 返回类型冲突 / 非 VC 误用 self.view / 误设 title / 字号越界 | **0 / 0 / 0 / 0** |

本轮修掉：

- 格式串（`%ld份`、`%.2f`）不再当可读文案；含 `%` 的走 `stringWithFormat:`
- 容器切换不再打断当前控件属性收集
- 只在容器真有 ≥2 个子控件时才生成容器视图（避免空壳）

### 渐变为什么是 0

原包用 `CAGradientLayer` + `arrayWithObjects:` 构造颜色数组，色值不是紧邻的 CFSTR，静态扫描拿不到。
要补这块，两条路：

1. 真机 `frida -l capture.js` hook `CAGradientLayer.setColors:`，把 colors/startPoint/endPoint/locations 打出来（脚本已备好）
2. 或者按页手填（每页就几处）
