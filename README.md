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
```

## Highlights

- **MVVM modularization** for maintainability and scalability.
- **SwiftData local persistence** with a single persistence controller.
- **Auto cost calculation** (`units × cost per unit`) in both view model and model accessor.
- **Dashboard metrics + charts** using Apple's `Charts` framework.
- **Future-ready entities** for multi-vehicle support and extension points for CSV export/cloud sync.

## Notes

- The UI defaults to dark mode and uses an electric green accent.
- Rounded card styling and subtle shadows are centralized via reusable modifiers.
- This structure is intentionally ready for future cloud synchronization and analytics hooks.
