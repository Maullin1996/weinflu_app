import 'package:flutter/material.dart';
import 'package:weinflu_app/config/app_routes.dart';
import 'package:weinflu_app/config/providers/user_provider.dart';
import 'package:weinflu_app/design/colors.dart';
import 'package:weinflu_app/design/copys.dart';
import 'package:weinflu_app/widgets/custom_image_decoration.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _formRegisterKey = GlobalKey<FormState>();
  bool checkBoxState = false;
  bool isloading = false;
  final Map<String, String> _inputValues = {};
  String userName = 'userName';
  String age = 'name';
  TextEditingController userInputController = TextEditingController();
  TextEditingController ageInputController = TextEditingController();

  late BoxDecoration userContainerDecoration;
  late BoxDecoration pswContainerDecoration;
  late BoxDecoration nameContainerDecoration;
  final defaultInputBorder = InputBorder.none;
  final defaultContainerInputDecoration = const BoxDecoration(
      color: WeinFluColors.brandSecondaryColor,
      borderRadius: BorderRadius.all(Radius.circular(8)));
  final activeContainerInputDecoration = BoxDecoration(
      color: WeinFluColors.brandSecondaryColor,
      border: Border.all(color: WeinFluColors.brandPrimaryColor, width: 2),
      borderRadius: const BorderRadius.all(Radius.circular(8)));
  final defaultInputLabelTheme = const TextStyle(
      fontSize: 13,
      color: WeinFluColors.brandLigthDarkColor,
      fontWeight: FontWeight.normal);

  @override
  void initState() {
    super.initState();
    userContainerDecoration = defaultContainerInputDecoration;
    pswContainerDecoration = defaultContainerInputDecoration;
    nameContainerDecoration = defaultContainerInputDecoration;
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
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                          border: Border.all(
                              color: WeinFluColors.brandLightColorBorder),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(12))),
                      child: IconButton(
                          onPressed: () {
                            Navigator.of(context)
                                .pushReplacementNamed(AppRoutes.login);
                          },
                          icon: const Icon(
                            Icons.arrow_back,
                            color: WeinFluColors.brandPrimaryColor,
                          )),
                    ),
                    const SizedBox(height: 35),
                    Text(
                      WeinfluCopys.signIn,
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      WeinfluCopys.lorem,
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    const SizedBox(height: 26),
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            child: const CustomImageDecoration(
                                img: 'assets/images/google.png',
                                name: WeinfluCopys.google),
                          ),
                        ),
                        const SizedBox(
                          width: 12,
                        ),
                        Expanded(
                          child: GestureDetector(
                            child: const CustomImageDecoration(
                                img: 'assets/images/facebook.png',
                                name: WeinfluCopys.facebook),
                          ),
                        ),
                      ],
                    ),
                    Container(
                      margin: const EdgeInsets.only(top: 33),
                      child: Row(
                        children: [
                          const Expanded(
                              child: Divider(
                                  color: WeinFluColors.brandLightColorBorder,
                                  thickness: 1.0)),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 14.0),
                            child: Text('Or',
                                style: Theme.of(context).textTheme.bodyLarge),
                          ),
                          const Expanded(
                              child: Divider(
                                  color: WeinFluColors.brandLightColorBorder,
                                  thickness: 1.0)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 35),
                    Center(
                        child: Form(
                            key: _formRegisterKey,
                            child: Column(
                              children: [
                                Container(
                                  height: 70,
                                  margin: const EdgeInsets.only(bottom: 24),
                                  padding: const EdgeInsets.only(
                                      left: 24, bottom: 4),
                                  decoration: userContainerDecoration,
                                  child: TextFormField(
                                    controller: userInputController,
                                    style:
                                        Theme.of(context).textTheme.labelSmall,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return WeinFluErrors.userError;
                                      }
                                      if (value.length >= 10) {
                                        return WeinFluErrors.userErrorLen;
                                      }
                                      return null;
                                    },
                                    onTap: () {
                                      setState(() {
                                        userContainerDecoration =
                                            activeContainerInputDecoration;
                                        pswContainerDecoration =
                                            defaultContainerInputDecoration;
                                        nameContainerDecoration =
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
                                      _inputValues[userName] = userNameValue!;
                                    },
                                    decoration: InputDecoration(
                                        border: defaultInputBorder,
                                        label: Text(
                                          WeinfluCopys.userInputLabel,
                                          style: defaultInputLabelTheme,
                                        )),
                                  ),
                                ),
                                Container(
                                  height: 70,
                                  padding: const EdgeInsets.only(
                                      left: 24, bottom: 4),
                                  margin: const EdgeInsets.only(bottom: 24),
                                  decoration: nameContainerDecoration,
                                  child: TextFormField(
                                    controller: ageInputController,
                                    style:
                                        Theme.of(context).textTheme.labelSmall,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return WeinFluErrors.ageError;
                                      }
                                      int age = int.tryParse(value) ?? 0;
                                      if (age < 18) {
                                        return WeinFluErrors.ageInvalid;
                                      }
                                      return null;
                                    },
                                    onTap: () {
                                      setState(() {
                                        userContainerDecoration =
                                            defaultContainerInputDecoration;
                                        pswContainerDecoration =
                                            defaultContainerInputDecoration;
                                        nameContainerDecoration =
                                            activeContainerInputDecoration;
                                      });
                                    },
                                    onTapOutside: (event) {
                                      setState(() {
                                        nameContainerDecoration =
                                            defaultContainerInputDecoration;
                                      });
                                    },
                                    onSaved: (nameValue) {
                                      _inputValues[age] = nameValue!;
                                    },
                                    decoration: InputDecoration(
                                        border: defaultInputBorder,
                                        label: Text(
                                          'Age',
                                          style: defaultInputLabelTheme,
                                        )),
                                  ),
                                ),
                                Container(
                                    height: 70,
                                    margin: const EdgeInsets.only(bottom: 24),
                                    padding: const EdgeInsets.only(
                                        left: 24, bottom: 4),
                                    decoration: pswContainerDecoration,
                                    child: TextFormField(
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
                                            nameContainerDecoration =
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
                                                WeinfluCopys.userPsInputLabel),
                                            labelStyle:
                                                defaultInputLabelTheme))),
                              ],
                            ))),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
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
                        const Text('I agree with',
                            style: TextStyle(
                                fontSize: 14,
                                color: WeinFluColors.brandLigthDarkColor)),
                        TextButton(
                            onPressed: () {},
                            child: const Text('Terms',
                                style: TextStyle(
                                    fontSize: 14,
                                    color: WeinFluColors.brandPrimaryColor))),
                        const Text('and',
                            style: TextStyle(
                                fontSize: 14,
                                color: WeinFluColors.brandLigthDarkColor)),
                        TextButton(
                            onPressed: () {},
                            child: const Text('Privacy',
                                style: TextStyle(
                                    fontSize: 14,
                                    color: WeinFluColors.brandPrimaryColor))),
                      ],
                    ),
                    Center(
                      child: Container(
                        margin: const EdgeInsets.only(top: 32, bottom: 36),
                        width: 398,
                        height: 64,
                        child: ElevatedButton(
                          onPressed: () async {
                            if (_formRegisterKey.currentState!.validate()) {
                              setState(() => isloading = true);
                              FocusManager.instance.primaryFocus?.unfocus();
                              await Future.delayed(
                                const Duration(seconds: 1),
                                () {},
                              );
                              print('Todos los campos estan ok 🤯');
                              setState(() => isloading = false);
                              userName = userInputController.text;
                              final userAge =
                                  int.tryParse(ageInputController.text) ?? 18;
                              UserProvider.of(context).userData.name = userName;
                              UserProvider.of(context).userData.age = userAge;
                              Navigator.of(context)
                                  .pushReplacementNamed(AppRoutes.home);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                              backgroundColor: WeinFluColors.brandPrimaryColor,
                              shape: const RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(8)))),
                          child: isloading
                              ? const Center(
                                  child: CircularProgressIndicator(
                                      color: WeinFluColors.brandSecondaryColor))
                              : Text(
                                  WeinfluCopys.started,
                                  style:
                                      Theme.of(context).textTheme.displayMedium,
                                ),
                        ),
                      ),
                    ),
                    const Divider(
                      color: WeinFluColors.brandLightColorBorder,
                      thickness: 1.0,
                    ),
                    Container(
                      margin: const EdgeInsets.only(top: 15),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text('Already have an account?',
                              style: Theme.of(context).textTheme.bodyMedium),
                          TextButton(
                              onPressed: () {
                                Navigator.of(context)
                                    .pushReplacementNamed(AppRoutes.login);
                              },
                              child: const Text('Log In',
                                  style: TextStyle(
                                      fontSize: 13,
                                      color: WeinFluColors.brandPrimaryColor)))
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}
