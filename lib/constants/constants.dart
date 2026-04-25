class AppConstants {
  // 🔁 change this when building release
  static const bool isProduction = false;

  // 🌐 Base URL switch
  static String get baseUrl {
    if (isProduction) {
      return "https://your-api.onrender.com"; // production
    } else {
      return "http://10.0.2.2:8000"; // emulator
      // or "http://192.168.1.5:8000" (real phone test)
    }
  }

  // 📡 Endpoint
  static const String scanEndpoint = "/scan-url";

  // 🔑 API Key (must match backend .env)
  static const String apiKey = "your_api_key_here";

  // 📦 Full URL helper
  static String get scanUrl => "$baseUrl$scanEndpoint";
}