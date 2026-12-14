import AppKit
import Foundation

extension AppDelegate {
    // MARK: - Global Keyboard Shortcut

    func updateGlobalKeyMonitor() {
        hotkeyManager.isEnabled = toggleShortcutEnabled
        hotkeyManager.shortcut = toggleShortcut
        menuBarManager.updateShortcut(enabled: toggleShortcutEnabled, shortcut: toggleShortcut)
        recalibrateHotkeyManager.isEnabled = recalibrateShortcutEnabled
        recalibrateHotkeyManager.shortcut = recalibrateShortcut
        menuBarManager.updateRecalibrateShortcut(enabled: recalibrateShortcutEnabled, shortcut: recalibrateShortcut)
    }

    // MARK: - Persistence

    func saveSettings() {
        let defaults = userDefaults
        defaults.set(useCompatibilityMode, forKey: SettingsKeys.useCompatibilityMode)
        defaults.set(appAppearance.rawValue, forKey: SettingsKeys.appAppearance)
        defaults.set(blurWhenAway, forKey: SettingsKeys.blurWhenAway)
        defaults.set(showInDock, forKey: SettingsKeys.showInDock)
        defaults.set(pauseOnTheGo, forKey: SettingsKeys.pauseOnTheGo)
        defaults.set(pauseOnBattery, forKey: SettingsKeys.pauseOnBattery)
        defaults.set(useFullScreenOverlay, forKey: SettingsKeys.useFullScreenOverlay)
        defaults.set(toggleShortcutEnabled, forKey: SettingsKeys.toggleShortcutEnabled)
        defaults.set(Int(toggleShortcut.keyCode), forKey: SettingsKeys.toggleShortcutKeyCode)
        defaults.set(Int(toggleShortcut.modifiers.rawValue), forKey: SettingsKeys.toggleShortcutModifiers)
        defaults.set(recalibrateShortcutEnabled, forKey: SettingsKeys.recalibrateShortcutEnabled)
        defaults.set(Int(recalibrateShortcut.keyCode), forKey: SettingsKeys.recalibrateShortcutKeyCode)
        defaults.set(
            Int(recalibrateShortcut.modifiers.rawValue), forKey: SettingsKeys.recalibrateShortcutModifiers)
        if let cameraID = selectedCameraID {
            defaults.set(cameraID, forKey: SettingsKeys.lastCameraID)
        }
        defaults.set(trackingSource.rawValue, forKey: SettingsKeys.trackingSource)
        defaults.set(trackingStore.withState { $0.trackingMode.rawValue }, forKey: SettingsKeys.trackingMode)
        defaults.set(trackingStore.withState { $0.preferredSource.rawValue }, forKey: SettingsKeys.preferredSource)
        defaults.set(trackingStore.withState { $0.autoReturnEnabled }, forKey: SettingsKeys.autoReturnEnabled)
        if let airPodsCalibration = airPodsCalibration,
            let data = try? JSONEncoder().encode(airPodsCalibration)
        {
            defaults.set(data, forKey: SettingsKeys.airPodsCalibration)
        }
    }

    func loadSettings() {
        let defaults = userDefaults
        SettingsMigrations.migrateLegacyKeysIfNeeded(userDefaults: defaults)
        settingsProfileManager.loadProfiles()
        applyActiveSettingsProfile()

        useCompatibilityMode = defaults.bool(forKey: SettingsKeys.useCompatibilityMode)
        if let appearanceString = defaults.string(forKey: SettingsKeys.appAppearance),
            let appearance = AppAppearance(rawValue: appearanceString)
        {
            appAppearance = appearance
        }
        blurWhenAway = defaults.bool(forKey: SettingsKeys.blurWhenAway)
        showInDock = defaults.bool(forKey: SettingsKeys.showInDock)
        applyTrackingAction(.pauseOnTheGoSettingChanged(isEnabled: defaults.bool(forKey: SettingsKeys.pauseOnTheGo)))
        if defaults.object(forKey: SettingsKeys.pauseOnBattery) != nil {
            applyTrackingAction(.setPauseOnBatteryEnabled(defaults.bool(forKey: SettingsKeys.pauseOnBattery)))
        }
        useFullScreenOverlay = defaults.bool(forKey: SettingsKeys.useFullScreenOverlay)
        selectedCameraID = defaults.string(forKey: SettingsKeys.lastCameraID)
        if let sourceString = defaults.string(forKey: SettingsKeys.trackingSource),
            let source = TrackingSource(rawValue: sourceString)
        {
            trackingSource = source
        }
        if let modeString = defaults.string(forKey: SettingsKeys.trackingMode),
            let mode = TrackingMode(rawValue: modeString)
        {
            applyTrackingAction(.setTrackingMode(mode))
        }
        if let prefString = defaults.string(forKey: SettingsKeys.preferredSource),
            let pref = TrackingSource(rawValue: prefString)
        {
            applyTrackingAction(.setPreferredSource(pref))
        }
        if defaults.object(forKey: SettingsKeys.autoReturnEnabled) != nil {
            applyTrackingAction(.setAutoReturnEnabled(defaults.bool(forKey: SettingsKeys.autoReturnEnabled)))
        }
        if let data = defaults.data(forKey: SettingsKeys.airPodsCalibration),
            let calibration = try? JSONDecoder().decode(AirPodsCalibrationData.self, from: data)
        {
            airPodsCalibration = calibration
        }
        if defaults.object(forKey: SettingsKeys.toggleShortcutEnabled) != nil {
            toggleShortcutEnabled = defaults.bool(forKey: SettingsKeys.toggleShortcutEnabled)
        }
        if defaults.object(forKey: SettingsKeys.toggleShortcutKeyCode) != nil {
            let keyCode = UInt16(defaults.integer(forKey: SettingsKeys.toggleShortcutKeyCode))
            let modifiers = NSEvent.ModifierFlags(
                rawValue: UInt(defaults.integer(forKey: SettingsKeys.toggleShortcutModifiers)))
            toggleShortcut = KeyboardShortcut(keyCode: keyCode, modifiers: modifiers)
        }
        if defaults.object(forKey: SettingsKeys.recalibrateShortcutEnabled) != nil {
            recalibrateShortcutEnabled = defaults.bool(forKey: SettingsKeys.recalibrateShortcutEnabled)
        }
        if defaults.object(forKey: SettingsKeys.recalibrateShortcutKeyCode) != nil {
            let keyCode = UInt16(defaults.integer(forKey: SettingsKeys.recalibrateShortcutKeyCode))
            let modifiers = NSEvent.ModifierFlags(
                rawValue: UInt(defaults.integer(forKey: SettingsKeys.recalibrateShortcutModifiers)))
            recalibrateShortcut = KeyboardShortcut(keyCode: keyCode, modifiers: modifiers)
        }
    }

    func loadProfile(forKey key: String) -> ProfileData? {
        deskStore.activeProfile(forKey: key)
    }
}
