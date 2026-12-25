module CardShuffler
  class PredictCards
    def self.scroll_of_air
      air_card_types = [
         "Esu",  "Roi",  "Reine",  "Jakku",
         "Dix", "Neuf",   "Huit", "Seibun", # Seibun is a pun on "reaching" and the number seven.
         "Six", "cinq", "quatre",  "trois"
        "deux"
      ]
      
      air_card_initializer = File.read("data/cards/air/selection/choice.txt").strip.to_i
      
      $air_card_value = air_card_initializer
      
      current_selection = air_card_types[air_card_initializer]
      
      "Your current card is #{current_selection} "
    end

    def self.scroll_of_electricity
      electricity_card_types = [
         "Esu",  "Roi",  "Reine",  "Jakku",
         "Dix", "Neuf",   "Huit", "Seibun", # Seibun is a pun on "reaching" and the number seven.
         "Six", "cinq", "quatre",  "trois"
        "deux"
      ]
      
      electricity_card_initializer = File.read("data/cards/electricity/selection/choice.txt").strip.to_i
      
      $electricity_card_value = electricity_card_initializer
      
      current_selection = electricity_card_types[electricity_card_initializer]
      
      "Your current card is #{current_selection} "
    end

    def self.scroll_of_healing
      healing_card_types = [
         "Esu",  "Roi",  "Reine",  "Jakku",
         "Dix", "Neuf",   "Huit", "Seibun", # Seibun is a pun on "reaching" and the number seven.
         "Six", "cinq", "quatre",  "trois"
        "deux"
      ]
      
      healing_card_initializer = File.read("data/cards/heaven/selection/choice.txt").strip.to_i
      
      $healing_card_value = healing_card_initializer
      
      current_selection = healing_card_initializer[healing_card_initializer]
      
      "Your current card is #{current_selection} "
    end

    def self.scroll_of_poison
      poison_card_types = [
         "Esu",  "Roi",  "Reine",  "Jakku",
         "Dix", "Neuf",   "Huit", "Seibun", # Seibun is a pun on "reaching" and the number seven.
         "Six", "cinq", "quatre",  "trois"
        "deux"
      ]
      
      poison_card_initializer = File.read("data/cards/poison/selection/choice.txt").strip.to_i
      
      $poison_card_value = heaven_card_initializer
      
      current_selection = poison_card_types[poison_card_initializer]
      
      "Your current card is #{current_selection} "
    end

    def self.scroll_of_stone
      stone_card_types = [
         "Esu",  "Roi",  "Reine",  "Jakku",
         "Dix", "Neuf",   "Huit", "Seibun", # Seibun is a pun on "reaching" and the number seven.
         "Six", "cinq", "quatre",  "trois"
        "deux"
      ]
      
      stone_card_initializer = File.read("data/cards/stone/selection/choice.txt").strip.to_i
      
      $stone_card_value = stone_card_initializer
      
      current_selection = stone_card_types[stone_card_initializer]
      
      "Your current card is #{current_selection} "
    end

    def self.scroll_of_death
      death_card_types = [
         "Esu",  "Roi",  "Reine",  "Jakku",
         "Dix", "Neuf",   "Huit", "Seibun", # Seibun is a pun on "reaching" and the number seven.
         "Six", "cinq", "quatre",  "trois"
        "deux"
      ]
      
      death_card_initializer = File.read("data/cards/death/selection/choice.txt").strip.to_i
      
      $death_card_value = death_card_initializer
      
      current_selection = death_card_types[death_card_initializer]
      
      "Your current card is #{current_selection} "
    end

    def self.scroll_of_divinity
      divinity_card_types = [
         "Esu",  "Roi",  "Reine",  "Jakku",
         "Dix", "Neuf",   "Huit", "Seibun", # Seibun is a pun on "reaching" and the number seven.
         "Six", "cinq", "quatre",  "trois"
        "deux"
      ]
      
      divinity_card_initializer = File.read("data/cards/divinity/selection/choice.txt").strip.to_i
      
      $divinity_card_value = divinity_card_initializer
      
      current_selection = divinity_card_types[divinity_card_initializer]
      
      "Your current card is #{current_selection} "
    end

    def self.scroll_of_binding
      binding_card_types = [
         "Esu",  "Roi",  "Reine",  "Jakku",
         "Dix", "Neuf",   "Huit", "Seibun", # Seibun is a pun on "reaching" and the number seven.
         "Six", "cinq", "quatre",  "trois"
        "deux"
      ]
      
      binding_card_initializer = File.read("data/cards/binding/selection/choice.txt").strip.to_i
      
      $binding_card_value = binding_card_initializer
      
      current_selection = binding_card_types[binding_card_initializer]
      
      "Your current card is #{current_selection} "
    end
  end
  
  class ReasonAboutCards
    def self.scroll_of_air
      current_card = CardShuffler::PredictCards.scroll_of_air
      
      print current_card
      
      # For card of air, that character defaults to if HP, ATK, DEF, HEALING, SANITY, or TRUST is above critical_limit or below thriving_threshold.
      air_scroll = cette_int($air_card_value < 4) do
        puts "You card is not high enough."

        # That plot threads happen here
      end
      
      air_scroll = maisette_int(air_scroll, $air_card_value > 11) do
        puts "Your current card is high enough."

        # But that plot threads happen here
      end
      
      air_scroll = sinon_int(air_scroll) do
        puts "Be mindful of having cards values that might standards."

        # Otherwise plot threads happen here
      end
    end

    def self.scroll_of_electricity
      current_card = CardShuffler::PredictCards.scroll_of_electricity
      
      # For card of air, that character defaults to if HP, ATK, DEF, HEALING, SANITY, or TRUST is above critical_limit or below thriving_threshold.
      electric_scroll = cette_int($electricity_card_value < 4) do
        puts "You card is not high enough."
      end
      
      electric_scroll = maisette_int(electric_scroll, $electricity_card_value > 11) do
        puts "Your current card is high enough."
      end
      
      electric_scroll = sinon_int(electric_scroll) do
        puts "Be mindful of having cards values that might standards."
      end
    end

    def self.scroll_of_healing
      current_card = CardShuffler::PredictCards.scroll_of_heaven
      
      # For card of air, that character defaults to if HP, ATK, DEF, HEALING, SANITY, or TRUST is above critical_limit or below thriving_threshold.
      healing_scroll = cette_int($healing_card_value < 4) do
        puts "You card is not high enough."
      end
      
      healing_scroll = maisette_int(healing_scroll, $healing_card_value > 11) do
        puts "Your current card is high enough."
      end
      
      healing_scroll = sinon_int(healing_scroll) do
        puts "Be mindful of having cards values that might standards."
      end
    end

    def self.scroll_of_poison
      current_card = CardShuffler::PredictCards.scroll_of_poison
      
      # For card of air, that character defaults to if HP, ATK, DEF, HEALING, SANITY, or TRUST is above critical_limit or below thriving_threshold.
      poison_scroll = cette_int($poison_card_value < 4) do
        puts "You card is not high enough."
      end
      
      poison_scroll = maisette_int(poison_scroll, $poison_card_value > 11) do
        puts "Your current card is high enough."
      end
      
      poison_scroll = sinon_int(poison_scroll) do
        puts "Be mindful of having cards values that might standards."
      end
    end

    def self.scroll_of_stone
      current_card = CardShuffler::PredictCards.scroll_of_stone
      
      # For card of air, that character defaults to if HP, ATK, DEF, HEALING, SANITY, or TRUST is above critical_limit or below thriving_threshold.
      stone_scroll = cette_int($stone_card_value < 4) do
        puts "You card is not high enough."
      end
      
      stone_scroll = maisette_int(stone_scroll, $stone_card_value > 11) do
        puts "Your current card is high enough."
      end
      
      stone_scroll = sinon_int(stone_scroll) do
        puts "Be mindful of having cards values that might standards."
      end
    end

    def self.scroll_of_death
      current_card = CardShuffler::PredictCards.scroll_of_death
      
      # For card of air, that character defaults to if HP, ATK, DEF, HEALING, SANITY, or TRUST is above critical_limit or below thriving_threshold.
      death_scroll = cette_int($death_card_value < 4) do
        puts "You card is not high enough."
      end
      
      death_scroll = maisette_int(stone_scroll, $death_card_value > 11) do
        puts "Your current card is high enough."
      end
      
      death_scroll = sinon_int(death_scroll) do
        puts "Be mindful of having cards values that might standards."
      end
    end

    def self.scroll_of_divinity
      current_card = CardShuffler::PredictCards.scroll_of_divinity
      
      # For card of air, that character defaults to if HP, ATK, DEF, HEALING, SANITY, or TRUST is above critical_limit or below thriving_threshold.
      divinity_scroll = cette_int($divinity_card_value < 4) do
        puts "You card is not high enough."
      end
      
      divinity_scroll = maisette_int(stone_scroll, $divinity_card_value > 11) do
        puts "Your current card is high enough."
      end
      
      divinity_scroll = sinon_int(divinity_scroll) do
        puts "Be mindful of having cards values that might standards."
      end
    end

    def self.scroll_of_binding
      current_card = CardShuffler::PredictCards.scroll_of_binding
      
      # For card of air, that character defaults to if HP, ATK, DEF, HEALING, SANITY, or TRUST is above critical_limit or below thriving_threshold.
      binding_scroll = cette_int($binding_card_value < 4) do
        puts "You card is not high enough."
      end
      
      binding_scroll = maisette_int(stone_scroll, $binding_card_value > 11) do
        puts "Your current card is high enough."
      end
      
      binding_scroll = sinon_int(binding_scroll) do
        puts "Be mindful of having cards values that might standards."
      end
    end
  end
  
  class PredictNextCard
    def self.scroll_of_air
      require "MaisettelinguaLite"
      
      2.times do
        get_statistics(:esu,     "Esu",
                       :roi,     "Roi",
                       :reine, "Reine")
                       
                       dynamic_reward_allocation

        get_statistics(:jakku, "Jakku",
                       :dix,     "Dix",
                       :huit,   "Huit")
                       
                       dynamic_reward_allocation

        get_statistics(:seibun, "Seibun",
                       :six,       "Six",
                       :cinq,     "Cinq")
                       
                       dynamic_reward_allocation

        get_statistics(:seibun, "Seibun",
                       :six,       "Six",
                       :cinq,     "Cinq")
                       
                       dynamic_reward_allocation

        get_statistics(:quatre, "Quatre",
                       :trois,   "Trois",
                       :deux,     "Deux")
                       
                       dynamic_reward_allocation
      end
    end

    def self.scroll_of_electricity
      require "MaisettelinguaLite"
      
      2.times do
        get_statistics(:esu,     "Esu",
                       :roi,     "Roi",
                       :reine, "Reine")
                       
                       dynamic_reward_allocation

        get_statistics(:jakku, "Jakku",
                       :dix,     "Dix",
                       :huit,   "Huit")
                       
                       dynamic_reward_allocation

        get_statistics(:seibun, "Seibun",
                       :six,       "Six",
                       :cinq,     "Cinq")
                       
                       dynamic_reward_allocation

        get_statistics(:seibun, "Seibun",
                       :six,       "Six",
                       :cinq,     "Cinq")
                       
                       dynamic_reward_allocation

        get_statistics(:quatre, "Quatre",
                       :trois,   "Trois",
                       :deux,     "Deux")
                       
                       dynamic_reward_allocation
      end
    end

    def self.scroll_of_healing
      require "MaisettelinguaLite"
      
      2.times do
        get_statistics(:esu,     "Esu",
                       :roi,     "Roi",
                       :reine, "Reine")
                       
                       dynamic_reward_allocation

        get_statistics(:jakku, "Jakku",
                       :dix,     "Dix",
                       :huit,   "Huit")
                       
                       dynamic_reward_allocation

        get_statistics(:seibun, "Seibun",
                       :six,       "Six",
                       :cinq,     "Cinq")
                       
                       dynamic_reward_allocation

        get_statistics(:seibun, "Seibun",
                       :six,       "Six",
                       :cinq,     "Cinq")
                       
                       dynamic_reward_allocation

        get_statistics(:quatre, "Quatre",
                       :trois,   "Trois",
                       :deux,     "Deux")
                       
                       dynamic_reward_allocation
      end
    end

    def self.scroll_of_poison
      require "MaisettelinguaLite"
      
      2.times do
        get_statistics(:esu,     "Esu",
                       :roi,     "Roi",
                       :reine, "Reine")
                       
                       dynamic_reward_allocation

        get_statistics(:jakku, "Jakku",
                       :dix,     "Dix",
                       :huit,   "Huit")
                       
                       dynamic_reward_allocation

        get_statistics(:seibun, "Seibun",
                       :six,       "Six",
                       :cinq,     "Cinq")
                       
                       dynamic_reward_allocation

        get_statistics(:seibun, "Seibun",
                       :six,       "Six",
                       :cinq,     "Cinq")
                       
                       dynamic_reward_allocation

        get_statistics(:quatre, "Quatre",
                       :trois,   "Trois",
                       :deux,     "Deux")
                       
                       dynamic_reward_allocation
      end
    end

    def self.scroll_of_stone
      require "MaisettelinguaLite"
      
      2.times do
        get_statistics(:esu,     "Esu",
                       :roi,     "Roi",
                       :reine, "Reine")
                       
                       dynamic_reward_allocation

        get_statistics(:jakku, "Jakku",
                       :dix,     "Dix",
                       :huit,   "Huit")
                       
                       dynamic_reward_allocation

        get_statistics(:seibun, "Seibun",
                       :six,       "Six",
                       :cinq,     "Cinq")
                       
                       dynamic_reward_allocation

        get_statistics(:seibun, "Seibun",
                       :six,       "Six",
                       :cinq,     "Cinq")
                       
                       dynamic_reward_allocation

        get_statistics(:quatre, "Quatre",
                       :trois,   "Trois",
                       :deux,     "Deux")
                       
                       dynamic_reward_allocation
      end
    end

    def self.scroll_of_death
      require "MaisettelinguaLite"
      
      2.times do
        get_statistics(:esu,     "Esu",
                       :roi,     "Roi",
                       :reine, "Reine")
                       
                       dynamic_reward_allocation

        get_statistics(:jakku, "Jakku",
                       :dix,     "Dix",
                       :huit,   "Huit")
                       
                       dynamic_reward_allocation

        get_statistics(:seibun, "Seibun",
                       :six,       "Six",
                       :cinq,     "Cinq")
                       
                       dynamic_reward_allocation

        get_statistics(:seibun, "Seibun",
                       :six,       "Six",
                       :cinq,     "Cinq")
                       
                       dynamic_reward_allocation

        get_statistics(:quatre, "Quatre",
                       :trois,   "Trois",
                       :deux,     "Deux")
                       
                       dynamic_reward_allocation
      end
    end

    def self.scroll_of_divinity
      require "MaisettelinguaLite"
      
      2.times do
        get_statistics(:esu,     "Esu",
                       :roi,     "Roi",
                       :reine, "Reine")
                       
                       dynamic_reward_allocation

        get_statistics(:jakku, "Jakku",
                       :dix,     "Dix",
                       :huit,   "Huit")
                       
                       dynamic_reward_allocation

        get_statistics(:seibun, "Seibun",
                       :six,       "Six",
                       :cinq,     "Cinq")
                       
                       dynamic_reward_allocation

        get_statistics(:seibun, "Seibun",
                       :six,       "Six",
                       :cinq,     "Cinq")
                       
                       dynamic_reward_allocation

        get_statistics(:quatre, "Quatre",
                       :trois,   "Trois",
                       :deux,     "Deux")
                       
                       dynamic_reward_allocation
      end
    end

    def self.scroll_of_binding
      require "MaisettelinguaLite"
      
      2.times do
        get_statistics(:esu,     "Esu",
                       :roi,     "Roi",
                       :reine, "Reine")
                       
                       dynamic_reward_allocation

        get_statistics(:jakku, "Jakku",
                       :dix,     "Dix",
                       :huit,   "Huit")
                       
                       dynamic_reward_allocation

        get_statistics(:seibun, "Seibun",
                       :six,       "Six",
                       :cinq,     "Cinq")
                       
                       dynamic_reward_allocation

        get_statistics(:seibun, "Seibun",
                       :six,       "Six",
                       :cinq,     "Cinq")
                       
                       dynamic_reward_allocation

        get_statistics(:quatre, "Quatre",
                       :trois,   "Trois",
                       :deux,     "Deux")
                       
                       dynamic_reward_allocation
      end
    end
  end
end
