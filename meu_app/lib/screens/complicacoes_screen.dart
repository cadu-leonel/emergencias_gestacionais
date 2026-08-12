import 'package:flutter/material.dart';

class ComplicacoesScreen extends StatelessWidget {
  const ComplicacoesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manejo de Complicações', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFFF44336),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildComplicationTile(
            title: 'Edema Agudo de Pulmão (EAP)',
            subtitle: 'Dispneia grave, crepitações, hipoxemia',
            icon: Icons.air,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Fisiopatologia:', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
                const Text('Geralmente iatrogênico por excesso de fluidos associado à lesão endotelial e baixa pressão oncótica.'),
                const SizedBox(height: 12),
                const Text('Protocolo de Manejo:', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
                const SizedBox(height: 8),
                _buildActionStep('1', 'Cabeceira elevada a 45º + Oxigênio sob máscara ou VNI (BIPAP/CPAP) se hipoxemia grave.'),
                _buildActionStep('2', 'Furosemida 40mg IV. Pode repetir se resposta inadequada em 30 min.'),
                _buildActionStep('3', 'Restrição Hídrica rigorosa (max 80 ml/hora total).'),
                _buildActionStep('4', 'Vasodilatadores IV (Nitroglicerina) se PA sistêmica permitir.'),
                const SizedBox(height: 8),
                Container(padding: const EdgeInsets.all(8), color: Colors.red.shade50, child: const Text('Cuidado: Evitar o uso de Nitroprussiato de Sódio devido ao risco de intoxicação fetal por cianeto.', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13))),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildComplicationTile(
            title: 'Oligúria (< 25 mL/h)',
            subtitle: 'Risco de Lesão Renal Aguda e intoxicação',
            icon: Icons.water_drop,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Avaliação Inicial:', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
                const Text('Verificar perviedade da sonda vesical. Oligúria é definida como diurese < 25 mL/hora ou < 100 mL em 4 horas.'),
                const SizedBox(height: 12),
                const Text('Protocolo de Manejo:', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
                const SizedBox(height: 8),
                _buildActionStep('1', 'Suspender ou reduzir a dose do Sulfato de Magnésio imediatamente (risco de intoxicação pois a excreção é renal).'),
                _buildActionStep('2', 'Avaliar volemia. Se suspeita de desidratação, Prova de Volume: 250 a 500 mL de Cristalóide em 20 min.'),
                _buildActionStep('3', 'Não exceder 1000 mL de expansão sob risco altíssimo de precipitar Edema Agudo de Pulmão.'),
                _buildActionStep('4', 'Se não responder, considerar LRA estabelecida e manejar no pós-parto.'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildComplicationTile(
            title: 'Cegueira Cortical (Amaurose)',
            subtitle: 'Sinal de iminência eminente',
            icon: Icons.visibility_off,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Fisiopatologia:', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
                const Text('Vasõespasmo cerebral na região occipital ou edema vasogênico (PRES - Síndrome de Encefalopatia Posterior Reversível).'),
                const SizedBox(height: 12),
                const Text('Conduta:', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
                const SizedBox(height: 8),
                _buildActionStep('1', 'Iniciar imediatamente Sulfato de Magnésio.'),
                _buildActionStep('2', 'Controle agressivo e rápido da PA (Hidralazina/Labetalol).'),
                _buildActionStep('3', 'Indicação ABSOLUTA de parto de emergência (Cesariana). Geralmente a visão é recuperada 48-72h após o parto.'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComplicationTile({required String title, required String subtitle, required IconData icon, required Widget content}) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ExpansionTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFD32F2F), fontSize: 16)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 13, color: Colors.grey)),
        leading: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.red.shade50, shape: BoxShape.circle), child: Icon(icon, color: const Color(0xFFD32F2F))),
        childrenPadding: const EdgeInsets.all(20),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [content],
      ),
    );
  }

  Widget _buildActionStep(String number, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 24, height: 24, decoration: const BoxDecoration(color: Color(0xFFD32F2F), shape: BoxShape.circle), child: Center(child: Text(number, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white)))),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 14, height: 1.4))),
        ],
      ),
    );
  }
}