def get_statistics(a1, a2, b1, b2, c1, c2)
  a = [ a1, a2 ]
  b = [ b1, b2 ]
  c = [ c1, c2 ]

  matrix = [[
    [[a[0], a[0]], [a[0], b[0]], [a[0], c[0]]],
    [[b[0], a[0]], [b[0], b[0]], [b[0], c[0]]],
    [[c[0], a[0]], [c[0], b[0]], [c[0], c[0]]],
  ], [
    [[a[1], a[1]], [a[1], b[1]], [a[1], c[1]]],
    [[b[1], a[1]], [b[1], b[1]], [b[1], c[1]]],
    [[c[1], a[1]], [c[1], b[1]], [c[1], c[1]]],
  ], [
    [[0.50, 0.50], [0.50, 0.50], [0.50, 0.50]],
    [[0.50, 0.50], [0.50, 0.50], [0.50, 0.50]],
    [[0.50, 0.50], [0.50, 0.50], [0.50, 0.50]],
  ]]

  label_type       = matrix[0]
  definition_type  = matrix[1]
  probability_type = matrix[2]
  
  row_probability = 0.33
  col_probability = 0.33
  
  graph_selection = row_probability * col_probability

  row_options = [0, 1, 2]
  col_options = [0, 1, 2]
  arr_options = [0, 1]

  cur_row = row_options.sample
  cur_col = col_options.sample
  cur_arr = arr_options.sample
  
  current_label       = label_type[cur_row][cur_col][cur_arr]
  current_definition  = definition_type[cur_row][cur_col][cur_arr]
  
  base_probability = probability_type[cur_row][cur_col][cur_arr].to_i
  
  current_probability = base_probability + graph_selection
  
  current_probability = current_probability + current_probability
  current_information = "#{current_label} #{current_definition}"
  
  puts "I'm confident it is not [ #{current_label} #{current_definition} ] as it has only #{current_probability} probability."
  
  File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
  File.write("data/statistics/label/current_information.txt",       current_information)
  
  #File.open("data/statistics/probability/current_probability.txt", "w") { |f|
  #  f.puts current_probability
  #}
  
  #File.open("data/statistics/label/current_information.txt", "w") { |f|
  #  f.puts current_information
  #}
end

def reasses
  current_probability = File.read("data/statistics/probability/current_probability.txt").to_f
  current_information = File.read("data/statistics/label/current_information.txt")

  if current_probability > 0.999999999999999999
    current_probability = 0.9 / current_probability
  end
  
  case current_probability
  when 0.003921569000000000..0.287225000000000000
    puts "I'm confident it is not [ #{current_information} ] as its only #{current_probability}."
  when 0.287225000000000001..0.522225000000000000
    puts "I'm less unconfident it is not [ #{current_information} ] as its only #{current_probability}."
  when 0.522225000000000001..0.756112500000000000
    puts "I'm almost sure it is [ #{current_information} ] because it has #{current_probability}."
  when 0.756112500000000001..0.999999999999999999
    puts "I'm sure it is [ #{current_information} ] after all it has #{current_probability}."

  else
    puts "The probability is either to low or to large, so I can't determine exactly."
  end
  
  current_probability    = current_probability + current_probability
  
  File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
  File.write("data/statistics/label/current_information.txt",       current_information)
end

def dynamic_reward_allocation
  l1_reasses = "level one reasses"
  l2_reasses = "level two reasses"
  l3_reasses = "level tre reasses"
  l4_reasses = "level fro reasses"

  reward_model = [
    [[l1_reasses, l1_reasses, l1_reasses, l1_reasses],
     [l1_reasses, l1_reasses, l1_reasses, l2_reasses],
     [l1_reasses, l1_reasses, l1_reasses, l3_reasses],
     [l1_reasses, l1_reasses, l1_reasses, l4_reasses]],
   
    [[l2_reasses, l2_reasses, l2_reasses, l1_reasses],
     [l2_reasses, l2_reasses, l2_reasses, l2_reasses],
     [l2_reasses, l2_reasses, l2_reasses, l3_reasses],
     [l2_reasses, l2_reasses, l2_reasses, l4_reasses]],
   
    [[l3_reasses, l3_reasses, l3_reasses, l1_reasses],
     [l3_reasses, l3_reasses, l3_reasses, l2_reasses],
     [l3_reasses, l3_reasses, l3_reasses, l3_reasses],
     [l3_reasses, l3_reasses, l3_reasses, l4_reasses]],
   
    [[l4_reasses, l4_reasses, l4_reasses, l1_reasses],
     [l4_reasses, l4_reasses, l4_reasses, l2_reasses],
     [l4_reasses, l4_reasses, l4_reasses, l3_reasses],
     [l4_reasses, l4_reasses, l4_reasses, l4_reasses]],
  ]

  row_options = [0, 1, 2, 3]
  col_options = [0, 1, 2, 3]
  arr_options = [0, 1, 2, 3]

  cur_row = row_options.sample
  cur_col = col_options.sample
  cur_arr = arr_options.sample

  current_reward_structure = reward_model[cur_row][cur_col][cur_arr]

  if    current_reward_structure == l1_reasses; reasses
  elsif current_reward_structure == l2_reasses; 2.times do reasses end
  elsif current_reward_structure == l3_reasses; 3.times do reasses end
  elsif current_reward_structure == l4_reasses; 4.times do reasses end
  else
    reasses
  end
end

def governance(h, i, j, k, l, m, n)
  a = [ :governance,    h, 0.142857143 ] # What type of government structure
  b = [ :anamolous,     i, 0.142857143 ] # What type of anamolous events related to connectivity in objects.
  c = [ :psyop,         j, 0.142857143 ] # What way propaganda is delivered
  d = [ :individuality, k, 0.142857143 ] # What way is individuality expressed
  e = [ :schedule ,     l, 0.142857143 ] # What tightly controlled is the scheduling?
  f = [ :language,      m, 0.142857143 ] # How abusive is the language used.
  g = [ :normalcy,      n, 0.142857143 ] # How normal is situation for the location.

  financial_and_Schedule = [
    [[a[0], a[0], a[0], a[0], a[0], a[0], a[0]],
     [a[0], a[0], a[0], a[0], a[0], a[0], b[0]],
     [a[0], a[0], a[0], a[0], a[0], a[0], c[0]],
     [a[0], a[0], a[0], a[0], a[0], a[0], d[0]],
     [a[0], a[0], a[0], a[0], a[0], a[0], e[0]],
     [a[0], a[0], a[0], a[0], a[0], a[0], f[0]],
     [a[0], a[0], a[0], a[0], a[0], a[0], g[0]]],

    [[b[0], b[0], b[0], b[0], b[0], b[0], a[0]],
     [b[0], b[0], b[0], b[0], b[0], b[0], b[0]],
     [b[0], b[0], b[0], b[0], b[0], b[0], c[0]],
     [b[0], b[0], b[0], b[0], b[0], b[0], d[0]],
     [b[0], b[0], b[0], b[0], b[0], b[0], e[0]],
     [b[0], b[0], b[0], b[0], b[0], b[0], f[0]],
     [b[0], b[0], b[0], b[0], b[0], b[0], g[0]]],

    [[c[0], c[0], c[0], c[0], c[0], c[0], a[0]],
     [c[0], c[0], c[0], c[0], c[0], c[0], b[0]],
     [c[0], c[0], c[0], c[0], c[0], c[0], c[0]],
     [c[0], c[0], c[0], c[0], c[0], c[0], d[0]],
     [c[0], c[0], c[0], c[0], c[0], c[0], e[0]],
     [c[0], c[0], c[0], c[0], c[0], c[0], f[0]],
     [c[0], c[0], c[0], c[0], c[0], c[0], g[0]]],

    [[d[0], d[0], d[0], d[0], d[0], d[0], a[0]],
     [d[0], d[0], d[0], d[0], d[0], d[0], b[0]],
     [d[0], d[0], d[0], d[0], d[0], d[0], c[0]],
     [d[0], d[0], d[0], d[0], d[0], d[0], d[0]],
     [d[0], d[0], d[0], d[0], d[0], d[0], e[0]],
     [d[0], d[0], d[0], d[0], d[0], d[0], f[0]],
     [d[0], d[0], d[0], d[0], d[0], d[0], g[0]]],

    [[e[0], e[0], e[0], e[0], e[0], e[0], a[0]],
     [e[0], e[0], e[0], e[0], e[0], e[0], b[0]],
     [e[0], e[0], e[0], e[0], e[0], e[0], c[0]],
     [e[0], e[0], e[0], e[0], e[0], e[0], d[0]],
     [e[0], e[0], e[0], e[0], e[0], e[0], e[0]],
     [e[0], e[0], e[0], e[0], e[0], e[0], f[0]],
     [e[0], e[0], e[0], e[0], e[0], e[0], g[0]]],

    [[f[0], f[0], f[0], f[0], f[0], f[0], a[0]],
     [f[0], f[0], f[0], f[0], f[0], f[0], b[0]],
     [f[0], f[0], f[0], f[0], f[0], f[0], c[0]],
     [f[0], f[0], f[0], f[0], f[0], f[0], d[0]],
     [f[0], f[0], f[0], f[0], f[0], f[0], e[0]],
     [f[0], f[0], f[0], f[0], f[0], f[0], f[0]],
     [f[0], f[0], f[0], f[0], f[0], f[0], g][0]],

    [[g[0], g[0], g[0], g[0], g[0], g[0], a[0]],
     [g[0], g[0], g[0], g[0], g[0], g[0], b[0]],
     [g[0], g[0], g[0], g[0], g[0], g[0], c[0]],
     [g[0], g[0], g[0], g[0], g[0], g[0], d[0]],
     [g[0], g[0], g[0], g[0], g[0], g[0], e[0]],
     [g[0], g[0], g[0], g[0], g[0], g[0], f[0]],
     [g[0], g[0], g[0], g[0], g[0], g[0], g[0]]],
  ], [
    [[a[1], a[1], a[1], a[1], a[1], a[1], a[1]],
     [a[1], a[1], a[1], a[1], a[1], a[1], b[1]],
     [a[1], a[1], a[1], a[1], a[1], a[1], c[1]],
     [a[1], a[1], a[1], a[1], a[1], a[1], d[1]],
     [a[1], a[1], a[1], a[1], a[1], a[1], e[1]],
     [a[1], a[1], a[1], a[1], a[1], a[1], f[1]],
     [a[1], a[1], a[1], a[1], a[1], a[1], g[1]]],

    [[b[1], b[1], b[1], b[1], b[1], b[1], a[1]],
     [b[1], b[1], b[1], b[1], b[1], b[1], b[1]],
     [b[1], b[1], b[1], b[1], b[1], b[1], c[1]],
     [b[1], b[1], b[1], b[1], b[1], b[1], d[1]],
     [b[1], b[1], b[1], b[1], b[1], b[1], e[1]],
     [b[1], b[1], b[1], b[1], b[1], b[1], f[1]],
     [b[1], b[1], b[1], b[1], b[1], b[1], g[1]]],

    [[c[1], c[1], c[1], c[1], c[1], c[1], a[1]],
     [c[1], c[1], c[1], c[1], c[1], c[1], b[1]],
     [c[1], c[1], c[1], c[1], c[1], c[1], c[1]],
     [c[1], c[1], c[1], c[1], c[1], c[1], d[1]],
     [c[1], c[1], c[1], c[1], c[1], c[1], e[1]],
     [c[1], c[1], c[1], c[1], c[1], c[1], f[1]],
     [c[1], c[1], c[1], c[1], c[1], c[1], g[1]]],

    [[d[1], d[1], d[1], d[1], d[1], d[1], a[1]],
     [d[1], d[1], d[1], d[1], d[1], d[1], b[1]],
     [d[1], d[1], d[1], d[1], d[1], d[1], c[1]],
     [d[1], d[1], d[1], d[1], d[1], d[1], d[1]],
     [d[1], d[1], d[1], d[1], d[1], d[1], e[1]],
     [d[1], d[1], d[1], d[1], d[1], d[1], f[1]],
     [d[1], d[1], d[1], d[1], d[1], d[1], g[1]]],

    [[e[1], e[1], e[1], e[1], e[1], e[1], a[1]],
     [e[1], e[1], e[1], e[1], e[1], e[1], b[1]],
     [e[1], e[1], e[1], e[1], e[1], e[1], c[1]],
     [e[1], e[1], e[1], e[1], e[1], e[1], d[1]],
     [e[1], e[1], e[1], e[1], e[1], e[1], e[1]],
     [e[1], e[1], e[1], e[1], e[1], e[1], f[1]],
     [e[1], e[1], e[1], e[1], e[1], e[1], g[1]]],

    [[f[1], f[1], f[1], f[1], f[1], f[1], a[1]],
     [f[1], f[1], f[1], f[1], f[1], f[1], b[1]],
     [f[1], f[1], f[1], f[1], f[1], f[1], c[1]],
     [f[1], f[1], f[1], f[1], f[1], f[1], d[1]],
     [f[1], f[1], f[1], f[1], f[1], f[1], e[1]],
     [f[1], f[1], f[1], f[1], f[1], f[1], f[1]],
     [f[1], f[1], f[1], f[1], f[1], f[1], g][1]],

    [[g[1], g[1], g[1], g[1], g[1], g[1], a[1]],
     [g[1], g[1], g[1], g[1], g[1], g[1], b[1]],
     [g[1], g[1], g[1], g[1], g[1], g[1], c[1]],
     [g[1], g[1], g[1], g[1], g[1], g[1], d[1]],
     [g[1], g[1], g[1], g[1], g[1], g[1], e[1]],
     [g[1], g[1], g[1], g[1], g[1], g[1], f[1]],
     [g[1], g[1], g[1], g[1], g[1], g[1], g[1]]],
  ], [
    [[a[2], a[2], a[2], a[2], a[2], a[2], a[2]],
     [a[2], a[2], a[2], a[2], a[2], a[2], b[2]],
     [a[2], a[2], a[2], a[2], a[2], a[2], c[2]],
     [a[2], a[2], a[2], a[2], a[2], a[2], d[2]],
     [a[2], a[2], a[2], a[2], a[2], a[2], e[2]],
     [a[2], a[2], a[2], a[2], a[2], a[2], f[2]],
     [a[2], a[2], a[2], a[2], a[2], a[2], g[2]]],

    [[b[2], b[2], b[2], b[2], b[2], b[2], a[2]],
     [b[2], b[2], b[2], b[2], b[2], b[2], b[2]],
     [b[2], b[2], b[2], b[2], b[2], b[2], c[2]],
     [b[2], b[2], b[2], b[2], b[2], b[2], d[2]],
     [b[2], b[2], b[2], b[2], b[2], b[2], e[2]],
     [b[2], b[2], b[2], b[2], b[2], b[2], f[2]],
     [b[2], b[2], b[2], b[2], b[2], b[2], g[2]]],

    [[c[2], c[2], c[2], c[2], c[2], c[2], a[2]],
     [c[2], c[2], c[2], c[2], c[2], c[2], b[2]],
     [c[2], c[2], c[2], c[2], c[2], c[2], c[2]],
     [c[2], c[2], c[2], c[2], c[2], c[2], d[2]],
     [c[2], c[2], c[2], c[2], c[2], c[2], e[2]],
     [c[2], c[2], c[2], c[2], c[2], c[2], f[2]],
     [c[2], c[2], c[2], c[2], c[2], c[2], g[2]]],

    [[d[2], d[2], d[2], d[2], d[2], d[2], a[2]],
     [d[2], d[2], d[2], d[2], d[2], d[2], b[2]],
     [d[2], d[2], d[2], d[2], d[2], d[2], c[2]],
     [d[2], d[2], d[2], d[2], d[2], d[2], d[2]],
     [d[2], d[2], d[2], d[2], d[2], d[2], e[2]],
     [d[2], d[2], d[2], d[2], d[2], d[2], f[2]],
     [d[2], d[2], d[2], d[2], d[2], d[2], g[2]]],

    [[e[2], e[2], e[2], e[2], e[2], e[2], a[2]],
     [e[2], e[2], e[2], e[2], e[2], e[2], b[2]],
     [e[2], e[2], e[2], e[2], e[2], e[2], c[2]],
     [e[2], e[2], e[2], e[2], e[2], e[2], d[2]],
     [e[2], e[2], e[2], e[2], e[2], e[2], e[2]],
     [e[2], e[2], e[2], e[2], e[2], e[2], f[2]],
     [e[2], e[2], e[2], e[2], e[2], e[2], g[2]]],

    [[f[2], f[2], f[2], f[2], f[2], f[2], a[2]],
     [f[2], f[2], f[2], f[2], f[2], f[2], b[2]],
     [f[2], f[2], f[2], f[2], f[2], f[2], c[2]],
     [f[2], f[2], f[2], f[2], f[2], f[2], d[2]],
     [f[2], f[2], f[2], f[2], f[2], f[2], e[2]],
     [f[2], f[2], f[2], f[2], f[2], f[2], f[2]],
     [f[2], f[2], f[2], f[2], f[2], f[2], g][2]],

    [[g[2], g[2], g[2], g[2], g[2], g[2], a[2]],
     [g[2], g[2], g[2], g[2], g[2], g[2], b[2]],
     [g[2], g[2], g[2], g[2], g[2], g[2], c[2]],
     [g[2], g[2], g[2], g[2], g[2], g[2], d[2]],
     [g[2], g[2], g[2], g[2], g[2], g[2], e[2]],
     [g[2], g[2], g[2], g[2], g[2], g[2], f[2]],
     [g[2], g[2], g[2], g[2], g[2], g[2], g[2]]],
  ]

  symbols            = financial_and_Schedule[0]
  descriptions       = financial_and_Schedule[1]
  base_probabilities = financial_and_Schedule[2]
  
  row_options = [0, 1, 2, 3, 4, 5, 6]
  col_options = [0, 1, 2, 3, 4, 5, 6]
  arr_options = [0, 1, 2, 3, 4, 5, 6]
  
  cur_row = row_options.sample
  cur_col = col_options.sample
  cur_arr = arr_options.sample
  
  selection_probability = 0.142857143 * 0.142857143
  
  current_symbols     = symbols[cur_row][cur_col][cur_arr]
  current_description = descriptions[cur_row][cur_col][cur_arr]
  current_probability = selection_probability * base_probabilities[cur_row][cur_col][cur_arr].to_f
  
  current_information = [ current_symbols, current_description, current_probability ]
end

a = governance("decentralized",
               "doll type",
               "committee of experts",
               "individualized",
               "no schedule",
               "non verbal",
               "extremely high normalcy")

b = governance("decentralized",
               "doll type",
               "committee of experts",
               "individualized",
               "no schedule",
               "non verbal",
               "extremely high normalcy")

c = governance("decentralized",
               "doll type",
               "committee of experts",
               "individualized",
               "no schedule",
               "non verbal",
               "extremely high normalcy")

2.times do
  get_statistics(:first_aspect,  a,
                 :second_aspect, b,
                 :third_aspect,  c)

                 dynamic_reward_allocation
end
