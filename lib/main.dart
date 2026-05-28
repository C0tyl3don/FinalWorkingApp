import "package:flutter/material.dart";
import "screens/search_screen.dart";
import "package:provider/provider.dart";
import "providers/data_provider.dart";

void main() {
  runApp(MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DataProvider())
      ],
      child: const MyApp()
    )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SearchScreen(),
    );
  }
}





