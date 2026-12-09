import SwiftUI

struct QuizRowView: View {

    var quiz: Quiz
    var body: some view {
        HStack {
            EasyAsyncImage(url: quiz.attachmentURL)
                .frame(width: 50, height: 50)
                .easyRoundedCircle()
            VStack {
                Hstack {
                    Image(quiz.fauvorite ? .starYellow : .starGrey)
                        .resizeable()
                        .frame(width: 30, height: 30)
                        .scaleToFill()
                        .shadow(color: .black, radius: 8, x: 0, y: 0)

                    Hstack {
                        Spacer()
                        Text(quiz.AuthorName)
                            .font(.footnote)
                        EasyAsyncImage(url: quiz.authorPhotoURL)
                            .easyCircle()
                            .frame(width: 20, height: 20)
                    }
                }

                Text(quiz.question)
                    .lineLimit(4)
                    .font(.largeTitle)
            }
        }
    }
}
