import 'package:material_ui/material_ui.dart';
import 'package:title_widget/title_widget.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});

  Widget get background =>
      RectClipperView(child: Image.asset('assets/images/1.webp'));

  Widget get title => const RectGlassTitle(
        text: 'Forgotten Dreams',
        effectOptions: GlassEffectOptions(blur: (12, 2)),
        textColor: Colors.white,
      );

  Widget get icon => const Padding(
        padding: EdgeInsets.only(top: 240),
        child: RectGlassTitle(
          widget: Icon(Icons.hiking, color: Colors.white),
          effectOptions: GlassEffectOptions(blur: (12, 2)),
        ),
      );

  @override
  Widget build(BuildContext context) => MaterialApp(
        home: Scaffold(
          backgroundColor: Colors.black,
          body: Center(
            child: Stack(
              alignment: Alignment.center,
              children: [background, icon, title],
            ),
          ),
        ),
        debugShowCheckedModeBanner: false,
      );
}
