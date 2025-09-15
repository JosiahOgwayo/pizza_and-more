class ApiConfig {
  // Base URL configuration
  static const String baseUrl = 'http://localhost/joshpizza/backend/api/login.php';
  static const int connectionTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000; // 30 seconds
  
  // Auth endpoints
  static const String login = '$baseUrl/login.php';
  static const String signup = '$baseUrl/signup.php';
  
  // Product endpoints
  static const String products = '$baseUrl/products.php';
  static const String categories = '$baseUrl/categories.php';
  
  // Cart endpoints
  static const String cart = '$baseUrl/cart.php';
  
  // Order endpoints
  static const String orders = '$baseUrl/orders.php';

  // Error messages
  static const String networkError = 'Network error occurred. Please check your connection.';
  static const String serverError = 'Server error occurred. Please try again later.';
  static const String invalidResponse = 'Invalid response from server.';
} 