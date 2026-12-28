import 'package:flutter/cupertino.dart';

import '../../components/custom_labeltext.dart';
import '../../components/custom_textField.dart';

class DescriptionInput extends StatelessWidget {
  final ValueChanged<String> onChanged;
  const DescriptionInput({required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LabelText(label: "Activity Description",astrick: true,),
        const SizedBox(height: 10),
        CustomTextFormField(
          hintText: 'Activity Description',
          maxlines: 4,
          onChanged: onChanged,
          textInputAction: TextInputAction.done,
          validator: (v) {
            if (v == null || v.trim().isEmpty) {
              return 'Please enter a description';
            } else if (v.trim().length < 25) {
              return 'Description must be at least 25 characters long';
            }
            return null;
          },
        ),
      ],
    );
  }
}