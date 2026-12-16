#!/bin/bash
# Устанавливаем APK, запускаем, жмём PLAY, свайпаем, пауза — и снимаем скриншоты.
mkdir -p shots
adb install -r android/app/build/outputs/apk/release/app-release.apk
adb shell am start -n com.trueman.app/.MainActivity
sleep 12
adb exec-out screencap -p > shots/1_menu.png
W=$(adb shell wm size | grep -o '[0-9]*x[0-9]*' | tail -1); X=${W%x*}; Y=${W#*x}
adb shell input tap $((X/2)) $((Y*52/100)); sleep 4
adb exec-out screencap -p > shots/2_game.png
adb shell input swipe $((X/2)) $((Y*45/100)) $((X/2)) $((Y*30/100)) 150; sleep 2
adb shell input swipe $((X/2)) $((Y*45/100)) $((X*80/100)) $((Y*45/100)) 150; sleep 3
adb exec-out screencap -p > shots/3_moved.png
adb shell input keyevent 4; sleep 2
adb exec-out screencap -p > shots/4_pause.png
adb logcat -d -s TRUEMAN:I AndroidRuntime:E chromium:E > shots/log.txt || true
