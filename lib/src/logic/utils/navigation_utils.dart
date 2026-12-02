import 'package:material_ui/material_ui.dart';
import '../../view/widgets/custom_alert.dart';
import 'package:basico_core/l10n/basico_localizations.dart';

Future<T?> pushPage<T extends Object?>(
  BuildContext context,
  Widget page,
) async {
  return Navigator.push<T>(
    context,
    MaterialPageRoute<T>(builder: (_) => page),
  );
}

Future<T?> replacePage<T extends Object?, TO extends Object?>(
  BuildContext context,
  Widget page,
) async {
  return Navigator.pushReplacement<T, TO>(
    context,
    MaterialPageRoute<T>(builder: (_) => page),
  );
}

Future<T?> pushPageAndRemoveAll<T extends Object?>(
  BuildContext context,
  Widget page,
) async {
  return Navigator.pushAndRemoveUntil<T>(
    context,
    MaterialPageRoute(
      builder: (context) => page,
    ),
    (route) => false,
  );
}

void popPage<T>(BuildContext context, [T? value]) {
  Navigator.pop<T>(context, value);
}

Future<T?> showSheet<T>({
  required BuildContext context,
  required Widget Function(BuildContext) builder,
  bool draggable = true,
  bool dismissible = true,
}) {
  return showModalBottomSheet<T>(
    context: context,
    builder: builder,
    isScrollControlled: true,
    isDismissible: dismissible,
    enableDrag: draggable,
    backgroundColor: Colors.transparent,
  );
}

Future<void> showFormEditionDialog(BuildContext context) {
  return showDialog(
    context: context,
    builder: (dialogContext) {
      return CustomAlert(
        title: BasicoLocalizations.of(context)!.warning,
        description: BasicoLocalizations.of(context)!.abandonFormWarning,
        image: "assets/images/warning.svg",
        color: Colors.red,
        acceptationText: BasicoLocalizations.of(context)!.quit,
        onAccepted: () {
          popPage(context);
        },
      );
    },
  );
}
