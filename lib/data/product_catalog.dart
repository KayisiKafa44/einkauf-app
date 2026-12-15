class CatalogProduct {
  const CatalogProduct(this.name, this.emoji, this.category);
  final String name;
  final String emoji;
  final String category;
}

const productCatalog = <CatalogProduct>[
  CatalogProduct('Äpfel', '🍎', 'Obst & Gemüse'),
  CatalogProduct('Bananen', '🍌', 'Obst & Gemüse'),
  CatalogProduct('Tomaten', '🍅', 'Obst & Gemüse'),
  CatalogProduct('Karotten', '🥕', 'Obst & Gemüse'),
  CatalogProduct('Kartoffeln', '🥔', 'Obst & Gemüse'),
  CatalogProduct('Avocado', '🥑', 'Obst & Gemüse'),
  CatalogProduct('Milch', '🥛', 'Milchprodukte'),
  CatalogProduct('Käse', '🧀', 'Milchprodukte'),
  CatalogProduct('Joghurt', '🥣', 'Milchprodukte'),
  CatalogProduct('Eier', '🥚', 'Milchprodukte'),
  CatalogProduct('Butter', '🧈', 'Milchprodukte'),
  CatalogProduct('Brot', '🍞', 'Backwaren'),
  CatalogProduct('Croissant', '🥐', 'Backwaren'),
  CatalogProduct('Reis', '🍚', 'Vorrat'),
  CatalogProduct('Nudeln', '🍝', 'Vorrat'),
  CatalogProduct('Wasser', '💧', 'Getränke'),
  CatalogProduct('Kaffee', '☕', 'Getränke'),
  CatalogProduct('Saft', '🧃', 'Getränke'),
  CatalogProduct('Seife', '🧼', 'Haushalt'),
  CatalogProduct('Waschmittel', '🧺', 'Haushalt'),
];
