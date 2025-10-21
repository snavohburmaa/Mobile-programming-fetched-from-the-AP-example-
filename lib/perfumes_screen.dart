import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'perfumes_detil_screen.dart';

class PerfumesPage extends StatefulWidget {
  const PerfumesPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _PerfumesPageState();
  }
}

class _PerfumesPageState extends State<PerfumesPage> {
  List<dynamic> _perfumes = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchPerfumes();
  }

  Future<void> _fetchPerfumes() async {
    try {
      final response = await http.get(
          Uri.parse('https://api.jsonbin.io/v3/b/68ee6bf0ae596e708f13798a'));
      final data = json.decode(response.body);
      setState(() {
        _perfumes = data['record'];
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      print('Error fetching perfumes: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('name - id'),
        ),
        body: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: _perfumes.length,
                itemBuilder: (context, index) {
                  final perfume = _perfumes[index];
                  return ListTile(
                    leading: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.2,
                      child: perfume['photo'] != null
                          ? Image.memory(
                              base64Decode(perfume['photo']
                                  .toString()
                                  .split(',')[1]),
                              fit: BoxFit.cover,
                            )
                          : const Icon(Icons.image_not_supported),
                    ),
                    title: Text(perfume['name']),
                    subtitle: Text(
                      perfume['brand'],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  PerfumeDetailPage(id: perfume['id'])));
                    },
                  );
                },
              ));
  }
}
