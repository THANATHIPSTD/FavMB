import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(ChangeNotifierProvider(create: (_) => FavoriteProvider(), child: MyApp()));
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: FavoriteListScreen());
  }
}

class FavoriteListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Favorite List'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Consumer<FavoriteProvider>(
        builder: (context, provider, child) {
          return ListView.builder(
            itemCount: 20, 
            itemBuilder: (context, index) {
              
              final isFav = provider.isFavorite(index);

              return ListTile(
                title: Text('Item #$index'),
                trailing: IconButton(
                  icon: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: isFav ? Colors.red : Colors.grey,
                  ),
                  onPressed: () {
                    provider.toggleFavorite(index);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class FavoriteProvider extends ChangeNotifier {
  final Set<int> _favorites = {};

  bool isFavorite(int index) {
    return _favorites.contains(index);
  }

  void toggleFavorite(int index) {
    if (_favorites.contains(index)) {
      _favorites.remove(index);
    } else {
      _favorites.add(index);
    }
    notifyListeners();
  }

}