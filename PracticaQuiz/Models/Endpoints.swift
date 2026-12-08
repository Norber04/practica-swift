import Foundation

private let urlBase = "https://quiz.dit.upm.es"

// Token de acceso
private let token = ""

struct Endpoints {

    static func random10() throws(QuizzesModelError) -> URL {
        let surl = "\(urlBase)/api/quizzes/random10?token=\(token)"
        guard let url = URL(string: surl) else {
            throw QuizzesModelError.internalError(msg: "URL incorrecto: \(surl)")
        }
        return url
    }

    static func check(quizId: Int, answer: String) throws(QuizzesModelError) -> URL {

        guard
            let scapedAnswer = answer.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)
        else {
            throw QuizzesModelError.internalError(msg: "No se puede procesar la respuesta")
        }

        let surl = "\(urlBase)/api/quizzes/\(quizId)/check?answer=\(scapedAnswer)&?token=\(token)"
        guard let url = URL(string: surl) else {
            throw QuizzesModelError.internalError(msg: "URL incorrecto: \(surl)")
        }
        return url
    }

    static func favourite(quizId: Int) throws(QuizzesModelError) -> URL {
        let surl = "\(urlBase)/api/users/tokenOwner/favourites/\(quizId)?token=\(token)"

        guard let url = URL(string: surl) else {
            throw QuizzesModelError.internalError(msg: "URL incorrecto: \(surl)")
        }
        return url
    }
}
