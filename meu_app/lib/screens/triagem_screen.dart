import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Necessário para copiar para a área de transferência
import 'package:intl/intl.dart'; // Necessário para pegar a data atual (adicione 'intl: ^0.18.1' no pubspec.yaml se necessário)// Importa o botão de tema

class TriagemScreen extends StatefulWidget {
  const TriagemScreen({Key? key}) : super(key: key);

  @override
  State<TriagemScreen> createState() => _TriagemScreenState();
}

class _TriagemScreenState extends State<TriagemScreen> {
  final ScrollController _scrollController = ScrollController();
  bool gestationalAge = true; // true = > 20 semanas
  final systolicController = TextEditingController();
  final diastolicController = TextEditingController();
  Set<String> selectedSymptoms = {};
  Map<String, dynamic>? diagnosis;

  // Lista expandida e detalhada de sintomas
  final symptoms = [
    {
      'id': 'cefaleia',
      'label': 'Cefaleia refratária',
      'category': 'SNC / Neurológico',
    },
    {
      'id': 'escotomas',
      'label': 'Escotomas (Turvação visual)',
      'category': 'SNC / Neurológico',
    },
    {
      'id': 'hiperreflexia',
      'label': 'Hiperreflexia (Sinal de Iminência)',
      'category': 'SNC / Neurológico',
    },
    {
      'id': 'amaurose',
      'label': 'Amaurose (Cegueira temporária)',
      'category': 'SNC / Neurológico',
    },
    {
      'id': 'convulsoes',
      'label': 'Convulsões',
      'category': 'SNC / Neurológico',
    },
    {
      'id': 'dor_toracica',
      'label': 'Dor torácica atípica',
      'category': 'Cardiopulmonar',
    },
    {
      'id': 'dispneia',
      'label': 'Dispneia / Queda de SatO2',
      'category': 'Cardiopulmonar',
    },
    {
      'id': 'edema_pulmonar',
      'label': 'Crepitações (Suspeita EAP)',
      'category': 'Cardiopulmonar',
    },
    {
      'id': 'epigastralgia',
      'label': 'Epigastralgia / Dor QSD',
      'category': 'Gastrointestinal',
    },
    {
      'id': 'nausea',
      'label': 'Náusea / Vômito severo',
      'category': 'Gastrointestinal',
    },
    {
      'id': 'proteinuria',
      'label': 'Proteinúria (Fita 1+ ou >300mg)',
      'category': 'Laboratoriais',
    },
    {
      'id': 'enzimas_elevadas',
      'label': 'TGO/TGP Elevadas (> 70)',
      'category': 'Laboratoriais',
    },
    {
      'id': 'plaquetas',
      'label': 'Plaquetas < 100.000',
      'category': 'Laboratoriais',
    },
    {
      'id': 'creatinina',
      'label': 'Creatinina > 1.1 mg/dL',
      'category': 'Laboratoriais',
    },
    {
      'id': 'acido_urico',
      'label': 'Ácido Úrico Aumentado',
      'category': 'Laboratoriais',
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

    // Agrupamento lógico para facilitar o algoritmo
    bool temSinalSNC =
        selectedSymptoms.contains('cefaleia') ||
        selectedSymptoms.contains('escotomas') ||
        selectedSymptoms.contains('hiperreflexia') ||
        selectedSymptoms.contains('amaurose');
    bool temSinalPulmonar =
        selectedSymptoms.contains('edema_pulmonar') ||
        selectedSymptoms.contains('dispneia');
    bool temDanoOrgaoAlvo =
        temSinalSNC ||
        temSinalPulmonar ||
        selectedSymptoms.contains('epigastralgia') ||
        selectedSymptoms.contains('creatinina') ||
        selectedSymptoms.contains('enzimas_elevadas') ||
        selectedSymptoms.contains('plaquetas');

    Map<String, dynamic> result;

    if (selectedSymptoms.contains('convulsoes')) {
      result = {
        'type': 'Eclâmpsia',
        'color': const Color(0xFF8B0000),
        'severity': 'EMERGÊNCIA EXTREMA',
        'condutaBasica':
            'Garantir via aérea (O2 sob máscara), acesso venoso calibroso, decúbito lateral esquerdo. Iniciar MgSO4 IV IMEDIATO.',
        'condutaAvancada':
            'Dose de ataque MgSO4 (Esquema Zuspan ou Pritchard).\n\n• Se convulsão refratária ao magnésio: usar Diazepam ou Fenitoína.\n• Controle pressórico com Hidralazina ou Labetalol EV se PA >= 160/110.\n• Avaliação fetal contínua (CTG).\n• Resolução do parto indicada IMEDIATAMENTE após estabilização hemodinâmica da mãe.',
      };
    } else if (selectedSymptoms.contains('edema_pulmonar')) {
      result = {
        'type': 'Edema Agudo de Pulmão (EAP)',
        'color': const Color(0xFFC62828),
        'severity': 'EMERGÊNCIA RESPIRATÓRIA',
        'condutaBasica':
            'Cabeceira elevada 45º, O2 suplementar (máscara não reinalante). Furosemida 40mg IV ataque. Restrição hídrica severa.',
        'condutaAvancada':
            'VNI (BIPAP/CPAP) precoce se hipoxemia persistente.\n\n• Vasodilatadores IV (Nitroglicerina) se PA sistêmica adequada.\n• Evitar Nitroprussiato de Sódio (risco de intoxicação fetal por cianeto).\n• Estabilizar a mãe antes de indicar a resolução cirúrgica do parto.',
      };
    } else if (isSevereHypertension &&
        selectedSymptoms.contains('enzimas_elevadas') &&
        selectedSymptoms.contains('plaquetas')) {
      result = {
        'type': 'Síndrome HELLP',
        'color': const Color(0xFFDC143C),
        'severity': 'GRAVIDADE ALTA',
        'condutaBasica':
            'Internação imediata em UTI. MgSO4 IV profilático para neuroproteção. Controle rigoroso da PA.',
        'condutaAvancada':
            'Solicitar marcadores de hemólise (LDH > 600, Esquizócitos, Bilirrubinas).\n\n• Preparar reserva de sangue e transfusão de plaquetas se < 50.000 antes de procedimento cirúrgico.\n• Resolução da gestação é o único tratamento curativo (indicar parto assim que a mãe estiver estabilizada).',
      };
    } else if (isSevereHypertension || (isHypertensive && temDanoOrgaoAlvo)) {
      result = {
        'type': gestationalAge
            ? 'Pré-eclâmpsia com Sinais de Gravidade'
            : 'Hipertensão Crônica com PE Sobreposta Grave',
        'color': const Color(0xFFFF6B35),
        'severity': 'ALTO RISCO MATERNO-FETAL',
        'condutaBasica':
            'Internação hospitalar. Redução da PA com Hidralazina EV ou Nifedipina VO. Iniciar MgSO4 IV (Prevenção de Eclâmpsia).',
        'condutaAvancada':
            'Monitorar sinais de intoxicação por MgSO4 (reflexo patelar, diurese, FR). Ter Gluconato de Cálcio a postos.\n\n• Se IG >= 34 semanas: Indicar Parto.\n• Se IG < 34 semanas: Conduta expectante em UTI com Corticoterapia para maturação pulmonar (Betametasona), desde que mãe e feto permaneçam estáveis.',
      };
    } else if (isHypertensive &&
        selectedSymptoms.contains('proteinuria') &&
        gestationalAge) {
      result = {
        'type': 'Pré-eclâmpsia (Sem Sinais de Gravidade)',
        'color': const Color(0xFFF57C00),
        'severity': 'MODERADO',
        'condutaBasica':
            'Acompanhamento rigoroso. Controle pressórico oral (Metildopa). Avaliação laboratorial semanal.',
        'condutaAvancada':
            'Monitorização de vitalidade fetal (CTG, Doppler, ILA).\n\n• Orientar paciente sobre os sinais de iminência de Eclâmpsia.\n• Planejar interrupção da gestação ao completar 37 semanas.',
      };
    } else if (isHypertensive && !gestationalAge) {
      result = {
        'type': 'Hipertensão Arterial Crônica (HAC)',
        'color': const Color(0xFF1976D2),
        'severity': 'ATENÇÃO CONTÍNUA',
        'condutaBasica':
            'Ajuste de hipotensores orais seguros (Metildopa, Anlodipino). Suspender IECA/BRA.',
        'condutaAvancada':
            'Iniciar AAS 150mg/dia e Cálcio para prevenção secundária de PE sobreposta.\n\n• Solicitar exames de órgão-alvo basais (ECG, Fundo de Olho, Creatinina, Ácido Úrico).\n• Risco aumentado de CIUR (Restrição de Crescimento Fetal).',
      };
    } else if (isHypertensive && gestationalAge) {
      result = {
        'type': 'Hipertensão Gestacional',
        'color': const Color(0xFFFBC02D),
        'severity': 'MONITORIZAÇÃO',
        'condutaBasica':
            'Hipertensão isolada sem proteinúria ou dano de órgão-alvo. Acompanhamento ambulatorial.',
        'condutaAvancada':
            'Rastrear surgimento de proteinúria semanalmente.\n\n• Cerca de 50% evoluem para Pré-eclâmpsia.\n• Se PA normalizar até 12 semanas pós-parto, confirma-se o diagnóstico transitório.',
      };
    } else if (!isHypertensive && temDanoOrgaoAlvo) {
      result = {
        'type': 'Sinais de Alarme (PA Normal)',
        'color': const Color(0xFF8E24AA),
        'severity': 'INVESTIGAR CAUSA BASE',
        'condutaBasica':
            'Excluir diagnósticos diferenciais não obstétricos (Enxaqueca tensional, Gastrite, Colelitíase, Viroses).',
        'condutaAvancada':
            'ATENÇÃO: A ausência de hipertensão no momento NÃO exclui Síndrome HELLP inicial ou PE Atípica.\n\n• Solicitar laboratório completo.\n• Avaliar vitalidade fetal se sintomas sistêmicos severos.',
      };
    } else {
      result = {
        'type': 'Níveis Tensionais Normais',
        'color': const Color(0xFF4CAF50),
        'severity': 'BAIXO RISCO',
        'condutaBasica':
            'Paciente normotensa e assintomática. Manter rotina de pré-natal de risco habitual.',
        'condutaAvancada':
            'Reforçar com a gestante a cartilha de sinais de alarme obstétrico.\n\n• Checar vacinação e agendamento de USG morfológica.',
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

  // FUNÇÃO DE GERAR EVOLUÇÃO PARA O PRONTUÁRIO
  void _gerarEvolucaoMedica() {
    if (diagnosis == null) return;

    // Pegar sintomas textuais
    String sintomasStr = selectedSymptoms.isEmpty
        ? "nega queixas de alarme no momento"
        : "refere ${symptoms.where((s) => selectedSymptoms.contains(s['id'])).map((s) => s['label']).join(', ')}";

    String dataAtual =
        "DATA/HORA: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}";
    String igStatus = gestationalAge
        ? "Maior que 20 semanas"
        : "Menor que 20 semanas";
    String pressao = "${systolicController.text}x${diastolicController.text}";

    String evolucao =
        '''
EVOLUÇÃO MÉDICA - OBSTETRÍCIA
$dataAtual

S (Subjetivo):
Paciente $sintomasStr.

O (Objetivo):
Sinais Vitais: PA = $pressao mmHg.
Idade Gestacional: $igStatus.
Exame Físico: (Inserir dados de BCF, AU, Tônus Uterino, Dinâmica Uterina, Toque Vaginal).

A (Avaliação / HD):
Diagnóstico Principal: ${diagnosis!['type']}
Classificação de Risco: ${diagnosis!['severity']}

P (Plano / Conduta):
- Conduta Imediata: ${diagnosis!['condutaBasica']}
- Plano Avançado: ${diagnosis!['condutaAvancada'].replaceAll('\n\n•', '\n-').replaceAll('•', '-')}

Assinatura: ___________________________
''';

    // Copiar para o Clipboard
    Clipboard.setData(ClipboardData(text: evolucao)).then((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Evolução médica copiada para a área de transferência!',
          ),
          backgroundColor: Color(0xFF4CAF50),
          behavior: SnackBarBehavior.floating,
        ),
      );
    });
  }

  Map<String, List<Map<String, String>>> groupedSymptoms() {
    final grouped = <String, List<Map<String, String>>>{};
    for (var symptom in symptoms) {
      final category = symptom['category'] as String;
      if (!grouped.containsKey(category)) grouped[category] = [];
      grouped[category]!.add(symptom);
    }
    return grouped;
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Triagem Diagnóstica',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: isDark
            ? Colors.grey.shade900
            : const Color(0xFFE91E63),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Idade Gestacional',
                      style: TextStyle(
                        fontSize: 15,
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
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Pressão Arterial (mmHg)',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: systolicController,
                            keyboardType: TextInputType.number,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            decoration: InputDecoration(
                              labelText: 'Sistólica',
                              prefixIcon: const Icon(
                                Icons.arrow_upward,
                                color: Colors.red,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextFormField(
                            controller: diastolicController,
                            keyboardType: TextInputType.number,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            decoration: InputDecoration(
                              labelText: 'Diastólica',
                              prefixIcon: const Icon(
                                Icons.arrow_downward,
                                color: Colors.blue,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Sinais Clínicos e Laboratoriais',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...groupedSymptoms().entries.map((entry) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            entry.key.toUpperCase(),
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFE91E63),
                            ),
                          ),
                          const SizedBox(height: 12),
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
                                backgroundColor: isDark
                                    ? Colors.grey.shade800
                                    : Colors.grey.shade100,
                                selectedColor: const Color(0xFFE91E63),
                                showCheckmark: false,
                                labelStyle: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : (isDark
                                            ? Colors.white70
                                            : Colors.black87),
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 20),
                        ],
                      );
                    }).toList(),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: generateDiagnosis,
                icon: const Icon(Icons.analytics, color: Colors.white),
                label: const Text(
                  'ANALISAR QUADRO CLÍNICO',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE91E63),
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            if (diagnosis != null)
              Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: diagnosis!['color'] as Color,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: (diagnosis!['color'] as Color).withOpacity(
                            0.4,
                          ),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                diagnosis!['type'] as String,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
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
                        const SizedBox(height: 24),
                        Container(
                          padding: const EdgeInsets.only(top: 16),
                          decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(
                                color: Colors.white.withOpacity(0.3),
                              ),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'CONDUTA BÁSICA IMEDIATA',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                diagnosis!['condutaBasica'] as String,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  height: 1.5,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // BOTOES DE AÇÃO (Evolução e Avançada)
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _gerarEvolucaoMedica,
                          icon: const Icon(Icons.copy),
                          label: const Text('Copiar Evolução'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: isDark
                                ? Colors.white
                                : Colors.black87,
                            side: BorderSide(
                              color: isDark
                                  ? Colors.white30
                                  : Colors.grey.shade400,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _showAdvancedConduct(
                            context,
                            diagnosis!['condutaAvancada'] as String,
                            diagnosis!['color'] as Color,
                            diagnosis!['type'] as String,
                          ),
                          icon: const Icon(Icons.visibility),
                          label: const Text('Plano Avançado'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: diagnosis!['color'] as Color,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  // Modal de Conduta Avançada
  void _showAdvancedConduct(
    BuildContext context,
    String advancedText,
    Color primaryColor,
    String diagnosisType,
  ) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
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
              color: isDark ? Colors.grey.shade900 : Colors.white,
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
                          Text(
                            'Conduta Avançada',
                            style: TextStyle(
                              fontSize: 14,
                              color: isDark ? Colors.white70 : Colors.grey,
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
                              style: TextStyle(
                                fontSize: 14,
                                height: 1.5,
                                color: isDark
                                    ? Colors.white
                                    : const Color(0xFF11181C),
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
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          fontWeight: FontWeight.w600,
                          color: isDark
                              ? Colors.white
                              : const Color(0xFF11181C),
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
}
