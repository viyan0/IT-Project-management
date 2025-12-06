import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  GeminiService._internal();
  static final GeminiService _instance = GeminiService._internal();
  factory GeminiService() => _instance;

  GenerativeModel? _model;
  String _lastKey = '';

  GenerativeModel _getModel() {
    final envKey = const String.fromEnvironment('GEMINI_API_KEY');
    final key = envKey.isNotEmpty
        ? envKey
        : 'AIzaSyAlEWQQKE8UVkPumO7ZRhhY0Ex-qo2BtBE';
    if (_model == null || _lastKey != key) {
      _model = GenerativeModel(model: 'gemini-pro', apiKey: key);
      _lastKey = key;
    }
    return _model!;
  }

  Future<String> generateReply(String prompt) async {
    final model = _getModel();
    final resp = await model.generateContent([Content.text(prompt)]);
    return resp.text ?? '';
  }
}
