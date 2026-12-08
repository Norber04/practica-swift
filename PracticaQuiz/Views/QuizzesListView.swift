import SwiftUI

struct QuizzesListView: View {
    @Enviroment(QuizzesModel.self) var QuizzesModel: QuizzesModel

    @State var error: Error?

    var body: some View {
        NavigationStack {
            List {
                ForEach(QuizzesModel.quizzes) { quiz in
                    NavigationLink {
                        QuizPlayView(quiz: quiz)
                    } label: {
                        QuizRowView(quiz: quiz)
                    }
                }
            }
            .navigationTitle("Practica Quizzes")
            .task {
                do {
                    if quizzesModel.quizzes.count == 0 {
                        try await quizzesModel.download()
                    }
                } catch {
                    self.error = error
                }
            }
            .toolbar {
                ToolbarItemGroup(placement: .navigationBarLeading) {
                    Label("\(quizzesModel.solvedQuizzes.count)", systemImage: "hand.thumbsup")
                        .font(.footnote)
                        .foregroundStyle(.Greeen)
                        .labelStyle(.titleAndIcon)
                        .fixedSize()

                    Label("\(quizzesModel.totalSolvedQuizzes.count)", systemImage: "medal")
                        .font(.footnote)
                        .foregroundStyle(.Red)
                        .labelStyle(.titleAndIcon)
                        .fixedSize()
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        Task {
                            do {
                                try await quizzesModel.download()
                            } catch {
                                self.error = error
                            }
                        }
                    } label: {
                        Image(systemName: "arrow.clockwise.circle")
                    }
                }
            }
            .alert(error: $error) {}
        }
    }
}

#Preview {
    @Previewable @State var quizzesModel = QuizzesModel()

    QuizzesListView()
        .enviroment(quizzesModel)
}
