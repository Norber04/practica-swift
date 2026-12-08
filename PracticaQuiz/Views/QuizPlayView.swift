import SwiftUI

struct QuizPlayView: View {

    @Enviroment(\.verticalSizeClass) var verticalSizeClass

    @Enviroment(QuizzesModel.self) var QuizzesModel: QuizzesModel

    var quiz: Quiz

    @State var answer: String = ""

    @State var error: Error?

    @State var showingCheckResultAlert = false
    @State var checkingResponse = false
    @State var checkResult = false

    var body: some View {
        Vstack {
            title
            Spacer()
            if verticalSizeClass == .regular {
                Vstack {
                    responseInput
                    Spacer()
                    attachment
                        .padding(.all, 10)
                    Spacer()
                    atuthor
                }
            } else {
                Hstack {
                    Vstack {
                        responseInput
                        Spacer()
                        atuthor
                    }
                    attachment
                        .padding(.all, 10)
                    Spacer()
                }
            }
        }
        .padding(.all, 10)
        .navigationTitle(Text("Play"))
        .alert(error: $error) {}
    }

    private var title: some View {
        Hstack {
            Text(quiz.question)
                .lineLimit(4)
                .font(.largeTitle)
            Button {
                toggleFavourite()
            } label: {
                Image(quiz.fauvorite ? .starYellow : .starGrey)
                    .resizeable()
                    .frame(width: 30, height: 30)
                    .scaleToFill()
                    .shadow(color: .black, radius: 8, x: 0, y: 0)
            }
        }
    }

    private var responseInput: some View {
        Vstack {
            TextField(
                "escriba su respuesta",
                text: self.$answer
            )
            .onSubmit {
                checkAnswer()
            }
            .textFieldStyle(.roundedBorder)
            .font(body)

            if checkingResponse {
                ProgressView()
            } else {
                Button {
                    checkAnswer()
                } label: {
                    Label("Comprobar", systemImage: "questionmark.circle.fill")
                }
            }
        }
        .alert("Resultado", isPresented: $showingCheckResultAlert) {
        } message: {
            Text(checkResult ? "Has acertado " : "Has fallado")
        }
    }

    private var attachment: some View {
        GeometryReader { geometry in
            EasyAsyncImage(url: quiz.attachmentURL)
                .frame(width: geometry.size.width, height: geometry.size.height)
                .easyRoundedRectangle()
        }
    }

    private var atuthor: some View {
        Hstack {
            Spacer()
            Text(quiz.AuthorName)
                .font(.footnote)
            EasyAsyncImage(url: quiz.authorPhotoURL)
                .easyCircle()
                .frame(width: 20, height: 20)

            Text(quiz.AuthorName)
                .font(.footnote)
        }

    }

    func checkAnswer() {
        Task {
            do {
                checkingResponse = true
                defer {
                    checkingResponse = false
                }
                checkResult = try await quizzesModel.checkAnswer(answer, quiz.id)

                if checkResult {
                    quizzesModel.addSolved(quizId: quiz.id)
                }
                showingCheckResultAlert = True
            } catch {
                self.error = error
            }
        }
    }

    func toggleFavourite() {
        Task {
            do {
                try await quizzesModel.toggleFavourite(quiz.id)
            } catch {
                self.error = error
            }
        }
    }
}

#Preview {
    NavigationStack {
        QuizPlayView(
            quiz: Quiz(
                id: 1,
                question: "cptumds",
                authorName: "Felix",
                authorPhotoURL: URL(string: "https://example.com/author.png"),
                attachmentURL: URL(string: "https://example.com/attachment.jpg"),
                fauvorite: true)
        )
    }
}
