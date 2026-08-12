import 'package:flutter/material.dart';

class ProfilaxiaScreen extends StatefulWidget {
  const ProfilaxiaScreen({Key? key}) : super(key: key);
  @override
  State<ProfilaxiaScreen> createState() => _ProfilaxiaScreenState();
}

class _ProfilaxiaScreenState extends State<ProfilaxiaScreen> {
  final Map<String, bool> altoRisco = {'Histórico de Pré-eclâmpsia (PE)': false, 'Hipertensão Crônica': false, 'Doença Renal Crônica': false, 'Diabetes (Tipo 1 ou 2)': false, 'Doença Autoimune (Lúpus, SAF)': false};
  final Map<String, bool> riscoModerado = {'Nuliparidade (Primeira gravidez)': false, 'Idade Materna ≥ 40 anos': false, 'IMC ≥ 35 (Obesidade)': false, 'Histórico Familiar de PE': false, 'Gestação Múltipla (Gêmeos)': false, 'Intervalo Interpartal > 10 anos': false};

  @override
  Widget build(BuildContext context) {
    int altoCount = altoRisco.values.where((v) => v).length;
    int modCount = riscoModerado.values.where((v) => v).length;
    bool recomendacaoAtiva = altoCount >= 1 || modCount >= 2;

    return Scaffold(
      appBar: AppBar(title: const Text('Profilaxia (1º Tri)', style: TextStyle(color: Colors.white)), backgroundColor: const Color(0xFF4CAF50), iconTheme: const IconThemeData(color: Colors.white)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: const Color(0xFF4CAF50).withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: const Text('Preencha os fatores de risco (idealmente antes da 16ª semana) para avaliar indicação de profilaxia primária para PE.', style: TextStyle(color: Color(0xFF2E7D32), fontWeight: FontWeight.bold))),
            const SizedBox(height: 24),
            const Text('Fatores de ALTO RISCO (Basta 1)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFFD32F2F))),
            Card(elevation: 2, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), child: Column(children: altoRisco.keys.map((key) => CheckboxListTile(title: Text(key, style: const TextStyle(fontSize: 14)), value: altoRisco[key], activeColor: const Color(0xFFD32F2F), onChanged: (val) => setState(() => altoRisco[key] = val!))).toList())),
            const SizedBox(height: 16),
            const Text('Fatores de RISCO MODERADO (Basta 2)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFFF57C00))),
            Card(elevation: 2, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), child: Column(children: riscoModerado.keys.map((key) => CheckboxListTile(title: Text(key, style: const TextStyle(fontSize: 14)), value: riscoModerado[key], activeColor: const Color(0xFFF57C00), onChanged: (val) => setState(() => riscoModerado[key] = val!))).toList())),
            const SizedBox(height: 24),
            if (recomendacaoAtiva)
              Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFF4CAF50), width: 2)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [Row(children: [Icon(Icons.check_circle, color: Color(0xFF2E7D32)), SizedBox(width: 8), Text('PROFILAXIA INDICADA', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF2E7D32)))]), Divider(color: Colors.green), Text('• AAS: 100 a 150 mg/dia', style: TextStyle(fontWeight: FontWeight.bold)), Text('  Iniciar idealmente entre 12 e 16 semanas. Manter até 36 semanas (uso noturno).'), SizedBox(height: 12), Text('• Carbonato de Cálcio: 1,5 a 2,0 g/dia', style: TextStyle(fontWeight: FontWeight.bold)), Text('  Para gestantes com baixa ingesta de cálcio na dieta (< 600mg/dia).')]))
            else
              Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey)), child: const Text('Sem indicação formal de profilaxia farmacológica no momento. Manter rotina pré-natal.', style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: 15), textAlign: TextAlign.center)),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}