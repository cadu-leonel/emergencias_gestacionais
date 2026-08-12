import 'package:flutter/material.dart';

class NeuroScreen extends StatefulWidget {
  const NeuroScreen({Key? key}) : super(key: key);
  @override
  State<NeuroScreen> createState() => _NeuroScreenState();
}

class _NeuroScreenState extends State<NeuroScreen> {
  int? ocular;
  int? verbal;
  int? motor;

  @override
  Widget build(BuildContext context) {
    int total = (ocular ?? 0) + (verbal ?? 0) + (motor ?? 0);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Avaliação Neurológica',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF3F51B5),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Escala de Coma de Glasgow',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3F51B5),
              ),
            ),
            const Text(
              'Avaliação do nível de consciência',
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            _buildGlasgowSection(
              'Abertura Ocular',
              {4: 'Espontânea', 3: 'À voz', 2: 'À dor', 1: 'Ausente'},
              ocular,
              (v) => setState(() => ocular = v),
            ),
            const SizedBox(height: 12),
            _buildGlasgowSection(
              'Resposta Verbal',
              {
                5: 'Orientada',
                4: 'Confusa',
                3: 'Palavras soltas',
                2: 'Sons incompreensíveis',
                1: 'Ausente',
              },
              verbal,
              (v) => setState(() => verbal = v),
            ),
            const SizedBox(height: 12),
            _buildGlasgowSection(
              'Resposta Motora',
              {
                6: 'Obedece comandos',
                5: 'Localiza dor',
                4: 'Movimento de retirada',
                3: 'Flexão anormal (Decorticação)',
                2: 'Extensão anormal (Descerebração)',
                1: 'Ausente',
              },
              motor,
              (v) => setState(() => motor = v),
            ),
            const SizedBox(height: 16),
            if (ocular != null && verbal != null && motor != null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF3F51B5).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFF3F51B5)),
                ),
                child: Column(
                  children: [
                    Text(
                      'Total: $total',
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF3F51B5),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      total <= 8
                          ? 'Coma Grave (Considerar IOT)'
                          : total <= 12
                          ? 'Coma Moderado'
                          : 'Leve / Normal',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: total <= 8 ? Colors.red : Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            const Divider(height: 48, thickness: 1),
            const Text(
              'Avaliação de Reflexos',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3F51B5),
              ),
            ),
            const Text(
              'Sinal de iminência de Eclâmpsia ou Intoxicação',
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: const [
                    _ReflexRow(
                      grade: '0',
                      desc: 'Abolido (Risco Intox. MgSO4)',
                      color: Colors.red,
                    ),
                    Divider(),
                    _ReflexRow(
                      grade: '1+',
                      desc: 'Diminuído / Hipoativo',
                      color: Colors.orange,
                    ),
                    Divider(),
                    _ReflexRow(
                      grade: '2+',
                      desc: 'Normal',
                      color: Colors.green,
                    ),
                    Divider(),
                    _ReflexRow(
                      grade: '3+',
                      desc: 'Vivo / Hiperativo',
                      color: Colors.orange,
                    ),
                    Divider(),
                    _ReflexRow(
                      grade: '4+',
                      desc: 'Exaltado / Clônus (Risco Eclâmpsia)',
                      color: Colors.red,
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

  Widget _buildGlasgowSection(
    String title,
    Map<int, String> options,
    int? currentValue,
    Function(int) onSelect,
  ) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: options.entries.map((e) {
                bool isSel = currentValue == e.key;
                return ChoiceChip(
                  label: Text(
                    '${e.key} - ${e.value}',
                    style: TextStyle(
                      fontSize: 13,
                      color: isSel ? Colors.white : Colors.black87,
                      fontWeight: isSel ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  selected: isSel,
                  selectedColor: const Color(0xFF3F51B5),
                  backgroundColor: Colors.grey.shade100,
                  onSelected: (_) => onSelect(e.key),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReflexRow extends StatelessWidget {
  final String grade;
  final String desc;
  final Color color;
  const _ReflexRow({
    required this.grade,
    required this.desc,
    required this.color,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: color.withOpacity(0.5)),
            ),
            child: Center(
              child: Text(
                grade,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: color,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              desc,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
