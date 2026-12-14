import 'package:flutter/material.dart';
import 'package:flutter_pab1/models/candi.dart';
import 'package:flutter_pab1/screens/profile_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DetailScreen extends StatefulWidget {
  final Candi candi;

  const DetailScreen({super.key, required this.candi});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool _isFavorite = false;
  bool _isSignedIn = false;
  bool _isChecking = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  // Memeriksa status login dan Favorite
  Future<void> _loadData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    bool signedIn = prefs.getBool('isSignedIn') ?? false;

    bool favorite = prefs.getBool('favorite_${widget.candi.name}') ?? false;

    if (!mounted) return;

    setState(() {
      _isSignedIn = signedIn;
      _isFavorite = favorite;
      _isChecking = false;
    });
  }

  // Fungsi untuk menambah atau menghapus Favorite
  Future<void> _toggleFavorite() async {
    if (_isChecking) return;

    // Memeriksa apakah pengguna sudah login
    if (!_isSignedIn) {
      Navigator.pushNamed(context, '/signin');
      return;
    }

    final SharedPreferences prefs = await SharedPreferences.getInstance();

    bool newFavoriteStatus = !_isFavorite;

    // Menyimpan status Favorite
    await prefs.setBool('favorite_${widget.candi.name}', newFavoriteStatus);

    if (!mounted) return;

    setState(() {
      _isFavorite = newFavoriteStatus;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          newFavoriteStatus
              ? '${widget.candi.name} ditambahkan ke Favorite'
              : '${widget.candi.name} dihapus dari Favorite',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Detail Header
              Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        widget.candi.imageAsset,
                        width: double.infinity,
                        height: 250,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  // Tombol kembali
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 32,
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.deepPurple[100]?.withValues(alpha: 0.7),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(Icons.arrow_back),
                      ),
                    ),
                  ),
                ],
              ),

              // Detail Informasi
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),

                    // Nama Candi dan Tombol Favorite
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            widget.candi.name,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        IconButton(
                          onPressed: _toggleFavorite,
                          icon: Icon(
                            _isFavorite
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: _isFavorite ? Colors.red : null,
                          ),
                        ),
                      ],
                    ),

                    // Informasi Lokasi
                    Row(
                      children: [
                        const Icon(Icons.place, color: Colors.red),
                        const SizedBox(width: 8),
                        const SizedBox(
                          width: 70,
                          child: Text(
                            'Lokasi',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        Expanded(child: Text(': ${widget.candi.location}')),
                      ],
                    ),

                    // Informasi Tahun Dibangun
                    Row(
                      children: [
                        const Icon(Icons.calendar_month, color: Colors.blue),
                        const SizedBox(width: 8),
                        const SizedBox(width: 70, child: Text('Dibangun')),
                        Expanded(child: Text(': ${widget.candi.built}')),
                      ],
                    ),

                    // Informasi Tipe
                    Row(
                      children: [
                        const Icon(Icons.house, color: Colors.green),
                        const SizedBox(width: 8),
                        const SizedBox(width: 70, child: Text('Tipe')),
                        Expanded(child: Text(': ${widget.candi.type}')),
                      ],
                    ),

                    const SizedBox(height: 16),

                    Divider(color: Colors.deepPurple.shade100),

                    const SizedBox(height: 16),

                    // Deskripsi
                    const Center(
                      child: Text(
                        'Deskripsi',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    Text(widget.candi.description),

                    const SizedBox(height: 16),

                    // Detail Gallery
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Divider(color: Colors.deepPurple.shade100),

                          const Text(
                            'Galeri',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          // Galeri gambar horizontal
                          SizedBox(
                            height: 100,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: widget.candi.imageUrls.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: GestureDetector(
                                    onTap: () {
                                      showDialog(
                                        context: context,
                                        builder: (context) {
                                          return Dialog(
                                            child: InteractiveViewer(
                                              child: Image.network(
                                                widget.candi.imageUrls[index],
                                                fit: BoxFit.contain,
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: Image.network(
                                        widget.candi.imageUrls[index],
                                        width: 120,
                                        height: 100,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                              return Container(
                                                width: 120,
                                                height: 100,
                                                color: Colors.deepPurple[50],
                                                alignment: Alignment.center,
                                                child: const Icon(
                                                  Icons.broken_image,
                                                  color: Colors.deepPurple,
                                                ),
                                              );
                                            },
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),

                          const SizedBox(height: 4),

                          const Center(
                            child: Text(
                              'Tap untuk Memperbesar',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.black54,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      // Tombol Profile
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProfileScreen()),
          );
        },
        child: const Icon(Icons.person),
      ),
    );
  }
}
