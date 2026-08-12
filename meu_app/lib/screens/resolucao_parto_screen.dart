import 'package:flutter/material.dart';

class ResolucaoPartoScreen extends StatelessWidget {
  const ResolucaoPartoScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Timing e Via de Parto', style: TextStyle(color: Colors.white)),
            Text('Algoritmo de Resolução', style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal, color: Colors.white70)),
          ],
        ),
        backgroundColor: const Color(0xFF8D6E63),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: const Color(0xFF8D6E63).withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: const Text('O tratamento definitivo das síndromes hipertensivas é a resolução da gestação. O desafio é balancear o risco materno com a prematuridade fetal.', style: TextStyle(color: Color(0xFF4E342E), fontWeight: FontWeight.bold, height: 1.4)),
          ),
          const SizedBox(height: 24),
          const Text('1. Quando Interromper? (Timing)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF5D4037))),
          const SizedBox(height: 12),
          _buildTimingCard('Gestação ≥ 37 Semanas', 'Resolução imediata para todas as pacientes (mesmo PE leve ou Hipertensão Gestacional). Não há benefício em postergar.', Icons.event_available, Colors.green),
          _buildTimingCard('Gestação ≥ 34 Semanas', 'Se houver sinais de gravidade (PE Grave) ou Eclâmpsia/HELLP, resolução Imediata. Se for PE leve, conduta expectante até 37 sem (dependendo do protocolo local).', Icons.warning_amber, Colors.orange),
          _buildTimingCard('Gestação < 34 Semanas', 'PE Leve: Expectante.\nPE Grave: Tentar conduta expectante em centro terciário APENAS para fazer Corticoide (48h). Se mãe ou feto instabilizarem, parto imediato.', Icons.hourglass_bottom, Colors.red),
          
          const SizedBox(height: 24),
          const Text('2. Via de Parto', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF5D4037))),
          const SizedBox(height: 12),
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Pré-eclâmpsia NÃO é indicação absoluta de Cesariana!', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFFD84315))),
                  SizedBox(height: 12),
                  Text('• A via de parto é de indicação obstétrica.', style: TextStyle(fontSize: 14, height: 1.5, fontWeight: FontWeight.w500)),
                  SizedBox(height: 8),
                  Text('• O Parto Vaginal é preferível sempre que possível, pois gera menos estresse cirúrgico e hemodinâmico.', style: TextStyle(fontSize: 14, height: 1.5, fontWeight: FontWeight.w500)),
                  SizedBox(height: 8),
                  Text('• Indução do Parto: Pode ser feita com Misoprostol ou Ocitocina, avaliando o Índice de Bishop. Durante a indução, manter MgSO4 e monitorização contínua (CTG).', style: TextStyle(fontSize: 14, height: 1.5, fontWeight: FontWeight.w500)),
                  Divider(height: 32),
                  Text('Quando indicar Cesariana Eletiva?', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('1. Sofrimento fetal agudo (DIP II ou III de repetição).\n2. Piora materna rápida (ex: plaquetas em queda livre < 50k).\n3. Índice de Bishop desfavorável em feto muito prematuro (ex: 28 sem) onde a indução demoraria dias.\n4. Indicações obstétricas clássicas (Iteratividade, apresentação anômala).', style: TextStyle(fontSize: 14, height: 1.5, color: Colors.black87)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimingCard(String title, String text, IconData icon, Color color) {
    return Card(
      elevation: 2, margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: color.withOpacity(0.5))),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
                  const SizedBox(height: 6),
                  Text(text, style: const TextStyle(fontSize: 14, height: 1.4)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}