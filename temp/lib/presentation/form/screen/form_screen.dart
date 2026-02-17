import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:form_test/l10n/app_localizations.dart';
import 'package:form_test/presentation/form/bloc/form_register_bloc.dart';
import 'package:form_test/presentation/form/bloc/form_register_event.dart';
import 'package:form_test/presentation/form/bloc/form_register_state.dart';
import 'package:form_test/presentation/widgets/custom_text_form_field.dart';

class FormScreen extends StatelessWidget {
  const FormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle), centerTitle: true),
      body: BlocConsumer<FormRegisterBloc, FormRegisterState>(
        listenWhen: (previous, current) => previous.success != current.success,
        listener: (context, state) {
          if (state.success) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.formSubmitted)),
            );
          }
          if (state.error != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.error!)));
          }
        },
        builder: (context, state) {
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 16,
                children: <Widget>[
                  Text(l10n.registerUser.toUpperCase(), style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
        
                  )),
                  CustomTextFormField(
                    label: l10n.email,
                    onChanged: (value) => context.read<FormRegisterBloc>().add(
                      EmailChanged(value),
                    ),
                    errorText: state.showValidation && !state.isValidEmail
                        ? l10n.emailInvalid
                        : null,
                  ),

                  CustomTextFormField(
                    label: l10n.password,
                    onChanged: (value) => context.read<FormRegisterBloc>().add(
                      PasswordChanged(value),
                    ),
                    errorText: state.showValidation && !state.isValidPassword
                        ? l10n.passwordTooShort
                        : null,
                    obscureText: true,
                  ),
                  if (state.error != null) ...[
                    Text(state.error!, style: TextStyle(color: Colors.red)),
                  ],

                  state.isLoading
                      ? CircularProgressIndicator()
                      : ElevatedButton(
                          onPressed: () => context.read<FormRegisterBloc>().add(
                            RegisterSubmitted(),
                          ),

                          child: Text(l10n.submit),
                        ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
