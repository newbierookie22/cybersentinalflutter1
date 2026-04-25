import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/service.dart';
import '../screens/result_screen.dart';
import '../screens/scanning_screen.dart';

class LinkCheckerController extends GetxController {
  final TextEditingController linkController = TextEditingController();

  var isLoading = false.obs;

  var url = ''.obs;
  var risk = ''.obs;

  var ruleScore = 0.obs;
  var mlScore = 0.0.obs;
  var finalScore = 0.obs;

  var mlPrediction = ''.obs;

  var googleSafe = ''.obs;
  var virusTotal = ''.obs;

  var findings = <String>[].obs;
  var explanation = ''.obs;
  var dialoger = ''.obs;
  var mlExplanation = ''.obs;

  Future<void> checkLink() async {
    String inputUrl = linkController.text.trim();

    if (inputUrl.isEmpty) {
      Get.snackbar("Error", "Enter URL");
      return;
    }

    Get.to(() => const ScanningScreen());

    try {
      final data = await LinkCheckerService.scanUrl(inputUrl);

      url.value = data['url'];
      risk.value = data['risk'];

      ruleScore.value = data['scores']['rule_based'];
      mlScore.value = (data['scores']['ml_based']).toDouble();
      finalScore.value = data['scores']['final'];

      mlPrediction.value = data['ml_prediction'];

      googleSafe.value =
          _convert(data['external_checks']['google_safe_browsing']);
      virusTotal.value =
          _convert(data['external_checks']['virustotal']);

      findings.value = List<String>.from(data['findings']);
      explanation.value = data['explanation'];
      dialoger.value = data['dialoger'];
      mlExplanation.value = data['ml_explanation'];

      Get.off(() => const ResultScreen());

    } catch (e) {
      Get.back();
      Get.snackbar("Error", e.toString());
    }
  }

  String _convert(dynamic val) {
    if (val == true) return "Safe";
    if (val == false) return "Phishing";
    return "Error";
  }
}