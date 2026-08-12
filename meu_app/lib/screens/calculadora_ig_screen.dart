import 'package:flutter/material.dart';

class CalculadoraIGScreen extends StatefulWidget {
  const CalculadoraIGScreen({Key? key}) : super(key: key);
  @override
  State<CalculadoraIGScreen> createState() => _CalculadoraIGScreenState();
}

class _CalculadoraIGScreenState extends State<CalculadoraIGScreen> {
  bool isDum = true;
  DateTime? dumDate;
  DateTime? usgDate;
  int usgSemanas = 0;
  int usgDias = 0;
  String? igAtual;
  String? dpp;

  void _calculateIG() {
    if (isDum) {
      if (dumDate == null) return;
      final difference = DateTime.now().difference(dumDate!).inDays;
      if (difference < 0) return;
      final dppDate = dumDate!.add(const Duration(days: 280));
      setState(() {
        igAtual = "${difference ~/ 7} semanas e ${difference % 7} dias";
        dpp =
            "${dppDate.day.toString().padLeft(2, '0')}/${dppDate.month.toString().padLeft(2, '0')}/${dppDate.year}";
      });
    } else {
      if (usgDate == null) return;
      int diasTotaisHoje =
          ((usgSemanas * 7) + usgDias) +
          DateTime.now().difference(usgDate!).inDays;
      final dppDate = DateTime.now().add(Duration(days: 280 - diasTotaisHoje));
      setState(() {
        igAtual = "${diasTotaisHoje ~/ 7} semanas e ${diasTotaisHoje % 7} dias";
        dpp =
            "${dppDate.day.toString().padLeft(2, '0')}/${dppDate.month.toString().padLeft(2, '0')}/${dppDate.year}";
      });
    }
  }

  Future<void> _selectDate(BuildContext context, bool forDum) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2023),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(primary: Color(0xFF009688)),
        ),
        child: child!,
      ),
    );
    if (picked != null)
      setState(() {
        if (forDum)
          dumDate = picked;
        else
          usgDate = picked;
        _calculateIG();
      });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Calculadora IG', style: TextStyle(color: Colors.white)),
            Text(
              'Idade Gestacional e DPP',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.normal,
                color: Colors.white70,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF009688),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => setState(() {
                      isDum = true;
                      igAtual = null;
                      dpp = null;
                    }),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDum
                          ? const Color(0xFF009688)
                          : Colors.grey[300],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Por DUM',
                      style: TextStyle(
                        color: isDum ? Colors.white : Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => setState(() {
                      isDum = false;
                      igAtual = null;
                      dpp = null;
                    }),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: !isDum
                          ? const Color(0xFF009688)
                          : Colors.grey[300],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Por USG',
                      style: TextStyle(
                        color: !isDum ? Colors.white : Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            if (isDum)
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Data da Última Menstruação (DUM)',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      InkWell(
                        onTap: () => _selectDate(context, true),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.grey.shade50,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                dumDate == null
                                    ? 'Selecione a data'
                                    : "${dumDate!.day.toString().padLeft(2, '0')}/${dumDate!.month.toString().padLeft(2, '0')}/${dumDate!.year}",
                                style: const TextStyle(fontSize: 16),
                              ),
                              const Icon(
                                Icons.calendar_today,
                                color: Color(0xFF009688),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Data do Ultrassom',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      InkWell(
                        onTap: () => _selectDate(context, false),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.grey.shade50,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                usgDate == null
                                    ? 'Selecione a data'
                                    : "${usgDate!.day.toString().padLeft(2, '0')}/${usgDate!.month.toString().padLeft(2, '0')}/${usgDate!.year}",
                                style: const TextStyle(fontSize: 16),
                              ),
                              const Icon(
                                Icons.calendar_today,
                                color: Color(0xFF009688),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Idade Gestacional na USG',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: 'Semanas',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onChanged: (v) {
                                usgSemanas = int.tryParse(v) ?? 0;
                                _calculateIG();
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: 'Dias',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onChanged: (v) {
                                usgDias = int.tryParse(v) ?? 0;
                                _calculateIG();
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 32),
            if (igAtual != null)
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFF009688).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFF009688)),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Idade Gestacional Hoje',
                      style: TextStyle(
                        color: Color(0xFF009688),
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      igAtual!,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Divider(height: 32, color: Color(0xFF009688)),
                    const Text(
                      'Data Provável do Parto (DPP)',
                      style: TextStyle(
                        color: Color(0xFF009688),
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      dpp!,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
