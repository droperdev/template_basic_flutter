abstract class FormRegisterEvent {}

class EmailChanged extends FormRegisterEvent {
  final String email;
  EmailChanged(this.email);
}

class PasswordChanged extends FormRegisterEvent {
  final String password;
  PasswordChanged(this.password);
}

class RegisterSubmitted extends FormRegisterEvent {}