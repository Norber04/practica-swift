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
}
