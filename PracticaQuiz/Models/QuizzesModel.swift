import Foundation
import Observation

#if canImport(FoundationNetworking)
    import FoundationNetworking
#endif

@Observable
class QuizzesModel {

    var quizzes = [Quiz]()

    //descargar los datos del repositorio
    func download() async throws(QuizzesModelError) {
        let url = try Endpoints.random10()

        do {
            let (data, response) = try await URLSession.shared.data(from: url)

            guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
                throw QuizzesModelError.internalError(msg: "Respuesta inválida del servidor")
            }

            let decoder = JSONDecoder()
            guard let quizzesDTOs = try? decoder.decode([QuizDTO].self, from: data) else {
                throw QuizzesModelError.corruptedDataError
            }

            let quizzes = quizzesDTOs.map({ $0.toQuiz() })

            self.quizzes = Array(quizzes.shuffled().prefix(10))
        } catch {
            throw QuizzesModelError.modelError(msg: error.localizedDescription)
        }
    }
}
