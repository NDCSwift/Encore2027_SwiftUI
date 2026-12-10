# Encore — SwiftUI Full Course 2027

<!-- Upload day: replace <VIDEO_URL> everywhere with the video's watch URL (https://www.youtube.com/watch?v=…),
     correct the chapter timestamps (estimates until the edit is final), and fill <PLAYLIST_URL> and
     <APP_STORE_GUIDE_URL>. When the React Native and Flutter editions go live, link them below. -->

Encore is a personal concert log for iPhone: the shows you've **attended**, the ones that are **upcoming**, and
**stats** worked out from them. You can rate a show, keep its setlist and a photo, search, see a countdown to the next
one, and share any show as a ticket-stub image.

This repo is the finished code from **SwiftUI Full Course 2027: Build Your First iPhone App** on Noah Does Coding,
where you build all of it from an empty Xcode project with no coding experience.

▶ **Watch the course:** <VIDEO_URL>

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
| 0 | Setup: Xcode 27, a new project, and Encore running on the simulator and your iPhone | [0:00:00](<VIDEO_URL>&t=0s) | [chapter-00-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-00-complete) | [Creating an Xcode project for an app](https://developer.apple.com/documentation/xcode/creating-an-xcode-project-for-an-app) |
| 1 | Your first screen: a list of three shows | [0:18:12](<VIDEO_URL>&t=1092s) | [chapter-01-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-01-complete) | [List](https://developer.apple.com/documentation/swiftui/list) · [Text](https://developer.apple.com/documentation/swiftui/text) · [Identifiable](https://developer.apple.com/documentation/swift/identifiable) |
| 2 | Attended / Upcoming / Stats tabs, and a detail screen with a status badge | [0:39:00](<VIDEO_URL>&t=2340s) | [chapter-02-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-02-complete) | [TabView](https://developer.apple.com/documentation/swiftui/tabview) · [NavigationStack](https://developer.apple.com/documentation/swiftui/navigationstack) · [navigationDestination(for:destination:)](https://developer.apple.com/documentation/swiftui/view/navigationdestination(for:destination:)) |
| 3 | One shared store for every screen; each tab filters it by status | [0:59:06](<VIDEO_URL>&t=3546s) | [chapter-03-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-03-complete) | [Observable()](https://developer.apple.com/documentation/observation/observable()) · [Environment](https://developer.apple.com/documentation/swiftui/environment) · [Managing model data in your app](https://developer.apple.com/documentation/swiftui/managing-model-data-in-your-app) |
| 4 | Add and edit shows with one form, shown as a sheet | [1:17:00](<VIDEO_URL>&t=4620s) | [chapter-04-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-04-complete) | [Form](https://developer.apple.com/documentation/swiftui/form) · [DatePicker](https://developer.apple.com/documentation/swiftui/datepicker) · [Picker](https://developer.apple.com/documentation/swiftui/picker) · [Binding](https://developer.apple.com/documentation/swiftui/binding) · [sheet(isPresented:onDismiss:content:)](https://developer.apple.com/documentation/swiftui/view/sheet(ispresented:ondismiss:content:)) |
| 5 | Shows saved with SwiftData, so they survive a relaunch | [1:43:36](<VIDEO_URL>&t=6216s) | [chapter-05-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-05-complete) | [SwiftData](https://developer.apple.com/documentation/swiftdata) · [Model()](https://developer.apple.com/documentation/swiftdata/model()) · [ModelContainer](https://developer.apple.com/documentation/swiftdata/modelcontainer) · [ModelContext](https://developer.apple.com/documentation/swiftdata/modelcontext) |
| 6 | Swipe to delete, and a star rating when you mark a show attended | [2:05:00](<VIDEO_URL>&t=7500s) | [chapter-06-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-06-complete) | [swipeActions(edge:allowsFullSwipe:content:)](https://developer.apple.com/documentation/swiftui/view/swipeactions(edge:allowsfullswipe:content:)) |
| 7 | A setlist and a photo for every show | [2:26:42](<VIDEO_URL>&t=8802s) | [chapter-07-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-07-complete) | [PhotosPicker](https://developer.apple.com/documentation/photosui/photospicker) · [Concurrency (async/await)](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/concurrency/) |
| 8 | Search both lists, and an "in 12 days" countdown | [2:52:54](<VIDEO_URL>&t=10374s) | [chapter-08-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-08-complete) | [searchable(text:placement:prompt:)](https://developer.apple.com/documentation/swiftui/view/searchable(text:placement:prompt:)) · [Calendar](https://developer.apple.com/documentation/foundation/calendar) |
| 9 | Stats from your shows, and a shareable ticket-stub image | [3:09:12](<VIDEO_URL>&t=11352s) | [chapter-09-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-09-complete) | [ImageRenderer](https://developer.apple.com/documentation/swiftui/imagerenderer) · [ShareLink](https://developer.apple.com/documentation/swiftui/sharelink) |
| 10 | A welcome screen shown once, empty states, and an alert when saving fails | [3:40:24](<VIDEO_URL>&t=13224s) | [chapter-10-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-10-complete) | [AppStorage](https://developer.apple.com/documentation/swiftui/appstorage) · [ContentUnavailableView](https://developer.apple.com/documentation/swiftui/contentunavailableview) · [alert(_:isPresented:actions:message:)](https://developer.apple.com/documentation/swiftui/view/alert(_:ispresented:actions:message:)) |
| 11 | An app icon made in Icon Composer, in Default, Dark and Tinted | [4:11:54](<VIDEO_URL>&t=15114s) | [chapter-11-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-11-complete) | [Creating your app icon using Icon Composer](https://developer.apple.com/documentation/xcode/creating-your-app-icon-using-icon-composer) |
| 12 | Ship it to TestFlight (skippable, needs the paid program) | [4:22:18](<VIDEO_URL>&t=15738s) | [chapter-12-complete](https://github.com/NDCSwift/Encore2027_SwiftUI/tree/chapter-12-complete) | [Distributing your app for beta testing and releases](https://developer.apple.com/documentation/xcode/distributing-your-app-for-beta-testing-and-releases) |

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

- [SwiftUI for Beginners playlist](<PLAYLIST_URL>): single-topic lessons on everything this course uses.
- [App Store Submission Complete Guide](<APP_STORE_GUIDE_URL>): chapter 12 stops at TestFlight; this takes your app
  the rest of the way.
- [SwiftUI Full Course 2026: Build & Ship a Real iOS App](https://youtu.be/iitYctFf6BE): last year's edition.
- [SwiftData + CloudKit Sync: Full Setup Guide for Multi-Device iOS Apps](https://youtu.be/rtlVb6aazFg): the next
  step if you want your shows on every device.
- [All SwiftUI videos, newest first](https://www.youtube.com/playlist?list=PLbeGXTt3IOd9-PMvAvpwTOXfV3T8h6jfM)

### Other editions

- **React Native Full Course 2027:** coming 2027.
- **Flutter Full Course 2027:** coming 2027.

## License

MIT. See [LICENSE](LICENSE).
