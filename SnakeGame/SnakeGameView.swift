import SwiftUI

struct SnakeGameView: View {
    @StateObject private var game = SnakeGameLogic()
    
    var body: some View {
        VStack(spacing: 20) {
            // Score display
            Text("Score: \(game.score)")
                .font(.title2)
                .fontWeight(.bold)
            
            // Game board
            GameBoardView(game: game)
                .aspectRatio(1, contentMode: .fit)
                .padding()
            
            // Game controls
            VStack(spacing: 15) {
                if game.gameState == .ready {
                    Button("Start Game") {
                        game.startGame()
                    }
                    .buttonStyle(.borderedProminent)
                    .font(.title2)
                } else if game.gameState == .playing {
                    Button("Pause") {
                        game.pauseGame()
                    }
                    .buttonStyle(.bordered)
                } else if game.gameState == .gameOver {
                    VStack(spacing: 10) {
                        Text("Game Over!")
                            .font(.title)
                            .foregroundColor(.red)
                        
                        Button("Play Again") {
                            game.resetGame()
                        }
                        .buttonStyle(.borderedProminent)
                        .font(.title2)
                    }
                }
            }
            
            // Direction controls
            DirectionControlsView(game: game)
                .padding(.top)
        }
        .padding()
    }
}

struct GameBoardView: View {
    @ObservedObject var game: SnakeGameLogic
    
    var body: some View {
        GeometryReader { geometry in
            let cellSize = min(geometry.size.width, geometry.size.height) / CGFloat(max(game.boardWidth, game.boardHeight))
            
            ZStack {
                // Background
                Rectangle()
                    .fill(Color.black)
                    .border(Color.gray, width: 2)
                
                // Snake body
                ForEach(Array(game.snake.enumerated()), id: \.offset) { index, position in
                    Rectangle()
                        .fill(index == 0 ? Color.green : Color.red)
                        .frame(width: cellSize - 1, height: cellSize - 1)
                        .position(
                            x: CGFloat(position.x) * cellSize + cellSize / 2,
                            y: CGFloat(position.y) * cellSize + cellSize / 2
                        )
                }
                
                // Food
                Circle()
                    .fill(Color.green)
                    .frame(width: cellSize - 2, height: cellSize - 2)
                    .position(
                        x: CGFloat(game.food.x) * cellSize + cellSize / 2,
                        y: CGFloat(game.food.y) * cellSize + cellSize / 2
                    )
            }
        }
    }
}

struct DirectionControlsView: View {
    @ObservedObject var game: SnakeGameLogic
    
    var body: some View {
        VStack(spacing: 10) {
            // Up button
            Button(action: { game.changeDirection(.up) }) {
                Image(systemName: "arrow.up")
                    .font(.title)
                    .frame(width: 50, height: 50)
            }
            .buttonStyle(.bordered)
            .disabled(game.gameState != .playing)
            
            HStack(spacing: 20) {
                // Left button
                Button(action: { game.changeDirection(.left) }) {
                    Image(systemName: "arrow.left")
                        .font(.title)
                        .frame(width: 50, height: 50)
                }
                .buttonStyle(.bordered)
                .disabled(game.gameState != .playing)
                
                // Right button
                Button(action: { game.changeDirection(.right) }) {
                    Image(systemName: "arrow.right")
                        .font(.title)
                        .frame(width: 50, height: 50)
                }
                .buttonStyle(.bordered)
                .disabled(game.gameState != .playing)
            }
            
            // Down button
            Button(action: { game.changeDirection(.down) }) {
                Image(systemName: "arrow.down")
                    .font(.title)
                    .frame(width: 50, height: 50)
            }
            .buttonStyle(.bordered)
            .disabled(game.gameState != .playing)
        }
    }
}

#Preview {
    SnakeGameView()
}
