import 'package:flutter/material.dart';
import '../models/book_model.dart';
import '../services/book_service.dart';

class AddUpdateBookScreen extends StatefulWidget {
  final BookModel? book; // Null jika menambah baru, berisi jika mengubah

  const AddUpdateBookScreen({super.key, this.book});

  @override
  State<AddUpdateBookScreen> createState() => _AddUpdateBookScreenState();
}

class _AddUpdateBookScreenState extends State<AddUpdateBookScreen> {
  final _formKey = GlobalKey<FormState>();
  final BookService _bookService = BookService();
  
  // Variabel untuk menampung input dari form
  late String _title;
  late String _overview;
  late String _publisher;
  late String _status;
  late String _posterPath; // Path gambar, sementara di-hardcode
  
  // Status pilihan untuk dropdown
  final List<String> _statusOptions = ['Available', 'Unavailable'];

  @override
  void initState() {
    super.initState();
    final isUpdating = widget.book != null;
    
    // Inisialisasi variabel dengan data buku jika sedang mode UPDATE
    if (isUpdating) {
      _title = widget.book!.title;
      _overview = widget.book!.overview;
      _publisher = widget.book!.publisher;
      _status = widget.book!.status;
      _posterPath = widget.book!.posterPath;
    } else {
      // Inisialisasi untuk mode ADD
      _title = '';
      _overview = '';
      _publisher = '';
      _status = _statusOptions.first;
      // Gunakan path default/dummy yang ada di assets Anda
      _posterPath = 'assets/Buku robot pintar.jpeg'; 
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      if (widget.book == null) {
        // --- LOGIKA TAMBAH BUKU BARU (CREATE) ---
        final newBook = BookModel(
          id: 0, // ID dummy, akan diatur di service
          title: _title,
          overview: _overview,
          publisher: _publisher,
          status: _status,
          voteAverage: 0.0, // Rating awal 0.0
          posterPath: _posterPath,
        );
        _bookService.addBook(newBook);
        
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Buku baru berhasil ditambahkan!')),
        );
      } else {
        // --- LOGIKA UBAH BUKU (UPDATE) ---
        final updatedBook = BookModel(
          id: widget.book!.id, // Gunakan ID yang sudah ada
          title: _title,
          overview: _overview,
          publisher: _publisher,
          status: _status,
          voteAverage: widget.book!.voteAverage, // Pertahankan rating yang sudah ada
          posterPath: _posterPath,
        );
        _bookService.updateBook(updatedBook);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Buku berhasil diperbarui!')),
        );
      }
      
      Navigator.pop(context); // Kembali ke LinimasaScreen
    }
  }

  @override
  Widget build(BuildContext context) {
    final isUpdating = widget.book != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isUpdating ? 'Ubah Detail Buku' : 'Tambah Buku Baru'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Input Judul ---
              TextFormField(
                initialValue: _title,
                decoration: const InputDecoration(labelText: 'Judul Buku', border: OutlineInputBorder()),
                validator: (value) => value!.isEmpty ? 'Judul tidak boleh kosong.' : null,
                onSaved: (value) => _title = value!,
              ),
              const SizedBox(height: 15),

              // --- Input Penerbit ---
              TextFormField(
                initialValue: _publisher,
                decoration: const InputDecoration(labelText: 'Penerbit', border: OutlineInputBorder()),
                validator: (value) => value!.isEmpty ? 'Penerbit tidak boleh kosong.' : null,
                onSaved: (value) => _publisher = value!,
              ),
              const SizedBox(height: 15),

              // --- Input Overview/Sinopsis ---
              TextFormField(
                initialValue: _overview,
                decoration: const InputDecoration(labelText: 'Sinopsis / Overview', border: OutlineInputBorder()),
                maxLines: 5,
                validator: (value) => value!.isEmpty ? 'Sinopsis tidak boleh kosong.' : null,
                onSaved: (value) => _overview = value!,
              ),
              const SizedBox(height: 15),

              // --- Dropdown Status Ketersediaan ---
              DropdownButtonFormField<String>(
                value: _status,
                decoration: const InputDecoration(labelText: 'Status Ketersediaan', border: OutlineInputBorder()),
                items: _statusOptions.map((String status) {
                  return DropdownMenuItem<String>(
                    value: status,
                    child: Text(status),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _status = newValue!;
                  });
                },
              ),
              const SizedBox(height: 30),

              // --- Tombol Submit ---
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: Text(isUpdating ? 'Simpan Perubahan' : 'Tambah Buku'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}