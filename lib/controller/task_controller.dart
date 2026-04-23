import 'package:flutter/material.dart';
import '../services/network_service.dart';

class TaskController extends ChangeNotifier {
  String rawJson = "Press the button to fetch...";
  final NetworkService _service = NetworkService();

  Future<void> loadTasks() async {
    // 1. Get the data from the service
    String result = await _service.fetchRawTasks(); 
    
    // 2. Save it to our variable
    rawJson = result; 
    
    // 3. IMPORTANT: Tell the UI to refresh
    notifyListeners(); 
  }
}