import 'package:flutter_test/flutter_test.dart';
import 'package:form_test/presentation/form/bloc/form_register_bloc.dart';
import 'package:form_test/presentation/form/bloc/form_register_event.dart';
import 'package:form_test/presentation/form/bloc/form_register_state.dart';

void main() {
  group('FormRegisterBloc', () {
    test('valid submission succeeds', () async {
      final bloc = FormRegisterBloc();

      bloc.add(EmailChanged('user@example.com'));
      bloc.add(PasswordChanged('password'));
      bloc.add(RegisterSubmitted());

      await Future.delayed(const Duration(seconds: 3));

      expect(bloc.state.success, isTrue);
    });

    test('submission with existing email fails', () async {
      final bloc = FormRegisterBloc();

      bloc.add(EmailChanged('admin@example.com'));
      bloc.add(PasswordChanged('password'));
      bloc.add(RegisterSubmitted());

      await Future.delayed(const Duration(seconds: 3));

      expect(bloc.state.error, isNotNull);
    });
  });
}
