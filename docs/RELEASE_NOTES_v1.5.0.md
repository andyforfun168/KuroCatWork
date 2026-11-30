# v1.5.0 · macOS 右键菜单与多屏适配修复

## 修复与优化

- 改进工作模式长时间运行、跨屏拖动后的右键菜单响应和小猫窗口显示：菜单使用全局屏幕坐标独立弹出，避免依赖刚切换显示器的非激活面板。
- 菜单开关期间只调整必要的窗口组层级，不再反复重设 Spaces / OBS 窗口行为；减少工作条无意义的重复置顶与布局更新。
- 小猫、工作条、悬浮卡和提示重新显示时正确恢复父子窗口关联；菜单关闭后及日常检查中恢复意外隐藏、透明的窗口，同时尊重主动隐藏、全屏自动隐藏和 OBS 背景采集设置。
- 按小猫窗口的实际位置选择显示器，支持主屏下方或左侧的负坐标布局；屏幕切换、缩放和唤醒后重新检查显示状态，拖动期间避免置顶重排。
- 修复“调整大小与方向”子菜单数值、滑条及重置按钮显示不全：设置最小宽度，并让控件随实际菜单宽度布局，适配中英文。
- 菜单打开时，小猫仍继续转头、打字和更新工作条，不再冻结整帧动画。

小猫美术、皮肤、动作、声音、工作模式功能和已有设置保持沿用。本次不增加新的 AI 工具功能。

## 验证范围

- 255 项本地检查通过；在实际双显示器环境（60 Hz / 120 Hz、下置内屏）完成 60 次原生菜单循环，菜单期间累计更新 1003 帧动画。
- 包含窗口隐藏 / 透明状态注入、原生菜单控件可见区域、中英文及多种菜单宽度检查。
- 额外模拟推进 120000 个工作模式时间步，覆盖超过一小时的动画逻辑时间；这不等同于实际挂机一小时。长期使用表现仍欢迎反馈。
- macOS Apple Silicon / Intel 通用构建；安装包解压后检查版本、架构和严格签名。

## 下载与安装

macOS：退出旧版，下载 `KuroCatWork-macOS-universal.zip` 并替换 App。原有设置沿用；更换签名后，macOS 可能要求重新允许“输入监控”，授权后重启小猫。当前安装包使用 ad-hoc 签名，未作 Apple 公证。

Windows / Linux 不涉及本次 AppKit 修复，附件沿用 v1.4.9 的稳定下载包，未重新构建或改动平台内版本号。`SHA256SUMS.txt` 包含本次全部安装包的校验值。

## English

This release focuses on macOS context menus and multiple displays:

- Open menus in global screen coordinates, independently of a nonactivating pet panel that may have just moved between displays.
- Avoid reapplying Spaces / OBS window policies whenever a menu opens or closes. Keep pet and companion window levels consistent and restore child-window relationships after hiding.
- Recover unexpectedly hidden or transparent pet windows while respecting intentional hiding and OBS capture settings. Reconcile display state after screen, backing-scale and wake changes without reordering during a drag.
- Select displays from actual window geometry, including negative screen coordinates. Fix clipped size/direction sliders, values and reset controls with responsive menu layout.
- Keep head tracking, typing and work-panel animations running while menus are open.

Artwork, skins, animations, sounds, work-mode features and saved settings are retained. No new AI integrations are introduced.

Validation: 255 checks, 60 native-menu cycles on two physical displays, and 1003 animation frames during menu tracking. Simulated time advancement is not a real-time endurance test; long-running feedback remains welcome. The macOS universal package is ad-hoc signed and not notarized. Windows / Linux assets are unchanged from v1.4.9 and retain their previous internal version metadata.
