import 'package:flutter/material.dart';

/// Represents a managed item in NEXORA.
class ItemModel {
  const ItemModel({
    required this.id,
    required this.name,
    required this.description,
    required this.fullDescription,
    required this.category,
    required this.icon,
    required this.accentColor,
    required this.status,
    required this.specSummary,
    required this.location,
    required this.updatedAt,
  });

  final String id;
  final String name;
  final String description;
  final String fullDescription;
  final String category;
  final IconData icon;
  final Color accentColor;
  final String status;
  final String specSummary;
  final String location;
  final String updatedAt;

  /// Converts this item into a route argument map for Get.toNamed().
  Map<String, dynamic> toArguments() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'fullDescription': fullDescription,
      'category': category,
      'icon': icon,
      'accentColor': accentColor,
      'status': status,
      'specSummary': specSummary,
      'location': location,
      'updatedAt': updatedAt,
    };
  }

  /// Resolves an [ItemModel] from `Get.arguments` safely, supporting both
  /// full item maps and minimal `{'name': ..., 'description': ...}` payloads.
  static ItemModel? fromArguments(dynamic arguments) {
    if (arguments is ItemModel) return arguments;
    if (arguments is! Map) return null;

    final name = arguments['name']?.toString();
    final description = arguments['description']?.toString();
    if (name == null || name.isEmpty) return null;

    final matched = ItemCatalog.findByName(name);
    final rawIcon = arguments['icon'];
    final rawColor = arguments['accentColor'];

    return ItemModel(
      id: arguments['id']?.toString() ?? matched?.id ?? 'NX-CUSTOM',
      name: name,
      description:
          description ?? matched?.description ?? 'Item terdaftar di NEXORA.',
      fullDescription: arguments['fullDescription']?.toString() ??
          matched?.fullDescription ??
          description ??
          'Informasi detail item pada workspace NEXORA.',
      category:
          arguments['category']?.toString() ?? matched?.category ?? 'General',
      icon: rawIcon is IconData
          ? rawIcon
          : (matched?.icon ?? Icons.widgets_rounded),
      accentColor: rawColor is Color
          ? rawColor
          : (matched?.accentColor ?? const Color(0xFF9D6BFF)),
      status: arguments['status']?.toString() ?? matched?.status ?? 'Active',
      specSummary: arguments['specSummary']?.toString() ??
          matched?.specSummary ??
          'Standard Configuration',
      location: arguments['location']?.toString() ??
          matched?.location ??
          'Main Workspace',
      updatedAt: arguments['updatedAt']?.toString() ??
          matched?.updatedAt ??
          'Just now',
    );
  }
}

/// Static catalog used both by the Home dashboard preview and by ItemController.
class ItemCatalog {
  static const List<ItemModel> items = [
    ItemModel(
      id: 'NX-001',
      name: 'MacBook Pro',
      description: 'Laptop untuk produktivitas.',
      fullDescription:
          'Workstation utama bertenaga tinggi untuk pengembangan aplikasi mobile, kompilasi multi-platform, dan manajemen proyek harian dengan layar Liquid Retina XDR serta daya tahan baterai sepanjang hari.',
      category: 'Computing',
      icon: Icons.laptop_mac_rounded,
      accentColor: Color(0xFF9D6BFF),
      status: 'Active',
      specSummary: 'Apple Silicon • 16GB RAM • 512GB SSD',
      location: 'Primary Desk',
      updatedAt: 'Updated 2h ago',
    ),
    ItemModel(
      id: 'NX-002',
      name: 'iPhone 16',
      description: 'Smartphone modern.',
      fullDescription:
          'Perangkat mobile utama untuk komunikasi cepat, pengujian aplikasi iOS, otentikasi dua faktor, serta mobilitas harian dengan kamera dan efisiensi daya generasi terbaru.',
      category: 'Mobile',
      icon: Icons.smartphone_rounded,
      accentColor: Color(0xFF5B9DFF),
      status: 'Synced',
      specSummary: '6.1" OLED • 256GB • 5G Ready',
      location: 'Daily Carry',
      updatedAt: 'Updated 4h ago',
    ),
    ItemModel(
      id: 'NX-003',
      name: 'Mechanical Keyboard',
      description: 'Keyboard untuk mengetik.',
      fullDescription:
          'Keyboard mekanikal compact 75% dengan tactile switch yang presisi, keycaps PBT anti-kilap, dan konektivitas dual wireless maupun USB-C untuk sesi coding panjang.',
      category: 'Peripherals',
      icon: Icons.keyboard_rounded,
      accentColor: Color(0xFFB48BFF),
      status: 'Active',
      specSummary: '75% Layout • Tactile Switch • Tri-Mode',
      location: 'Primary Desk',
      updatedAt: 'Updated yesterday',
    ),
    ItemModel(
      id: 'NX-004',
      name: 'Wireless Mouse',
      description: 'Mouse tanpa kabel.',
      fullDescription:
          'Mouse ergonomis presisi tinggi dengan sensor optik responsif, scroll wheel magnetik, dan dukungan multi-device switching sehingga alur kerja antar layar tetap mulus.',
      category: 'Peripherals',
      icon: Icons.mouse_rounded,
      accentColor: Color(0xFF4CC9F0),
      status: 'Active',
      specSummary: '8000 DPI • Ergonomic • USB-C Fast Charge',
      location: 'Primary Desk',
      updatedAt: 'Updated yesterday',
    ),
    ItemModel(
      id: 'NX-005',
      name: 'Headphone',
      description: 'Audio untuk kebutuhan sehari-hari.',
      fullDescription:
          'Headphone over-ear dengan Active Noise Cancellation adaptif untuk menjaga fokus kerja, kualitas suara seimbang, dan mikrofon jernih saat rapat daring.',
      category: 'Audio',
      icon: Icons.headphones_rounded,
      accentColor: Color(0xFFFF7EB6),
      status: 'Ready',
      specSummary: 'Hybrid ANC • 40h Battery • Bluetooth 5.3',
      location: 'Audio Dock',
      updatedAt: 'Updated 2d ago',
    ),
    ItemModel(
      id: 'NX-006',
      name: 'Smartwatch',
      description: 'Jam tangan pintar.',
      fullDescription:
          'Perangkat wearable pintar untuk memantau notifikasi penting, jadwal agenda, kualitas tidur, dan metrik kebugaran harian secara real-time.',
      category: 'Wearables',
      icon: Icons.watch_rounded,
      accentColor: Color(0xFF5EEAD4),
      status: 'Synced',
      specSummary: 'AMOLED Always-On • GPS • 5ATM',
      location: 'Daily Carry',
      updatedAt: 'Updated 3d ago',
    ),
    ItemModel(
      id: 'NX-007',
      name: 'Monitor 4K',
      description: 'Monitor resolusi tinggi.',
      fullDescription:
          'Layar eksternal Ultra HD 27 inci dengan akurasi warna tinggi sRGB 99% dan konektivitas single-cable USB-C Power Delivery untuk ruang kerja minimalis.',
      category: 'Display',
      icon: Icons.desktop_windows_rounded,
      accentColor: Color(0xFF7B8BFF),
      status: 'Active',
      specSummary: '27" 4K UHD • IPS • USB-C 90W PD',
      location: 'Primary Desk',
      updatedAt: 'Updated 4d ago',
    ),
    ItemModel(
      id: 'NX-008',
      name: 'Tablet',
      description: 'Perangkat untuk membaca dan bekerja.',
      fullDescription:
          'Tablet ringan serbaguna untuk membaca dokumentasi teknis, membuat sketsa wireframe UI/UX, mencatat materi kuliah, dan menguji tampilan responsif.',
      category: 'Mobile',
      icon: Icons.tablet_mac_rounded,
      accentColor: Color(0xFFFFB86C),
      status: 'Ready',
      specSummary: '11" ProMotion • Stylus Support • 256GB',
      location: 'Mobile Kit',
      updatedAt: 'Updated 5d ago',
    ),
    ItemModel(
      id: 'NX-009',
      name: 'USB-C Hub Pro',
      description: 'Konektivitas multi-port kecepatan tinggi.',
      fullDescription:
          'Adapter ekspansi aluminium unibody dengan output HDMI 4K 60Hz, Ethernet Gigabit, pembaca kartu SD UHS-II, dan pass-through daya hingga 100W.',
      category: 'Accessories',
      icon: Icons.hub_rounded,
      accentColor: Color(0xFF9D6BFF),
      status: 'Active',
      specSummary: '8-in-1 • HDMI 4K60 • 10Gbps USB-C',
      location: 'Mobile Kit',
      updatedAt: 'Updated 1w ago',
    ),
    ItemModel(
      id: 'NX-010',
      name: 'SSD Portable 2TB',
      description: 'Penyimpanan eksternal NVMe ultra cepat.',
      fullDescription:
          'Drive penyimpanan eksternal ringkas berbasis NVMe untuk backup project, aset desain, dan arsip kode dengan enkripsi perangkat keras serta ketahanan benturan.',
      category: 'Storage',
      icon: Icons.sd_storage_rounded,
      accentColor: Color(0xFF5B9DFF),
      status: 'Protected',
      specSummary: '2TB NVMe • 1050 MB/s • AES-256',
      location: 'Vault Bag',
      updatedAt: 'Updated 1w ago',
    ),
  ];

  static ItemModel? findByName(String name) {
    for (final item in items) {
      if (item.name.toLowerCase() == name.toLowerCase()) {
        return item;
      }
    }
    return null;
  }

  static int get categoryCount => items.map((e) => e.category).toSet().length;

  static List<ItemModel> get recentItems => items.take(4).toList();
}
