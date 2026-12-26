# Reddo SwiftUI Foundation

This folder is a first native SwiftUI stage. It does not create an Xcode project file yet.

## Files

- `ReddoApp.swift` - app entry point for a future Xcode project.
- `Models/Friend.swift` - local friend and birthday data.
- `Views/TableclothBackground.swift` - native drawing for the green checkered Table background.
- `Views/FriendPlateView.swift` - selectable friend plate with birthday badge, selected state, haptic feedback, VoiceOver labels, Dynamic Type support, and reduced-motion-aware animation.
- `Views/ReddoHomePreview.swift` - small foundation preview matching The Table layout.

## Add to Xcode

1. In Xcode, choose **Create a New Project > iOS > App**.
2. Add these files to the project, preserving the folder structure.
3. Replace the generated `ReddoApp.swift` if this app entry point is identical.
4. Build and run on an iPhone simulator.

## Test this stage

- Tap Maya, Jordan, and Tess.
- Confirm the rim becomes yellow and a checkmark appears.
- Test VoiceOver by focusing one plate.
- Increase Dynamic Type in the Simulator.
- Enable **Reduce Motion** and confirm the plate remains clearly selected without a spring.
- Preview on iPhone SE and iPhone Pro Max sizes.
