# 📰 News App

A Flutter news application powered by [NewsAPI](https://newsapi.org). Browse news by category and source, preview articles, read the full story inside the app, and search across sources.

## 🎬 Demo

[▶️ Watch the demo](https://www.loom.com/share/aaae26a17d2843c4befa4bf23c768fe4)

## ✨ Features

- 🗂️ **Categories:** General, Business, Sports, Technology, Entertainment, Health and Science
- 📡 **Sources:** pick a news source within each category
- 👀 **Article preview:** a bottom sheet with the image and a short excerpt
- 🌐 **Full article:** opens inside the app using a WebView
- 🔍 **Search:** results update as you type
- 🌗 **Themes:** light and dark mode
- 🌍 **Localization:** English and Arabic

## 🛠 Tech Stack

| Purpose | Package |
|---|---|
| 🧠 State management | `provider` |
| 🔌 Networking | `dio`, `retrofit` |
| 📝 Request logging | `pretty_dio_logger` |
| 🔐 Environment variables | `flutter_dotenv` |
| 🖼️ Image caching | `cached_network_image` |
| 🌐 In-app browser | `webview_flutter` |
| 🎨 Icons | `iconsax_plus` |

## 📂 Project Structure

```
lib/
├── api_client/   # API client and interceptors
├── core/         # Theme, routes, localization, providers, extensions
├── models/       # Data models
├── ui/           # Screens and widgets
└── main.dart
```

## 🚀 Getting Started

1. 📥 Clone the repository:

   ```bash
   git clone https://github.com/reemadel018-ops/news_app.git
   cd news_app
   ```

2. 🔑 Get a free API key from [newsapi.org](https://newsapi.org/register).

3. 📄 Create a `.env` file in the project root:

   ```
   API_KEY=your_api_key
   ```

4. ▶️ Install dependencies, generate the code and run:

   ```bash
   flutter pub get
   dart run build_runner build
   flutter run
   ```
