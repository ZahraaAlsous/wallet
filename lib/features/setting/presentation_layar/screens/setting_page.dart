import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:wallet/common/widgets/app_app_bar_widget.dart';
import 'package:wallet/core/theam.dart';

class SettingPage extends StatelessWidget {
  SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppBarWidget(title: "settings".tr()),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // زر تغيير اللغة
            Card(
              margin: const EdgeInsets.all(12),
              child: ListTile(
                leading: const Icon(Icons.language),
                title: Text("change_language".tr()),
                subtitle: Text(
                  context.locale.languageCode == 'ar' ? "العربية" : "English",
                ),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  if (context.locale == const Locale('en')) {
                    context.setLocale(const Locale('ar'));
                  } else {
                    context.setLocale(const Locale('en'));
                  }
                },
              ),
            ),
            Card(
              margin:  EdgeInsets.all(12),
              child: Padding(
                padding:  EdgeInsets.all(20),
                child: Column(
                  children: [
                     CircleAvatar(
                      radius: 40,
                      backgroundColor: TheamColors.primaryColor,
                      child: Icon(Icons.person, size: 40, color: Colors.white),
                    ),
                     SizedBox(height: 16),
                    Text(
                      "developed_by".tr(),
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                     SizedBox(height: 8),
                     Text(
                      "Zahraa_Alsous".tr(),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                     SizedBox(height: 8),
                     Text(
                      "Flutter Developer",
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    const SizedBox(height: 16),

                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.code),
                            Text("https://github.com/ZahraaAlsous"),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.email, color: Colors.red),
                            Text("zahraaalsous3@gmail.com"),
                          ],
                        ),
                        Row(
                          children: [Icon(Icons.phone), Text("0963936931183")],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            Card(
              margin: const EdgeInsets.all(12),
              child: ListTile(
                leading: const Icon(Icons.info),
                title: Text("app_version".tr()),
                subtitle: const Text("1.0.0"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
