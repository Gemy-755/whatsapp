import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:whatsapp_ui/main.dart';

void main() {
  testWidgets('WhatsApp chat UI renders AppBar, messages, and input bar cleanly',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('John Safwat'), findsOneWidget);
    expect(find.byIcon(Icons.arrow_back_ios_new), findsOneWidget);
    expect(find.byIcon(Icons.call_outlined), findsOneWidget);
    expect(find.byIcon(Icons.videocam_outlined), findsOneWidget);
    expect(find.byIcon(Icons.more_vert), findsOneWidget);

    expect(find.text('Hello !'), findsNWidgets(2));
    expect(
      find.text(
        "Hey! Have you ever thought about how random moments can sometimes turn into the best memories? It's like the universe loves to surprise us when we least expect it!",
      ),
      findsOneWidget,
    );
    expect(find.byType(Image), findsOneWidget);

    final Finder fifthMessageFinder =
        find.text('what a Great Content To learn Flutter');
    final Finder chatScrollable = find.descendant(
      of: find.byType(ListView),
      matching: find.byType(Scrollable),
    );
    await tester.scrollUntilVisible(
      fifthMessageFinder,
      100,
      scrollable: chatScrollable,
    );
    expect(fifthMessageFinder, findsOneWidget);

    expect(find.text('Type a Message ...'), findsOneWidget);
    expect(find.byIcon(Icons.camera_alt_outlined), findsOneWidget);
    expect(find.byIcon(Icons.send_outlined), findsOneWidget);
    expect(find.byIcon(Icons.mic_none_outlined), findsOneWidget);
  });

  testWidgets('Sending a message appends it to chat and clears input field',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    const String newMessage = 'Flutter Task One Completed!';
    await tester.enterText(find.byType(TextFormField), newMessage);
    await tester.tap(find.byIcon(Icons.send_outlined));
    await tester.pumpAndSettle();

    expect(find.text(newMessage), findsOneWidget);

    final TextFormField field =
        tester.widget<TextFormField>(find.byType(TextFormField));
    expect(field.controller?.text, isEmpty);
  });
}
