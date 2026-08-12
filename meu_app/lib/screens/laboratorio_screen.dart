import 'package:flutter/material.dart';

class LaboratorioScreen extends StatelessWidget {
  const LaboratorioScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Valores Laboratoriais', style: TextStyle(color: Colors.white)),
            Text('Referência na Gestação', style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal, color: Colors.white70)),
          ],
        ),
        backgroundColor: const Color(0xFF00BCD4),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: const Color(0xFF00BCD4).withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: const Row(
              children: [
                Icon(Icons.info_outline, color: Color(0xFF00838F)),
                SizedBox(width: 12),
                Expanded(child: Text('Devido à hemodiluição e aumento da TFG, os valores normais da gestante são diferentes da população geral.', style: TextStyle(color: Color(0xFF006064), fontWeight: FontWeight.w600))),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildLabCard('Creatinina', '0.4 a 0.8 mg/dL', '> 1.1 mg/dL (Indica disfunção renal severa. O dobro do basal é sinal de gravidade na PE).', Icons.opacity, Colors.orange),
          _buildLabCard('Ácido Úrico', '3.0 a 4.0 mg/dL', '> 6.0 mg/dL (Excelente marcador preditivo precoce de pré-eclâmpsia. Reflete isquemia renal/placentária).', Icons.science, Colors.blue),
          _buildLabCard('Plaquetas', '150.000 a 400.000', '< 100.000/μL (Sinal de gravidade PE / HELLP). < 50.000 indica alto risco de sangramento cirúrgico.', Icons.bloodtype, Colors.red),
          _buildLabCard('AST / ALT (TGO/TGP)', '< 35 U/L', '> 70 U/L (Dobro do limite normal. Componente "EL" da síndrome HELLP. Causa estiramento da cápsula de Glisson).', Icons.healing, Colors.green),
          _buildLabCard('LDH', '< 250 U/L', '> 600 U/L (Marcador sensível de hemólise microangiopática e lesão tecidual severa).', Icons.biotech, Colors.purple),
          _buildLabCard('Proteinúria', '< 300 mg/24h', '≥ 300 mg/24h ou Relação P/C ≥ 0.3 ou Fita 1+. (Não usar o valor absoluto para ditar conduta de parto).', Icons.water_drop, Colors.amber.shade700),
        ],
      ),
    );
  }

  Widget _buildLabCard(String name, String normal, String alert, IconData icon, Color color) {
    return Card(
      elevation: 2, margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle), child: Icon(icon, color: color, size: 24)),
                const SizedBox(width: 12),
                Text(name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Normal: ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text(normal, style: const TextStyle(fontSize: 14, color: Colors.black87)),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity, padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(8)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('⚠️ Alerta / Gravidade:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.red)),
                  const SizedBox(height: 4),
                  Text(alert, style: const TextStyle(fontSize: 13, color: Colors.black87, height: 1.4)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}