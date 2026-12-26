world_model = [ [
    # Label                                  # Description                                                         # Lower bound probability
  [ :acid_dragon,                            "Acid dragons resides in the ocean and sometimes reach out to land.",          0.002250254 ],
  [ :cthulhu,                               "Cthulhu lies at the final depths of darkness of the ancient temple.",          0.000245052 ],
  [ :acid_serpent,                                "Acid serpents are in the deepest depths of Cthulhu's dungeon.", 0.217800000000000020 ],
  [ :sea_gargoyal,                             "Sea Gargoyals reside at the outside edges of the ancient castle.",            0.3306158 ],
  [ :traitorous_nun, "Traitorous nuns eventually betray the party but you can never predict which one does that.", 0.108900000000000010 ],
], [
  [ :pressure_plates,                "Pressure plates are a trap that, when you step on the plate beheads its victims.", 0.047436840 ],
  [ :poison_moss,                  "Poison Moss grows randomly inside the dungeon, and you need to wear special clogs.", 0.001960421 ],
  [ :spiked_sea_raft,                        "Spiked sea rafts are a constant danger for warring sailors and mariners.", 0.005165872 ],
  [ :poison_mines,                  "Poison mines are similar to landmines, except they spew poisoning gas at victims.", 0.005165872 ],
  [ :guillotine,      "Guillotines are the most common method of capital punishment for murderers outisde of war time.", 0.189747360 ],
], [
  [ :emergency_ax,           "Emergency axes can be found which can be used to chop down doors or fend off enemies.",                     0.041326975 ],
  [ :antidote,                                           "Antidotes are able to treat injuries from poisonous moss.", 0.023718420*0.21780000000000002 ],
  [ :poison_resistant_clogs,                   "Special wooden shoes that can resist the effects of poisonous moss.",                     0.020663488 ],
  [ :acid_resistant_boat,          "Acid resistant boats are needed in order to traverse water with high PH values.",                     0.189747360 ],
  [ :healing_salve,                                                   "Healing salves can recover lost life points.",             0.87120000000000010 ],
], [
  [ :new_moon,               "New Moon", 0.041326975 ],
  [ :waxing_crescent, "Waxing Crescent", 0.094873680 ],
  [ :first_quarter,     "First Quarter", 0.007841684 ],
  [ :waxing_gibbous,   "Waxing Gibbous", 0.189747360 ],
  [ :full_moon,             "Full Moon", 0.165307900 ],
  [ :waning_gibbous,   "Waning Gibbous", 0.000980211 ],
  [ :last_quarter,       "Last Quarter", 0.189747360 ],
  [ :waning_crescent, "Waning Crescent", 0.002250254 ],
] ]

monster_threats = world_model[0]
trap_threats    = world_model[1]
loot_drops      = world_model[2]
lunar_phase     = world_model[3]

acide_dragons  = [ monster_threats[0][0], monster_threats[0][1], monster_threats[0][2] ]
sea_gargoyals  = [ monster_threats[3][0], monster_threats[3][1], monster_threats[3][2] ]
acid_snakes    = [ monster_threats[2][0], monster_threats[2][1], monster_threats[2][2] ]
traitorous_nun = [ monster_threats[4][0], monster_threats[4][1], monster_threats[4][2] ]
cthulhu        = [ monster_threats[1][0], monster_threats[1][1], monster_threats[1][2] ]

pressure_plates = [ trap_threats[0][0], trap_threats[0][1], trap_threats[0][2] ]
poison_moss     = [ trap_threats[1][0], trap_threats[1][1], trap_threats[1][2] ]
spiked_sea_raft = [ trap_threats[2][0], trap_threats[2][1], trap_threats[2][2] ]
poison_mines    = [ trap_threats[3][0], trap_threats[3][1], trap_threats[3][2] ]
guillotines     = [ trap_threats[4][0], trap_threats[4][1], trap_threats[4][2] ]

emergency_ax           = [ loot_drops[0][0], loot_drops[0][1], loot_drops[0][2] ]
antidote               = [ loot_drops[1][0], loot_drops[1][1], loot_drops[1][2] ]
poison_resistant_clogs = [ loot_drops[2][0], loot_drops[2][1], loot_drops[2][2] ]
acid_resistant_boat    = [ loot_drops[3][0], loot_drops[3][1], loot_drops[3][2] ]
healing_salve          = [ loot_drops[4][0], loot_drops[4][1], loot_drops[4][2] ]

new_moon        = [ lunar_phase[0][0], lunar_phase[0][1], lunar_phase[0][2] ]
waxing_crescent = [ lunar_phase[1][0], lunar_phase[1][1], lunar_phase[1][2] ]
first_quarter   = [ lunar_phase[2][0], lunar_phase[2][1], lunar_phase[2][2] ]
waxing_gibbous  = [ lunar_phase[3][0], lunar_phase[3][1], lunar_phase[3][2] ]
full_moon       = [ lunar_phase[4][0], lunar_phase[4][1], lunar_phase[4][2] ]
waning_gibbous  = [ lunar_phase[5][0], lunar_phase[5][1], lunar_phase[5][2] ]
last_quarter    = [ lunar_phase[6][0], lunar_phase[6][1], lunar_phase[6][2] ]
waning_crescent = [ lunar_phase[7][0], lunar_phase[7][1], lunar_phase[7][2] ]

puts "\nLUNAR FORECAST"
puts ":#{new_moon[0]}: The precise danger of the #{new_moon[1]} is #{new_moon[2]}"
puts ":#{waxing_crescent[0]}: The precise danger of the #{waxing_crescent[1]} is #{waxing_crescent[2]}"
puts ":#{first_quarter[0]}: The precise danger of the #{first_quarter[1]} is #{first_quarter[2]}"
puts ":#{waxing_gibbous[0]}: The precise danger of the #{waxing_gibbous[1]} is #{waxing_gibbous[2]}"
puts ":#{full_moon[0]}: The precise danger of the #{full_moon[1]} is #{full_moon[2]}"
puts ":#{waning_gibbous[0]}: The precise danger of the #{waning_gibbous[1]} is #{waning_gibbous[2]}"
puts ":#{last_quarter[0]}: The precise danger of the #{last_quarter[1]} is #{last_quarter[2]}"
puts ":#{waning_crescent[0]}: The precise danger of the #{waning_crescent[1]} is #{waning_crescent[2]}"

puts "\nMOSNTERS"
puts ":#{acide_dragons[0]}: The chances of encountering #{acide_dragons[1]} is #{acide_dragons[2]}"
puts ":#{sea_gargoyals[0]}: The chances of encountering #{sea_gargoyals[1]} is #{sea_gargoyals[2]}"
puts ":#{acid_snakes[0]}: The chances of encountering #{acid_snakes[1]} is #{acid_snakes[2]}"
puts ":#{traitorous_nun[0]}: The chances of encountering #{traitorous_nun[1]} is #{traitorous_nun[2]}"
puts ":#{cthulhu[0]}: The chances of encountering #{cthulhu[1]} is #{cthulhu[2]}"

puts "\nHAZARDS"
puts ":#{pressure_plates[0]}: The chances of encountering #{pressure_plates[1]} is #{pressure_plates[2]}"
puts ":#{poison_moss[0]}: The chances of encountering #{poison_moss[1]} is #{poison_moss[2]}"
puts ":#{spiked_sea_raft[0]}: The chances of encountering #{spiked_sea_raft[1]} is #{spiked_sea_raft[2]}"
puts ":#{poison_mines[0]}: The chances of encountering #{poison_mines[1]} is #{poison_mines[2]}"
puts ":#{guillotines[0]}: The chances of encountering #{guillotines[1]} is #{guillotines[2]}"

puts "\nSUCCESS RATE FOR INVENTORY"
puts ":#{emergency_ax[0]}: The chances of encountering #{emergency_ax[1]} is #{emergency_ax[2]}"
puts ":#{antidote[0]}: The chances of encountering #{antidote[1]} is #{antidote[2]}"
puts ":#{poison_resistant_clogs[0]}: The chances of encountering #{poison_resistant_clogs[1]} is #{poison_resistant_clogs[2]}"
puts ":#{acid_resistant_boat[0]}: The chances of encountering #{acid_resistant_boat[1]} is #{acid_resistant_boat[2]}"
puts ":#{healing_salve[0]}: The chances of encountering #{healing_salve[1]} is #{healing_salve[2]}"
