import 'package:flutter/material.dart';

class FarmacosScreen extends StatefulWidget {
  const FarmacosScreen({Key? key}) : super(key: key);
  @override
  State<FarmacosScreen> createState() => _FarmacosScreenState();
}

class _FarmacosScreenState extends State<FarmacosScreen> {
  String? expandedId;
  final medications = [
    {
      'id': 'nifedipina',
      'name': 'Nifedipina',
      'via': 'Oral (VO)',
      'doseInicial': '10-20 mg (Cápsula não retard)',
      'tempoRepeticao': 'A cada 30 minutos (Máximo de 3 doses)',
      'dosageMax': '60 mg no período agudo',
      'observacoes':
          'Ação rápida. Ideal como primeira linha em locais sem acesso venoso fácil. Não fazer uso sublingual.',
    },
    {
      'id': 'hidralazina',
      'name': 'Hidralazina',
      'via': 'Intravenosa (EV)',
      'doseInicial': '5 mg (Lento em 1-2 minutos)',
      'tempoRepeticao': 'A cada 20-30 minutos',
      'dosageMax': '20-30 mg total',
      'observacoes':
          'Início em 10-20 minutos. Pode causar taquicardia materna, cefaleia e flushing. Usar com cuidado em cardiopatas.',
    },
    {
      'id': 'labetalol',
      'name': 'Labetalol',
      'via': 'Intravenosa (EV)',
      'doseInicial': '10-20 mg (Lento em 2 minutos)',
      'tempoRepeticao':
          'Dobrar a dose (40mg, 80mg) a cada 10 min se necessário',
      'dosageMax': '220-300 mg total',
      'observacoes':
          'Início de ação muito rápido (5 min). Combinação de alfa e beta-bloqueador. Contraindicado em asma grave ou ICC.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Fármacos na Crise', style: TextStyle(color: Colors.black87)),
            Text(
              'Medicações emergenciais',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.normal,
                color: Colors.black54,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFFE1BEE7),
        iconTheme: const IconThemeData(color: Colors.black87),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 0,
              color: const Color(0xFFF3E5F5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(
                  color: Color(0xFFCE93D8),
                ), // LINHA CORRIGIDA
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Icon(Icons.info, color: Color(0xFF8E24AA)),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'O objetivo NÃO é a normotensão, mas sim PA Sistólica < 160 e Diastólica < 110 para evitar hipoperfusão placentária.',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF6A1B9A),
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            ...medications.map((med) {
              final isExpanded = expandedId == med['id'];
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 8,
                        ),
                        onTap: () {
                          setState(() {
                            expandedId = isExpanded
                                ? null
                                : med['id'] as String;
                          });
                        },
                        title: Text(
                          med['name'] as String,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          med['via'] as String,
                          style: const TextStyle(
                            color: Color(0xFF8E24AA),
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                        leading: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.purple.shade50,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.vaccines,
                            color: Color(0xFF8E24AA),
                          ),
                        ),
                        trailing: Icon(
                          isExpanded ? Icons.expand_less : Icons.expand_more,
                          color: const Color(0xFF8E24AA),
                          size: 28,
                        ),
                      ),
                      if (isExpanded) ...[
                        const Divider(height: 1),
                        Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildMedInfoItem(
                                'Dose Inicial',
                                med['doseInicial'] as String,
                                Icons.play_circle_filled,
                              ),
                              const SizedBox(height: 16),
                              _buildMedInfoItem(
                                'Tempo de Repetição',
                                med['tempoRepeticao'] as String,
                                Icons.update,
                              ),
                              const SizedBox(height: 16),
                              _buildMedInfoItem(
                                'Dosagem Máxima',
                                med['dosageMax'] as String,
                                Icons.warning_amber_rounded,
                              ),
                              const SizedBox(height: 20),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.purple.shade50,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: Colors.purple.shade100,
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Observações Clínicas',
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF8E24AA),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      med['observacoes'] as String,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        height: 1.5,
                                        color: Colors.black87,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            }).toList(),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF8E24AA).withOpacity(0.05),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFF8E24AA).withOpacity(0.3),
                ),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(
                        Icons.assignment,
                        color: Color(0xFF8E24AA),
                        size: 28,
                      ),
                      SizedBox(width: 12),
                      Text(
                        'Regras de Ouro',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF8E24AA),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildProtocolItem(
                    '1',
                    'Monitorizar PA a cada 5-10 minutos durante o ataque agudo.',
                  ),
                  _buildProtocolItem(
                    '2',
                    'Se refratário a um medicamento após dose máxima, trocar para a segunda linha.',
                  ),
                  _buildProtocolItem(
                    '3',
                    'Ter sempre acesso a cardiotocografia durante o abaixamento da PA para checar resposta fetal.',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildMedInfoItem(String title, String value, IconData icon) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.grey.shade600, size: 22),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProtocolItem(String number, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: const BoxDecoration(
              color: Color(0xFF8E24AA),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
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
