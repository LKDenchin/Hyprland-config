#!/bin/bash
# 1. 切换默认麦克风的静音状态
pactl set-source-mute @DEFAULT_SOURCE@ toggle

# 2. 获取切换后的状态 (yes 表示静音，no 表示开启)
MIC_STATUS=$(pactl get-source-mute @DEFAULT_SOURCE@ | awk '{print $2}')

# 3. 根据状态同步 ThinkPad 的 F4 LED 灯
if [ "$MIC_STATUS" = "yes" ]; then
    brightnessctl --device='platform::micmute' set 1  # 静音时，灯亮
else
    brightnessctl --device='platform::micmute' set 0  # 开启时，灯灭
fi
