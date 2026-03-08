abstract class Failure implements Exception {
  const Failure(this.message, this.stackTrace, {this.errorCode}) : super();

  final String message;
  final StackTrace stackTrace;
  final String? errorCode;

  /// Get user-friendly message based on error code
  String get userMessage => message;
}

class BadRequestFailure extends Failure {
  const BadRequestFailure({
    required StackTrace stackTrace,
    String? message,
    String? errorCode,
  }) : super(message ?? 'Bad request', stackTrace, errorCode: errorCode);
}

class BadCertificateFailure extends Failure {
  const BadCertificateFailure({
    required StackTrace stackTrace,
    String? message,
    String? errorCode,
  }) : super(message ?? 'Bad Certificate', stackTrace, errorCode: errorCode);
}

class InternalServerErrorFailure extends Failure {
  const InternalServerErrorFailure({
    required StackTrace stackTrace,
    String? message,
    String? errorCode,
  }) : super(
         message ?? 'Internal Server Error, please try again later.',
         stackTrace,
         errorCode: errorCode,
       );
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({
    required StackTrace stackTrace,
    String? message,
    String? errorCode,
  }) : super(message ?? 'Access denied', stackTrace, errorCode: errorCode);
}

class ForbiddenFailure extends Failure {
  const ForbiddenFailure({
    required StackTrace stackTrace,
    String? message,
    String? errorCode,
  }) : super(message ?? 'Access forbidden', stackTrace, errorCode: errorCode);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure({
    required StackTrace stackTrace,
    String? message,
    String? errorCode,
  }) : super(
         message ?? 'The requested information could not be found',
         stackTrace,
         errorCode: errorCode,
       );
}

class ConflictFailure extends Failure {
  const ConflictFailure({
    required StackTrace stackTrace,
    String? message,
    String? errorCode,
  }) : super(message ?? 'Resource conflict', stackTrace, errorCode: errorCode);
}

class ValidationFailure extends Failure {
  const ValidationFailure({
    required StackTrace stackTrace,
    String? message,
    String? errorCode,
  }) : super(message ?? 'Validation error', stackTrace, errorCode: errorCode);
}

class ConnectionTimeoutFailure extends Failure {
  const ConnectionTimeoutFailure({
    required StackTrace stackTrace,
    String? message,
    String? errorCode,
  }) : super(message ?? 'Connection Timeout', stackTrace, errorCode: errorCode);
}

class SendTimeoutFailure extends Failure {
  const SendTimeoutFailure({
    required StackTrace stackTrace,
    String? message,
    String? errorCode,
  }) : super(message ?? 'Send Timeout', stackTrace, errorCode: errorCode);
}

class ReceiveTimeoutFailure extends Failure {
  const ReceiveTimeoutFailure({
    required StackTrace stackTrace,
    String? message,
    String? errorCode,
  }) : super(message ?? 'Receive Timeout', stackTrace, errorCode: errorCode);
}

class BadResponseFailure extends Failure {
  const BadResponseFailure({
    required StackTrace stackTrace,
    String? message,
    String? errorCode,
  }) : super(message ?? 'Bad Response', stackTrace, errorCode: errorCode);
}

class CancelFailure extends Failure {
  const CancelFailure({
    required StackTrace stackTrace,
    String? message,
    String? errorCode,
  }) : super(message ?? 'Request cancelled', stackTrace, errorCode: errorCode);
}

class ConnectionErrorFailure extends Failure {
  const ConnectionErrorFailure({
    required StackTrace stackTrace,
    String? message,
    String? errorCode,
  }) : super(
         message ?? 'Connection Error. Please check your internet connection.',
         stackTrace,
         errorCode: errorCode,
       );
}

class UnknownFailure extends Failure {
  UnknownFailure({
    required StackTrace stackTrace,
    String? message,
    String? errorCode,
  }) : super(
         message ?? 'Unknown error occurred',
         stackTrace,
         errorCode: errorCode,
       );
}

class AppFailure extends Failure {
  AppFailure({
    required StackTrace stackTrace,
    String? message,
    String? errorCode,
  }) : super(message ?? 'Operation failed', stackTrace, errorCode: errorCode);
}
