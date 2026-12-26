system("clear")

def self.calculate_hyper
  print "What is the size of x? >> "; x = gets.chomp.to_i
  print "What is the size of y? >> "; y = gets.chomp.to_i
  print "What is the size of z? >> "; z = gets.chomp.to_i

  square_x = x * 48
  square_y = y * 48
  square_z = z * 48

  inches       =        x +        y +        z
  hyper_inches = square_x + square_y + square_z

  "The size of the w axis of x is hyper distance #{square_x}. The size of the w axis of y is hyper distance #{square_y} The size of the w axis of z is hyper distance #{square_z} The hyper inches of the tessaract is #{hyper_inches} hyper distance."
end

def self.line
  puts '+----------------+'
end

def self.square
  puts '
   +----------------+
   |                |
   |                |
   |                |
   |                |
   |                |
   |                |
   |                |
   +----------------+'
end

def self.cube
  puts '
   +----------------+
   |\               |\
   | \              | \
   |  \             |  \
   |   +------------+---+
   |   |            |   |
   |   |            |   |
   |   |            |   |
   +---+------------+   |
    \  |             \  |
     \ |              \ |
      \|               \|
       +----------------+
      '
end

def self.hyper
  puts '
                +----------------+
               /|\              /|\
              / | \            / | \
             /  |  \          /  |  \
            /   |   +--------+---+---+
           /    |  /|       /    |  /|
          /     | / |      /     | / |
         /      |/  |     /      |/  |
        /       +---+----+-------+   |
       /       / \  |   /       / \  |
      /       /   \ |  /       /   \ |
     /       /     \| /       /     \|
   +--------+-------+--------+-------+
   |\      /       /|\      /       /
   | \    /       / | \    /       /
   |  \  /       /  |  \  /       /
   |   ++-------+---+---+/       /
   |   +       /    |   +       /
   |  /|      /     |  /|      /
   | / |     /      | / |     /
   +---+----+-------+/  |    /
    \  |   /         \  |   /
     \ |  /           \ |  /
      \| /             \| /
       +----------------+
      '
end

cube
puts "SIZE OF FIRST HYPERCUBE"
a = calculate_hyper
puts "\n"

cube
puts "SIZE OF SECOND HYPERCUBE"
b = calculate_hyper
puts "\n"

cube
puts "SIZE OF THIRD HYPERCUBE"
c = calculate_hyper
puts "\n"

hyper

2.times do
  get_statistics(:hyper_a, a,
                 :hyper_b, b,
                 :hyper_c, c)
                 
                 dynamic_reward_allocation
                 #thresholding($current_probability, 640, 480)
end

gets.chomp
