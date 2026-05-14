import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/lingoflow_colors.dart';
import '../providers/onboarding_provider.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();

  void _nextPage() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutQuart,
    );
  }

  void _prevPage() {
    _pageController.previousPage(
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutQuart,
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(onboardingProvider);

    return Scaffold(
      backgroundColor: LingoFlowColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Progress Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: (state.currentStep + 1) / 7,
                  backgroundColor: LingoFlowColors.softBlue,
                  valueColor: const AlwaysStoppedAnimation<Color>(LingoFlowColors.primaryBlue),
                  minHeight: 8,
                ),
              ),
            ),
            
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _WelcomeStep(onNext: _nextPage),
                  _LanguageStep(onNext: (lang) {
                    ref.read(onboardingProvider.notifier).setLanguage(lang);
                    _nextPage();
                  }),
                  _LevelStep(onNext: (level) {
                    ref.read(onboardingProvider.notifier).setLevel(level);
                    _nextPage();
                  }),
                  _GoalStep(onNext: (goal) {
                    ref.read(onboardingProvider.notifier).setGoal(goal);
                    _nextPage();
                  }),
                  _TargetStep(onNext: (target) {
                    ref.read(onboardingProvider.notifier).setTarget(target);
                    _nextPage();
                  }),
                  _ModeStep(onNext: (mode) {
                    ref.read(onboardingProvider.notifier).setMode(mode);
                    _nextPage();
                  }),
                  _RoadmapStep(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WelcomeStep extends StatelessWidget {
  final VoidCallback onNext;
  const _WelcomeStep({required this.onNext});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(FontAwesomeIcons.rocket, size: 80, color: LingoFlowColors.primaryBlue)
              .animate().scale(duration: 600.ms, curve: Curves.easeOutBack),
          const SizedBox(height: 40),
          Text(
            "Welcome to LingoFlow",
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold),
          ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2),
          const SizedBox(height: 16),
          Text(
            "Unlock a new world by mastering Japanese and English with a personalized roadmap.",
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: LingoFlowColors.textSecondary),
          ).animate().fadeIn(delay: 400.ms),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: onNext,
              child: const Text("Get Started", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.5),
        ],
      ),
    );
  }
}

class _LanguageStep extends StatelessWidget {
  final Function(String) onNext;
  const _LanguageStep({required this.onNext});

  @override
  Widget build(BuildContext context) {
    return _SelectionStep(
      title: "What language do you want to learn?",
      options: [
        {"icon": "🇯🇵", "label": "Japanese", "value": "Japanese"},
        {"icon": "🇺🇸", "label": "English", "value": "English"},
      ],
      onSelect: onNext,
    );
  }
}

class _LevelStep extends StatelessWidget {
  final Function(String) onNext;
  const _LevelStep({required this.onNext});

  @override
  Widget build(BuildContext context) {
    return _SelectionStep(
      title: "What is your current level?",
      options: [
        {"icon": "🌱", "label": "Beginner", "value": "Beginner"},
        {"icon": "🌿", "label": "Intermediate", "value": "Intermediate"},
        {"icon": "🌳", "label": "Advanced", "value": "Advanced"},
      ],
      onSelect: onNext,
    );
  }
}

class _GoalStep extends StatelessWidget {
  final Function(String) onNext;
  const _GoalStep({required this.onNext});

  @override
  Widget build(BuildContext context) {
    return _SelectionStep(
      title: "Why are you learning?",
      options: [
        {"icon": "✈️", "label": "Travel", "value": "Travel"},
        {"icon": "🎓", "label": "Exam", "value": "Exam"},
        {"icon": "🍜", "label": "Culture / Anime", "value": "Culture"},
        {"icon": "💼", "label": "Business", "value": "Business"},
      ],
      onSelect: onNext,
    );
  }
}

class _TargetStep extends StatelessWidget {
  final Function(String) onNext;
  const _TargetStep({required this.onNext});

  @override
  Widget build(BuildContext context) {
    return _SelectionStep(
      title: "What is your daily target?",
      options: [
        {"icon": "⚡", "label": "10 min", "value": "10min"},
        {"icon": "🔥", "label": "20 min", "value": "20min"},
        {"icon": "🌟", "label": "30 min", "value": "30min"},
        {"icon": "🏆", "label": "1 hour", "value": "1hour"},
      ],
      onSelect: onNext,
    );
  }
}

class _ModeStep extends StatelessWidget {
  final Function(String) onNext;
  const _ModeStep({required this.onNext});

  @override
  Widget build(BuildContext context) {
    return _SelectionStep(
      title: "Preferred learning mode?",
      options: [
        {"icon": "📚", "label": "Vocabulary", "value": "Vocabulary"},
        {"icon": "🗣️", "label": "Speaking", "value": "Speaking"},
        {"icon": "🎧", "label": "Listening", "value": "Listening"},
        {"icon": "✍️", "label": "Grammar", "value": "Grammar"},
      ],
      onSelect: onNext,
    );
  }
}

class _SelectionStep extends StatelessWidget {
  final String title;
  final List<Map<String, String>> options;
  final Function(String) onSelect;

  const _SelectionStep({
    required this.title,
    required this.options,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
          ).animate().fadeIn().slideX(begin: -0.1),
          const SizedBox(height: 32),
          Expanded(
            child: ListView.separated(
              itemCount: options.length,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final option = options[index];
                return GestureDetector(
                  onTap: () => onSelect(option['value']!),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: LingoFlowColors.cardBackground,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Text(option['icon']!, style: const TextStyle(fontSize: 24)),
                        const SizedBox(width: 20),
                        Text(
                          option['label']!,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                        ),
                        const Spacer(),
                        const Icon(Icons.chevron_right, color: LingoFlowColors.textSecondary),
                      ],
                    ),
                  ).animate(delay: (index * 100).ms).fadeIn().slideX(begin: 0.1),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _RoadmapStep extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.auto_awesome_rounded, size: 80, color: LingoFlowColors.primaryPurple)
              .animate(onPlay: (controller) => controller.repeat(reverse: true))
              .scale(duration: 1.seconds, curve: Curves.easeInOut),
          const SizedBox(height: 40),
          Text(
            "Creating Your Roadmap",
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold),
          ).animate().fadeIn(),
          const SizedBox(height: 16),
          const Text(
            "We're analyzing your goals to create the perfect learning path just for you...",
            textAlign: TextAlign.center,
            style: TextStyle(color: LingoFlowColors.textSecondary, fontSize: 16),
          ).animate().fadeIn(delay: 500.ms),
          const SizedBox(height: 48),
          const CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(LingoFlowColors.primaryBlue),
          ),
          const SizedBox(height: 100),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () => context.go('/dashboard'),
              child: const Text("Enter Dashboard"),
            ),
          ).animate(delay: 3.seconds).fadeIn(),
        ],
      ),
    );
  }
}
