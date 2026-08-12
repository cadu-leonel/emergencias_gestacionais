import 'package:flutter/material.dart';

class PatologiasMenuScreen extends StatelessWidget {
  const PatologiasMenuScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Patologias Hipertensivas',
              style: TextStyle(color: Colors.black87),
            ),
            Text(
              'Toque para abrir o guia completo',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.normal,
                color: Colors.black54,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFFFFD700),
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: patologiasData.map((patologia) {
          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        PatologiaDetailScreen(data: patologia),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(16),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: patologia['color'].withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        patologia['mainIcon'],
                        color: patologia['color'],
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            patologia['title'],
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: patologia['color'],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            patologia['subtitle'],
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: Colors.grey),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class PatologiaDetailScreen extends StatefulWidget {
  final Map<String, dynamic> data;
  const PatologiaDetailScreen({Key? key, required this.data}) : super(key: key);
  @override
  State<PatologiaDetailScreen> createState() => _PatologiaDetailScreenState();
}

class _PatologiaDetailScreenState extends State<PatologiaDetailScreen> {
  Set<String> checkedItems = {};

  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    final Color mainColor = data['color'];
    return Scaffold(
      appBar: AppBar(
        title: Text(data['title'], style: const TextStyle(color: Colors.white)),
        backgroundColor: mainColor,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (data['highlights'] != null) ...[
              Text(
                data['highlightsTitle'] ?? 'Critérios Principais',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 16),
              ...List.generate(data['highlights'].length, (index) {
                final hl = data['highlights'][index];
                return _buildHighlightCard(
                  letter: hl['letter'],
                  iconData: hl['icon'],
                  title: hl['title'],
                  subtitle: hl['subtitle'],
                  values: hl['values'],
                  color: hl['color'] ?? mainColor,
                );
              }),
              const SizedBox(height: 24),
            ],
            if (data['classifications'] != null) ...[
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data['classificationTitle'] ?? 'Classificação',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ...List.generate(data['classifications'].length, (index) {
                        final cls = data['classifications'][index];
                        return _buildSeverityItem(
                          cls['title'],
                          cls['value'],
                          cls['color'] ?? mainColor,
                        );
                      }),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
            if (data['checklist'] != null) ...[
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data['checklistTitle'] ?? 'Checklist de Condutas',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ...List.generate(data['checklist'].length, (index) {
                        final item = data['checklist'][index];
                        final id = item['id'] ?? index.toString();
                        final isChecked = checkedItems.contains(id);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                if (isChecked) {
                                  checkedItems.remove(id);
                                } else {
                                  checkedItems.add(id);
                                }
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: isChecked
                                    ? Colors.grey.shade200
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isChecked
                                      ? mainColor
                                      : Colors.grey.shade300,
                                  width: isChecked ? 2 : 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                      color: isChecked
                                          ? mainColor
                                          : Colors.transparent,
                                      border: Border.all(
                                        color: isChecked
                                            ? mainColor
                                            : Colors.grey[400]!,
                                      ),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: isChecked
                                        ? const Icon(
                                            Icons.check,
                                            color: Colors.white,
                                            size: 20,
                                          )
                                        : null,
                                  ),
                                  const SizedBox(width: 16),
                                  if (item['icon'] != null) ...[
                                    Icon(
                                      item['icon'],
                                      color: isChecked
                                          ? Colors.grey
                                          : mainColor,
                                      size: 24,
                                    ),
                                    const SizedBox(width: 12),
                                  ],
                                  Expanded(
                                    child: Text(
                                      item['label'],
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        decoration: isChecked
                                            ? TextDecoration.lineThrough
                                            : null,
                                        color: isChecked
                                            ? Colors.grey
                                            : Colors.black87,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
            if (data['exams'] != null) ...[
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.assessment, color: mainColor),
                          const SizedBox(width: 8),
                          Text(
                            data['examsTitle'] ?? 'Exames Complementares',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      ...List.generate(data['exams'].length, (index) {
                        final ex = data['exams'][index];
                        return _buildExamItem(ex['title'], ex['value']);
                      }),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
            if (data['prognosis'] != null) ...[
              Container(
                decoration: BoxDecoration(
                  color: mainColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: mainColor.withOpacity(0.5)),
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PROGNÓSTICO / OBSERVAÇÕES',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: mainColor,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      data['prognosis'],
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildHighlightCard({
    String? letter,
    IconData? iconData,
    required String title,
    String? subtitle,
    required String values,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.4),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: letter != null
                      ? Text(
                          letter,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        )
                      : Icon(iconData, color: Colors.white, size: 32),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              values,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSeverityItem(String title, String value, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border(left: BorderSide(color: color, width: 6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExamItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontSize: 14,
              ),
            ),
            TextSpan(
              text: ' $value',
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 14,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final List<Map<String, dynamic>> patologiasData = [
  {
    'title': 'Síndrome HELLP',
    'subtitle': 'Hemólise, Enzimas Elevadas, Plaquetopenia',
    'color': const Color(0xFFDC143C),
    'mainIcon': Icons.bloodtype,
    'highlightsTitle': 'Critérios Diagnósticos Laboratoriais',
    'highlights': [
      {
        'letter': 'H',
        'title': 'Hemólise',
        'subtitle': 'Destruição de hemácias',
        'values': 'LDH > 600 U/L\nou Bilirrubina Total > 1,2 mg/dL',
        'color': Color(0xFFDC143C),
      },
      {
        'letter': 'EL',
        'title': 'Enzimas Hepáticas',
        'subtitle': 'Lesão hepatocelular',
        'values': 'AST > 70 U/L\nou ALT > 70 U/L',
        'color': Color(0xFFFF6B35),
      },
      {
        'letter': 'LP',
        'title': 'Plaquetas Baixas',
        'subtitle': 'Trombocitopenia',
        'values': 'Plaquetas < 100.000/μL',
        'color': Color(0xFFFFA500),
      },
    ],
    'classifications': [
      {
        'title': 'Classe 1 (Crítica)',
        'value': 'Plaquetas < 50.000/μL',
        'color': Color(0xFF8B0000),
      },
      {
        'title': 'Classe 2 (Grave)',
        'value': 'Plaquetas 50.000-100.000/μL',
        'color': Color(0xFFFF6B35),
      },
      {
        'title': 'Classe 3 (Moderada)',
        'value': 'Plaquetas 100.000-150.000/μL',
        'color': Color(0xFFFFA500),
      },
    ],
    'checklist': [
      {
        'id': 'uti',
        'label': 'Internação em UTI (Cuidados Intensivos)',
        'icon': Icons.local_hospital,
      },
      {
        'id': 'mg',
        'label': 'Sulfato de Magnésio IV profilático',
        'icon': Icons.science,
      },
      {
        'id': 'cort',
        'label': 'Corticoides para maturação fetal se < 34 sem',
        'icon': Icons.medical_services,
      },
      {
        'id': 'trans',
        'label': 'Transfusão se plaquetas < 50k (pré-cirurgia)',
        'icon': Icons.bloodtype,
      },
      {
        'id': 'parto',
        'label': 'Resolução imediata do parto',
        'icon': Icons.child_care,
      },
    ],
    'exams': [
      {
        'title': 'Hemograma:',
        'value': 'Esquizócitos em esfregaço, hemoglobina, plaquetas',
      },
      {'title': 'Hepático:', 'value': 'AST, ALT, LDH, bilirrubina'},
      {'title': 'Coagulação:', 'value': 'PT, aPTT, fibrinogênio'},
    ],
    'prognosis':
        'Mortalidade materna de 1-2%. A resolução do parto é o tratamento definitivo. Os parâmetros geralmente regridem em 48-72h.',
  },
  {
    'title': 'Pré-eclâmpsia Grave',
    'subtitle': 'PE associada a Sinais de Gravidade',
    'color': const Color(0xFFFF6B35),
    'mainIcon': Icons.warning_amber_rounded,
    'highlightsTitle': 'Sinais de Gravidade (Basta apenas UM)',
    'highlights': [
      {
        'icon': Icons.monitor_heart,
        'title': 'Cardiovascular',
        'values': 'PAS ≥ 160 mmHg ou PAD ≥ 110 mmHg',
        'color': Color(0xFFD84315),
      },
      {
        'icon': Icons.opacity,
        'title': 'Disfunção Renal',
        'values': 'Creatinina > 1,1 mg/dL ou dobro do basal',
        'color': Color(0xFFE64A19),
      },
      {
        'icon': Icons.healing,
        'title': 'Hepático / SNC',
        'values': 'Dor epigástrica / TGO>70 / Cefaleia / Escotomas',
        'color': Color(0xFFF4511E),
      },
      {
        'icon': Icons.air,
        'title': 'Pulmonar',
        'values': 'Edema agudo de pulmão (EAP)',
        'color': Color(0xFFFF7043),
      },
    ],
    'checklist': [
      {
        'id': 'int',
        'label': 'Internação em Centro de Alto Risco',
        'icon': Icons.business,
      },
      {
        'id': 'mg',
        'label': 'Sulfato de Magnésio profilático',
        'icon': Icons.science,
      },
      {
        'id': 'anti',
        'label': 'Anti-hipertensivo venoso se PA ≥ 160/110',
        'icon': Icons.local_pharmacy,
      },
      {
        'id': 'sonda',
        'label': 'Sondagem vesical de demora',
        'icon': Icons.water_drop,
      },
      {
        'id': 'parto',
        'label': 'Parto imediato se > 34 semanas',
        'icon': Icons.child_friendly,
      },
    ],
    'exams': [
      {
        'title': 'Rotina DHEG:',
        'value':
            'Ácido Úrico, Creatinina, TGO/TGP, LDH, Bilirrubinas, Hemograma.',
      },
      {'title': 'Urina:', 'value': 'Relação P/C ou Proteinúria 24h.'},
    ],
    'prognosis':
        'Risco elevado de evoluir para Eclâmpsia, AVC ou ruptura hepática. Manejo exige controle rigoroso de fluidos.',
  },
  {
    'title': 'Pré-eclâmpsia',
    'subtitle': 'Surgimento de hipertensão e proteinúria',
    'color': const Color(0xFFFF8C00),
    'mainIcon': Icons.pregnant_woman,
    'highlightsTitle': 'Pilares Diagnósticos',
    'highlights': [
      {
        'icon': Icons.arrow_upward,
        'title': 'Hipertensão Arterial',
        'values': 'PA ≥ 140/90 mmHg após a 20ª semana',
        'color': Color(0xFFFF8C00),
      },
      {
        'icon': Icons.science,
        'title': 'Proteinúria Associada',
        'values': '≥ 300mg/24h OU Relação P/C ≥ 0,3 OU Fita 1+',
        'color': Color(0xFFFFA726),
      },
    ],
    'checklist': [
      {
        'id': 'amb',
        'label': 'Acompanhamento ambulatorial rigoroso',
        'icon': Icons.calendar_month,
      },
      {
        'id': 'mov',
        'label': 'Monitorização diária de movimentos fetais',
        'icon': Icons.child_care,
      },
      {
        'id': 'lab',
        'label': 'Coleta semanal de laboratoriais',
        'icon': Icons.bloodtype,
      },
      {
        'id': 'usg',
        'label': 'Ultrassom com Doppler quinzenal',
        'icon': Icons.sensors,
      },
      {
        'id': 'parto',
        'label': 'Parto programado ao atingir 37 semanas',
        'icon': Icons.event_available,
      },
    ],
    'prognosis':
        '25% dos casos progridem para quadros graves. Aumenta morbimortalidade perinatal devido à insuficiência placentária crônica.',
  },
  {
    'title': 'Eclâmpsia',
    'subtitle': 'Convulsões associadas à Pré-eclâmpsia',
    'color': const Color(0xFF8B0000),
    'mainIcon': Icons.bolt,
    'highlightsTitle': 'Características Clínicas',
    'highlights': [
      {
        'icon': Icons.waves,
        'title': 'Convulsões',
        'values':
            'Tônico-clônicas generalizadas (fase tônica 15-20s, clônica e coma)',
        'color': Color(0xFF8B0000),
      },
      {
        'icon': Icons.visibility,
        'title': 'Aura / Sinais',
        'values':
            'Hiperreflexia patelar, cefaleia intensa, turvação, epigastralgia',
        'color': Color(0xFFB71C1C),
      },
    ],
    'checklist': [
      {
        'id': 'pos',
        'label': 'Decúbito lateral esquerdo',
        'icon': Icons.airline_seat_flat,
      },
      {
        'id': 'o2',
        'label': 'Via aérea pérvia + O2 sob máscara',
        'icon': Icons.air,
      },
      {
        'id': 'mg',
        'label': 'Sulfato de Magnésio (Ataque 4g + Manutenção)',
        'icon': Icons.medication_liquid,
      },
      {
        'id': 'diaz',
        'label': 'Diazepam APENAS se refratário ao MgSO4',
        'icon': Icons.cancel,
      },
      {
        'id': 'parto',
        'label': 'Interromper gestação APÓS recuperação',
        'icon': Icons.emergency,
      },
    ],
    'prognosis':
        'Emergência extrema. Risco altíssimo de descolamento prematuro da placenta (DPP), hipóxia fetal e hemorragia intracraniana.',
  },
  {
    'title': 'Hipertensão Gestacional',
    'subtitle': 'Hipertensão transitória',
    'color': const Color(0xFFFBC02D),
    'mainIcon': Icons.timeline,
    'highlightsTitle': 'Critérios de Definição',
    'highlights': [
      {
        'icon': Icons.show_chart,
        'title': 'Aumento Pressórico Isolado',
        'values': 'PA ≥ 140/90 mmHg APÓS 20 semanas',
        'color': Color(0xFFFBC02D),
      },
      {
        'icon': Icons.block,
        'title': 'Ausência de Gravidade',
        'values': 'SEM proteinúria e SEM disfunção de órgãos',
        'color': Color(0xFFFDD835),
      },
    ],
    'checklist': [
      {
        'id': 'med',
        'label': 'Avaliar hipotensores orais (Metildopa)',
        'icon': Icons.medication,
      },
      {
        'id': 'prot',
        'label': 'Rastreio semanal de proteinúria',
        'icon': Icons.science,
      },
      {
        'id': 'usg',
        'label': 'Avaliação de peso fetal por USG',
        'icon': Icons.baby_changing_station,
      },
      {
        'id': 'parto',
        'label': 'Programar parto entre 37 e 39 semanas',
        'icon': Icons.event,
      },
    ],
    'prognosis':
        'Até 50% evoluem para Pré-eclâmpsia. Se a PA não normalizar 12 semanas pós-parto, o diagnóstico muda para Hipertensão Crônica.',
  },
  {
    'title': 'HAC e PE Sobreposta',
    'subtitle': 'Doença crônica prévia',
    'color': const Color(0xFF1976D2),
    'mainIcon': Icons.history,
    'highlightsTitle': 'Identificação Básica',
    'highlights': [
      {
        'icon': Icons.person,
        'title': 'Hipertensão Crônica',
        'values': 'PA ≥ 140/90 mmHg ANTES da gestação ou < 20 semanas',
        'color': Color(0xFF1976D2),
      },
      {
        'icon': Icons.add_alert,
        'title': 'Sinais de Sobreposição (PE)',
        'values': 'Nova proteinúria, descontrole abrupto ou HELLP',
        'color': Color(0xFF1565C0),
      },
    ],
    'checklist': [
      {
        'id': 'ieca',
        'label': 'Suspender IECA/BRA imediatamente',
        'icon': Icons.block,
      },
      {
        'id': 'aas',
        'label': 'AAS 100-150mg/dia (profilaxia) antes de 16 semanas',
        'icon': Icons.local_pharmacy,
      },
      {
        'id': 'calcio',
        'label': 'Suplementar Cálcio 1g-2g/dia se ingesta for baixa',
        'icon': Icons.restaurant,
      },
      {
        'id': 'basal',
        'label': 'Exames basais 1º Tri: ECG, Fundo de Olho',
        'icon': Icons.monitor_heart,
      },
    ],
    'exams': [
      {
        'title': 'Rastreio Órgão-Alvo:',
        'value': 'Ureia, Creatinina, Ácido Úrico, ECG, Fundo de Olho.',
      },
    ],
    'prognosis':
        'Mulheres com HAC possuem 20-25% de chance de desenvolver PE sobreposta. Risco de CIUR é significativamente maior.',
  },
];
