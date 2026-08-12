import 'package:flutter/material.dart';

class PuerperioScreen extends StatelessWidget {
  const PuerperioScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Puerpério e Alta',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFFFF7043),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFFF7043).withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFFFF7043).withOpacity(0.3),
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.flag, color: Color(0xFFD84315)),
                      SizedBox(width: 8),
                      Text(
                        'Metas no Puerpério',
                        style: TextStyle(
                          color: Color(0xFFD84315),
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Text(
                    '• Manter PA < 140/90 mmHg (ou < 150/100 na falta de comorbidades).',
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '• A PA tende a ter um "pico de rebote" entre o 3º e o 6º dia pós-parto devido ao retorno do fluido extravascular. Atenção redobrada na alta.',
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Anti-hipertensivos na Amamentação',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFFD84315),
              ),
            ),
            const SizedBox(height: 16),
            _buildDrugCard(
              'Enalapril (IECA)',
              'Droga de 1ª linha no puerpério',
              'Seguro na amamentação. Excelente proteção renal e controle pressórico. Dose: 5 a 20mg 12/12h.',
              Icons.favorite,
              Colors.green,
            ),
            _buildDrugCard(
              'Anlodipino / Nifedipina',
              'Bloqueadores de Canais de Cálcio',
              'Passagem mínima no leite materno. Anlodipino (5 a 10mg/dia) é prático pela posologia única diária.',
              Icons.check_circle,
              Colors.green,
            ),
            _buildDrugCard(
              'Metildopa',
              'Droga histórica, mas com ressalvas',
              'É segura, PORÉM, aumenta o risco de depressão puerperal devido ao efeito sedativo central. Fazer desmame assim que possível e trocar por IECA.',
              Icons.warning_amber,
              Colors.orange,
            ),
            _buildDrugCard(
              'Diuréticos',
              'Tiazídicos / Furosemida',
              'Podem reduzir a produção láctea. Reservar estritamente para casos de sobrecarga de volume severa (EAP, Insuficiência Cardíaca).',
              Icons.water_drop,
              Colors.orange,
            ),
            _buildDrugCard(
              'Atenolol / Propranolol',
              'Contraindicados',
              'Maior excreção no leite materno, risco de bradicardia e hipoglicemia neonatal. Preferir outros beta-bloqueadores se mandatório.',
              Icons.block,
              Colors.red,
            ),
            const SizedBox(height: 24),
            const Text(
              'Critérios Clínicos de Alta',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFFD84315),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    _ChecklistItem(
                      'Paciente assintomática (sem cefaleia, alterações visuais ou dor epigástrica).',
                    ),
                    _ChecklistItem(
                      'PA controlada (≤ 150/100 mmHg) por pelo menos 24 a 48h apenas com medicação oral.',
                    ),
                    _ChecklistItem(
                      'Exames laboratoriais (plaquetas e enzimas hepáticas) com tendência clara de melhora ou normalizados.',
                    ),
                    _ChecklistItem(
                      'Retorno ambulatorial agendado e garantido em 7 a 14 dias para reavaliação pressórica.',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildDrugCard(
    String title,
    String subtitle,
    String text,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 28),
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
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    text,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.4,
                      fontWeight: FontWeight.w500,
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

class _ChecklistItem extends StatelessWidget {
  final String text;
  const _ChecklistItem(this.text);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check, color: Color(0xFFFF7043), size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                height: 1.4,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
