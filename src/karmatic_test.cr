class BetaNarrativeElements
  def self.check_positive(pkarma)
    if    pkarma >= 80
      puts "Pos Karma: #{pkarma} So saintly it's suspicious."
    elsif pkarma <= 20
      puts "Pos Karma: #{pkarma} Mind your positive karma."
    else
      puts "Pos Karma: #{pkarma}"
    end
  end

  def self.check_negative(nkarma)
    if    nkarma >= 80
      puts "Neg Karma: #{pkarma} What have you possibly done?."
    elsif nkarma <= 20
      puts "Neg Karma: #{pkarma} Good things will happen to you."
    else
      puts "Neg Karma: #{pkarma}"
    end
  end

  def self.karmatic(pkarma, nkarma)
    # Resets the karmatic balance
    if pkarma > 9 || pkarma < 0
      pkarma = 0
    end

    if nkarma > 9 || nkarma < 0
      nkarma = 0
    end

    # Compares karmatic ratios
    if pkarma < 0
      nkarma = nkarma + 1

      puts "Pos Karma: #{pkarma}"
    else
      puts "Pos Karma: #{pkarma}"

      pkarma = pkarma + 1
    end

    if nkarma < 0
      pkarma = pkarma + 1

      puts "Neg Karma: #{nkarma}"
    else
      puts "Neg Karma: #{nkarma}"

      nkarma = nkarma + 1
    end

    ## Autonomous chooses player karma.
    pk = :pkarma
    nk = :nkarma

    karma_test = [
      [[pk, pk],
       [pk, nk]],

      [[nk, pk],
       [nk, nk]],
    ]

    row_options = [0, 1]
    col_options = [0, 1]
    arr_options = [0, 1]

    cur_row = row_options.sample
    cur_col = col_options.sample
    cur_arr = arr_options.sample

    karma_result = karma_test[cur_row][cur_col][cur_arr]

    if karma_result == pk
      pkarma = pkarma + 1
    else
      nkarma = nkarma + 1
    end

    BetaNarrativeElements.check_positive(pkarma)
    BetaNarrativeElements.check_negative(pkarma)
  end
end
