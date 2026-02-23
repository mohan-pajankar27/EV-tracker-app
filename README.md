# EV Tracker (SwiftUI)

Premium, dark-mode-first SwiftUI architecture for EV owners to log charging sessions, monitor energy use, and track monthly costs.

## Folder Structure

```
EVTracker/
  App/
    EVTrackerApp.swift
  Models/
    ChargingSession.swift
    ChargingLocation.swift
    EVVehicle.swift
  Persistence/
    PersistenceController.swift
  ViewModels/
    AddSessionViewModel.swift
    DashboardViewModel.swift
    InsightsViewModel.swift
  Views/
    RootTabView.swift
    Components/
      MetricCard.swift
      MonthlyCostChart.swift
    Screens/
      DashboardView.swift
      AddChargingSessionView.swift
      HistoryView.swift
      InsightsView.swift
      ProfileView.swift
  Utilities/
    Theme.swift
    Formatters.swift
  Resources/
    Info.plist
ios/
  ExportOptions-AdHoc.plist
  INSTALL_ON_IPHONE.md
scripts/
  build_ipa.sh
project.yml
```

## Highlights

- **MVVM modularization** for maintainability and scalability.
- **SwiftData local persistence** with a single persistence controller.
- **Auto cost calculation** (`units × cost per unit`) in both view model and model accessor.
- **Dashboard metrics + charts** using Apple's `Charts` framework.
- **Future-ready entities** for multi-vehicle support and extension points for CSV export/cloud sync.
- **Install-ready pipeline** to generate a signed `.ipa` for iPhone testing.

## Build installable iPhone package (.ipa)

> Requires macOS with Xcode and Apple code-signing configured.

1. Install project generator:
   - `brew install xcodegen`
2. Set your Apple Team ID in `ios/ExportOptions-AdHoc.plist`.
3. Run:
   - `./scripts/build_ipa.sh`
4. Install resulting file `build/export/EVTracker.ipa` via Apple Configurator or Xcode Devices.

Detailed steps: `ios/INSTALL_ON_IPHONE.md`.

## Notes

- The UI defaults to dark mode and uses an electric green accent.
- Rounded card styling and subtle shadows are centralized via reusable modifiers.
- This structure is intentionally ready for future cloud synchronization and analytics hooks.
