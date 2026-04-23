import 'package:http/http.dart' as http; // Import the http package with an alias

class NetworkService {
  // The URL of the placeholder API
  final String _baseUrl = "https://jsonplaceholder.typicode.com/todos";

  // Future means this function runs asynchronously (takes time)
  // Now the function promises to return a String eventually
Future<String> fetchRawTasks() async {
  final response = await http.get(Uri.parse(_baseUrl));
  if (response.statusCode == 200) {
    return response.body; // <--- MUST HAVE THIS
  }
  return "Error";
}
}