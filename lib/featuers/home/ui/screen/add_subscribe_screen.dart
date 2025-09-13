import 'package:fitness_time/core/theming/colors.dart';
import 'package:fitness_time/core/theming/style_app.dart';
import 'package:fitness_time/core/widgets/button_app.dart';
import 'package:fitness_time/core/widgets/text_form_field_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/db/db_helper.dart';
import '../../data/model/home_screen.dart';

class AddSubscriptionPage extends StatefulWidget {
  final SubscriptionModel? subscription; // لو جاي تعديل

  const AddSubscriptionPage({super.key, this.subscription});

  @override
  State<AddSubscriptionPage> createState() => _AddSubscriptionPageState();
}

class _AddSubscriptionPageState extends State<AddSubscriptionPage> {
  final nameController = TextEditingController();
  final startDateController = TextEditingController();
  final endDateController = TextEditingController();
  final priceController = TextEditingController();
  final db = DataBaseHelper.dataBaseHelper;

  @override
  void initState() {
    super.initState();
    if (widget.subscription != null) {
      nameController.text = widget.subscription!.name;
      startDateController.text = widget.subscription!.startDate;
      endDateController.text = widget.subscription!.endDate;
      priceController.text = widget.subscription!.price.toString();
    }
  }

  void saveSubscription() async {
    if (nameController.text.isEmpty ||
        startDateController.text.isEmpty ||
        endDateController.text.isEmpty ||
        priceController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("⚠️ من فضلك املأ كل الحقول")),
      );
      return;
    }

    if (widget.subscription == null) {
      // إضافة جديد
      final newSub = SubscriptionModel(
        name: nameController.text,
        startDate: startDateController.text,
        endDate: endDateController.text,
        price: double.tryParse(priceController.text) ?? 0.0,
      );
      await db.insertSubscription(newSub);
    } else {
      // تعديل
      final updatedSub = SubscriptionModel(
        id: widget.subscription!.id,
        name: nameController.text,
        startDate: startDateController.text,
        endDate: endDateController.text,
        price: double.tryParse(priceController.text) ?? 0.0,
      );
      await db.updateSubscription(updatedSub);
    }

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.subscription != null;

    return Directionality(
      // ✅ خلي كل الصفحة RTL
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(isEdit ? "✏️ تعديل مشترك" : "➕ إضافة مشترك"),
          backgroundColor: ColorsApp.backGroundWhite,
          centerTitle: true,
          scrolledUnderElevation: 0,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              spacing: 30,
              children: [
                AppTextFormField(
                  hintText: "اسم المشترك",
                  controller: nameController,
                  textAlign: TextAlign.right, // ✅ الكتابة تبدأ من اليمين
                  validator: (value) {},
                ),
                AppTextFormField(
                  hintText: "تاريخ البدء",
                  controller: startDateController,
                  textAlign: TextAlign.right,
                  validator: (value) {},
                ),
                AppTextFormField(
                  hintText: "تاريخ الانتهاء",
                  controller: endDateController,
                  textAlign: TextAlign.right,
                  validator: (value) {},
                ),
                AppTextFormField(
                  keyboardType: TextInputType.number,
                  hintText: "السعر",
                  controller: priceController,
                  textAlign: TextAlign.right,
                  validator: (value) {},
                ),
                AppTextButton(
                  buttonHeight: 60.h,
                  backgroundColor: Colors.teal,
                  buttonText: isEdit ? "تعديل" : "اضافة",
                  onPressed: saveSubscription,
                  textStyle: TextStyles.font20WhiteBold,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
} 

