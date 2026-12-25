module PetSpider
  class SelfRefiningSearch
    ################################################################################################
    #                                Self Refining Search Engine                                   #
    ################################################################################################
    def self.express_behaviours
      object = [
        [["key",         "key"], ["key",         "magic stone"], ["key",         "sword"]], 
        [["magic stone", "key"], ["magic stone", "magic stone"], ["magic stone", "sword"]],
        [["sword",       "key"], ["sword",       "magic stone"], ["sword",       "sword"]],
      ]
      
      row_options = [0, 1, 2]
      col_options = [0, 1, 2]
      arr_options = [0, 1]

      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample

      current_object = object[cur_row][cur_col][cur_arr]

      subject = [
        [["slime",    "slime"], ["slime",    "door"], ["slime",    "sculptor"]],
        [["door",     "slime"], ["door",     "door"], ["door",     "sculptor"]],
        [["sculptor", "slime"], ["scultpor", "door"], ["sculptor", "sculptor"]],
      ]

      row_options = [0, 1, 2]
      col_options = [0, 1, 2]
      arr_options = [0, 1]

      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample

      current_subject = subject[cur_row][cur_col][cur_arr]
      	  
      verb = [
        [["kill",   "kill"], ["kill",   "unlock"], ["kill",   "touch"]],
        [["unlock", "kill"], ["unlock", "unlock"], ["unlock", "touch"]],
        [["touch",  "kill"], ["touch",  "unlock"], ["touch",  "touch"]],
      ]

      row_options = [0, 1, 2]
      col_options = [0, 1, 2]
      arr_options = [0, 1]
	  
      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample
      
      current_verb = verb[cur_row][cur_col][cur_arr]
      
      "#{current_object} #{current_subject} #{current_verb}"
    end

    def self.learn_behaviours ## This routine is loosely inspired by the Tesla Vortex.
      #     1    2    4    8    7    5
      # 1 1,1  1,2  1,4  1,8  1,7  1,5
      # 2 2,1  2,2  2,4  2,8  2,7  2,5
      # 4 4,1  4,2  4,4  4,8  4,7  4,5
      # 8 8,1  8,2  8,4  8,8  8,7  8,5
      # 7 7,1  7,2  7,4  7,8  7,7  7,5
      # 5 5,1  5,2  5,4  5,8  5,7  5,5

      #      3    6    9
      # 3  3,3  3,6  3,9
      # 6  6,3  6,6  6,9
      # 9  9,3  9,6  9,9

      vortex = [ 1, 2, 4, 8, 7, 5 ]
      charge = [ 3, 6, 9 ]

      nested_vortex = [
        [[1, 1], [1, 2], [1, 4], [1, 8], [1, 7], [1, 5]],
        [[2, 1], [2, 2], [2, 4], [2, 8], [2, 7], [2, 5]],
        [[4, 1], [4, 2], [4, 4], [4, 8], [4, 7], [4, 5]],
        [[8, 1], [8, 2], [8, 4], [8, 8], [8, 7], [8, 5]],
        [[7, 1], [7, 2], [7, 4], [7, 8], [7, 7], [7, 5]],
        [[5, 1], [5, 2], [5, 4], [5, 8], [5, 7], [5, 5]],
      ]

      nested_charge = [
        [[3, 3], [3, 6], [3, 9]],
        [[6, 3], [6, 6], [6, 9]],
        [[9, 3], [9, 6], [9, 9]],
      ]

      ## Choosing the first index value for vortex based loop.
      row_options_vortex = [0, 1, 2, 3, 4, 5]
      col_options_vortex = [0, 1, 2, 3, 4, 5]
      arr_options_vortex = [0, 1]

      v_cur_row = row_options_vortex.sample
      v_cur_col = col_options_vortex.sample
      v_cur_arr = arr_options_vortex.sample

      ## Choosing the first index value for charge based loop.
      row_options_charge = [0, 1, 2]
      col_options_charge = [0, 1, 2]
      arr_options_charge = [0, 1]

      c_cur_row = row_options_charge.sample
      c_cur_col = col_options_charge.sample
      c_cur_arr = arr_options_charge.sample

      chosen_vortex_value = nested_vortex[v_cur_row][v_cur_col][v_cur_arr]
      chosen_charge_value = nested_charge[c_cur_row][c_cur_col][c_cur_arr]

      puts chosen_vortex_value
      puts chosen_charge_value

      ## Vortex Loop
      chosen_vortex_value.times do 
        possible_lines = File.readlines("data/enemies/possible_behaviours.txt")
        size_limit     = possible_lines.size.to_i
        index          = 0 

        ideal_line = possible_lines[chosen_vortex_value].to_s

        size_limit.times do
          current_line = possible_lines[index].to_s

          if current_line == ideal_line
             File.open("lib/npc/tourguide/learned_lines.txt", "a") { |f|
               f.puts current_line
             }
          else
            #puts "> Current line did not match the ideal dialogue line..."
          end

          index = index + 1
        end

        index = 0
      end

      ## Charge Loop
      chosen_charge_value.times do
        learned_lines  = File.readlines("data/enemies/learned_behaviours.txt").shuffle
        size_limit     = learned_lines.size.to_i
        index          = 0 

        ideal_line = learned_lines[chosen_vortex_value].to_s

        size_limit.times do
          current_line = learned_lines[index].to_s

          if current_line == ideal_line
             puts current_line

             File.open("data/enemies/reinforced_behaviours.txt", "a") { |f|
               f.puts current_line
         }
          else
            #puts "> Current line is not reinforced into longterm memory..."
          end

          index = index + 1
        end

        index = 0
      end
    end
  end

  class NaturOfMemory
    def self.simulation(a, b, c, d, e, f, g, h, i)
      plure = :player_lure, a
      pstun = :player_stun, b
      ptrap = :player_trap, c

      scout  = :build_web,          d
      gather = :gather_information, e
      detect = :detect_monster,     f

      elure = :maid_lure, g
      estun = :maid_stun, h
      etrap = :maid_trap, i

      human_behaviours = [
        [[ plure[0], plure[0], plure[0] ], [ plure[0], plure[0], pstun[0] ], [ plure[0], plure[0], ptrap[0] ]],
        [[ pstun[0], pstun[0], plure[0] ], [ pstun[0], pstun[0], pstun[0] ], [ pstun[0], pstun[0], ptrap[0] ]],
        [[ ptrap[0], ptrap[0], plure[0] ], [ ptrap[0], ptrap[0], pstun[0] ], [ ptrap[0], ptrap[0], ptrap[0] ]],
      ], [
        [[ plure[1], plure[1], plure[1] ], [ plure[1], plure[1], pstun[1] ], [ plure[1], plure[1], ptrap[1] ]],
        [[ pstun[1], pstun[1], plure[1] ], [ pstun[1], pstun[1], pstun[1] ], [ pstun[1], pstun[1], ptrap[1] ]],
        [[ ptrap[1], ptrap[1], plure[1] ], [ ptrap[1], ptrap[1], pstun[1] ], [ ptrap[1], ptrap[1], ptrap[1] ]],
      ]
  
      pet_behaviours = [
        [[  scout[0],  scout[0], scout[0] ], [  scout[0],  scout[0], gather[0] ], [  scout[0],  scout[0], detect[0] ]],
        [[ gather[0], gather[0], scout[0] ], [ gather[0], gather[0], gather[0] ], [ gather[0], gather[0], detect[0] ]],
        [[ detect[0], detect[0], scout[0] ], [ detect[0], detect[0], gather[0] ], [ detect[0], detect[0], detect[0] ]],
      ], [
        [[  scout[1],  scout[1], scout[1] ], [  scout[1],  scout[1], gather[1] ], [  scout[1],  scout[1], detect[1] ]],
        [[ gather[1], gather[1], scout[1] ], [ gather[1], gather[1], gather[1] ], [ gather[1], gather[1], detect[1] ]],
        [[ detect[1], detect[1], scout[1] ], [ detect[1], detect[1], gather[1] ], [ detect[1], detect[1], detect[1] ]],
      ]
  
      maid_behaviours = [
        [[ elure[0], elure[0], elure[0] ], [ elure[0], elure[0], estun[0] ], [ elure[0], elure[0], etrap[0] ]],
        [[ estun[0], estun[0], elure[0] ], [ estun[0], estun[0], estun[0] ], [ estun[0], estun[0], etrap[0] ]],
        [[ etrap[0], etrap[0], elure[0] ], [ etrap[0], etrap[0], estun[0] ], [ etrap[0], etrap[0], etrap[0] ]],
      ], [
        [[ elure[1], elure[1], elure[1] ], [ elure[1], elure[1], estun[1] ], [ elure[1], elure[1], etrap[1] ]],
        [[ estun[1], estun[1], elure[1] ], [ estun[1], estun[1], estun[1] ], [ estun[1], estun[1], etrap[1] ]],
        [[ etrap[1], etrap[1], elure[1] ], [ etrap[1], etrap[1], estun[1] ], [ etrap[1], etrap[1], etrap[1] ]],
      ]
  
      human_symbols      = human_behaviours[0]
      human_descriptions = human_behaviours[1]
      pet_symbols        = pet_behaviours[0]
      pet_descriptions   = pet_behaviours[1]
      maid_symbols        = maid_behaviours[0]
      maid_descriptions   = maid_behaviours[1]
  
      row_options = [0, 1, 2]
      col_options = [0, 1, 2]
      arr_options = [0, 1, 2]
  
      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample
  
      current_human_symbol      = human_symbols[cur_row][cur_col][cur_arr]
      current_human_description = human_descriptions[cur_row][cur_col][cur_arr]
  
      row_options = [0, 1, 2]
      col_options = [0, 1, 2]
      arr_options = [0, 1, 2]
  
      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample
  
      current_pet_symbol      = pet_symbols[cur_row][cur_col][cur_arr]
      current_pet_description = pet_descriptions[cur_row][cur_col][cur_arr]

      row_options = [0, 1, 2]
      col_options = [0, 1, 2]
      arr_options = [0, 1, 2]
  
      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample
  
      current_maid_symbol      = maid_symbols[cur_row][cur_col][cur_arr]
      current_maid_description = maid_descriptions[cur_row][cur_col][cur_arr]
   
      2.times do
        get_statistics(current_human_symbol, current_human_description,
                       current_pet_symbol,     current_pet_description,
                       current_maid_symbol,   current_maid_description)
                   
                       dynamic_reward_allocation
                       dynamic_reward_allocation
      end
    end
  end
  
  class SpiderMechanics
    #########################################################################################################
    #                                          Maisette Araignee                                            #
    #########################################################################################################
    def init_statistics
      $monsters = 0
      $inches_from_monster = 150
    end

    def assess_distance(a, b) # Map rooms and objects
      "Estimating distance of #{a} from location #{b} in #{$inches_from_monster} feet."
    end

    def sound_intensity?(a, b) # sound intensity
      "Intense sound of #{a} are coming from the direction of #{b}."
    end

    def is_contained?(a, b) # Containment levels
      "#{a} is contained in the direction of #{b}."
    end

    def is_monster_near?(a, b) # Enemy proximity
      $monsters = $monsters + 1
  
      "#{a} is encroaching near #{b}."
    end

    # For surrounding area of 480 px, find confirmed entities in 75 speculated.
    def gather_information(a, b) # Analytics
      surrounding_noise  = 1 / a
      useable_data       = 1 - surrounding_noise
      possible_anomalies = useable_data * 0.16

      confirmed_entities = b * possible_anomalies
  
      environmental_data = [ surrounding_noise, useable_data, possible_anomalies, confirmed_entities ],
                           [ :surrounding_noise, :useable_data, :possible_anomalies, :confirmed_entities ]
                       
      2.times do
        get_statistics(environmental_data[1][1], "The current surrounding noise is of #{b * surrounding_noise} entities.",
                       environmental_data[1][2],       "The current possible anomalies are #{b * useable_data} entities.",
                       environmental_data[1][3],     "The current possible anomalies are #{confirmed_entities} entities.")
                   
                       dynamic_reward_allocation
      end
  
      #sum_of_probabilities
    end

    def build_web(a, b) # Scouting
      init_statistics

      puts "#{a} is building a web at #{b}."
  
      assess_distance("encampment", "cavern")
      sound_intensity?("bear growls", "cavern")
      is_contained?("hidden treasure", "ancient temple")
  
      is_monster_near?("ursinehomme", your_encampment)
  
      gather_information(256, $monsters)
    end
  end
end

module OtherSpiderBehaviour
  class PlayerTrackers
    #########################################################################################################
    #                                          Player Trackers                                              #
    #########################################################################################################
    def self.contrast_player
      player_hp = $player_hp

      ## Analyze current player life points.
      compared_p_count = cette_int(player_hp <= 2) do
        print "You are in critical condition. Translation: "; puts cette("joueuse", "sante critique")
    
        puts "Object: #{$that[0]}"
        puts "Status: #{$that[1]}"
      end

      compared_p_count = maisette_int(compared_p_count, player_hp >= 8) do
        print "You are in very good condition. Translation: "; puts maisette('joueuse', 'tres bien')
    
        puts "Object: #{$but_that[0]}"
        puts "Status: #{$but_that[1]}"
      end

      compared_p_count = sinon_int(compared_p_count) do
        print "Be mindful of your current hit points, as its at: #{player_hp}. Translation: "; puts sinon('joueuse', 'sante critique', 'tres bien', 'conscient')

        puts "N'est: #{$otherwise[0]}, #{$otherwise[1]} Mais: #{$otherwise[2]}"
      end
    end
  end

  class CognitiveArchitecture  
    #########################################################################################################
    #                                     Maisette Gameplay Analyses                                        #
    #########################################################################################################
    # Input sound quality, scent, and movement patterns in OSV order.
    def self.analyze_luring(a, b, c)
      puts "LURING"
  
      2.times do
        get_statistics(:sound,    a,
                       :scent,    b,
                       :movement, c)
                 
                       dynamic_reward_allocation
                       dynamic_reward_allocation

                       #sum_of_probabilities
      end
    end

    # Input kinetic motion, electrical charge, and chemical properties in OSV order.
    def self.analyze_stunning(a, b, c)
      puts "STUNNING"
  
      2.times do
        get_statistics(:kinetic_motion,      a,
                       :electrical_charge,   b,
                       :chemical_properties, c)
                 
                       dynamic_reward_allocation
                       dynamic_reward_allocation

                       #sum_of_probabilities
      end
    end

    # Input line of sight, pressure points, and noise locations in OSV order.
    def self.analyze_trapping(a, b, c)
      puts "TRAPPING"
  
      2.times do
        get_statistics(:line_of_sight,   a,
                       :pressure_points, b,
                       :noise_location,  c)
                 
                       dynamic_reward_allocation
                       dynamic_reward_allocation

                       #sum_of_probabilities
      end
    end

    ################################################################################################
    #                                        Player Guide                                          #
    ################################################################################################
    # This guides the player in the direction you want to go, rather than explicitely writing      #
    # story branches                                                                               #
    ################################################################################################
    def self.guide_player(a, b, c)
      2.times do
        get_statistics(:branch_1, a,
                       :branch_2, b,
                       :branch_3, c)
                 
                       dynamic_reward_allocation
      end

      inferred_result = cette_int($current_probability < 0.0005) do
        cette("point de difference", "non")
    
        that = $that[0]
        what = $that[1]
      end

      inferred_result = maisette_int(inferred_result, $current_probability < 0.8) do
        maisette("point de difference", "oui")

        but_that = $but_that[0]
        but_what = $but_what[1]
      end

      inferred_result = sinon_int(inferred_result) do
        sinon("point de difference", "peut etre")
    
        otherwise_that     = $otherwise[0]
        otherwise_what     = $otherwise[3]
  
        d = $otherwise_not[1]
        e = $otherwise_not[2]
  
        otherwise_not_what = [
          [[d, d], [d, e]],
          [[e, d], [e, e]],
        ]
  
        row_options = [0, 1]
        col_options = [0, 1]
        arr_options = [0, 1]
  
        cur_row = row_options.sample
        cur_col = col_options.sample
        cur_arr = arr_options.sample
  
        non_cette = otherwise_not_what[cur_row][cur_col][cur_arr]
  
        puts "Cette n'est #{non_cette}."
      end
    end
  end
end
