import 'package:flutter/material.dart';

// Importe de todas as telas do aplicativo
import 'profilaxia_screen.dart';
import 'calculadora_ig_screen.dart';
import 'triagem_screen.dart';
import 'patologias_screen.dart';
import 'laboratorio_screen.dart';
import 'neuro_screen.dart';
import 'magnesio_screen.dart';
import 'farmacos_screen.dart';
import 'complicacoes_screen.dart';
import 'resolucao_parto_screen.dart';
import 'puerperio_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Lista completa de todas as ferramentas do aplicativo na ordem clínica ideal
    final navigationCards = [
      {
        'title': 'Profilaxia 1º Tri',
        'description': 'Calculadora de Risco (AAS/Cálcio)',
        'icon': Icons.shield_outlined,
        'color': const Color(0xFF4CAF50),
        'route': const ProfilaxiaScreen(),
      },
      {
        'title': 'Calculadora IG',
        'description': 'Cálculo por DUM ou USG',
        'icon': Icons.calendar_month,
        'color': const Color(0xFF009688),
        'route': const CalculadoraIGScreen(),
      },
      {
        'title': 'Triagem Diagnóstica',
        'description': 'Avalie PA, sintomas e gere evolução',
        'icon': Icons.assessment,
        'color': const Color(0xFFE91E63),
        'route': const TriagemScreen(),
      },
      {
        'title': 'Patologias Hipertensivas',
        'description': 'Guias clínicos detalhados da DHEG',
        'icon': Icons.library_books,
        'color': const Color(0xFFFFD700),
        'route': const PatologiasMenuScreen(),
      },
      {
        'title': 'Valores Laboratoriais',
        'description': 'Referência adaptada à Gestação',
        'icon': Icons.biotech,
        'color': const Color(0xFF00BCD4),
        'route': const LaboratorioScreen(),
      },
      {
        'title': 'Avaliação Neurológica',
        'description': 'Glasgow e Reflexos Patelar',
        'icon': Icons.psychology,
        'color': const Color(0xFF3F51B5),
        'route': const NeuroScreen(),
      },
      {
        'title': 'Protocolo MgSO4',
        'description': 'Neuroproteção e Antídoto',
        'icon': Icons.medical_services,
        'color': const Color(0xFF9C27B0),
        'route': const MagnesioScreen(),
      },
      {
        'title': 'Fármacos na Crise',
        'description': 'Anti-hipertensivos agudos (EV/VO)',
        'icon': Icons.local_pharmacy,
        'color': const Color(0xFFE1BEE7),
        'route': const FarmacosScreen(),
      },
      {
        'title': 'Manejo de Complicações',
        'description': 'EAP, Oligúria e Amaurose',
        'icon': Icons.warning_amber_rounded,
        'color': const Color(0xFFF44336),
        'route': const ComplicacoesScreen(),
      },
      {
        'title': 'Timing e Via de Parto',
        'description': 'Algoritmo de Resolução',
        'icon': Icons.child_friendly,
        'color': const Color(0xFF8D6E63),
        'route': const ResolucaoPartoScreen(),
      },
      {
        'title': 'Puerpério e Alta',
        'description': 'Desmame e segurança na amamentação',
        'icon': Icons.baby_changing_station,
        'color': const Color(0xFFFF7043),
        'route': const PuerperioScreen(),
      },
    ];

    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'HipertenGest',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: isDark ? Colors.grey.shade900 : Colors.white,
        foregroundColor: isDark ? Colors.white : const Color(0xFFE91E63),
        elevation: 0,
        actions: const [
          // Botão de Modo Escuro
        ],
      ),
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
              Text(
                'Guia Clínico',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : const Color(0xFF11181C),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Da Prevenção ao Puerpério',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 32),

              // Mapeamento dos botões (Cards)
              ...navigationCards.map((card) {
                Color cardColor = card['color'] as Color;
                // Calcula a luminância para definir a cor do texto garantindo contraste
                bool isLightColor = cardColor.computeLuminance() > 0.5;
                Color textColor = isLightColor ? Colors.black87 : Colors.white;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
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
                        color: cardColor,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: cardColor.withOpacity(0.3),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        children: [
                          Icon(
                            card['icon'] as IconData,
                            size: 30,
                            color: textColor,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  card['title'] as String,
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    color: textColor,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  card['description'] as String,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: isLightColor
                                        ? Colors.black54
                                        : Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.chevron_right,
                            color: textColor.withOpacity(0.5),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),

              const SizedBox(height: 24),

              // Container de Informação Médica no rodapé
              Container(
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey.shade900 : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDark
                        ? Colors.grey.shade800
                        : const Color(0xFFF0E6F6),
                  ),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'INFORMAÇÃO LEGAL',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Este aplicativo é um guia clínico de referência rápida. Sempre consulte os protocolos institucionais e o médico preceptor/assistente. Não substitui o raciocínio clínico.',
                      style: TextStyle(
                        fontSize: 14,
                        color: isDark
                            ? Colors.white70
                            : const Color(0xFF11181C),
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
