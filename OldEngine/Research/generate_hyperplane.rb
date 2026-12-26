system("clear")

a = File.read("Hypercubes/Hypercube.txt")
b = File.read("Hypercubes/Hypercube2.txt")
c = File.read("Hypercubes/Hypercube3.txt")

matrix = [
  [[a, a, a],
   [a, a, b],
   [a, a, c]],

  [[b, b, a],
   [b, b, b],
   [b, b, c]],

  [[c, c, a],
   [c, c, b],
   [c, c, c]],
]

## 4D Room One
row_options = [0, 1, 2]
col_options = [0, 1, 2]
arr_options = [0, 1, 2]

cur_row = row_options.sample
cur_col = col_options.sample
cur_arr = arr_options.sample

first_room = matrix[cur_row][cur_col][cur_arr]

## 4D Room Two
row_options = [0, 1, 2]
col_options = [0, 1, 2]
arr_options = [0, 1, 2]

cur_row = row_options.sample
cur_col = col_options.sample
cur_arr = arr_options.sample

second_room = matrix[cur_row][cur_col][cur_arr]

## 4D Room Tre
row_options = [0, 1, 2]
col_options = [0, 1, 2]
arr_options = [0, 1, 2]

cur_row = row_options.sample
cur_col = col_options.sample
cur_arr = arr_options.sample

third_room = matrix[cur_row][cur_col][cur_arr]

2.times do
  system("clear")

  get_statistics(:room_one, "\n#{first_room}",
                 :room_two, "\n#{second_room}",
                 :room_tre, "\n#{third_room}")
                 
                 dynamic_reward_allocation
                 
                 sleep(1.5)
end

gets.chomp
