# Changelog

All notable changes to Dorso will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.18.0] - 2026-12-14

### Added
- Customizable global shortcut for Recalibrate (⌃⌥R by default). Change it or turn it off in Settings under Behavior

### Changed
- The Recalibrate menu item shows your chosen shortcut instead of a fixed ⌘R

## [1.17.0] - 2026-10-30

### Added
- Persian (Farsi) translation, including the permission prompts

### Fixed
- Keyboard hints on the calibration screens now read correctly in right-to-left languages, with each label next to the right key

### Acknowledgments
- Thanks to [@aliafshany](https://github.com/aliafshany) for the Persian translation ([#111](https://github.com/tldev/dorso/pull/111)) and the right-to-left hint fix ([#112](https://github.com/tldev/dorso/pull/112))

## [1.16.1] - 2026-10-22

### Fixed
- Switching desks no longer pauses tracking when "Pause on the go" is on and only the laptop screen is connected
- Settings now updates right away when you switch desks, calibrate, or change source from the menu bar, instead of showing stale values until reopened
- A matching camera reconnecting in automatic mode now loads its saved calibration

## [1.16.0] - 2026-10-22

### Added
- Desks: keep a separate calibration for each place you work, even with the same screens (like a laptop at home, at university, and at the office). Press N while calibrating to save a new desk, then switch back from the Recalibrate screen, the menu bar, or Settings without recalibrating
- Timed pause: pause Dorso for 5, 10, 30, or 60 minutes from the menu bar and it resumes on its own
- Settings profiles can now be renamed

### Fixed
- Recalibrating while the camera was off could save an invalid calibration if you moved through the dots before the camera started; calibration now waits for the camera
- A blur or warning no longer lingers on screen when you start recalibrating
- Plugging in or unplugging a monitor while using the same camera now restores that setup's saved calibration

### Acknowledgments
- Thanks to [@LucaL1fe](https://github.com/LucaL1fe) for suggesting desks ([#106](https://github.com/tldev/dorso/issues/106)) and the timed pause ([#105](https://github.com/tldev/dorso/issues/105))
- Thanks to [@ArnaudDerosin](https://github.com/ArnaudDerosin) for fixing calibration before the camera starts ([#104](https://github.com/tldev/dorso/pull/104))

## [1.15.1] - 2026-07-19

### Fixed
- Selecting an appearance in Settings now always applies and persists
- Toggles keep their color when switching between Auto, Light, and Dark instead of briefly flashing the system accent

## [1.15.0] - 2026-07-19

### Added
- Appearance setting: keep Dorso matching the system, or force Light or Dark

### Changed
- Redesigned Settings window: organized section cards, cleaner sliders and buttons, clearer device status, faster tooltips, and larger click targets

## [1.14.2] - 2026-07-19

### Fixed
- Update alerts from background checks now appear front and center; previously they could open invisibly behind other windows and go unnoticed

## [1.14.1] - 2026-07-19

### Fixed
- Toggling compatibility mode while the screen is blurred no longer leaves the screen stuck in a blurred state

## [1.14.0] - 2026-07-19

### Added
- Auto-update for GitHub builds: Dorso now checks for new versions in the background and offers to install them in place, no more manual downloads. Includes a "Check for Updates" menu item and an "Automatic updates" toggle in Settings. App Store installs keep updating through the App Store as before

### Acknowledgments
- Thanks to [@Shadow1363](https://github.com/Shadow1363) for suggesting this feature ([#83](https://github.com/tldev/dorso/issues/83))

## [1.13.0] - 2026-07-17

### Added
- Pause on battery: a new Settings option that automatically pauses posture tracking while the Mac runs on battery to save power, resuming when AC power returns — including when the Mac was unplugged while the lid was closed

### Acknowledgments
- Thanks to [@MitchTalmadge](https://github.com/MitchTalmadge) for suggesting this feature ([#90](https://github.com/tldev/dorso/issues/90))

## [1.12.0] - 2026-07-07

### Added
- Full screen effects: a new Settings toggle controls whether posture warning effects stay between the Dock and menu bar or cover the entire screen, overlapping both

### Fixed
- App no longer stays stuck in the Dock and Cmd+Tab switcher after opening any window
- Active warning overlay no longer vanishes when display configuration changes rebuild the overlay windows
- Settings and other app windows no longer open partially off-screen on multi-display setups. Windows now open centered on the screen you're using, remember where you last closed them, and stay fully visible when their content resizes

### Changed
- Major internal restructuring to make the app easier to maintain and less bug-prone: all tracking side effects now flow through a single, compiler-checked path, duplicate calibration flows were unified, and the test suite grew from 367 to 404 tests and now runs headless

### Acknowledgments
- Thanks to [@mattwaler](https://github.com/mattwaler) for contributing the full screen effects feature ([#92](https://github.com/tldev/dorso/pull/92))
- Thanks to [@wensiet](https://github.com/wensiet) for reporting the Cmd+Tab visibility bug and proposing the initial fix ([#93](https://github.com/tldev/dorso/pull/93))

## [1.11.2] - 2026-04-24

### Fixed
- Warning overlays (blur/glow/border/solid) and the calibration window now render over fullscreen apps on any monitor — previously they were hidden behind a fullscreen window on the Space where the fullscreen app lived

### Acknowledgments
- Thanks to [@zhouyeyu](https://github.com/zhouyeyu) for the initial fix ([#70](https://github.com/tldev/dorso/issues/70), [#88](https://github.com/tldev/dorso/pull/88))

## [1.11.1] - 2026-03-16

### Added
- Added a new Support menu item in the menu bar with a small support window linking to Buy Me a Coffee

### Fixed
- Kept Dorso in regular app mode while other app windows are still open when closing the new support window or Settings

## [1.11.0] - 2026-03-13

### Added
- AirPods 4 with ANC support — now correctly detected as compatible using Bluetooth hardware product IDs instead of device name matching

### Fixed
- AirPods 4 with ANC no longer shows "No motion sensors" in the device list

### Acknowledgments
- Thanks to [@shencangsheng](https://github.com/shencangsheng) for reporting the AirPods 4 detection issue (#74)

## [1.10.4] - 2026-03-04

### Fixed
- Fixed crash on launch on machines without the development build environment — SwiftPM's resource bundle accessor couldn't find localization files in distributed builds (latent since v1.10.0)

## [1.10.3] - 2026-03-04

### Fixed
- AirPods motion detection now works reliably after approving the motion permission dialog — previously the reused motion manager failed to reconnect to AirPods already in ears

## [1.10.2] - 2026-03-04

### Fixed
- AirPods calibration now starts immediately after approving motion permission, even if AirPods aren't in ears yet

## [1.10.1] - 2026-03-03

### Fixed
- AirPods calibration no longer starts without AirPods in ears — previously having AirPods paired was enough to begin calibration during onboarding

## [1.10.0] - 2026-03-03

### Added
- Automatic tracking mode — Dorso intelligently switches between Camera and AirPods based on availability, using your preferred source when possible
- New tracking settings UI showing device status, calibration state, and active source at a glance

### Changed
- Migrated core tracking logic to The Composable Architecture (TCA) for more predictable state management and comprehensive test coverage

### Fixed
- Improved French and Spanish translations for more natural phrasing

### Acknowledgments
- Thanks to [@bradystroud](https://github.com/bradystroud) for suggesting automatic source switching in [#66](https://github.com/tldev/dorso/issues/66)
- Thanks to [@emmanuelprecieuxargent](https://github.com/emmanuelprecieuxargent) for improving French ([#71](https://github.com/tldev/dorso/pull/71)) and Spanish ([#73](https://github.com/tldev/dorso/pull/73)) translations

## [1.9.2] - 2026-02-22

### Fixed
- Fixed a race where rapidly toggling Enabled could leave the camera running while Dorso was disabled.
- Added regression test coverage to ensure the camera session and app enabled state stay in sync.

### Acknowledgments
- Thanks to [@Shadow1363](https://github.com/Shadow1363) for reporting and isolating this issue in [#68](https://github.com/tldev/dorso/issues/68)

## [1.9.1] - 2026-02-20

### Fixed
- Analytics data now migrates on launch from legacy `Posturr/analytics.json` into `Dorso/analytics.json` after rebrand updates.
- Legacy and current analytics are merged per day so cumulative monitoring time, slouch duration, and slouch events are preserved.
- Legacy analytics files are retained after migration for safety.

## [1.9.0] - 2026-02-16

### Changed
- Rebranded from Posturr to Dorso — new name, same app. All settings and data carry over automatically.

### Fixed
- Camera detection now reliably resumes after screen sleep, screen saver, or screen lock
- Camera session startup now verifies the session is actually running and logs errors on failure

### Acknowledgments
- Thanks to [@DengNaichen](https://github.com/DengNaichen) for fixing the sleep/wake detection issue in [PR #63](https://github.com/tldev/dorso/pull/63)

## [1.8.2] - 2026-02-12

### Changed
- Renamed "Vignette" warning mode to "Glow" for clarity

### Fixed
- Blur overlay now clears properly when disabling Posturr while away from Mac

### Added
- Updated app icon with a cleaner look
- Marketing mode for App Store screenshot capture

## [1.8.1] - 2026-02-06

### Fixed
- Calibration window appearing before camera permission was granted on fresh installs

## [1.8.0] - 2026-02-05

### Added
- Localization support for 6 languages: English, Spanish, French, German, Japanese, and Simplified Chinese
- Locale-aware duration and percentage formatting
- Localized system permission prompts (camera, motion, Bluetooth)
- Debug logging for missing localization keys

### Changed
- Improved calibration screen keycap text rendering with caching and malformed-input handling

## [1.7.2] - 2026-02-05

### Fixed
- More accurate posture analytics — time tracking now uses actual elapsed time between readings instead of assumed intervals

### Changed
- Improved type safety throughout the calibration pipeline
- Better thread safety with proper main-thread isolation
- Defensive input handling in the posture engine
- Added comprehensive test coverage for analytics, calibration, settings profiles, and display monitoring

## [1.7.1] - 2026-02-04

### Changed
- Improved DMG installer appearance with modern, professional design matching today's macOS apps

## [1.7.0] - 2026-02-04

### Added
- Inline color picker with color wheel, brightness slider, and hex input - replaces the floating system color panel

## [1.6.1] - 2026-02-04

### Changed
- Cleaner calibration instructions ("Look at the top-left corner" instead of "Screen 1 TOP-LEFT")
- Keyboard shortcuts display as visual keycaps during calibration
- Settings window remembers its position between opens

### Fixed
- Respects system "Reduce motion" accessibility setting (calibration ring no longer pulses)

## [1.6.0] - 2026-02-04

### Added
- Settings Profiles - save different configurations for different situations (Work, Home, Standing Desk) and switch between them instantly
- Profile deletion with confirmation (Default profile is protected)
- Duplicate profile names are automatically numbered

### Acknowledgments
- Thanks to [@lucapericlp](https://github.com/lucapericlp) for implementing settings profiles!

## [1.5.10] - 2026-02-04

### Changed
- Reduced CPU usage by skipping unnecessary work when posture is good

### Acknowledgments
- Thanks to [@SHxKM](https://github.com/SHxKM) for reporting high CPU usage in AirPods mode!

## [1.5.9] - 2026-02-03

### Changed
- "Blur when away" toggle is now disabled in AirPods mode since this feature requires camera-based face detection

## [1.5.8] - 2026-02-03

### Fixed
- Switching to AirPods tracking without calibration now correctly pauses the app instead of incorrectly showing "Good Posture"

## [1.5.7] - 2026-02-03

### Changed
- Completely redesigned Settings window for small screens (720p compatible)
- Reduced Settings window size by 45% (640×750px → 480×350px)
- Compact inline controls with smaller toggles
- Two-column layout for behavior settings

## [1.5.6] - 2026-02-03

### Fixed
- False positive posture warnings immediately after calibration - forward-head detection now uses maximum face width from calibration instead of average

## [1.5.5] - 2026-02-03

### Fixed
- Camera compatibility with professional cameras and capture cards (e.g., Elgato with Nikon mirrorless) - resolved distorted, green-tinted video during calibration by using standard VGA resolution and RGB color format

### Acknowledgments
- Thanks to [@claaslange](https://github.com/claaslange) for reporting this issue!

## [1.5.4] - 2026-02-02

### Fixed
- Settings window being cut off on first open
- Cmd+W now properly closes Settings and Analytics windows

### Changed
- More compact Settings UI that fits better on smaller screens

## [1.5.3] - 2026-02-01

### Fixed
- Menu bar icon flickering between states during posture monitoring

### Changed
- Major code refactoring for improved testability and maintainability
- Added 44 unit tests covering core posture detection logic

## [1.5.2] - 2026-01-31

### Added
- Custom menu bar icons - seated figure icons that better represent posture states (good, bad, away, paused, calibrating)

### Changed
- Renamed "Statistics" to "Analytics" in menu
- Renamed "Enabled" to "Enable" with standard macOS shortcut display
- Disabled state now shows the paused icon for consistency

## [1.5.1] - 2026-01-31

### Added
- Forward-head posture detection (turtle neck) - tracks face size to detect when you move your head closer to the screen

### Acknowledgments
- Thanks to [@kimik-hyum](https://github.com/kimik-hyum) for implementing this feature!

## [1.5.0] - 2026-01-31

### Added
- AirPods motion tracking as an alternative to camera-based posture detection
  - Uses head motion sensors in AirPods Pro, Max, or 3rd generation+
  - Requires macOS 14.0 (Sonoma) or later
  - Automatically pauses when AirPods are removed from ears
- New onboarding flow to choose between Camera and AirPods tracking
- Switch tracking methods anytime from Settings without losing calibration data

### Fixed
- Leaning head backward no longer incorrectly triggers poor posture warning

### Acknowledgments
- Thanks to [@kimik-hyum](https://github.com/kimik-hyum) for contributing AirPods motion tracking!

## [1.4.8] - 2026-01-30

### Added
- Solid color warning style - fills the entire screen with a solid color overlay for a more aggressive visual cue

### Acknowledgments
- Thanks to [@karlmolina](https://github.com/karlmolina) for contributing this feature!

## [1.4.7] - 2026-01-29

### Added
- Detection mode slider to balance responsiveness vs battery life
  - **Responsive**: 10 fps (~14% CPU)
  - **Balanced**: 4 fps (~8% CPU) - new default
  - **Performance**: 2 fps (~7% CPU)
- Smart recovery: automatically boosts to 10 fps when slouching for instant feedback

### Changed
- All modes use optimized low resolution (352x288) for CPU efficiency
- Camera hardware frame rate is now configured directly (not just software throttling)

### Acknowledgments
- Thanks to [@cam-br0wn](https://github.com/cam-br0wn) for the original idea in [PR #24](https://github.com/tldev/dorso/pull/24)!

## [1.4.6] - 2026-01-29

### Fixed
- Pause-on-the-go no longer triggers incorrectly when using the keyboard shortcut to re-enable posture monitoring

## [1.4.5] - 2026-01-29

### Added
- Global keyboard shortcut to toggle Posturr on/off from anywhere (default: ⌃⌥P)
- Shortcut is fully customizable in Settings → Behavior
- Uses Carbon API - no Accessibility permission required

### Acknowledgments
- Thanks to [@gcanyon](https://github.com/gcanyon) for suggesting this feature!

## [1.4.4] - 2026-01-29

### Fixed
- Blur now clears when disabling Posturr while the screen is blurred

### Acknowledgments
- Thanks to [@omyno](https://github.com/omyno) for reporting this issue!

## [1.4.3] - 2026-01-27

### Changed
- Consistent styling across Settings and Analytics windows

## [1.4.2] - 2025-01-27

### Added
- "None" warning style - disable visual warnings while keeping posture detection and statistics active

### Fixed
- "Blur when away" privacy feature now works correctly when warning style is set to None

### Acknowledgments
- Thanks to [@danielroek](https://github.com/danielroek) for suggesting and implementing this feature!

## [1.4.1] - 2026-01-27

### Fixed
- Slouch event over-counting when warning delay is enabled - statistics now correctly record one event per slouch
- "Blur when away" now always uses actual blur for privacy, regardless of warning style (Border/Vignette)

### Changed
- Refactored warning system to cleanly separate privacy blur from posture warnings

### Acknowledgments
- Thanks to [@4elovel](https://github.com/4elovel) for reporting the statistics over-counting issue!
- Thanks to [@slaiyer](https://github.com/slaiyer) for reporting the blur-when-away behavior!

## [1.4.0] - 2026-01-26

### Added
- Analytics dashboard with posture statistics (Menu → Statistics)
- Daily posture score with visual ring chart
- 7-day trend bar chart showing improvement over time
- Detailed metrics: monitoring time, slouch duration, slouch count
- Persistent storage preserves history across app restarts

### Acknowledgments
- Thanks to [@javabudd](https://github.com/javabudd) for this contribution!

## [1.3.0] - 2026-01-26

### Added
- Configurable warning onset delay (0-30 seconds) - grace period before warning activates
- Allows brief glances at keyboard without triggering warning

### Acknowledgments
- Thanks to [@gcanyon](https://github.com/gcanyon) for suggesting this feature!

## [1.2.2] - 2026-01-26

### Added
- Auto-pause when screen locks - camera stops when Mac is locked, resumes on unlock
- Addresses privacy concern: webcam light now turns off when computer is locked

### Acknowledgments
- Thanks to [@ssisk](https://github.com/ssisk) for suggesting this privacy enhancement!

## [1.2.1] - 2026-01-26

### Changed
- Blur now starts at zero intensity at deadzone boundary for smoother entry
- Near-instant overlay fade-out when returning to good posture
- Widened deadzone range (0% to 40%) for more noticeable impact between settings
- Shifted intensity values gentler overall with wider spread

## [1.2.0] - 2026-01-26

### Added
- Alternative warning styles: Vignette and Border modes in addition to Blur
- Vignette mode: Red glow that creeps in from screen edges (like video game damage)
- Border mode: Red gradient borders on all four screen edges
- Customizable warning color picker for Vignette and Border modes
- Warning Style selector in Settings with Blur/Vignette/Border options

### Changed
- Refactored overlay system with new WarningOverlay.swift module
- Centralized warning color constant for consistency

### Acknowledgments
- Thanks to [@jonocairns](https://github.com/jonocairns) for suggesting the screen border alternative to blur!

## [1.1.1] - 2026-01-26

### Changed
- Redesigned posture settings with clearer "dead zone" and "intensity" controls
- Dead Zone (Strict → Relaxed): How much you can move before blur starts
- Intensity (Gentle → Aggressive): How quickly blur ramps up past the dead zone
- Added info icons with helpful tooltips explaining each setting

### Fixed
- Fixed backwards math where "high sensitivity" was actually less responsive

## [1.1.0] - 2026-01-26

### Added
- New dedicated Settings window with modern two-column layout
- Discrete sliders for Sensitivity and Dead Zone with 5 preset levels
- Info icons with helpful tooltips explaining each setting

### Changed
- Settings moved from menu bar submenus into Settings window
- Cleaner menu bar now shows only Status, Enable, Recalibrate, Settings, and Quit
- Refactored monolithic main.swift into modular source files

## [1.0.14] - 2026-01-26

### Added
- Optional Dock visibility toggle to show Posturr in Dock and Cmd+Tab switcher
- When enabled, Cmd+Tab to Posturr automatically opens the menu dropdown

### Changed
- Updated app icon with proper macOS formatting (rounded corners, padding)

### Acknowledgments
- Thanks to [@cam-br0wn](https://github.com/cam-br0wn) for this contribution!

## [1.0.13] - 2026-01-26

### Added
- Profile-based state machine with automatic profile restoration per display configuration
- Smart camera fallback when active camera disconnects
- Diagnostic console logging for debugging camera and state transitions
- Comprehensive PROFILES.md documentation

### Fixed
- "Pause on the Go" now only activates when transitioning to laptop-only mode
- Status shows "Paused (on the go - recalibrate)" to hint about recalibration option

## [1.0.12] - 2026-01-26

### Added
- "Blur When Away" feature for privacy protection when stepping away from desk

### Fixed
- Camera now properly stops when "Enabled" is unchecked

## [1.0.11] - 2026-01-26

### Changed
- Build script now always creates universal binaries regardless of build machine architecture
- Added Package.swift for building and debugging from Xcode via Swift Package Manager

### Acknowledgments
- Thanks to [@cam-br0wn](https://github.com/cam-br0wn) for the universal binary build improvement!
- Thanks to [@einsteinx2](https://github.com/einsteinx2) for adding SwiftPM/Xcode support!

## [1.0.10] - 2026-01-25

### Changed
- Faster blur recovery when returning to good posture while maintaining smooth transitions

## [1.0.9] - 2026-01-25

### Fixed
- Fixed blur transition hang when returning to good posture

### Changed
- Blur begins fading immediately when posture improves
- Smoother visual transitions in Compatibility Mode

## [1.0.8] - 2026-01-25

### Fixed
- Fixed camera permission issue where app would hang on "Requesting camera" without showing permission dialog
- Added required camera entitlement for hardened runtime

## [1.0.7] - 2026-01-25

### Added
- App is now signed and notarized by Apple - no more Gatekeeper warnings
- Just download, drag to Applications, and run!

## [1.0.6] - 2026-01-25

### Added
- Camera selection submenu to choose between available cameras
- External webcam support for USB webcams and other external cameras
- Auto-detection of all connected video devices
- Switching cameras automatically triggers recalibration

## [1.0.5] - 2026-01-25

### Changed
- Significantly reduced CPU usage with frame throttling (~10fps instead of ~30fps)
- Camera uses low resolution (sufficient for pose detection)
- Blur transitions reduced from 60fps to 30fps

## [1.0.4] - 2026-01-25

### Changed
- Inline descriptions for all Sensitivity and Dead Zone options
- Default settings now show as "Medium" in menus
- Added helpful hint text below Compatibility Mode

## [1.0.3] - 2026-01-25

### Added
- Compatibility Mode using NSVisualEffectView for systems where default blur doesn't appear
- Automatic fallback to NSVisualEffectView if private APIs are unavailable

### Acknowledgments
- Thanks to [@wklm](https://github.com/wklm) for the NSVisualEffectView compatibility implementation!

## [1.0.2] - 2026-01-25

### Changed
- Minor release with distribution improvements

## [1.0.1] - 2026-01-24

### Changed
- Minor release with distribution improvements

## [1.0.0] - 2026-01-24

### Added
- Initial release of Posturr
- Real-time posture monitoring using macOS Vision framework
- Screen blur effect that activates when poor posture is detected
- Multi-screen corner calibration for personalized detection
- Progressive blur that eases in gently
- Adjustable sensitivity and dead zone
- Multi-display support for blur overlay
- Camera permission handling with user-friendly prompt
- Universal binary (Apple Silicon + Intel)

### Technical Details
- Uses private CoreGraphics API for efficient window blur
- Runs as a background app (no dock icon by default)
- Supports macOS 13.0 (Ventura) and later
