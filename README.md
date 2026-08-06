# 🖼️ ImageCache
A small SwiftUI demo of a thread-safe, actor-based image cache that dedupes in-flight network requests.

---

## 🤔 What this is
This project shows how to build a simple `actor`-backed image cache for SwiftUI so a scrolling list of avatars never fires duplicate downloads for the same URL. A `RosterStore` simulates loading a list of people (with a redacted "skeleton" placeholder state), and a custom `URLProtocol` (`NetworkSpy`) logs every outgoing request so you can watch the console and confirm the cache is actually preventing repeat fetches.

## ✅ Why you'd use it
- **Actor-isolated cache** — `ImageCache` is an `actor`, so its internal dictionary is safe from concurrent access without manual locking.
- **In-flight request deduping** — if two views ask for the same URL at once, the second call awaits the first's already-running `Task` instead of starting a new download.
- **Built-in verification with `NetworkSpy`** — a custom `URLProtocol` counts and logs each request per URL, giving you a simple way to prove the cache is working instead of just hoping it is.

## 📺 Watch on YouTube
[![Watch on YouTube](https://img.shields.io/badge/YouTube-Watch%20the%20Tutorial-red?style=for-the-badge&logo=youtube)](https://www.youtube.com/watch?v=oC2IJAAQIxQ)

> This project was built for the [NoahDoesCoding YouTube channel](https://www.youtube.com/@NoahDoesCoding).

---

## 🚀 Getting Started
### 1. Clone
```bash
git clone https://github.com/NDCSwift/ImageCache_SwiftUI.git
```

### 2. Open
Open `ImageCache.xcodeproj` in Xcode.

### 3. Team
Select your Apple Developer team under **Signing & Capabilities**.

### 4. Bundle ID
Update the bundle identifier if you plan to run this on a physical device.

## 🛠️ Notes
- `RosterStore.load()` simulates a network call by swapping a placeholder roster for a "real" one after a short delay — the list uses `.redacted(reason: .placeholder)` to show a skeleton state while loading.
- Avatar images are loaded from [picsum.photos](https://picsum.photos) through `ImageCache`, so pull-to-reload or re-navigating the list reuses cached images instead of re-downloading them.
- `NetworkSpy` only intercepts requests to `picsum.photos` — check the Xcode console for `-> GET ... request #N` logs to see the cache dedupe duplicate calls in real time.

## 📦 Requirements
- iOS 26+
- Xcode 26+
- Swift 6

📺 [Watch the guide on YouTube](https://www.youtube.com/watch?v=oC2IJAAQIxQ)
