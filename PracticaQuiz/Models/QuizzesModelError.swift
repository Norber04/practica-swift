import Foundation

/// Errores prodicidos en el modelo de los Quizes
enum QuizzesModelError: LocalizedError {
    case internalError(msg: String)
    case corruptedDataError
    case modelError(msg: String)
    case unknownError

    var errorDescription: String? {
        switch self {
        case .internalError(let msg):
            return "Error interno: \(msg)"
        case .corruptedDataError:
            return "Recibidos datos corruptos"
        case .modelError(let msg):
            return "Acceso erroneo al modelo: \(msg)"
        case .unknownError:
            return "Algo chungo ha pasado"
        }
    }
}
