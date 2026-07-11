# Yoshino's CS2 Config

跨设备/跨平台黄金配置，通过 GitHub 一键部署。

## 快速部署

```bash
git clone <your-repo> cfg
# 将 yoshino/ 文件夹 + autoexec.cfg 放入：
# .../Counter-Strike Global Offensive/game/csgo/cfg/
```

进入游戏控制台：`exec autoexec`

## 核心设置

| 类别 | 值 |
|---|---|
| 游戏ID | Yoshino |
| 灵敏度 | 2.800001 (eDPI ~1120 @ 400 DPI) |
| 缩放灵敏度 | 1.0 |
| 原始输入 | ON |

### 准星（3 预设循环切换）

| 预设 | 颜色 | 大小 | 间距 | 粗细 |
|---|---|---|---|---|
| RED (默认) | 红 255/0/0 | 1.6 | -2.4 | 0.1 |
| SMALL | 红 255/0/0 | 0.8 | -4.0 | 0.3 |
| LARGE | 绿 | 3.2 | -1.7 | 0.7 |

切换键：`bind F8 toggle_crosshair`（默认未绑定，需自行设置）

### 视角模型

```
viewmodel_fov 68
viewmodel_offset_x 1.7
viewmodel_offset_y 1.9
viewmodel_offset_z -1.5
viewmodel_presetpos 0
```

### 鼠标

| 设置 | 值 |
|---|---|
| sensitivity | 2.800001 |
| zoom_sensitivity_ratio | 1 |
| m_pitch | 0.022 |
| m_yaw | 0.022 |

### HUD

| 设置 | 值 |
|---|---|
| HUD 颜色 | 红色 |
| 缩放 | 1 |
| FPS 显示 | 总是 |
| 延迟显示 | 总是 |
| 网络问题显示 | 总是 |

### 雷达

| 设置 | 值 |
|---|---|
| 缩放 | 0.7 |
| 居中 | 是 |
| 旋转 | 是 |
| 正方形 | 始终 |

### 音频

| 通道 | 音量 |
|---|---|
| 主音量 | 0.50 |
| 主菜单 | 0.20 |
| 回合开始 | 0.10 |
| 开始行动 | 0.10 |
| 回合结束 | 0.20 |
| MVP | 0.40 |
| 十秒警告 | 0.10 |
| 死亡视角 | 0.05 |
| 地图目标 | 0 |

双方存活时 MVP 音乐：关闭

### 网络

| 设置 | 值 |
|---|---|
| rate | 786432 |
| buffer ticks | 1 |
| 最大匹配 ping | 35ms |

---

## 视频设置（需手动在游戏内配置）

以下设置存储在 `cs2_video.txt` 中，无法通过 autoexec 写入。请在新设备上手动设置：

| 设置 | 值 |
|---|---|
| 分辨率 | 1920 x 1440 (4:3) |
| 显示模式 | 全屏 |
| 刷新率 | 320Hz |
| 亮度 | 125% |
| 增强角色对比度 | 开启 |
| 垂直同步 | 关闭 |
| NVIDIA Reflex | 开启 |
| 多重采样抗锯齿 | 2x MSAA |
| CMAA2 | 开启 |
| 全局阴影 | 低 |
| 动态阴影 | 全部 |
| 模型/贴图细节 | 中 |
| 贴图过滤 | 异向 4x |
| 光影细节 | 低 |
| 粒子细节 | 低 |
| 环境光遮蔽 | 禁用 |
| 高动态范围 | 性能 |
| FSR 超分 | 禁用 |

---

## 文件结构

```
cfg/
├── autoexec.cfg          # 主入口
└── yoshino/
    ├── aliases.cfg       # 别名（切刀/退款/准星切换）
    ├── binds.cfg         # 按键绑定 (55键)
    ├── mouse.cfg         # 灵敏度/原始输入
    ├── crosshair.cfg     # 准星系统入口
    ├── crosshair_red.cfg # 准星1：红色经典
    ├── crosshair_small.cfg # 准星2：小型红色
    ├── crosshair_large.cfg # 准星3：大型绿色
    ├── viewmodel.cfg     # 视角模型
    ├── hud.cfg           # HUD/遥测
    ├── radar.cfg         # 雷达
    ├── audio.cfg         # 音频
    ├── network.cfg       # 网络/速率
    ├── gameplay.cfg      # 游戏性
    └── social.cfg        # 社交（可选, .gitignore 排除）
```

## 模块说明

| 模块 | 职责 |
|---|---|
| aliases.cfg | 全部 alias 定义（准星切换链、切刀、退款） |
| binds.cfg | 移动/战斗/投掷/通讯/购买 全部绑定 |
| mouse.cfg | 灵敏度、缩放比、原始输入 |
| crosshair*.cfg | 三个准星预设，由 toggle_crosshair 循环 |
| viewmodel.cfg | 手臂位置/视角/FOV |
| hud.cfg | HUD颜色、遥测（FPS/延迟/网络显示） |
| radar.cfg | 雷达缩放/行为/外观 |
| audio.cfg | 10 通道音量 + 音频处理 |
| network.cfg | rate/buffer/ping 上限 |
| gameplay.cfg | 对比度/狙击/购买/投掷/队友显示 等40项 |

## 自定义

- **准星切换键**：在 `binds.cfg` 添加 `bind "F8" "toggle_crosshair"`
- **社交设置**：取消 `.gitignore` 中 `social.cfg`，在 autoexec 添加 `exec yoshino/social.cfg`
- **修改任意模块后**：`exec autoexec` 热重载

## 维护原则

- 所有设置写入 autoexec，防止平台覆盖 + Steam 云回档
- 不依赖任何外部环境（设备/平台/Steam云状态）
- 一个模块 = 一个职责
- `host_writeconfig` 在 autoexec 末尾将最终值写入注册表

## 已丢弃来源

| 源 | 原因 |
|---|---|
| wzqbaseconfig.cfg | 平台皮肤插件 |
| f5eautoexec 别名 (+f5e*) | 5E 平台注入 |
| all_in_one_v2/ | 目录不存在 |
| cs2_machine_convars | 本机运行时状态 |
| cs2_preferred_items | Steam 云库存 |
| trustedlaunch.cfg | VAC 二进制 |
| Workshop 练习 cfg | 非通用设置 |
