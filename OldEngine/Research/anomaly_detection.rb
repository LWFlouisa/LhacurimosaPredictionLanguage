###################################################################################
#                                 Is Anomalou?                                    #
###################################################################################
def is_entity_anomalous?(a)
  if    a ==   :mundane; print "This entity is mundane. "
  elsif a == :uncertain; print "It is uncertain the nature of this entity. "
  elsif a == :anomalous; print "This entity is possibly anomalous in nature. "
  else
    print "It is uncertain the nature of this entity. "
  end
end

def study_artefacts?(d, e, f)
  a = :object,  d
  b = :subject, e
  c = :verb,    f
  
  g = :mundane, :uncertain, :anomalous
  
  aspects = [
    [[a[0], a[0], a[0]], [a[0], a[0], b[0]], [a[0], a[0], c[0]]],
    [[b[0], b[0], a[0]], [b[0], b[0], b[0]], [b[0], b[0], c[0]]],
    [[c[0], c[0], a[0]], [c[0], c[0], b[0]], [c[0], c[0], c[0]]],
  ], [
    [[a[1], a[1], a[1]], [a[1], a[1], b[1]], [a[1], a[1], c[1]]],
    [[b[1], b[1], a[1]], [b[1], b[1], b[1]], [b[1], b[1], c[1]]],
    [[c[1], c[1], a[1]], [c[1], c[1], b[1]], [c[1], c[1], c[1]]],
  ], [
    [[g[0], g[0], g[0]],
     [g[0], g[0], g[1]],
     [g[0], g[0], g[2]]],

    [[g[1], g[1], g[0]],
     [g[1], g[1], g[1]],
     [g[1], g[1], g[2]]],

    [[g[2], g[2], g[0]],
     [g[2], g[2], g[1]],
     [g[2], g[2], g[2]]],
  ]
  
  symbols      = aspects[0]
  description  = aspects[1]
  nature       = aspects[2]
  
  row_options = [0, 1, 2]
  col_options = [0, 1, 2]
  arr_options = [0, 1, 2]
  
  cur_row = row_options.sample
  cur_col = col_options.sample
  cur_arr = arr_options.sample
  
  current_symbol      = symbols[cur_row][cur_col][cur_arr] #.strip
  current_description = description[cur_row][cur_col][cur_arr] #.strip
  current_nature      = nature[cur_row][cur_col][cur_arr] #.strip

  $current_nature = current_nature
  
  "#{current_symbol}, #{current_description}"
end

# Elevators for retrieving traveling up a location and back down in one motion.
def deux_chemix_ascenseur(a, b, c)
  "an elevator that takes #{a}, from #{b} to #{c} and back to #{b}."
end

## A two way "elevator" that trades files rather than gets rid of them.
#def deux_chemix_cinepark(a, b, c, d, e, f)
#  new_file1 = a
#  new_file2 = b
#  
#  old_directory1 = c
#  old_directory2 = d
#  
#  new_directory1 = e
#  new_directory2 = f
#  
#  wabisab(a, c, d)
#  wabisab(b, e, f)
#end

def what_neighborhood?(a)
  a
end

def is_house_deceptive?(a, b)
  "That house of #{a}, is really a construct of #{b}."
end

def show_deception(a, b, c)
  require "NeoPathfinding"

  deceptive_houses = [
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

  #probability_of_endpoint = 0.33 * 0.33 * 0.33

  row_options = [0, 1, 2]
  col_options = [0, 1, 2]
  arr_options = [0, 1, 2]
  
  cur_row = row_options.sample
  cur_col = col_options.sample
  cur_arr = arr_options.sample
  
  d = deceptive_houses[cur_row][cur_col][cur_arr]

  row_options = [0, 1, 2]
  col_options = [0, 1, 2]
  arr_options = [0, 1, 2]
  
  cur_row = row_options.sample
  cur_col = col_options.sample
  cur_arr = arr_options.sample
  
  e = deceptive_houses[cur_row][cur_col][cur_arr]
  
  row_options = [0, 1, 2]
  col_options = [0, 1, 2]
  arr_options = [0, 1, 2]
  
  cur_row = row_options.sample
  cur_col = col_options.sample
  cur_arr = arr_options.sample
  
  f = deceptive_houses[cur_row][cur_col][cur_arr]

  2.times do
    get_statistics(:first_deception,  d,
                   :second_deception, e,
                   :third_deception,  f)
                   
                   dynamic_reward_allocation
  end
end

def possible_deceptions
  require "NeoPathfinding"

  puts "Posible Deceptive Houses"
  show_deception(is_house_deceptive?(what_neighborhood?("Manhattan"),     "concrete"),
                 is_house_deceptive?(what_neighborhood?("San Francisco"), "concrete"),
                 is_house_deceptive?(what_neighborhood?("Googleplex"),    "concrete"))
                 
  puts "Two Way Escelators"
  a = "That house has: #{deux_chemix_ascenseur('wooden logs', 'entrance', 'drop off')}"
  b = "That house has: #{deux_chemix_ascenseur('cement',      'entrance', 'drop off')}"
  c = "That house has: #{deux_chemix_ascenseur('bedrock',     'entrance', 'drop off')}"

  2.times do
    get_statistics(:first_house,  a,
                   :second_house, b,
                   :third_house,  c)
                   
                   dynamic_reward_allocation
  end
end

possible_deceptions
