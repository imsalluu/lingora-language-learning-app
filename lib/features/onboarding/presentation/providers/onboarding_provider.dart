import 'package:flutter_riverpod/flutter_riverpod.dart';

class OnboardingState {
  final String? targetLanguage;
  final String? skillLevel;
  final String? learningGoal;
  final String? dailyTarget;
  final String? preferredMode;
  final int currentStep;

  OnboardingState({
    this.targetLanguage,
    this.skillLevel,
    this.learningGoal,
    this.dailyTarget,
    this.preferredMode,
    this.currentStep = 0,
  });

  OnboardingState copyWith({
    String? targetLanguage,
    String? skillLevel,
    String? learningGoal,
    String? dailyTarget,
    String? preferredMode,
    int? currentStep,
  }) {
    return OnboardingState(
      targetLanguage: targetLanguage ?? this.targetLanguage,
      skillLevel: skillLevel ?? this.skillLevel,
      learningGoal: learningGoal ?? this.learningGoal,
      dailyTarget: dailyTarget ?? this.dailyTarget,
      preferredMode: preferredMode ?? this.preferredMode,
      currentStep: currentStep ?? this.currentStep,
    );
  }
}

class OnboardingNotifier extends StateNotifier<OnboardingState> {
  OnboardingNotifier() : super(OnboardingState());

  void setLanguage(String lang) => state = state.copyWith(targetLanguage: lang, currentStep: state.currentStep + 1);
  void setLevel(String level) => state = state.copyWith(skillLevel: level, currentStep: state.currentStep + 1);
  void setGoal(String goal) => state = state.copyWith(learningGoal: goal, currentStep: state.currentStep + 1);
  void setTarget(String target) => state = state.copyWith(dailyTarget: target, currentStep: state.currentStep + 1);
  void setMode(String mode) => state = state.copyWith(preferredMode: mode, currentStep: state.currentStep + 1);
  void nextStep() => state = state.copyWith(currentStep: state.currentStep + 1);
  void prevStep() => state = state.copyWith(currentStep: state.currentStep - 1);
}

final onboardingProvider = StateNotifierProvider<OnboardingNotifier, OnboardingState>((ref) {
  return OnboardingNotifier();
});
