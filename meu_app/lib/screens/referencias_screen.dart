import 'package:flutter/material.dart';

class ReferenciasScreen extends StatelessWidget {
  const ReferenciasScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Referências Clínicas',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'As condutas, calculadoras e fluxogramas deste aplicativo foram baseados nas seguintes diretrizes atualizadas:',
            style: TextStyle(fontSize: 15, color: Colors.black87, height: 1.4),
          ),
          const SizedBox(height: 24),
          _buildRefCard(
            'Ministério da Saúde (Brasil)',
            'Manual de Gestação de Alto Risco. Secretaria de Atenção Primária à Saúde, Departamento de Ações Programáticas e Estratégicas.',
            Icons.public,
            Colors.green,
          ),
          _buildRefCard(
            'FEBRASGO',
            'Federação Brasileira das Associações de Ginecologia e Obstetrícia. Protocolos de Doença Hipertensiva na Gestação e Diretrizes de Manejo.',
            Icons.menu_book,
            Colors.blue,
          ),
          _buildRefCard(
            'ACOG (American College of Obstetricians and Gynecologists)',
            'Practice Bulletin No. 222: Gestational Hypertension and Preeclampsia. Recomendações internacionais de timing de parto e profilaxia.',
            Icons.language,
            Colors.indigo,
          ),
          _buildRefCard(
            'ISSHP',
            'International Society for the Study of Hypertension in Pregnancy. Classificações atualizadas e manejo de complicações agudas (HELLP, Eclâmpsia).',
            Icons.science,
            Colors.purple,
          ),
        ],
      ),
    );
  }

  Widget _buildRefCard(String title, String desc, IconData icon, Color color) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    desc,
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.4,
                      color: Colors.black87,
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
