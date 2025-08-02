import Foundation

// Direction enum for snake movement
enum Direction: CaseIterable {
    case up, down, left, right
    
    var opposite: Direction {
        switch self {
        case .up: return .down
        case .down: return .up
        case .left: return .right
        case .right: return .left
        }
    }
}

// Position struct for coordinates
struct Position: Equatable, Hashable {
    let x: Int
    let y: Int
    
    func moved(in direction: Direction) -> Position {
        switch direction {
        case .up:
            return Position(x: x, y: y - 1)
        case .down:
            return Position(x: x, y: y + 1)
        case .left:
            return Position(x: x - 1, y: y)
        case .right:
            return Position(x: x + 1, y: y)
        }
    }
}

// Game state enum
enum GameState {
    case ready
    case playing
    case gameOver
}
