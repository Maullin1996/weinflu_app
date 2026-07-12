import 'package:flutter/material.dart';
import 'package:weinflu_app/config/app_routes.dart';
import 'package:weinflu_app/config/providers/user_provider.dart';
import 'package:weinflu_app/design/colors.dart';
import 'package:weinflu_app/design/copys.dart';
import 'package:weinflu_app/design/radius.dart';
import 'package:weinflu_app/pages/helpers/validate_input.dart';

class LogInPage extends StatefulWidget {
  const LogInPage({super.key});

  @override
  State<LogInPage> createState() => _LogInPageState();
}

class _LogInPageState extends State<LogInPage> {
  final _formLoginKey = GlobalKey<FormState>();
  var checkBoxState = false;
  var userInputController = TextEditingController();
  bool isloading = false;
  late String userName;
  late BoxDecoration userContainerDecoration;
  late BoxDecoration pswContainerDecoration;
  final defaultInputBorder = InputBorder.none;
  final defaultContainerInputDecoration = const BoxDecoration(
      color: WeinFluColors.brandSecondaryColor,
      borderRadius: BorderRadius.all(WeinFluRadius.small));
  final activeContainerInputDecoration = BoxDecoration(
      color: WeinFluColors.brandSecondaryColor,
      border: Border.all(color: WeinFluColors.brandPrimaryColor, width: 2),
      borderRadius: const BorderRadius.all(WeinFluRadius.small));
  final defaultInputLabelTheme = const TextStyle(
      fontSize: 13,
      color: WeinFluColors.brandLigthDarkColor,
      fontWeight: FontWeight.normal);
  @override
  void initState() {
    super.initState();
    userContainerDecoration = defaultContainerInputDecoration;
    pswContainerDecoration = defaultContainerInputDecoration;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WeinFluColors.brandLightColor,
      body: SafeArea(
        top: true,
        bottom: true,
        child: GestureDetector(
          onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 30, 16, 0),
              child: SingleChildScrollView(
                child: Column(children: [
                  const Text(
                    WeinfluCopys.hello,
                    style: TextStyle(
                        color: WeinFluColors.brandPrimaryColor,
                        fontSize: 28,
                        fontWeight: FontWeight.bold),
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(16, 21, 16, 59),
                    child: const Text(
                      WeinfluCopys.lorem,
                      style: TextStyle(fontSize: 20),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Form(
                      key: _formLoginKey,
                      child: Column(
                        children: [
                          Container(
                            height: 70,
                            padding: const EdgeInsets.only(left: 24, bottom: 4),
                            decoration: userContainerDecoration,
                            child: TextFormField(
                                key: const Key('input-name'),
                                controller: userInputController,
                                style: Theme.of(context).textTheme.labelSmall,
                                validator: (value) => validateInput(value),
                                onTap: () {
                                  setState(() {
                                    userContainerDecoration =
                                        activeContainerInputDecoration;
                                    pswContainerDecoration =
                                        defaultContainerInputDecoration;
                                  });
                                },
                                onTapOutside: (event) {
                                  setState(() {
                                    userContainerDecoration =
                                        defaultContainerInputDecoration;
                                  });
                                },
                                onSaved: (userNameValue) {
                                  userName = userNameValue!;
                                },
                                decoration: InputDecoration(
                                    border: defaultInputBorder,
                                    label: Text(WeinfluCopys.userInputLabel,
                                        style: defaultInputLabelTheme))),
                          ),
                          Container(
                            height: 70,
                            padding: const EdgeInsets.only(left: 24, bottom: 4),
                            margin: const EdgeInsets.symmetric(vertical: 24),
                            decoration: pswContainerDecoration,
                            child: TextFormField(
                                key: const Key('input-psw'),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return WeinFluErrors.userPsw;
                                  }
                                  return null;
                                },
                                onTap: () {
                                  setState(() {
                                    pswContainerDecoration =
                                        activeContainerInputDecoration;
                                    userContainerDecoration =
                                        defaultContainerInputDecoration;
                                  });
                                },
                                onTapOutside: (event) {
                                  setState(() {
                                    pswContainerDecoration =
                                        defaultContainerInputDecoration;
                                  });
                                },
                                obscureText: true,
                                obscuringCharacter: '*',
                                decoration: InputDecoration(
                                    border: defaultInputBorder,
                                    label: const Text(
                                        WeinfluCopys.userPswInputLabel),
                                    labelStyle: defaultInputLabelTheme)),
                          ),
                          Row(
                            children: [
                              Checkbox(
                                shape: const RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(4))),
                                value: checkBoxState,
                                onChanged: (value) {
                                  setState(() {
                                    checkBoxState = !checkBoxState;
                                  });
                                },
                                checkColor: WeinFluColors.brandLightColor,
                                activeColor: WeinFluColors.brandPrimaryColor,
                              ),
                              const Expanded(
                                  child: Text(WeinfluCopys.rememberMe)),
                              TextButton(
                                onPressed: () {},
                                child: Text(
                                  WeinfluCopys.recoveryPassword,
                                  style: defaultInputLabelTheme,
                                ),
                              )
                            ],
                          ),
                          Container(
                            margin: const EdgeInsets.only(top: 32, bottom: 48),
                            width: 394,
                            height: 64,
                            child: ElevatedButton(
                              onPressed: () async {
                                if (_formLoginKey.currentState!.validate()) {
                                  setState(() => isloading = true);
                                  FocusManager.instance.primaryFocus?.unfocus();
                                  await Future.delayed(
                                    const Duration(seconds: 1),
                                    () {},
                                  );
                                  print('Todos lo campos estan ok 🤯');
                                  setState(() => isloading = false);
                                  // _formLoginKey.currentState!.save();
                                  userName = userInputController.text;
                                  UserProvider.of(context).userData.name =
                                      userName;
                                  Navigator.of(context).pushReplacementNamed(
                                      AppRoutes.home,
                                      arguments: userName);
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      WeinFluColors.brandPrimaryColor,
                                  shape: const RoundedRectangleBorder(
                                      borderRadius: BorderRadius.all(
                                          WeinFluRadius.small))),
                              child: isloading
                                  ? const Center(
                                      child: CircularProgressIndicator(
                                      color: WeinFluColors.brandSecondaryColor,
                                    ))
                                  : const Text(
                                      WeinfluCopys.logIn,
                                      style: TextStyle(
                                          color:
                                              WeinFluColors.brandSecondaryColor,
                                          fontSize: 28,
                                          fontWeight: FontWeight.bold),
                                    ),
                            ),
                          ),
                          const Row(
                            children: [
                              Expanded(
                                  child: Divider(
                                color: WeinFluColors.brandLightColorBorder,
                                thickness: 1.0,
                              )),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 14.0),
                                child: Text(WeinfluCopys.orContinue),
                              ),
                              Expanded(
                                  child: Divider(
                                color: WeinFluColors.brandLightColorBorder,
                                thickness: 1.0,
                              )),
                            ],
                          ),
                          const SizedBox(
                            height: 42,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: 189,
                                height: 69,
                                decoration: const BoxDecoration(
                                    color: WeinFluColors.brandSecondaryColor,
                                    borderRadius:
                                        BorderRadius.all(WeinFluRadius.small)),
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image(
                                      image: AssetImage(
                                          'assets/images/google.png'),
                                      width: 30,
                                    ),
                                    SizedBox(
                                      width: 12,
                                    ),
                                    Text(
                                      WeinfluCopys.google,
                                      style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.bold,
                                          color: WeinFluColors
                                              .brandLigthDarkColor),
                                    )
                                  ],
                                ),
                              ),
                              Container(
                                width: 189,
                                height: 69,
                                decoration: const BoxDecoration(
                                    color: WeinFluColors.brandSecondaryColor,
                                    borderRadius:
                                        BorderRadius.all(WeinFluRadius.small)),
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image(
                                      image: AssetImage(
                                          'assets/images/facebook.png'),
                                      width: 30,
                                    ),
                                    SizedBox(
                                      width: 12,
                                    ),
                                    Text(
                                      WeinfluCopys.facebook,
                                      style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.bold,
                                          color: WeinFluColors
                                              .brandLigthDarkColor),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                          const SizedBox(
                            height: 80,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(WeinfluCopys.notAMember),
                              TextButton(
                                  onPressed: () {
                                    Navigator.of(context).pushReplacementNamed(
                                        AppRoutes.register);
                                  },
                                  child: const Text(
                                    WeinfluCopys.registerNow,
                                    style: TextStyle(
                                        color: WeinFluColors.brandPrimaryColor,
                                        fontSize: 13),
                                  ))
                            ],
                          )
                        ],
                      ))
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
