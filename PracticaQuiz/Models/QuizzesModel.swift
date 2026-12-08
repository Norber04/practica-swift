import Foundation
import Observation

#if canImport(FoundationNetworking)
    import FoundationNetworking
#endif

@Observable
class QuizzesModel {

    var quizzes = [Quiz]()

    var solvedQuizzes: Set<Int> = []
    var totalSolvedQuizzes: Set<Int> = []

    init() {
        if let record = UserDefaults.standard.array(forKey: "record") as? [Int] {
            totalSolvedQuizzes = Set(record)
        }
    }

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

            quizzes = quizzesDTOs.map({ $0.toQuiz() })

        } catch {
            throw QuizzesModelError.modelError(msg: error.localizedDescription)
        }
    }

    // comprobar si una respuesta es correcta
    func checkAnswer(_ answer: String, for quizId: Int) async throws -> Bool {
        let url = try Endpoints.check(quizId: quizId, answer: answer)

        do {
            let (data, response) = try await URLSession.shared.data(from: url)

            guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
                throw QuizzesModelError.internalError(msg: "Respuesta inválida del servidor")
            }

            let decoder = JSONDecoder()
            guard let checkAnswerDTO = try? decoder.decode(CheckAnswerDTO.self, from: data) else {
                throw QuizzesModelError.corruptedDataError
            }
            return checkAnswerDTO.result

        } catch {
            throw QuizzesModelError.modelError(msg: error.localizedDescription)
        }

    }

    // Cambiar el valor de favoritos de un quiz
    func toggleFavourite(_ quizId: Int) async throws {
        guard let quizIndex = quizzes.firstIndex(where: { quiz in quiz.id == quizId }) else {
            throw QuizzesModelError.internalError(msg: "No existe en modelo")
        }

        var newValue = !quizzes[quizIndex].favourite

        let url = try Endpoints.favourite(quizId: quizId)

        var request = URLRequest(url: url)
        request.httpMethod = newValue ? "PUT" : "DELETE"

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
            throw QuizzesModelError.internalError(msg: "Respuesta inválida del servidor")
        }

        let decoder = JSONDecoder()
        guard let favouriteDTO = try? decoder.decode(FavouriteDTO.self, from: data) else {
            throw QuizzesModelError.corruptedDataError
        }

        newValue = favouriteDTO.favourite
        quizzes[quizIndex].favourite = newValue
    }

    func addSolved(quizId: Int) {
        solvedQuizzes.insert(quizId)
        totalSolvedQuizzes.insert(quizId)

        UserDefaults.standard.set(Array(totalSolvedQuizzes), forKey: "record")
    }
}
