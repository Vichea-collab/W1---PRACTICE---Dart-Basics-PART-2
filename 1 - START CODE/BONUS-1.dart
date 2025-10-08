enum Direction { north, east, south, west }

void main() {
  // Initial position {7, 3} and facing north
  int x = 7;
  int y = 3;
  Direction direction = Direction.north;

  // Example instruction sequence
  const instructions = "RAALAL";

  // Process the instructions and get the final position and direction
  Direction turnRight(Direction d) {
    switch (d) {
      case Direction.north:
        return Direction.east;
      case Direction.east:
        return Direction.south;
      case Direction.south:
        return Direction.west;
      case Direction.west:
        return Direction.north;
    }
  }

  Direction turnLeft(Direction d) {
    switch (d) {
      case Direction.north:
        return Direction.west;
      case Direction.west:
        return Direction.south;
      case Direction.south:
        return Direction.east;
      case Direction.east:
        return Direction.north;
    }
  }

  void advance() {
    switch (direction) {
      case Direction.north:
        y += 1;
        break;
      case Direction.east:
        x += 1;
        break;
      case Direction.south:
        y -= 1;
        break;
      case Direction.west:
        x -= 1;
        break;
    }
  }

  for (final instr in instructions.split('')) {
    if (instr == 'R') {
      direction = turnRight(direction);
    } else if (instr == 'L') {
      direction = turnLeft(direction);
    } else if (instr == 'A') {
      advance();
    } else {
      // ignore unknown instructions
    }
  }

  // Print the final position and direction
  print('Final position: {$x, $y}');
  print('Facing: ${direction.toString().split('.').last}');
}
