# Hyprland & Waybar 个人配置

这是一个精心打磨的 Hyprland (Wayland 窗口管理器) 与 Waybar (状态栏) 个人配置文件集合。本配置特别针对多显示器环境、日常工作效率、多媒体控制以及笔记本功耗管理（如 ThinkPad 系列）进行了深度优化和脚本定制。

## 效果预览

以下是本套配置在实际运行中的界面效果：

![桌面效果 1](screenshot/1.png)

![桌面效果 2](screenshot/2.png)

---

## 核心特色

1. **智能多显示器工作区管理**：通过 `switch_workspace.sh` 脚本，自动检测当前焦点所在的显示器。主显示器（ID: 0）使用工作区 1-10，副显示器（ID: 1）使用工作区 11-20，切换和移动窗口时能够实现完美隔离与智能分配。
2. **硬件级静音指示灯同步**：通过 `toggle_mic.sh` 脚本控制麦克风静音，并在支持的硬件（如 ThinkPad F4 麦克风静音键）上实时同步 LED 指示灯的状态。
3. **多阶段自动化节能与挂起**：通过 `hypridle` 配合 `hyprlock` 实现了 3 分钟降低亮度、5 分钟自动锁屏、5.5 分钟关闭显示器背光、10 分钟整机自动挂起（Suspend）的阶梯式节能策略。
4. **NVIDIA 显卡兼容配置**：内置开箱即用的 NVIDIA 驱动环境变量与 WLR 兼容项，确保绿厂显卡用户能够流畅稳定运行。

---

## 软件依赖列表

要使此配置完全发挥作用，请通过您的包管理器（例如 `pacman`、`yay` 等）安装以下软件：

### 1. 核心与桌面环境
- `hyprland` - 平铺式 Wayland 窗口管理器
- `waybar` - 高度可定制的顶栏状态栏
- `hyprpaper` - 快速、轻量的壁纸渲染守护进程
- `hypridle` - 闲置超时管理守护进程
- `hyprlock` - 现代且美观的锁屏工具

### 2. 系统工具 & 指示器
- `polkit-kde-authentication-agent-1` - 用户提权认证代理
- `blueman` - 蓝牙图形管理工具 (`blueman-manager`)
- `pavucontrol` - 脉冲音频图形控制面板
- `brightnessctl` - 亮度调节工具（支持屏幕亮度及键盘/硬件指示灯 LED 调控）
- `networkmanager` - 网络管理器（Waybar 状态栏依赖）

### 3. 应用启动器 & 常用工具
- `alacritty` - 极速且支持 GPU 加速的终端模拟器
- `nautilus` - 简洁易用的 GNOME 文件管理器
- `rofi-wayland` 或 `tofi` - 高性能应用启动器 / 菜单

### 4. 截图与多媒体录制
- `grim` - Wayland 截图工具
- `slurp` - 屏幕区域选择工具
- `wl-copy` (来自 `wl-clipboard`) - 剪贴板管理器
- `jq` - 命令行 JSON 解析器（用于窗口截图边界计算）
- `obs-cli` - 命令行控制 OBS Studio 录屏状态

### 5. 推荐字体与主题
*为确保 Waybar 和锁屏中的图标/字体正常显示，建议安装以下字体：*
- **英文字体**：`Inconsolata`
- **等宽字体**：`IntelOne Mono`
- **图标字体**：`Symbols Nerd Font`、`Font Awesome 6 Free` (包名一般为 `otf-font-awesome`)
- **光标主题**：`Bibata-Modern-Ice`

---

## 快捷键说明 (Keybindings)

默认的 `mainMod` 键设为 **`SUPER`** 键（即 Windows 徽标键）。

### 1. 常用应用启动
| 快捷键 | 功能描述 | 执行命令 |
| :--- | :--- | :--- |
| `Super + T` | 启动 Alacritty 终端 | `alacritty` |
| `Super + R` | 打开 Rofi 应用启动器 | `rofi -show drun` |
| `Super + N` | 打开 Tofi 极简启动器 | `tofi-drun` |
| `Super + E` | 以**浮动模式**打开 Nautilus 文件管理器 | `nautilus --new-window` |
| `Super + B` | 启动蓝牙管理器 | `blueman-manager` |

### 2. 窗口管理与布局
| 快捷键 | 功能描述 |
| :--- | :--- |
| `Super + C` | 关闭/杀掉当前活动窗口 (killactive) |
| `Super + V` | 切换当前窗口的浮动/平铺状态 (togglefloating) |
| `Super + F` | 切换当前窗口全屏 (fullscreen) |
| `Super + P` | 切换伪平铺模式 (pseudo) |
| `Super + J` | 切换平铺分割方向 (togglesplit) |
| `Super + U` | 将活动窗口置于最上层显示 |
| `Super + Z` | 固定当前窗口 (pin) |
| `Super + 方向键 (←/→/↑/↓)` | 切换窗口焦点 |
| `Super + 鼠标左键拖拽` | 移动窗口 (movewindow) |
| `Super + 鼠标右键拖拽` | 缩放窗口 (resizewindow) |

### 3. 多显示器与工作区管理
本配置引入了智能双屏切换逻辑（详情见脚本 `switch_workspace.sh`）：
- **屏幕 0（主屏）** 绑定工作区 `1 ~ 10`
- **屏幕 1（副屏）** 绑定工作区 `11 ~ 20`

| 快捷键 | 功能描述 |
| :--- | :--- |
| `Super + 1 ~ 9, 0` | 切换到当前屏幕绑定的工作区 `1 ~ 10`（自适应屏幕） |
| `Super + Shift + 1 ~ 9, 0` | 将当前窗口移至对应的工作区 `1 ~ 10` |
| `Super + X` | 切换到特殊工作区 (togglespecialworkspace/Scratchpad) |
| `Super + Shift + X` | 将当前窗口送入特殊工作区 |
| `Super + Shift + ,` | 将当前工作区移动到左侧显示器 |
| `Super + Shift + .` | 将当前工作区移动到右侧显示器 |
| `Super + 鼠标滚轮向上/下` | 切换到上一个/下一个工作区 |

### 4. 系统控制与多媒体
| 快捷键 | 功能描述 | 执行命令/脚本 |
| :--- | :--- | :--- |
| `Super + Shift + L` | 立即锁定屏幕 | `hyprlock` |
| `Super + Ctrl + Alt + R` | **重启系统组件** (重载状态栏与输入法) | `killall waybar fcitx5; waybar; fcitx5` |
| `Super + M` | 退出 Hyprland 会话 | `exit` |
| `XF86AudioMute` | 静音 / 恢复静音 | `pactl set-sink-mute @DEFAULT_SINK@ toggle` |
| `XF86AudioLowerVolume` | 音量 -5% | `pactl set-sink-volume @DEFAULT_SINK@ -5%` |
| `XF86AudioRaiseVolume` | 音量 +5% | `pactl set-sink-volume @DEFAULT_SINK@ +5%` |
| `XF86AudioMicMute` | 麦克风静音并同步硬件 LED | `~/.config/hypr/toggle_mic.sh` |
| `XF86MonBrightnessDown` | 屏幕亮度 -5% | `brightnessctl set 5%-` |
| `XF86MonBrightnessUp` | 屏幕亮度 +5% | `brightnessctl set +5%` |

### 5. 截图与录屏
| 快捷键 | 功能描述 | 目标及方式 |
| :--- | :--- | :--- |
| `Super + Shift + S` | 自选区域截图 | 运行 `grim + slurp` 并保存至剪贴板 |
| `Super + Shift + W` | 精准截取当前活动窗口 | 自动计算窗口范围并保存至剪贴板 |
| `PrintScreen` | 全屏截图 | 截取整个屏幕并保存至剪贴板 |
| `Super + Home` | 开始 OBS 录屏 | 通过 `obs-cli` 开启本地录制 |
| `Super + End` | 停止 OBS 录屏 | 通过 `obs-cli` 停止本地录制 |

---

## 配置文件结构

本仓库包含以下配置文件及脚本：

```text
.
├── hypr/
│   ├── hyprland.conf         # Hyprland 主配置文件 (包含窗口规则、快捷键、环境变量等)
│   ├── hyprpaper.conf        # 壁纸配置文件
│   ├── hypridle.conf         # 阶梯式自动挂起与电源管理配置
│   ├── hyprlock.conf         # 锁屏界面样式与文本配置
│   ├── switch_workspace.sh   # [脚本] 智能多屏工作区切换脚本
│   └── toggle_mic.sh         # [脚本] 麦克风控制与 ThinkPad LED 指示灯同步脚本
├── waybar/
│   ├── config                # Waybar 默认主配置文件 (卡片悬浮样式)
│   ├── style.css             # Waybar 默认样式表
│   └── config-upperbar/      # 备用顶部条样式
│       ├── config            # 备用顶部条配置
│       └── style.css         # 备用顶部条样式表
└── screenshot/               # 配置效果预览图片
```

---

## 安装与部署步骤

### 1. 备份现有配置
在应用此配置前，强烈建议您备份已有的配置：
```bash
mv ~/.config/hypr ~/.config/hypr.bak
mv ~/.config/waybar ~/.config/waybar.bak
```

### 2. 克隆本仓库到本地
将此配置直接放置于 `~/.config` 目录下：
```bash
# 克隆到本地
git clone https://github.com/LKDenchin/Hyprland-config.git ~/.config/hypr_temp
# 移动到对应的配置目录
mv ~/.config/hypr_temp/hypr ~/.config/
mv ~/.config/hypr_temp/waybar ~/.config/
# 清理临时目录
rm -rf ~/.config/hypr_temp
```

### 3. 配置脚本执行权限
请确保 `hypr` 目录下的 Shell 脚本已被赋予可执行权限：
```bash
chmod +x ~/.config/hypr/*.sh
```

### 4. 修改个性化路径
- **壁纸设置**：打开 `~/.config/hypr/hyprpaper.conf`，将第 9 行的 `path` 改为您自己壁纸的绝对路径。
- **锁屏背景**：打开 `~/.config/hypr/hyprlock.conf`，将第 39 行的 `path` 修改为您喜爱的锁屏背景图片路径（默认被指定为了 `screenshot` 路径下的图片）。
