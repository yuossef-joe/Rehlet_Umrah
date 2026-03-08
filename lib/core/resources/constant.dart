const appName = 'Akl Bait';

class ApiConstants {
  // Use http://10.0.2.2:8095/api/v1/ for Android emulator to reach host machine (Docker)
  // Use localhost for physical device or iOS simulator
  // Use https://akl.designwayseg.com/api/v1/ for production server
  // Use http://akl.designwayseg.com/api/v1/ for production server
  static const String baseUrl =
      'https://akl-bet-api-production.up.railway.app/api/v1/';
  static const String signUpEndPoint = 'auth/signup';
  static const String signInEndPoint = 'auth/signin';
  static const String otpEndPoint = "auth/verify-phone-otp";
  static const String resendOtpEndPoint = "auth/resend-otp";
  static const String resetPasswrodEndPoint = 'auth/reset-password';
  static const String forgotPasswordEndPoint = 'auth/forget-password';
  static const String logoutEndPoint = 'auth/logout';
  static const String refreshEndPoint = 'auth/refresh';
  static const String profileEndPoint = 'auth/profile';
  static const String addressEndPoint = 'addresses';
  static String deleteAddressByIdEndPoint(String id) => 'addresses/$id';
  static String editAddressByIdEndPoint(String id) => 'addresses/$id';
  static const String foodCategoriesEndPoint = 'categories/tag/main';
  static const String categoriesEndPoint = 'categories/tag/secondary';
  static const String suggestionEndPoint = 'vendors';
  static const String nearbyEndPoint = 'vendors/nearby';
  static const String ordersEndPoint = 'orders';
  static const String expolreEndPoint = 'users/Allexplores';
  static const String foodItemsEndPoint = 'food-items';
  static String foodItemsByIdEndPoint(String id) => 'food-items/$id';
  static String vendorFoodItemsEndPoint(String vendorId) =>
      'food-items/vendor/$vendorId';
  static String vendorCategoryEndPoint(String id) => 'vendors/category/$id';
  static String vendorEndpoint(String id) => 'vendors/$id';
  static const int apiTimeOut = 60000;
  static const String token = '';
  static const String empty = '';
  static const int zero = 0;
}

class ApiErrors {
  static const String badRequestError = 'badRequestError';
  static const String noContent = 'noContent';
  static const String forbiddenError = 'forbiddenError';
  static const String unauthorizedError = 'unauthorizedError';
  static const String notFoundError = 'notFoundError';
  static const String conflictError = 'conflictError';
  static const String internalServerError = 'internalServerError';
  static const String unknownError = 'unknownError';
  static const String timeoutError = 'timeoutError';
  static const String defaultError = 'defaultError';
  static const String cacheError = 'cacheError';
  static const String noInternetError = 'noInternetError';
  static const String loadingMessage = 'loading_message';
  static const String retryAgainMessage = 'retry_again_message';
  static const String ok = 'Ok';
}
