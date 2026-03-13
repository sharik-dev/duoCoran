import AVFoundation
import AudioToolbox
import UIKit

/// TTS service using iOS built-in Arabic voice (ar-SA).
/// Conforms to AVSpeechSynthesizerDelegate so views can observe isPlaying.
@Observable
final class AudioService: NSObject, AVSpeechSynthesizerDelegate {

    static let shared = AudioService()

    private(set) var isPlaying = false

    private let synthesizer = AVSpeechSynthesizer()

    override private init() {
        super.init()
        synthesizer.delegate = self
    }

    /// Speak Arabic text. Calling while already playing stops the current speech.
    func speak(_ text: String) {
        if isPlaying {
            synthesizer.stopSpeaking(at: .immediate)
            return
        }
        isPlaying = true

        let utterance = AVSpeechUtterance(string: text)
        // ar-SA gives a high-quality native Arabic voice on iOS
        utterance.voice = AVSpeechSynthesisVoice(language: "ar-SA")
        // Slow pace (0.38) so beginners can follow each word
        utterance.rate = 0.38
        utterance.pitchMultiplier = 1.0
        utterance.volume = 1.0
        synthesizer.speak(utterance)
    }

    func stop() {
        synthesizer.stopSpeaking(at: .immediate)
        isPlaying = false
    }

    /// Haptic + system sound chime to celebrate level completion.
    func playCompletionEffect() {
        let generator = UINotificationFeedbackGenerator()
        generator.prepare()
        generator.notificationOccurred(.success)
        AudioServicesPlaySystemSound(1016)
    }

    // MARK: - AVSpeechSynthesizerDelegate

    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didFinish utterance: AVSpeechUtterance) {
        isPlaying = false
    }

    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didCancel utterance: AVSpeechUtterance) {
        isPlaying = false
    }
}
