import 'package:flutter/material.dart';

void main() {
  runApp(const HipertenGestApp());
}

class HipertenGestApp extends StatelessWidget {
  const HipertenGestApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HipertenGest',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE91E63),
          brightness: Brightness.light,
        ),
      ),
      home: const DashboardScreen(),
    );
  }
}

// ============ DASHBOARD SCREEN ============
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final navigationCards = [
      {
        'title': 'Triagem Diagnóstica',
        'description': 'Avalie PA e sintomas',
        'icon': Icons.assessment,
        'color': const Color(0xFFE91E63),
        'route': const TriagemScreen(),
      },
      {
        'title': 'Protocolo MgSO4',
        'description': 'Sulfato de Magnésio',
        'icon': Icons.medical_services,
        'color': const Color(0xFF9C27B0),
        'route': const MagnesioScreen(),
      },
      {
        'title': 'Fármacos na Crise',
        'description': 'Medicações emergenciais',
        'icon': Icons.local_pharmacy,
        'color': const Color(0xFFE1BEE7),
        'route': const FarmacosScreen(),
      },
      {
        'title': 'Síndrome HELLP',
        'description': 'Diagnóstico e conduta',
        'icon': Icons.warning,
        'color': const Color(0xFFFFD700),
        'route': const HELLPScreen(),
      },
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 16),
              const Icon(
                Icons.pregnant_woman,
                size: 48,
                color: Color(0xFFE91E63),
              ),
              const SizedBox(height: 12),
              const Text(
                'HipertenGest',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF11181C),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Guia de Emergências Hipertensivas na Gestação',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Color(0xFF687076)),
              ),
              const SizedBox(height: 32),
              ...navigationCards.map((card) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => card['route'] as Widget,
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: card['color'] as Color,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: (card['color'] as Color).withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(24),
                      child: Row(
                        children: [
                          Icon(
                            card['icon'] as IconData,
                            size: 32,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  card['title'] as String,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  card['description'] as String,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
              const SizedBox(height: 24),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFF0E6F6)),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'INFORMAÇÃO',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF687076),
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Este aplicativo é um guia clínico de referência. Sempre consulte protocolos institucionais e médicos especializados.',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF11181C),
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============ TRIAGEM SCREEN ============
class TriagemScreen extends StatefulWidget {
  const TriagemScreen({Key? key}) : super(key: key);

  @override
  State<TriagemScreen> createState() => _TriagemScreenState();
}

class _TriagemScreenState extends State<TriagemScreen> {
  final ScrollController _scrollController = ScrollController();
  bool gestationalAge = true;
  final systolicController = TextEditingController();
  final diastolicController = TextEditingController();
  Set<String> selectedSymptoms = {};
  Map<String, dynamic>? diagnosis;

  final symptoms = [
    {'id': 'cefaleia', 'label': 'Cefaleia', 'category': 'SNC'},
    {'id': 'escotomas', 'label': 'Escotomas visuais', 'category': 'SNC'},
    {'id': 'convulsoes', 'label': 'Convulsões', 'category': 'SNC'},
    {
      'id': 'dor_toracica',
      'label': 'Dor torácica típica',
      'category': 'Cardiopulmonar',
    },
    {
      'id': 'dispneia',
      'label': 'Dispneia / Ortopneia',
      'category': 'Cardiopulmonar',
    },
    {
      'id': 'edema_pulmonar',
      'label': 'Crepitações pulmonares',
      'category': 'Cardiopulmonar',
    },
    {'id': 'epigastralgia', 'label': 'Epigastralgia', 'category': 'GI'},
    {'id': 'nausea', 'label': 'Náusea / Vômito', 'category': 'GI'},
    {'id': 'proteinuria', 'label': 'Proteinúria', 'category': 'Labs'},
    {
      'id': 'enzimas_elevadas',
      'label': 'Enzimas hepáticas elevadas',
      'category': 'Labs',
    },
  ];

  void generateDiagnosis() {
    final sys = int.tryParse(systolicController.text);
    final dia = int.tryParse(diastolicController.text);

    if (sys == null || dia == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, preencha a pressão arterial')),
      );
      return;
    }

    bool isHypertensive = sys >= 140 || dia >= 90;
    bool isSevereHypertension = sys >= 160 || dia >= 110;

    Map<String, dynamic> result;

    if (selectedSymptoms.contains('convulsoes')) {
      result = {
        'type': 'Eclâmpsia',
        'color': const Color(0xFF8B0000),
        'severity': 'CRÍTICO - EMERGÊNCIA',
        'condutaBasica':
            'Garantir via aérea (O2 sob máscara), acesso venoso calibroso e decúbito lateral esquerdo. Iniciar MgSO4 IV.',
        'condutaAvancada':
            'Dose de ataque MgSO4 (Zuspan ou Pritchard).\n\n• Se convulsão refratária: usar Fenitoína ou Diazepam.\n\n• Controle de PA alvo < 160/110 com Hidralazina ou Labetalol.\n\n• Resolução do parto indicada APÓS estabilização hemodinâmica.',
      };
    } else if (selectedSymptoms.contains('dor_toracica')) {
      result = {
        'type': 'IAM na Gestação / Dissecção Aórtica',
        'color': const Color(0xFFB71C1C),
        'severity': 'CRÍTICO - CARDIO',
        'condutaBasica':
            'ECG em até 10 minutos. Monitorização contínua. O2 se Sat < 90%. AAS 300mg mastigável (avaliar risco hemorrágico).',
        'condutaAvancada':
            'Avaliar supradesnível de ST no ECG.\n\n• Trombólise é contraindicação relativa; priorizar Angioplastia Primária (ICP).\n\n• Heparinização sistêmica (HNF ou HBPM) conforme protocolo institucional.\n\n• Discutir viabilidade fetal com obstetrícia imediatamente.',
      };
    } else if (selectedSymptoms.contains('edema_pulmonar') ||
        selectedSymptoms.contains('dispneia')) {
      result = {
        'type': 'EAP / Insuficiência Cardíaca',
        'color': const Color(0xFFC62828),
        'severity': 'CRÍTICO - EMERGÊNCIA',
        'condutaBasica':
            'Cabeceira elevada, O2 suplementar (máscara não reinalante). Furosemida 40mg IV. Monitorização não invasiva.',
        'condutaAvancada':
            'VNI (BIPAP/CPAP) se hipoxemia persistente.\n\n• Vasodilatadores IV (Nitroglicerina) se pressão adequada.\n\n• Evitar Nitroprussiato de Sódio por risco de intoxicação fetal por cianeto.\n\n• Estabilizar a mãe antes de avaliar a resolução do parto.',
      };
    } else if (isSevereHypertension && selectedSymptoms.length >= 2) {
      result = {
        'type': 'Provável Síndrome HELLP',
        'color': const Color(0xFFDC143C),
        'severity': 'GRAVE',
        'condutaBasica':
            'Internação imediata em UTI. MgSO4 IV profilático. Prescrição de corticoide (Betametasona) se < 34 semanas.',
        'condutaAvancada':
            'Avaliação laboratorial rigorosa e imediata (Hemograma, AST, ALT, LDH, Bilirrubinas, Coagulograma).\n\n• Preparar transfusão de plaquetas se < 50.000 antes de cirurgia.\n\n• Resolução do parto imediata se IG >= 34 semanas ou instabilidade materno-fetal.',
      };
    } else if (isSevereHypertension ||
        (isHypertensive && selectedSymptoms.isNotEmpty)) {
      result = {
        'type': 'Pré-eclâmpsia com Sinais de Gravidade',
        'color': const Color(0xFFFF6B35),
        'severity': 'GRAVE',
        'condutaBasica':
            'Internação. Redução da PA com Hidralazina ou Nifedipina rápida se PA >= 160/110. Iniciar MgSO4 IV.',
        'condutaAvancada':
            'Monitorar sinais de intoxicação por MgSO4 (reflexo patelar, diurese, FR).\n\n• Ter Gluconato de Cálcio 10% preparado e de fácil acesso.\n\n• Parto indicado se IG >= 34 semanas. Se < 34 semanas e mãe/feto estáveis, conduta expectante com UTI e corticoterapia.',
      };
    } else if (isHypertensive) {
      result = {
        'type': 'Hipertensão Gestacional / Crônica',
        'color': const Color(0xFFFBC02D),
        'severity': 'MODERADO',
        'condutaBasica':
            'Acompanhamento ambulatorial rigoroso. Início ou ajuste de medicação oral (Metildopa, Anlodipino).',
        'condutaAvancada':
            'Solicitar exames de rastreio para lesão de órgão-alvo (creatinina, proteinúria, ácido úrico, TGO/TGP).\n\n• Ultrassom obstétrico com doppler.\n\n• Orientar sinais de alarme e retorno precoce se sintomas.',
      };
    } else if (!isHypertensive && selectedSymptoms.isNotEmpty) {
      result = {
        'type': 'Sinais de Alarme (PA Normal)',
        'color': const Color(0xFFF57C00),
        'severity': 'ATENÇÃO - INVESTIGAR',
        'condutaBasica':
            'Monitorizar sinais vitais. Excluir diagnósticos diferenciais não obstétricos (enxaqueca, gastrite, viroses).',
        'condutaAvancada':
            'Atenção: A ausência de hipertensão não exclui Pré-eclâmpsia Atípica ou Síndrome HELLP inicial.\n\n• Solicitar laboratório completo (Hemograma, AST, ALT, LDH, Ácido Úrico, Creatinina).\n• Se sintomas neurológicos intensos (ex: cefaleia refratária), considerar neuroimagem.\n• Avaliar vitalidade fetal (cardiotocografia).',
      };
    } else {
      result = {
        'type': 'Normotensão',
        'color': const Color(0xFF32CD32),
        'severity': 'NORMAL',
        'condutaBasica':
            'Sem achados clínicos ou pressóricos de emergência. Acompanhamento pré-natal de rotina.',
        'condutaAvancada':
            'Reforçar com a gestante as orientações sobre os sinais de alarme (dor de cabeça forte, visão embaçada, dor na "boca do estômago").\n\n• Manter calendário vacinal e consultas de rotina em dia.',
      };
    }

    setState(() {
      diagnosis = result;
    });

    Future.delayed(const Duration(milliseconds: 100), () {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  void _showAdvancedConduct(
    BuildContext context,
    String advancedText,
    Color primaryColor,
    String diagnosisType,
  ) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 0,
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: primaryColor.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.psychology,
                        color: primaryColor,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Conduta Avançada',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            diagnosisType,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Divider(),
                ),
                ...advancedText.split('\n\n').map((paragraph) {
                  if (paragraph.startsWith('•')) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.arrow_right_alt,
                            color: primaryColor,
                            size: 24,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              paragraph.replaceAll('• ', ''),
                              style: const TextStyle(
                                fontSize: 14,
                                height: 1.5,
                                color: Color(0xFF11181C),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  } else {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(
                        paragraph,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF11181C),
                        ),
                      ),
                    );
                  }
                }).toList(),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Ciente e Orientado',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Map<String, List<Map<String, String>>> groupedSymptoms() {
    final grouped = <String, List<Map<String, String>>>{};
    for (var symptom in symptoms) {
      final category = symptom['category'] as String;
      if (!grouped.containsKey(category)) {
        grouped[category] = [];
      }
      grouped[category]!.add(symptom as Map<String, String>);
    }
    return grouped;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Triagem Diagnóstica'),
            Text(
              'Avaliação de emergências hipertensivas',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
            ),
          ],
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Idade Gestacional
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Idade Gestacional',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '> 20 semanas',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: gestationalAge
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                        Switch(
                          value: gestationalAge,
                          onChanged: (value) =>
                              setState(() => gestationalAge = value),
                          activeColor: const Color(0xFFE91E63),
                        ),
                        Text(
                          '< 20 semanas',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: !gestationalAge
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Pressão Arterial
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Pressão Arterial (mmHg)',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Sistólica',
                                style: TextStyle(fontSize: 12),
                              ),
                              const SizedBox(height: 4),
                              TextField(
                                controller: systolicController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  hintText: '120',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Diastólica',
                                style: TextStyle(fontSize: 12),
                              ),
                              const SizedBox(height: 4),
                              TextField(
                                controller: diastolicController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  hintText: '80',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Sintomas
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Sinais Clínicos/Laboratoriais',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...groupedSymptoms().entries.map((entry) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            entry.key,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFE91E63),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: entry.value.map((symptom) {
                              final isSelected = selectedSymptoms.contains(
                                symptom['id'],
                              );
                              return FilterChip(
                                label: Text(symptom['label']!),
                                selected: isSelected,
                                onSelected: (selected) {
                                  setState(() {
                                    if (selected) {
                                      selectedSymptoms.add(symptom['id']!);
                                    } else {
                                      selectedSymptoms.remove(symptom['id']);
                                    }
                                  });
                                },
                                backgroundColor: Colors.transparent,
                                selectedColor: const Color(0xFFE91E63),
                                labelStyle: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 12),
                        ],
                      );
                    }).toList(),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Botão Gerar Diagnóstico
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: generateDiagnosis,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE91E63),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Gerar Diagnóstico',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Resultado
            if (diagnosis != null)
              Container(
                decoration: BoxDecoration(
                  color: diagnosis!['color'] as Color,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: (diagnosis!['color'] as Color).withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            diagnosis!['type'] as String,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            diagnosis!['severity'] as String,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.only(top: 16),
                      decoration: BoxDecoration(
                        border: Border(
                          top: BorderSide(color: Colors.white.withOpacity(0.3)),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'CONDUTA BÁSICA (SALA DE EMERGÊNCIA)',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            diagnosis!['condutaBasica'] as String,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () => _showAdvancedConduct(
                                context,
                                diagnosis!['condutaAvancada'] as String,
                                diagnosis!['color'] as Color,
                                diagnosis!['type'] as String,
                              ),
                              icon: const Icon(
                                Icons.arrow_forward_ios,
                                color: Colors.black87,
                                size: 16,
                              ),
                              label: const Text(
                                'Ver Conduta Avançada',
                                style: TextStyle(
                                  color: Colors.black87,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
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

  @override
  void dispose() {
    systolicController.dispose();
    diastolicController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}

// ============ MAGNESIO SCREEN ============
class MagnesioScreen extends StatefulWidget {
  const MagnesioScreen({Key? key}) : super(key: key);

  @override
  State<MagnesioScreen> createState() => _MagnesioScreenState();
}

class _MagnesioScreenState extends State<MagnesioScreen> {
  String scheme = 'zuspan';

  @override
  Widget build(BuildContext context) {
    final isZuspan = scheme == 'zuspan';

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Protocolo MgSO4'),
            Text(
              'Sulfato de Magnésio',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
            ),
          ],
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Toggle Scheme
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => setState(() => scheme = 'zuspan'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isZuspan
                          ? const Color(0xFFE91E63)
                          : Colors.grey[300],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Zuspan (EV)',
                      style: TextStyle(
                        color: isZuspan ? Colors.white : Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => setState(() => scheme = 'pritchard'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: !isZuspan
                          ? const Color(0xFF9C27B0)
                          : Colors.grey[300],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Pritchard (IM)',
                      style: TextStyle(
                        color: !isZuspan ? Colors.white : Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Dose de Ataque
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.local_pharmacy, color: Color(0xFFE91E63)),
                        SizedBox(width: 8),
                        Text(
                          'Dose de Ataque',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        isZuspan
                            ? '4g IV em 20-30 minutos\n(em solução salina 0,9%)'
                            : '10g IM (5g em cada glúteo)\n+ 4g IV em 20 minutos',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Dose de Manutenção
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.schedule, color: Color(0xFF9C27B0)),
                        SizedBox(width: 8),
                        Text(
                          'Dose de Manutenção',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        isZuspan
                            ? '1g/hora IV contínuo\nAté 12-24 horas após última convulsão ou parto'
                            : '5g IM a cada 4 horas\nAté 12-24 horas após última convulsão ou parto',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Aviso de Intoxicação
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFDC143C),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFDC143C).withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.warning, color: Colors.white, size: 28),
                      SizedBox(width: 8),
                      Text(
                        'Sinais de Intoxicação',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildSignItem(
                    'Frequência Respiratória',
                    '< 12 respirações/min',
                  ),
                  const SizedBox(height: 12),
                  _buildSignItem('Reflexo Patelar', 'Ausência de reflexos'),
                  const SizedBox(height: 12),
                  _buildSignItem('Diurese', '< 25 mL/hora (ou < 100 mL em 4h)'),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.only(top: 16),
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(color: Colors.white.withOpacity(0.3)),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'ANTÍDOTO:',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Gluconato de Cálcio 10% - 1 ampola (10 mL) IV lentamente em 3-5 minutos',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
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

  Widget _buildSignItem(String title, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.check_circle, color: Colors.white, size: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                value,
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ============ FARMACOS SCREEN ============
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
      'doseInicial': '10-20 mg',
      'tempoRepeticao': 'A cada 30 minutos até máximo de 3 doses',
      'dosageMax': '60 mg em 90 minutos',
      'observacoes':
          'Liberação imediata. Ideal para crise hipertensiva leve-moderada.',
    },
    {
      'id': 'hidralazina',
      'name': 'Hidralazina',
      'via': 'Intravenosa (EV)',
      'doseInicial': '5-10 mg',
      'tempoRepeticao': 'A cada 20-30 minutos',
      'dosageMax': '20 mg por dose',
      'observacoes':
          'Início em 10-20 minutos. Pode causar taquicardia. Usar com cuidado em cardiopatia.',
    },
    {
      'id': 'labetalol',
      'name': 'Labetalol',
      'via': 'Intravenosa (EV)',
      'doseInicial': '10-20 mg',
      'tempoRepeticao': 'A cada 10 minutos se necessário',
      'dosageMax': '220 mg total',
      'observacoes':
          'Início rápido (5-10 min). Combinação de alfa e beta-bloqueador. Seguro na gestação.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Fármacos na Crise'),
            Text(
              'Medicações emergenciais',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
            ),
          ],
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: const Color(0xFFE1BEE7),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: const [
                    Icon(Icons.info, color: Color(0xFFE91E63)),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Escolha baseada em disponibilidade e experiência clínica',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            ...medications.map((med) {
              final isExpanded = expandedId == med['id'];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Card(
                  child: Column(
                    children: [
                      ListTile(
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
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          med['via'] as String,
                          style: const TextStyle(
                            color: Color(0xFFE91E63),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        trailing: Icon(
                          isExpanded ? Icons.expand_less : Icons.expand_more,
                          color: const Color(0xFFE91E63),
                        ),
                      ),
                      if (isExpanded) ...[
                        const Divider(),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildMedInfoItem(
                                'Dose Inicial',
                                med['doseInicial'] as String,
                                Icons.local_pharmacy,
                              ),
                              const SizedBox(height: 12),
                              _buildMedInfoItem(
                                'Tempo de Repetição',
                                med['tempoRepeticao'] as String,
                                Icons.schedule,
                              ),
                              const SizedBox(height: 12),
                              _buildMedInfoItem(
                                'Dosagem Máxima',
                                med['dosageMax'] as String,
                                Icons.warning,
                              ),
                              const SizedBox(height: 16),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE1BEE7),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Observações',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFFE91E63),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      med['observacoes'] as String,
                                      style: const TextStyle(fontSize: 13),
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
                color: const Color(0xFFE91E63).withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE91E63)),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(
                        Icons.assignment,
                        color: Color(0xFFE91E63),
                        size: 24,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Protocolo Geral',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFE91E63),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildProtocolItem(
                    '1',
                    'Iniciar com Nifedipina VO se PA < 180/120 e sem sintomas graves',
                  ),
                  _buildProtocolItem(
                    '2',
                    'Usar Labetalol ou Hidralazina EV para crise hipertensiva > 180/120',
                  ),
                  _buildProtocolItem(
                    '3',
                    'Monitorizar PA a cada 5-15 minutos durante tratamento',
                  ),
                  _buildProtocolItem(
                    '4',
                    'Meta: redução de 15-25% da PA em 1 hora',
                  ),
                  _buildProtocolItem(
                    '5',
                    'Evitar redução rápida (risco de insuficiência placentária)',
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
        Icon(icon, color: const Color(0xFF9C27B0), size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF687076),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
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
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            number,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFFE91E63),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 13))),
        ],
      ),
    );
  }
}

// ============ HELLP SCREEN ============
class HELLPScreen extends StatefulWidget {
  const HELLPScreen({Key? key}) : super(key: key);

  @override
  State<HELLPScreen> createState() => _HELLPScreenState();
}

class _HELLPScreenState extends State<HELLPScreen> {
  Set<String> checkedItems = {};

  final conductItems = [
    {'id': 'uti', 'label': 'Internação em UTI', 'icon': Icons.local_hospital},
    {
      'id': 'magnesio',
      'label': 'Sulfato de Magnésio IV profilático',
      'icon': Icons.local_pharmacy,
    },
    {
      'id': 'corticoides',
      'label': 'Corticoides (maturação fetal se < 34 sem)',
      'icon': Icons.medical_services,
    },
    {
      'id': 'resolucao',
      'label': 'Resolução imediata do parto',
      'icon': Icons.assignment,
    },
    {
      'id': 'laboratorio',
      'label': 'Avaliação laboratorial de controle 12/12h',
      'icon': Icons.assessment,
    },
    {
      'id': 'transfusao',
      'label': 'Transfusão se plaquetas < 50k (antes cirurgia) ou < 20k',
      'icon': Icons.bloodtype,
    },
    {
      'id': 'monitoramento',
      'label': 'Monitoramento contínuo materno-fetal',
      'icon': Icons.monitor_heart,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Síndrome HELLP'),
            Text(
              'Diagnóstico e conduta',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
            ),
          ],
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Acrônimo H
            _buildAcronymCard(
              'H',
              'Hemólise',
              'Destruição de hemácias',
              'LDH > 600 U/L\nou\nBilirrubina total > 1,2 mg/dL',
              const Color(0xFFDC143C),
            ),
            const SizedBox(height: 12),

            // Acrônimo EL
            _buildAcronymCard(
              'EL',
              'Enzimas Hepáticas',
              'Lesão hepatocelular',
              'AST > 70 U/L\nou\nALT > 70 U/L',
              const Color(0xFFFF6B35),
            ),
            const SizedBox(height: 12),

            // Acrônimo LP
            _buildAcronymCard(
              'LP',
              'Plaquetas Baixas',
              'Trombocitopenia',
              'Plaquetas < 100.000/μL',
              const Color(0xFFFFA500),
            ),
            const SizedBox(height: 24),

            // Classificação
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Classificação de Severidade (Mississippi)',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildSeverityItem(
                      'Classe 1 (Crítica)',
                      'Plaquetas < 50.000/μL',
                      const Color(0xFF8B0000),
                    ),
                    const SizedBox(height: 8),
                    _buildSeverityItem(
                      'Classe 2 (Grave)',
                      'Plaquetas 50.000-100.000/μL',
                      const Color(0xFFFF6B35),
                    ),
                    const SizedBox(height: 8),
                    _buildSeverityItem(
                      'Classe 3 (Moderada)',
                      'Plaquetas 100.000-150.000/μL',
                      const Color(0xFFFFA500),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Checklist
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Checklist de Condutas',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...conductItems.map((item) {
                      final isChecked = checkedItems.contains(item['id']);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              if (isChecked) {
                                checkedItems.remove(item['id']);
                              } else {
                                checkedItems.add(item['id'] as String);
                              }
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.grey[100],
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey[300]!),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    color: isChecked
                                        ? const Color(0xFFE91E63)
                                        : Colors.transparent,
                                    border: Border.all(
                                      color: isChecked
                                          ? const Color(0xFFE91E63)
                                          : Colors.grey[400]!,
                                    ),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: isChecked
                                      ? const Icon(
                                          Icons.check,
                                          color: Colors.white,
                                          size: 16,
                                        )
                                      : null,
                                ),
                                const SizedBox(width: 12),
                                Icon(
                                  item['icon'] as IconData,
                                  color: const Color(0xFFE91E63),
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    item['label'] as String,
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      decoration: isChecked
                                          ? TextDecoration.lineThrough
                                          : null,
                                      color: isChecked
                                          ? Colors.grey
                                          : Colors.black,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Exames
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.assessment, color: Color(0xFFE91E63)),
                        SizedBox(width: 8),
                        Text(
                          'Exames Complementares',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildExamItem(
                      'Hemograma:',
                      'Esquizócitos em esfregaço, hemoglobina, hematócrito, plaquetas',
                    ),
                    _buildExamItem(
                      'Função Hepática:',
                      'AST, ALT, LDH, bilirrubina (foco em indireta)',
                    ),
                    _buildExamItem(
                      'Coagulação:',
                      'PT, aPTT, fibrinogênio (risco de CIVD)',
                    ),
                    _buildExamItem(
                      'Renal:',
                      'Creatinina, ureia, ácido úrico, proteinúria',
                    ),
                    _buildExamItem(
                      'Ultrassom:',
                      'Avaliação fetal, doppler e volume de líquido amniótico',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Prognóstico
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFFFD700).withOpacity(0.2),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFFFD700)),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'PROGNÓSTICO',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFD4AF37),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Mortalidade materna de 1-2% com tratamento adequado. A resolução do parto é o tratamento definitivo. Os parâmetros laboratoriais geralmente começam a regredir em 48-72 horas após o parto.',
                    style: TextStyle(fontSize: 13, height: 1.5),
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

  Widget _buildAcronymCard(
    String letter,
    String title,
    String subtitle,
    String values,
    Color color,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    letter,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              values,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSeverityItem(String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        border: Border(left: BorderSide(color: color, width: 4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildExamItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            TextSpan(
              text: ' $value',
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
