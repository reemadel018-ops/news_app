import 'package:material_ui/material_ui.dart';

extension WidgetExtension on num {

  Widget get verticalSpacing => SizedBox(height: toDouble());
  Widget get horizontalSpacing => SizedBox(width: toDouble());
}