# Encore — SwiftUI Full Course 2027

<!-- If the edit changes, correct the chapter timestamps (from the 2026-12-21 cut). When the React Native and Flutter
     editions go live, link them below. -->

Encore is a personal concert log for iPhone: the shows you've **attended**, the ones that are **upcoming**, and
**stats** worked out from them. You can rate a show, keep its setlist and a photo, search, see a countdown to the next
one, and share any show as a ticket-stub image.

This repo is the finished code from **SwiftUI Full Course 2027: Build Your First iPhone App** on Noah Does Coding,
where you build all of it from an empty Xcode project with no coding experience.

▶ **Watch the course:** https://youtu.be/BsWzKZ3lLbQ

## What you need

- **A Mac with Xcode 27.** That's all chapters 0 to 11 need.
- **An iPhone is optional.** The iOS Simulator is enough for the whole course. Chapter 0 shows how to run Encore on
  your own iPhone with a free Apple Account.
- **$99 a year, only for chapter 12.** Uploading to TestFlight needs the paid Apple Developer Program. Chapter 12 is
  skippable, and nothing before it depends on it.

On Windows? SwiftUI needs a Mac. React Native and Flutter editions of this course are coming in 2027: they build the
same Encore and run it on Android from a Windows PC.

## How to use the chapter tags

The end of every chapter is a git tag, `chapter-00-complete` through `chapter-12-complete`. Use them to start
anywhere or to check your work.

```bash
git clone https://github.com/NDCSwift/Encore2027_SwiftUI.git
cd Encore2027_SwiftUI

# Start chapter 7 from exactly where chapter 6 ended
git checkout chapter-06-complete

# Compare your own project with the end of a chapter
git diff chapter-07-complete -- Encore/
```

Then open `Encore.xcodeproj` and press ⌘R. Checking out a tag puts git in "detached HEAD" mode. That's fine for
reading and running. If you want to keep changes, start a branch first: `git switch -c my-encore`.

Chapter 7 needs two photos on the simulator. Use your own, or the two in [`test-photos/`](test-photos/).

Chapter 12 makes no code change (the team and bundle ID you pick are your own settings), so `chapter-12-complete` is
the same code as `chapter-11-complete`.

## Chapters

| Ch | What you build | Watch | Code | Apple docs for what it introduces |
|---|---|---|---|---|
| 0 | Setup: Xcode 27, a new project, and Encore running on the simulator and your iPhone | [0:00:00](https://www.youtube.com/watch?v=BsWzKZ3lLbQ&t=0s) | [chapter-00-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-00-complete) | [Creating an Xcode project for an app](https://developer.apple.com/documentation/xcode/creating-an-xcode-project-for-an-app) |
| 1 | Your first screen: a list of three shows | [0:17:03](https://www.youtube.com/watch?v=BsWzKZ3lLbQ&t=1023s) | [chapter-01-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-01-complete) | [List](https://developer.apple.com/documentation/swiftui/list) · [Text](https://developer.apple.com/documentation/swiftui/text) · [Identifiable](https://developer.apple.com/documentation/swift/identifiable) |
| 2 | Attended / Upcoming / Stats tabs, and a detail screen with a status badge | [0:32:45](https://www.youtube.com/watch?v=BsWzKZ3lLbQ&t=1965s) | [chapter-02-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-02-complete) | [TabView](https://developer.apple.com/documentation/swiftui/tabview) · [NavigationStack](https://developer.apple.com/documentation/swiftui/navigationstack) · [navigationDestination(for:destination:)](https://developer.apple.com/documentation/swiftui/view/navigationdestination(for:destination:)) |
| 3 | One shared store for every screen; each tab filters it by status | [0:48:15](https://www.youtube.com/watch?v=BsWzKZ3lLbQ&t=2895s) | [chapter-03-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-03-complete) | [Observable()](https://developer.apple.com/documentation/observation/observable()) · [Environment](https://developer.apple.com/documentation/swiftui/environment) · [Managing model data in your app](https://developer.apple.com/documentation/swiftui/managing-model-data-in-your-app) |
| 4 | Add and edit shows with one form, shown as a sheet | [1:01:03](https://www.youtube.com/watch?v=BsWzKZ3lLbQ&t=3663s) | [chapter-04-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-04-complete) | [Form](https://developer.apple.com/documentation/swiftui/form) · [DatePicker](https://developer.apple.com/documentation/swiftui/datepicker) · [Picker](https://developer.apple.com/documentation/swiftui/picker) · [Binding](https://developer.apple.com/documentation/swiftui/binding) · [sheet(isPresented:onDismiss:content:)](https://developer.apple.com/documentation/swiftui/view/sheet(ispresented:ondismiss:content:)) |
| 5 | Shows saved with SwiftData, so they survive a relaunch | [1:23:43](https://www.youtube.com/watch?v=BsWzKZ3lLbQ&t=5023s) | [chapter-05-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-05-complete) | [SwiftData](https://developer.apple.com/documentation/swiftdata) · [Model()](https://developer.apple.com/documentation/swiftdata/model()) · [ModelContainer](https://developer.apple.com/documentation/swiftdata/modelcontainer) · [ModelContext](https://developer.apple.com/documentation/swiftdata/modelcontext) |
| 6 | Swipe to delete, and a star rating when you mark a show attended | [1:41:35](https://www.youtube.com/watch?v=BsWzKZ3lLbQ&t=6095s) | [chapter-06-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-06-complete) | [swipeActions(edge:allowsFullSwipe:content:)](https://developer.apple.com/documentation/swiftui/view/swipeactions(edge:allowsfullswipe:content:)) |
| 7 | A setlist and a photo for every show | [2:01:02](https://www.youtube.com/watch?v=BsWzKZ3lLbQ&t=7262s) | [chapter-07-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-07-complete) | [PhotosPicker](https://developer.apple.com/documentation/photosui/photospicker) · [Concurrency (async/await)](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/concurrency/) |
| 8 | Search both lists, and an "in 12 days" countdown | [2:21:59](https://www.youtube.com/watch?v=BsWzKZ3lLbQ&t=8519s) | [chapter-08-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-08-complete) | [searchable(text:placement:prompt:)](https://developer.apple.com/documentation/swiftui/view/searchable(text:placement:prompt:)) · [Calendar](https://developer.apple.com/documentation/foundation/calendar) |
| 9 | Stats from your shows, and a shareable ticket-stub image | [2:34:16](https://www.youtube.com/watch?v=BsWzKZ3lLbQ&t=9256s) | [chapter-09-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-09-complete) | [ImageRenderer](https://developer.apple.com/documentation/swiftui/imagerenderer) · [ShareLink](https://developer.apple.com/documentation/swiftui/sharelink) |
| 10 | A welcome screen shown once, empty states, and an alert when saving fails | [2:57:40](https://www.youtube.com/watch?v=BsWzKZ3lLbQ&t=10660s) | [chapter-10-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-10-complete) | [AppStorage](https://developer.apple.com/documentation/swiftui/appstorage) · [ContentUnavailableView](https://developer.apple.com/documentation/swiftui/contentunavailableview) · [alert(_:isPresented:actions:message:)](https://developer.apple.com/documentation/swiftui/view/alert(_:ispresented:actions:message:)) |
| 11 | An app icon made in Icon Composer, in Default, Dark and Tinted | [3:23:27](https://www.youtube.com/watch?v=BsWzKZ3lLbQ&t=12207s) | [chapter-11-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-11-complete) | [Creating your app icon using Icon Composer](https://developer.apple.com/documentation/xcode/creating-your-app-icon-using-icon-composer) |
| 12 | Ship it to TestFlight (skippable, needs the paid program) | [3:31:37](https://www.youtube.com/watch?v=BsWzKZ3lLbQ&t=12697s) | [chapter-12-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-12-complete) | [Distributing your app for beta testing and releases](https://developer.apple.com/documentation/xcode/distributing-your-app-for-beta-testing-and-releases) |

## Go beyond

Encore stops where a first app should. When you want more, pick a row. Each one starts from the end of that chapter,
so check out its tag, start a branch, and build on it:

```bash
git switch -c my-setlist-reorder chapter-07-complete
```

To add something to the finished app instead, start from `chapter-12-complete`. The videos build their own small
sample apps, so you'll be fitting the idea into Encore yourself. That's the practice.

| After | Take it further | Watch or read |
|---|---|---|
| [Ch 0](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-00-complete) | Run on your iPhone without the cable | [How to Connect Your iPhone/iPad to Xcode for Testing](https://youtu.be/aM3QnAT-Q-Q) |
| [Ch 0](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-00-complete) | Write tests: code that checks your other code | [Custom types and Swift Testing](https://youtu.be/E_vqv2JknW0) |
| [Ch 1](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-01-complete) | Arrange rows and screens with more control | [SwiftUI Layout Essentials: Stacks, Spacers, & Dividers](https://youtu.be/cn80HRek83Y) |
| [Ch 2](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-02-complete) | Style your lists and group rows into sections | [SwiftUI Dynamic Lists Tutorial](https://youtu.be/aUtXo0VTxE8) |
| [Ch 3](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-03-complete) | Know which of `@State`, `@Binding` and `@Observable` to reach for | [@State vs @Binding vs @Observable: SwiftUI State Explained](https://youtu.be/6P3SFy1iL6I) |
| [Ch 4](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-04-complete) | Show an error message under a field, not just a disabled Save button | [Advanced SwiftUI Form Validation](https://youtu.be/X6KXdmcjuCU) |
| [Ch 4](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-04-complete) | Dismiss the keyboard with a Done button | [Fix the Stuck Keyboard in SwiftUI](https://youtu.be/AYb2aYsuOQU) |
| [Ch 5](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-05-complete) | Sync your shows across devices with iCloud | [SwiftData + CloudKit Sync](https://youtu.be/rtlVb6aazFg) |
| [Ch 6](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-06-complete) | Make the star rating read properly in VoiceOver | [SwiftUI Accessibility Tutorial](https://youtu.be/YhW_rz1TVaU) |
| [Ch 6](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-06-complete) | Animate the stars when you tap them | [SwiftUI Animations — Complete Guide](https://youtu.be/kaI-aBljU9M) |
| [Ch 7](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-07-complete) | Take a new photo with the camera (needs a real iPhone) | [SwiftUI Camera Tutorial](https://youtu.be/ik1QRc_kN9M) |
| [Ch 7](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-07-complete) | Pick several photos, or a video | [SwiftUI PhotosPicker Tutorial](https://youtu.be/cPTmGVY4xrM) |
| [Ch 7](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-07-complete) | Understand what `async` and `await` are doing | [Swift Concurrency for Beginners](https://youtu.be/CW6FxISpuxw) |
| [Ch 7](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-07-complete) | Drag songs to reorder the setlist | [onMove(perform:)](https://developer.apple.com/documentation/swiftui/dynamicviewcontent/onmove(perform:)) (Apple docs) |
| [Ch 8](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-08-complete) | Get a reminder before a show | [Notifications: Local & Interactive](https://youtu.be/yTtB5eKrahM) |
| [Ch 8](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-08-complete) | Put an upcoming show in the Calendar app | [SwiftUI Calendar Integration](https://youtu.be/5bZUVNO6rxo) |
| [Ch 8](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-08-complete) | Give search its own tab | [SwiftUI Floating Search Bar](https://youtu.be/V3LFj7U-cJA) |
| [Ch 8](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-08-complete) | Go deeper on dates, time zones and formatting | [Swift Date: TimeZones, Formatting, and Date Arithmetic](https://youtu.be/JAyrYsbBkTU) |
| [Ch 9](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-09-complete) | Turn your stats into charts | [Build Charts in SwiftUI](https://youtu.be/W-Ys4U6JIdU) |
| [Ch 9](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-09-complete) | Learn more ways to export a view as an image | [Export a SwiftUI View as an Image (ImageRenderer)](https://youtu.be/xqY9eeFnZJ8) |
| [Ch 9](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-09-complete) | Give the shared ticket its own file name | [Transferable](https://developer.apple.com/documentation/coretransferable/transferable) (Apple docs) |
| [Ch 10](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-10-complete) | Build a welcome with several pages | [How to Build SwiftUI Onboarding That Guides New Users](https://youtu.be/nh809wJg1fQ) |
| [Ch 10](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-10-complete) | Add buttons, such as Add Show, to an empty state | [ContentUnavailableView SwiftUI 2026](https://youtu.be/FeNIGjSpaCo) |
| [Ch 10](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-10-complete) | Add more buttons, such as Retry, to the save-failed alert | [SwiftUI Alerts Tutorial](https://youtu.be/mq9m3NA3joc) |
| [Ch 11](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-11-complete) | Let people choose between app icons | [App Icons in Xcode: The Complete Guide](https://youtu.be/GZtmwzvEdc0) |
| [Ch 11](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-11-complete) | Go further with glass effects in Icon Composer | [Master Glass Icons with Icon Composer!](https://youtu.be/srOFdUvRmsc) |
| [Ch 11](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-11-complete) | Design your own launch screen | [SwiftUI Launch Screen Tutorial](https://youtu.be/258xklh5sVk) |
| [Ch 12](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-12-complete) | Go from TestFlight to the App Store | [App Store Submission 2026: The Complete Step-by-Step Guide](https://youtu.be/zionIAZlsuY) |
| [Ch 12](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-12-complete) | Avoid the common App Store rejections | [Why Apps Get Rejected from the App Store](https://youtu.be/CGW3_eRM1G0) |

## Common mistakes

- **"Crash: No Observable object of type ShowStore found."** The store was never put in the environment. Add
  `.environment(store)` in `EncoreApp`, and `.environment(ShowStore.preview)` on the preview.
- **"My show is gone after I relaunch."** The old build is still running, or the store function doesn't save. Press
  ⌘R, then check that `try context.save()` is in that function.
- **"Cannot find 'Show' in scope."** The file was saved outside the Encore folder. Drag it into the Encore folder in
  the navigator.
- **"I added `.searchable` and there's no search bar."** It's hidden until you pull the list down, or it's attached
  outside the `NavigationStack`. Pull down first. If it's still missing, put `.searchable` on the `List` inside the
  `NavigationStack`.
- **"Product ▸ Archive is greyed out."** The run destination is a simulator. Pick Any iOS Device, then Archive.

## More from Noah Does Coding

- [SwiftUI for Beginners playlist](https://www.youtube.com/playlist?list=PLEyXxNw1tXpk): single-topic lessons on
  everything this course uses.
- [App Store Submission 2026: The Complete Step-by-Step Guide](https://youtu.be/zionIAZlsuY): chapter 12 stops
  at TestFlight; this takes your app the rest of the way.
- [SwiftUI Full Course 2026: Build & Ship a Real iOS App](https://youtu.be/iitYctFf6BE): last year's edition.
- [All SwiftUI videos, newest first](https://www.youtube.com/playlist?list=PLbeGXTt3IOd9-PMvAvpwTOXfV3T8h6jfM)

### Other editions

- **React Native Full Course 2027:** coming 2027.
- **Flutter Full Course 2027:** coming 2027.

## License

MIT. See [LICENSE](LICENSE).
