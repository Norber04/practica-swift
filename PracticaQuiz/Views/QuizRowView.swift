import SwiftUI

struct QuizRowView: View {

    var quiz: Quiz
    var body: some View {
        HStack {
            EasyAsyncImage(url: quiz.attachmentURL)
                .frame(width: 50, height: 50)
                .easyCircle()
            VStack {
                HStack {
                    Image(quiz.favourite ? .starYellow : .starGrey)
                        .resizable()
                        .frame(width: 30, height: 30)
                        .scaledToFill()
                        .shadow(color: .black, radius: 8, x: 0, y: 0)

                    HStack {
                        Spacer()
                        Text(quiz.authorName)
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
