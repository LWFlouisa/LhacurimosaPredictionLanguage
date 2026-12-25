module BequestLineage
  class FamilyTree
    ######################################################################################
    #                           Lineage Based Character Selection                        #
    ######################################################################################
    # This aims to replace traditional methods of character selection, by basing name    #
    # selection on what lineage in a family tree a character is desceded from. This      #
    # lineage is based currently on people whom are descended from Hemato-Tomato, but    #
    # will eventually include alternative timelines where Ehena-Marie wasn't executed    #
    # by guillotine, or other scenarios like artificial descendants created in the       #
    # artificial afterlife engine.                                                       #
    #                                                                                    #
    # This system is split between first generation, second generation, and third        #
    # generation descendants, and also a theoretical generation that is artificially     #
    # simulated inside of the afterlife engine. Verified descendants are named after     #
    # French paintaers and musicians, while retaining the japanese traditional of having #
    # Tomato be the sir name.                                                            #
    ######################################################################################

    def self.hemato_tomato
      # Confirmed second generational branch.
      second_generation = [
        [["Tomato-Chieko", "Tomato-Chieko"], ["Tomato-Chieko", "Tomato-Yoko"], ["Tomato-Chieko", "Tomato-Nori"]],
        [["Tomato-Yoko",   "Tomato-Chieko"], ["Tomato-Yoko",   "Tomato-Yoko"], ["Tomato-Yoko",   "Tomato-Nori"]],
        [["Tomato Nori",   "Tomato-Chieko"], ["Tomato-Nori",   "Tomato-Yoko"], ["Tomato-Nori",   "Tomato-Nori"]],
      ], [
        [[0.33, 0.33], [0.33, 0.33], [0.33, 0.33]],
        [[0.33, 0.33], [0.33, 0.33], [0.33, 0.33]],
        [[0.33, 0.33], [0.33, 0.33], [0.33, 0.33]],
      ]

      ## Confirmed Third generational branches.
      third_generation_first_branch = [
        [["Tomato-Chairoscuro", "Tomato-Chairoscuro"], ["Tomato-Chairoscuro", "Tomato-Deco"], ["Tomato-Chairoscuro", "Tomato-Modernis"], ["Tomato-Chairscuro", "Tomato-Sepia"], ["Tomato-Chairoscuro", "Tomato-Brutalist"]],
        [["Tomato-Deco",        "Tomato-Chairoscuro"], ["Tomato-Deco",        "Tomato-Deco"], ["Tomato-Deco",        "Tomato-Modernis"], ["Tomato-Deco",       "Tomato-Sepia"], ["Tomato-Deco",        "Tomato-Brutalist"]],
        [["Tomato-Modernis",    "Tomato-Chairoscuro"], ["Tomato-Modernis",    "Tomato-Deco"], ["Tomato-Modernis",    "Tomato-Modernis"], ["Tomato-Modernis",   "Tomato-Sepia"], ["Tomato-Modernis",    "Tomato-Brutalist"]],
        [["Tomato-Sepia",       "Tomato-Chairoscuro"], ["Tomato-Sepia",       "Tomato-Deco"], ["Tomato-Sepia",       "Tomato-Modernis"], ["Tomato-Sepia",      "Tomato-Sepia"], ["Tomato-Sepia",       "Tomato-Brutalist"]],
        [["Tomato-Brutalist",   "Tomato-Chairoscuro"], ["Tomato-Brutalist",   "Tomato-Deco"], ["Tomato-Brutalist",   "Tomato-Modernis"], ["Tomato-Brutalist",  "Tomato-Sepia"], ["Tomato-Brutalist",   "Tomato-Brutalist"]],
      ], [
        [[0.2, 0.2], [0.2, 0.2], [0.2, 0.2], [0.2, 0.2], [0.2, 0.2]],
        [[0.2, 0.2], [0.2, 0.2], [0.2, 0.2], [0.2, 0.2], [0.2, 0.2]],
        [[0.2, 0.2], [0.2, 0.2], [0.2, 0.2], [0.2, 0.2], [0.2, 0.2]],
        [[0.2, 0.2], [0.2, 0.2], [0.2, 0.2], [0.2, 0.2], [0.2, 0.2]],
        [[0.2, 0.2], [0.2, 0.2], [0.2, 0.2], [0.2, 0.2], [0.2, 0.2]],
      ]

      third_generation_second_branch = [
        [["Tomato-Eugenie", "Tomato-Eugenie"], ["Tomato-Eugenie", "Tomato-Marie"], ["Tomato-Eugenie", "Tomato-Anna"], ["Tomato-Eugenie", "Tomato-Pauline"], ["Tomato-Eugenie", "Tomato-Louise"]],
        [["Tomato-Marie",   "Tomato-Eugenie"], ["Tomato-Marie",   "Tomato-Marie"], ["Tomato-Marie",   "Tomato-Anna"], ["Tomato-Marie",   "Tomato-Pauline"], ["Tomato-Marie",   "Tomato-Louise"]],
        [["Tomato-Anna",    "Tomato-Eugenie"], ["Tomato-Anna",    "Tomato-Marie"], ["Tomato-Anna",    "Tomato-Anna"], ["Tomato-Anna",    "Tomato-Pauline"], ["Tomato-Anna",    "Tomato-Louise"]],
        [["Tomato-Pauline", "Tomato-Eugenie"], ["Tomato-Pauline", "Tomato-Marie"], ["Tomato-Pauline", "Tomato-Anna"], ["Tomato-Pauline", "Tomato-Pauline"], ["Tomato-Pauline", "Tomato-Louise"]],
        [["Tomato-Louise",  "Tomato-Eugenie"], ["Tomato-Louise",  "Tomato-Marie"], ["Tomato-Louise",  "Tomato-Anna"], ["Tomato-Louise",  "Tomato-Pauline"], ["Tomato-Louise",  "Tomato-Louise"]],
      ], [
        [[0.2, 0.2], [0.2, 0.2], [0.2, 0.2], [0.2, 0.2], [0.2, 0.2]],
        [[0.2, 0.2], [0.2, 0.2], [0.2, 0.2], [0.2, 0.2], [0.2, 0.2]],
        [[0.2, 0.2], [0.2, 0.2], [0.2, 0.2], [0.2, 0.2], [0.2, 0.2]],
        [[0.2, 0.2], [0.2, 0.2], [0.2, 0.2], [0.2, 0.2], [0.2, 0.2]],
        [[0.2, 0.2], [0.2, 0.2], [0.2, 0.2], [0.2, 0.2], [0.2, 0.2]],
      ]

      ## Second Generational Data
      second_gen_names         = second_generation[0]
      second_gen_probabilities = second_generation[1]

      ## Third Generational Data
      third_gen_names_fb         = third_generation_first_branch[0]
      third_gen_probabilities_fb = third_generation_first_branch[1]

      third_gen_names_sb         = third_generation_second_branch[0]
      third_gen_probabilities_sb = third_generation_second_branch[1]

      what_generation = [0, 1]

      choose_generation = what_generation.sample

      # Chooses a name based on a random lineage from Hemato-Tomato.
      if    0 == choose_generation
        ### Character Selection
        row_options = [0, 1, 2]]
        col_options = [0, 1, 2]
        arr_options = [0, 1]

        cur_row = row_options.sample
        cur_col = col_options.sample
        cur_arr = arr_options.sample

        $player_name == second_gen_names[cur_row][cur_col][cur_arr]
      elsif 1 == choose_generation
        ### Character Selection
        row_options = [0, 1, 2, 3, 4]
        col_options = [0, 1, 2, 3, 4]
        arr_options = [0, 1]

        cur_row = row_options.sample
        cur_col = col_options.sample
        cur_arr = arr_options.sample

        what_branch = [0, 1]

        chosen_branch = what_branch.sample

        if    chosen_branch == 0
          $player_name == third_gen_names_fb[cur_row][cur_col][cur_arr]
        elsif chosen_branch == 1
          $player_name == third_gen_names_sb[cur_row][cur_col][cur_arr]
        else
          $player_name == third_gen_names_fb[cur_row][cur_col][cur_arr]
        end
      else
        $player_name == second_gen_names[cur_row][cur_col][cur_arr]
      end
    end

    def self.ehena_marie
      ### Character Selection
      row_options = [0, 1]
      col_options = [0, 1]
      arr_options = [0, 1]

      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample

      ## Theoretical third generational branch.
      third_generation_theoretical = [
        [["Tomato Anna-Marie",       "Tomato Anna-Marie"], ["Tomato Anna-Marie",    "Tomato Annette-Marie"]],
        [["Tomato Annette-Marie", "Tomato Annette-Marie"], ["Tomato Annette-Marie", "Tomato Annette-Marie"]],
      ], [
        [[0.5, 0.5], [0.5, 0.5]],
        [[0.5, 0.5], [0.5, 0.5]],
      ]

      ## Third Generational Data
      third_gen_names_th         = third_generation_theoretical[0]
      third_gen_probabilities_th = third_generation_theoratical[1]
    end

    def self.choose_name
      context_node = [
        "United States",
        "Guillotine Dynasty",
        "They are the American family that inherited the job of using the guillotine from the French dynasty of executioners.",
        "1793-1981", "2017-2045" ]

      # Confirmed first generation.
      first_generation = [
        [["Hemato-Tomato", "Hemato-Tomato"], ["Hemato-Tomato",   "Ehena-Marie"]],
        [["Ehena-Marie",     "Ehena-Marie"], ["Ehena-Marie",   "Hemato-Tomato"]],
      ], [
        [[0.5, 0.5], [0.5, 0.5]],
        [[0.5, 0.5], [0.5, 0.5]],
      ]

      ## Context Data
      location          = context_node[0]
      occupation        = context_node[1]
      job_description   = context_node[2]
      previous_activity = context_node[3]
      current_activity  = context_node[4]

      puts "  The curent location of #{occupation} is the #{location}. #{job_description} The previous family they inherited from operated between #{previous_activity}. The current #{occupation} operated in the years #{current_activity}."

      ## First Generational Data
      first_gen_names         = first_generation[0]
      first_gen_probabilities = first_generation[1]

      ### Character Selection
      row_options = [0, 1]
      col_options = [0, 1]
      arr_options = [0, 1]

      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample

      first_gen_name        = first_gen_names[cur_row][cur_col][cur_arr]
      first_gen_probability = first_gen_probabilities[cur_row][cur_col][cur_arr]

      print " You start your journey as: #{first_gen_name}. "

      if    first_gen_name == "Hemato-Tomato"; puts " Your girlfriend had been Ehena-Marie, who was executed by guillotine. [ #{first_gen_name}, #{first_gen_probability} ]"

        hemato_tomato
      elsif first_gen_name ==   "Ehena-Marie"; puts " Your lover had been Hemato-Tomato, and the guillotine blade drips with blood from your beheading. [ #{first_gen_name}, #{first_gen_probability} ]"

        Bequest::LineageSelection.ehena_marie
      else
        Bequest::LineageSelection.hemato_tomato
      end
    end
  end
end
