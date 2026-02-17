class FormRegisterState {
  final String email;
  final String password;
  final bool isLoading;
  final String? error;
  final bool success;
  final bool showValidation;

  FormRegisterState({
    this.email = '',
    this.password = '',
    this.isLoading = false,
    this.error,
    this.success = false,
    this.showValidation = false,
  });

  FormRegisterState copyWith({
    String? email,
    String? password,
    bool? isValid,
    bool? isLoading,
    String? error,
    bool? success,
    bool? showValidation,
  }) {
    return FormRegisterState(
      email: email ?? this.email,
      password: password ?? this.password,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      success: success ?? this.success,
      showValidation: showValidation ?? this.showValidation,
    );
  }

  bool get isValidEmail => email.contains('@');
  bool get isValidPassword => password.length >= 6;
}
