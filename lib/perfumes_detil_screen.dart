import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;


class PerfumeDetailPage extends StatefulWidget {
  final int id;

  const PerfumeDetailPage({super.key, required this.id});

  @override
  State<StatefulWidget> createState() {
    return _PerfumeDetailPageState();
  }
}

class _PerfumeDetailPageState extends State<PerfumeDetailPage> {
   Map<String, dynamic>? _perfumeDetail;

  Future<void> _fetchPerfumeDetail() async {
    final response = await http.get(
        Uri.parse('https://api.jsonbin.io/v3/b/68ee6bf0ae596e708f13798a'));
    final data = json.decode(response.body);
    final perfumes = data['record'] as List;
    final perfume = perfumes.firstWhere((p) => p['id'] == widget.id);
    setState(() {
      _perfumeDetail = {'perfume': perfume};
    });
  }

  @override
  void initState() {
    super.initState();
    _fetchPerfumeDetail();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail')),
              body: _perfumeDetail == null
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : Padding(
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: _perfumeDetail!['perfume']!['photo'] != null
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.memory(
                                  base64Decode(_perfumeDetail!['perfume']!['photo']
                                      .toString()
                                      .split(',')[1]),
                                  height: 300,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : const Icon(Icons.image_not_supported, size: 200),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        _perfumeDetail!['perfume']!['name'],
                        style: const TextStyle(
                            fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Text('Brand: ${_perfumeDetail!['perfume']!['brand']}'),
                      const SizedBox(height: 8),
                      Text('Concentration: ${_perfumeDetail!['perfume']!['concentration']}'),
                      const SizedBox(height: 8),
                      Text('Country: ${_perfumeDetail!['perfume']!['country']}'),
                      const SizedBox(height: 8),
                      Text('Notes: ${_perfumeDetail!['perfume']!['notes']}'),
                    ],
                  ),
                )));

    
  }
}
