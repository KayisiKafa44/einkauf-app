import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/product_catalog.dart';
import '../models/shopping_item.dart';
import '../services/local_store.dart';
import 'prospekte_screen.dart';

const _coral = Color(0xFFE96B70);
const _mint = Color(0xFF4C9E91);
const _cream = Color(0xFFF3E9D7);
const _petrol = Color(0xFF173B3D);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  LocalStore? _store;
  int _tab = 0;
  String _query = '';
  String _category = 'Alle';
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    final prefs = await SharedPreferences.getInstance();
    final store = LocalStore(prefs);
    await store.load();
    if (!mounted) return;
    setState(() {
      _store = store;
      _loading = false;
    });
  }

  Future<void> _addProduct(CatalogProduct product) async {
    final store = _store!;
    final existing = store.items.where(
      (item) => item.name.toLowerCase() == product.name.toLowerCase() && !item.isDone,
    );
    if (existing.isNotEmpty) {
      await store.increment(existing.first);
    } else {
      await store.add(ShoppingItem(
        id: store.newId(),
        name: product.name,
        emoji: product.emoji,
        category: product.category,
      ));
    }
    if (mounted) {
      setState(() {});
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${product.name} hinzugefügt'),
          duration: const Duration(milliseconds: 900),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _addCustomProduct() async {
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eigenes Produkt'),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(hintText: 'Produktname'),
          onSubmitted: (value) => Navigator.pop(context, value.trim()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Abbrechen'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Hinzufügen'),
          ),
        ],
      ),
    );
    if (name == null || name.trim().isEmpty || !mounted) return;
    await _store!.add(ShoppingItem(
      id: _store!.newId(),
      name: name.trim(),
      emoji: '🛒',
      category: 'Sonstiges',
    ));
    setState(() => _tab = 0);
  }

  Future<void> _deleteItem(ShoppingItem item) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('${item.name} entfernen?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Abbrechen'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Entfernen'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await _store!.remove(item);
      if (mounted) setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _tab == 2 ? 'Prospekte' : 'Einkauf',
          style: const TextStyle(fontWeight: FontWeight.w800, letterSpacing: -0.5),
        ),
        actions: _tab == 0
            ? [
                IconButton(
                  tooltip: 'Eigenes Produkt hinzufügen',
                  onPressed: _loading ? null : _addCustomProduct,
                  icon: const Icon(Icons.add_circle_outline),
                ),
                const SizedBox(width: 8),
              ]
            : null,
      ),
      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator(color: _mint))
            : IndexedStack(
                index: _tab,
                children: [
                  _shoppingView(),
                  _catalogView(),
                  const ProspekteScreen(),
                  _favoritesView(),
                  _settingsView(),
                ],
              ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF21494A),
        indicatorColor: _mint.withValues(alpha: 0.25),
        selectedIndex: _tab,
        onDestinationSelected: (value) => setState(() => _tab = value),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.shopping_basket_outlined),
            selectedIcon: Icon(Icons.shopping_basket),
            label: 'Einkauf',
          ),
          NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view),
            label: 'Produkte',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Prospekte',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favoriten',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Mehr',
          ),
        ],
      ),
    );
  }

  Widget _shoppingView() {
    final items = _store!.items;
    final pending = items.where((item) => !item.isDone).toList();
    final done = items.where((item) => item.isDone).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 14),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Meine Einkaufsliste',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: _cream,
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
              Text(
                '${done.length}/${items.length}',
                style: const TextStyle(color: _cream, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
        Expanded(
          child: items.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('🛍️', style: TextStyle(fontSize: 54)),
                      const SizedBox(height: 12),
                      const Text('Deine Liste ist noch leer.', style: TextStyle(color: _cream)),
                      const SizedBox(height: 12),
                      FilledButton(
                        onPressed: () => setState(() => _tab = 1),
                        child: const Text('Produkte entdecken'),
                      ),
                    ],
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.fromLTRB(14, 0, 14, 18),
                  children: [
                    _tileGrid(pending),
                    if (done.isNotEmpty) ...[
                      const Padding(
                        padding: EdgeInsets.fromLTRB(5, 20, 5, 9),
                        child: Text(
                          'ERLEDIGT',
                          style: TextStyle(
                            color: Color(0xFFB5D2CA),
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.1,
                          ),
                        ),
                      ),
                      _tileGrid(done),
                    ],
                  ],
                ),
        ),
      ],
    );
  }

  Widget _tileGrid(List<ShoppingItem> items) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.04,
      ),
      itemBuilder: (context, index) {
        final item = items[index];
        final tileColor = index.isEven ? _coral : _mint;
        return GestureDetector(
          onTap: () async {
            await _store!.toggle(item);
            if (mounted) setState(() {});
          },
          onLongPress: () => _deleteItem(item),
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 160),
            opacity: item.isDone ? 0.48 : 1,
            child: Container(
              decoration: BoxDecoration(
                color: tileColor,
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(item.emoji, style: const TextStyle(fontSize: 43)),
                  const SizedBox(height: 7),
                  Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${item.quantity} ${item.unit}',
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  if (item.isDone)
                    const Icon(Icons.check_circle, color: Colors.white, size: 18),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _catalogView() {
    final categories = ['Alle', ...{for (final p in productCatalog) p.category}.toList()];
    final products = productCatalog.where((product) {
      final matchesQuery = product.name.toLowerCase().contains(_query.toLowerCase());
      final matchesCategory = _category == 'Alle' || product.category == _category;
      return matchesQuery && matchesCategory;
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
          child: TextField(
            onChanged: (value) => setState(() => _query = value),
            style: const TextStyle(color: _petrol),
            decoration: InputDecoration(
              hintText: 'Produkt suchen ...',
              hintStyle: const TextStyle(color: Colors.black54),
              prefixIcon: const Icon(Icons.search, color: _petrol),
              filled: true,
              fillColor: _cream,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        SizedBox(
          height: 45,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 7),
            itemBuilder: (context, index) {
              final category = categories[index];
              final selected = _category == category;
              return ChoiceChip(
                label: Text(category),
                selected: selected,
                onSelected: (_) => setState(() => _category = category),
                selectedColor: _mint,
                backgroundColor: const Color(0xFF21494A),
                labelStyle: TextStyle(color: selected ? Colors.white : _cream, fontSize: 12),
                side: BorderSide.none,
              );
            },
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(14, 8, 14, 14),
            itemCount: products.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.04,
            ),
            itemBuilder: (context, index) {
              final product = products[index];
              return InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => _addProduct(product),
                child: Container(
                  decoration: BoxDecoration(
                    color: index.isEven ? _coral : _mint,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(product.emoji, style: const TextStyle(fontSize: 42)),
                      const SizedBox(height: 8),
                      Text(
                        product.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 3),
                      const Text('+ Hinzufügen', style: TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _favoritesView() => const Center(
        child: Text(
          'Favoriten kommen als Nächstes.',
          style: TextStyle(color: _cream),
        ),
      );

  Widget _settingsView() => const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Einstellungen und gemeinsame Listen folgen im nächsten Entwicklungsschritt.',
            textAlign: TextAlign.center,
            style: TextStyle(color: _cream),
          ),
        ),
      );
}
