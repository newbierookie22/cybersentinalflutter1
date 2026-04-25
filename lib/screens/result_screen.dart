// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/controller.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  Color getRiskColor(String risk) {
    switch (risk) {
      case "Safe":
        return Colors.green;
      case "Suspicious":
        return Colors.orange;
      case "Dangerous":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = Get.find<LinkCheckerController>();

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Scan Result"),
        centerTitle: true,
      ),

      body: Obx(() {
        final isSafe = c.risk.value == "Safe";

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [

              /// 🔥 RISK CARD (always show)
              _glassCard(
                child: Column(
                  children: [
                    Text(
                      c.risk.value,
                      style: GoogleFonts.poppins(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: getRiskColor(c.risk.value),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      c.url.value,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// ✅ IF SAFE → STOP HERE
              if (isSafe)
                Column(
                  children: [
                    const Icon(Icons.verified,
                        color: Colors.green, size: 80),
                    const SizedBox(height: 10),
                    Text(
                      "This URL is Safe ✅",
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        color: Colors.greenAccent,
                      ),
                    ),
                  ],
                )
              else ...[

                /// 📊 SCORE
                _glassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Scores", style: _title),
                      const SizedBox(height: 10),

                      _progress("Final Score", c.finalScore.value / 100),
                      _progress("Rule Score", c.ruleScore.value / 100),
                      _progress("ML Score", c.mlScore.value / 100),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                /// 🧠 ANALYSIS
                _glassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Analysis", style: _title),
                      const SizedBox(height: 10),

                      Text("ML: ${c.mlPrediction.value}",
                          style: const TextStyle(color: Colors.white)),

                      Text("Google: ${c.googleSafe.value}",
                          style: const TextStyle(color: Colors.white)),

                      Text("VirusTotal: ${c.virusTotal.value}",
                          style: const TextStyle(color: Colors.white)),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                /// 🧾 FINDINGS
                _glassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Findings", style: _title),
                      const SizedBox(height: 10),

                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: c.findings
                            .map((e) => Chip(
                                  backgroundColor: Colors.white,
                                  label: Text(
                                    e,
                                    style: const TextStyle(color: Colors.black),
                                  ),
                                ))
                            .toList(),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                /// 📘 EXPLANATION
                _glassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Explanation", style: _title),
                      const SizedBox(height: 8),
                      Text(c.explanation.value,
                          style: const TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                /// 🤖 DIALOGER
                _glassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Dialoger", style: _title),
                      const SizedBox(height: 8),
                      Text(c.dialoger.value,
                          style: const TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                /// 🧠 ML EXPLANATION
                _glassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("ML Explanation", style: _title),
                      const SizedBox(height: 8),
                      Text(c.mlExplanation.value,
                          style: const TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
      }),
    );
  }

  /// 🔷 Glass Card
  Widget _glassCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: child,
    );
  }

  /// 📊 Progress
  Widget _progress(String title, double value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(color: Colors.white70)),
        const SizedBox(height: 5),
        LinearProgressIndicator(
          value: value,
          minHeight: 8,
          backgroundColor: Colors.white12,
          color: Colors.cyanAccent,
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}

const TextStyle _title =
    TextStyle(color: Colors.white, fontWeight: FontWeight.bold);