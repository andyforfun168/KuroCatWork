# v1.4.8 · macOS 右键菜单保护

- 修复菜单打开期间，工作条刷新和置顶定时器继续重排浮动窗口的问题，避免与菜单显示争抢窗口层级。
- 小猫右键菜单、工作条右键菜单和菜单栏菜单统一保护；关闭菜单后恢复更新，并重置帧计时以避免动画跳动。
- 保留当前小猫美术、皮肤、动作、声音、设置及工作模式。

验证：121 项本地检查通过；arm64 与 x86_64 通用构建及严格签名校验。用户报告的偶发问题仍需实际长时间使用反馈。

macOS：退出旧版，下载并替换 KuroCatWork-macOS-universal.zip 中的 App。设置沿用。
Windows / Linux 未涉及本次 AppKit 修复，安装包沿用 v1.4.7（其二进制与 v1.4.6 相同）。

## English

Protect macOS context menus and the menu-bar menu from common-mode rendering and always-on-top window updates while the menu is tracking. Normal updates resume after closing, with frame timing reset. Cat artwork, animations, work-mode behavior, sounds and saved settings are retained. The intermittent user-reported symptom still needs real-world confirmation.
