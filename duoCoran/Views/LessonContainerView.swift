import SwiftUI

// MARK: - Lesson phase

private enum LessonPhase {
    case reading
    case exercise
}

// MARK: - Lesson container

struct LessonContainerView: View {
    @Environment(\.presentationMode) var presentationMode
    @Environment(AppState.self) private var appState

    let levelToPlay: Int

    @State private var phase: LessonPhase = .reading
    @State private var progress: CGFloat = 0.0
    @State private var isCompleted = false
    @State private var showFeedback = false
    @State private var isAnswerCorrect = false
    @State private var exercise: Exercise?
    @State private var showHeartsInfo = false

    var body: some View {
        ZStack {
            DuoTheme.bgDark.ignoresSafeArea()

            if let ex = exercise {
                VStack(spacing: 0) {
                    // Header
                    HStack(spacing: 12) {
                        Button {
                            presentationMode.wrappedValue.dismiss()
                        } label: {
                            Image(systemName: "xmark")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(DuoTheme.textSecondary)
                        }

                        if phase == .exercise {
                            // Progress bar
                            GeometryReader { geo in
                                ZStack(alignment: .leading) {
                                    Capsule()
                                        .fill(DuoTheme.bgDarkSecondary)
                                        .frame(height: 14)
                                    Capsule()
                                        .fill(DuoTheme.duoGreen)
                                        .frame(width: geo.size.width * progress, height: 14)
                                        .animation(.spring(), value: progress)
                                    if progress > 0 {
                                        Capsule()
                                            .fill(Color.white.opacity(0.3))
                                            .frame(
                                                width: max(0, geo.size.width * progress - 18),
                                                height: 5
                                            )
                                            .offset(x: 9, y: -3)
                                    }
                                }
                            }
                            .frame(height: 14)
                        } else {
                            Spacer()
                        }

                        // Hearts
                        Button { showHeartsInfo = true } label: {
                            HStack(spacing: 4) {
                                Image(systemName: "heart.fill")
                                    .foregroundColor(DuoTheme.duoRed)
                                Text("\(appState.hearts)")
                                    .font(.system(size: 15, weight: .bold, design: .rounded))
                                    .foregroundColor(DuoTheme.duoRed)
                            }
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 12)

                    // Content
                    if phase == .reading {
                        VerseReadingView(
                            exercise: ex,
                            language: appState.language
                        ) {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                phase = .exercise
                            }
                        }
                        .transition(.opacity)
                    } else {
                        switch ex.exerciseType {
                        case .multipleChoice:
                            MultipleChoiceView(exercise: ex, onCheck: handleCheck)
                                .transition(.opacity)
                        case .listenChoosePhonetic:
                            ListenChoosePhoneticView(exercise: ex, onCheck: handleCheck)
                                .transition(.opacity)
                        case .rebuildVerse:
                            RebuildVerseView(exercise: ex, onCheck: handleCheck)
                                .transition(.opacity)
                        case .fillMissingPhonetic:
                            FillMissingPhoneticView(exercise: ex, onCheck: handleCheck)
                                .transition(.opacity)
                        default:
                            FillInTheBlankView(exercise: ex, onCheck: handleCheck)
                                .transition(.opacity)
                        }
                    }

                    Spacer()
                }
            } else {
                ProgressView()
                    .tint(DuoTheme.duoGreen)
            }

            // Feedback sheet
            if showFeedback {
                VStack {
                    Spacer()
                    LessonFeedbackSheet(isCorrect: isAnswerCorrect, onContinue: handleContinue)
                }
                .transition(.move(edge: .bottom))
                .zIndex(1)
            }

            // Completion screen
            if isCompleted {
                LessonCompletionView {
                    appState.completeLevel(levelToPlay)
                    appState.addGems(15)
                    appState.streak += 1
                    presentationMode.wrappedValue.dismiss()
                }
            }
        }
        .onAppear {
            exercise = AppRepository.shared.getExercise(for: levelToPlay)
        }
        .onDisappear {
            AudioService.shared.stop()
        }
        .sheet(isPresented: $showHeartsInfo) {
            StatInfoSheet(kind: .hearts, streak: appState.streak, hearts: appState.hearts)
                .presentationDetents([.fraction(0.38)])
                .presentationBackground(DuoTheme.bgDarkSecondary)
        }
    }

    // MARK: - Actions

    private func handleCheck(isCorrect: Bool) {
        self.isAnswerCorrect = isCorrect
        withAnimation(.spring()) {
            showFeedback = true
        }
        if !isCorrect { appState.loseHeart() }
    }

    private func handleContinue() {
        withAnimation { showFeedback = false }

        if isAnswerCorrect {
            AudioService.shared.playCompletionEffect()
            progress = 1.0
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                withAnimation { isCompleted = true }
            }
        } else if appState.hearts <= 0 {
            presentationMode.wrappedValue.dismiss()
        }
    }
}

// MARK: - Verse reading view

private struct VerseReadingView: View {
    let exercise: Exercise
    let language: AppLanguage
    let onContinue: () -> Void

    private let audio = AudioService.shared

    var body: some View {
        VStack(spacing: 0) {

            // Surah badge
            Text(exercise.surah)
                .font(.system(size: 13, weight: .bold))
                .foregroundColor(DuoTheme.duoGreen)
                .padding(.horizontal, 16)
                .padding(.vertical, 6)
                .background(DuoTheme.duoGreen.opacity(0.15))
                .cornerRadius(20)
                .padding(.top, 20)

            Spacer()

            // ── Play button ──
            Button {
                audio.speak(exercise.arabicTashkeel)
            } label: {
                ZStack {
                    Circle()
                        .fill(audio.isPlaying ? DuoTheme.duoGreenDark : DuoTheme.duoGreen)
                        .frame(width: 68, height: 68)
                        .shadow(color: DuoTheme.duoGreen.opacity(0.5), radius: audio.isPlaying ? 12 : 4)
                        .scaleEffect(audio.isPlaying ? 1.08 : 1.0)
                        .animation(.easeInOut(duration: 0.6).repeatForever(autoreverses: true), value: audio.isPlaying)
                    Image(systemName: audio.isPlaying ? "stop.fill" : "speaker.wave.2.fill")
                        .font(.system(size: 26, weight: .bold))
                        .foregroundColor(.white)
                }
            }
            .buttonStyle(PlainButtonStyle())
            .padding(.bottom, 24)

            // ── Arabic with full tashkeel ──
            Text(exercise.arabicTashkeel)
                .font(.system(size: 36, weight: .bold))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .environment(\.layoutDirection, .rightToLeft)
                .padding(.horizontal, 20)
                .padding(.bottom, 12)

            // ── Phonetic ──
            Text(exercise.phonetic)
                .font(.system(size: 17, weight: .medium, design: .serif))
                .italic()
                .foregroundColor(DuoTheme.duoBlue)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 28)
                .padding(.bottom, 16)

            // ── Translation ──
            Text(language == .fr ? exercise.translationFr : exercise.translationEn)
                .font(.system(size: 15, weight: .medium))
                .foregroundColor(DuoTheme.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)

            Spacer()

            Text(language == .fr ? "Écoutez · lisez · mémorisez" : "Listen · read · memorize")
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(DuoTheme.textSecondary.opacity(0.6))
                .padding(.bottom, 10)

            DuoButton(
                title: language == .fr ? "CONTINUER" : "CONTINUE",
                style: .primary,
                action: onContinue
            )
            .padding(.horizontal)
            .padding(.bottom, 32)
        }
    }
}

// MARK: - Lesson completion screen

struct LessonCompletionView: View {
    @Environment(AppState.self) private var appState
    let onContinue: () -> Void

    var body: some View {
        ZStack {
            DuoTheme.bgDark.ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()

                // Trophy icon
                Image(systemName: "trophy.fill")
                    .font(.system(size: 64))
                    .foregroundColor(DuoTheme.duoYellow)
                    .padding(.bottom, 16)

                Text("Niveau terminé !")
                    .font(.system(size: 30, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .padding(.bottom, 32)

                HStack(spacing: 20) {
                    rewardCard(
                        icon: "bolt.fill",
                        color: DuoTheme.duoYellow,
                        label: "XP",
                        value: "+15"
                    )
                    rewardCard(
                        icon: "hexagon.fill",
                        color: DuoTheme.duoBlue,
                        label: appState.language == .fr ? "GEMMES" : "GEMS",
                        value: "+15"
                    )
                }
                .padding(.bottom, 32)

                Spacer()

                DuoButton(title: "CONTINUER", style: .primary, action: onContinue)
                    .padding(.horizontal)
                    .padding(.bottom, 36)
            }
        }
    }

    private func rewardCard(icon: String, color: Color, label: String, value: String) -> some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 28))
                .foregroundColor(color)
            Text(label)
                .font(.system(size: 11, weight: .bold))
                .foregroundColor(DuoTheme.textSecondary)
            Text(value)
                .font(.system(size: 24, weight: .bold, design: .rounded))
                .foregroundColor(color)
        }
        .frame(width: 110, height: 100)
        .background(DuoTheme.bgDarkSecondary)
        .cornerRadius(16)
    }
}
