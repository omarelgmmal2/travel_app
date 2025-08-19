import 'package:flutter/material.dart';
import 'package:travel_app/core/design/custom_app_bar.dart';
import 'package:travel_app/core/utils/app_color.dart';
import 'package:travel_app/core/utils/spacing.dart';
import 'package:travel_app/core/utils/text_style_theme.dart';
import 'package:travel_app/view/widget/app_drawer.dart';

class FiltersScreen extends StatefulWidget {
  const FiltersScreen({super.key,});

  @override
  State<FiltersScreen> createState() => _FiltersScreenState();
}

class _FiltersScreenState extends State<FiltersScreen> {

  var summer = false;
  var winter = false;
  var family = false;

  Widget buildSwitchListTile({
   required String title,
   required String subtitle,
   required var currentValue,
   required Function(bool)? updateValue,
}) {
    return SwitchListTile(
      activeColor: AppColor.amberAccent,
      inactiveThumbColor: AppColor.white,
      title: Text(title),
      subtitle: Text(subtitle),
      value: currentValue,
      onChanged: updateValue,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: Text(
          "الفلترة",
          style: TextStyleTheme.textStyle20Medium,
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.save),
            onPressed: () {},
          )
        ],
      ),
      drawer: AppDrawer(),
      body: Column(
        children: [
          verticalSpace(40),
          Expanded(
            child: ListView(
              children: [
                buildSwitchListTile(
                  title: 'الرحلات الصيفية فقط',
                  subtitle: 'إظهار الرحلات في فصل الصيف فقط',
                  currentValue: summer,
                  updateValue: (newValue) {
                    setState(() {
                      summer = newValue;
                    });
                  },
                ),
                buildSwitchListTile(
                  title: 'الرحلات الشتوية فقط',
                  subtitle: 'إظهار الرحلات في فصل الشتاء فقط',
                  currentValue: winter,
                     updateValue: (newValue) {
                    setState(() {
                      winter = newValue;
                    });
                  },
                ),
                buildSwitchListTile(
                  title: 'للعائلات',
                  subtitle: 'إظهار الرحلات التي للعائلات فقط',
                  currentValue: family,
                   updateValue: (newValue) {
                    setState(() {
                      family = newValue;
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
