import 'package:bloc/bloc.dart';
import 'package:form_test/presentation/form/bloc/form_register_event.dart';
import 'package:form_test/presentation/form/bloc/form_register_state.dart';

class FormRegisterBloc extends Bloc<FormRegisterEvent, FormRegisterState> {
  FormRegisterBloc() : super(FormRegisterState()) {
    on<EmailChanged>(_onEmailChanged);
    on<PasswordChanged>(_onPasswordChanged);
    on<RegisterSubmitted>(_onRegisterSubmitted);
  }

  void _onEmailChanged(EmailChanged event, Emitter<FormRegisterState> emit) {
    emit(state.copyWith(email: event.email));
  }

  void _onPasswordChanged(
    PasswordChanged event,
    Emitter<FormRegisterState> emit,
  ) {
    emit(state.copyWith(password: event.password));
  }

  void _onRegisterSubmitted(
    RegisterSubmitted event,
    Emitter<FormRegisterState> emit,
  ) async {
    emit(state.copyWith(showValidation: true, error: null));

    if (!state.isValidEmail || !state.isValidPassword) return;

    emit(state.copyWith(isLoading: true));

    await Future.delayed(const Duration(seconds: 2));

    if (state.email == 'admin@example.com') {
      emit(state.copyWith(isLoading: false, error: 'Email already in use'));
    } else {
      emit(state.copyWith(isLoading: false, success: true));
    }
  }
}
