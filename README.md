# SSW3401 Lab 1 Task 2

This is a native Android application written in Kotlin. It demonstrates a working
screen, a greeting button, a resettable counter, and Activity lifecycle callbacks.

## Open and run

1. Open this project folder in Android Studio and allow Gradle sync to finish.
2. Use the bundled Android Studio JDK as the Gradle JDK.
3. Install Android SDK Platform 37 and Build-Tools 36.0.0 if requested.
4. Select an Android emulator and run the app module.

The project uses Android Gradle Plugin 9.4.1 and Gradle 9.6.0. Kotlin support is
built into the Android Gradle Plugin. The minimum Android API level is 26.

## Demonstration

The [Lab 1 demo video](demo/Lab1_Task2_Demo.mp4) shows the greeting, counter reset, and Activity lifecycle callbacks.

1. Launch the app and observe Hello Android and the initial lifecycle callbacks.
2. Tap Say hello three times and verify that the counter reaches three.
3. Press Home and reopen the app. The counter remains unchanged, and the event
   list shows onPause, onStop, onRestart, onStart, and onResume.
4. Tap Reset counter to restore the original greeting and zero count.
5. In Logcat, filter by ActivityLifecycle to inspect callback messages.

The app also saves the counter and recent event list in the Activity instance
state, so they can be restored after Activity recreation. onDestroy is logged
when Android invokes it; process termination does not guarantee that callback.

## Build from PowerShell

Set `JAVA_HOME` to your Android Studio JDK before running:

```powershell
.\gradlew.bat :app:assembleDebug :app:lintDebug --console=plain
```

The debug APK is app/build/outputs/apk/debug/app-debug.apk.

## Verify on an emulator

With the APK installed and emulator-5554 running:

```powershell
.\tools\Test-App.ps1
```

The script checks initial text, button taps, reset, Home/reopen callbacks,
background process state restoration, and Logcat output. It waits for the actual
stopped Activity state before returning to the app.

To record a short emulator demonstration to a new file:

```powershell
.\tools\Record-Demo.ps1 -OutputPath (Join-Path (Get-Location) 'Lab1_Task2_Demo.mp4')
```

## Coursework submission

Submit the Task 1 desktop screenshot showing the `flutter doctor` result and
system clock separately. For Task 2, submit the source and the emulator
screen recording.

Reference: https://www.youtube.com/watch?v=SJw3Nu_h8kk
Android documentation: https://developer.android.com/guide/components/activities/activity-lifecycle
