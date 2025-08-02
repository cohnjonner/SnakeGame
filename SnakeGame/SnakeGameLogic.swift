import Foundation

class SnakeGameLogic: ObservableObject {
    @Published var snake: [Position] = []
    @Published var food: Position = Position(x: 0, y: 0)
    @Published var direction: Direction = .right
    @Published var gameState: GameState = .ready
    @Published var score: Int = 0
    
    let boardWidth = 30
    let boardHeight = 30
    
    private var gameTimer: Timer?
    
    init() {
        resetGame()
    }
    
    func startGame() {
        gameState = .playing
        gameTimer = Timer.scheduledTimer(withTimeInterval: 0.3, repeats: true) { _ in
            self.moveSnake()
        }
    }
    
    func pauseGame() {
        gameTimer?.invalidate()
        gameTimer = nil
        gameState = .ready
    }
    
    func resetGame() {
        gameTimer?.invalidate()
        gameTimer = nil
        
        // Initialize snake in the center
        let centerX = boardWidth / 2
        let centerY = boardHeight / 2
        snake = [
            Position(x: centerX, y: centerY),
            Position(x: centerX - 1, y: centerY),
            Position(x: centerX - 2, y: centerY)
        ]
        
        direction = .right
        score = 0
        gameState = .ready
        generateFood()
    }
    
    func changeDirection(_ newDirection: Direction) {
        // Prevent snake from going backwards into itself
        if newDirection != direction.opposite {
            direction = newDirection
        }
    }
    
    private func moveSnake() {
        guard gameState == .playing else { return }
        
        let head = snake[0]
        let newHead = head.moved(in: direction)
        
        // Check for collisions with walls
        if newHead.x < 0 || newHead.x >= boardWidth || 
           newHead.y < 0 || newHead.y >= boardHeight {
            gameOver()
            return
        }
        
        // Check for collision with snake body
        if snake.contains(newHead) {
            gameOver()
            return
        }
        
        // Move snake
        snake.insert(newHead, at: 0)
        
        // Check if food is eaten
        if newHead == food {
            score += 10
            generateFood()
        } else {
            // Remove tail if no food eaten
            snake.removeLast()
        }
    }
    
    private func generateFood() {
        var newFood: Position
        repeat {
            newFood = Position(
                x: Int.random(in: 0..<boardWidth),
                y: Int.random(in: 0..<boardHeight)
            )
        } while snake.contains(newFood)
        
        food = newFood
    }
    
    private func gameOver() {
        gameTimer?.invalidate()
        gameTimer = nil
        gameState = .gameOver
    }
}
