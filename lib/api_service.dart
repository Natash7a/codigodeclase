import 'dart:convert';

import 'package:flutterapi2025/album.dart';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = 'https://jsonplaceholder.typicode.com/albums';
  //get
  Future<List<Album>> getAlbum() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((dynamic item) {
        return Album.fromMap(item);
      }).toList();
    }
    return [];
  }

  // delete
  Future<void> deleteAlbum(int index) async {
    final response = await http.delete(Uri.parse('$baseUrl/$index'));
    if (response.statusCode == 200) {
      print("registro borrado con exito");
    }
  }

//post
  Future<Album?> createAlbum(Album album) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {"Content -Type": "application/json"},
      body: jsonEncode(album.toMap()),
    );
    if (response.statusCode == 200) {
      print("Dado inserido com sucesso");
      return Album.fromMap(jsonDecode(response.body));
    }
    return null;
  }

  //put
  Future<Album?> updateAlbum(Album album, int id) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {"content-type": "application/json"},
      body: jsonEncode(album.toMap()),
    );
    if (response.statusCode == 200) {
      print("dado alterado com sucesso");
      return Album.fromMap(jsonDecode(response.body));
    }
  }
}
