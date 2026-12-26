def proximity_de_medusahoseki(a, b)
  maximum_distance     = b
  distance_probability = a
  
  calculation = maximum_distance - ( maximum_distance * distance_probability )
  calculation = calculation.round
  
  "Distance from Medusahoseki: #{calculation}"
end

def proximity_de_nemedusahoseki(a, b)
  maximum_distance     = b
  distance_probability = 1 - a
  
  calculation = maximum_distance - ( maximum_distance * distance_probability )
  calculation = calculation.round
  
  "Distance from Nemedusahoseki ( Salamander Riding Goat ): #{calculation}"
end

def proximity_de_memorie(a)
  year_period = 12
  
  calculation = 12 - ( 12 * a )
  calculation = calculation.round
  
  "this memory was from a prior #{calculation} year period"
end

def mperiod_sprox(a, b)
  "#{a} over #{b}"
end

def chart_percentages(real_percentage, percentage_a, percentage_b)
  a = 320 * ( 100 * ( percentage_a - ( 1 - percentage_a ) ) )
  b = 240 * ( 100 * ( percentage_b - ( 1 - percentage_b ) ) )

  a = a % 320
  b = b % 240
  
  a = a.round.to_i
  b = b.round.to_i
  
  if a == 0
    a = a + 1
  end
  
  if b == 0
    b = b + 1
  end
  
  thresholding(real_percentage, a, b)
end

def convert_from_piano_to_percent(fake_percent, map_x, map_y)
  #require "Medusahoseki"

  # if number is 0.eaaaaf, convert to real percent
  real_percent = fake_percent.tr ".cdefgab", ".0123456"
  real_percent = real_percent.to_f
  
  # map real percent to medusa threshold
  puts mperiod_sprox(proximity_de_medusahoseki(150, real_percent), proximity_de_memorie(real_percent))
  puts mperiod_sprox(proximity_de_nemedusahoseki(150, real_percent), proximity_de_memorie(real_percent))
  
  # map real percent to cognitive threshold
  thresholding(real_percent, map_y, map_y)

  # from percentages
  #chart_percentages(real_percent, map_x, map_y)
end

## That time
def self.sore_float(condition)
  if condition
    yield
    
    return true
  end
  
  false
end

def self.shikashi_float(already_done, condition)
  return true if already_done
  
  if condition
    yield
    
    return true
  end
end

def self.sonota_float(already_done)
  yield unless already_done
  
  unless already_done
    #if defined?($otherwise)
      #puts "#{$otherwise_not[0]} is 'THAT'"
      #puts "#{$otherwise_not[1]} is 'WHAT'"
    #end
  end
end

## A place of many rivers flowing together.
def self.matawa_float(already_done)
  yield unless already_done
  
  unless already_done
    puts "It's not currently known what would happen otherwise."
    
    #if defined?($otherwise)
      #puts "#{$otherwise_not[0]} is 'THAT'"
      #puts "#{$otherwise_not[1]} is 'WHAT'"
    #end
  end
end

def growth_rate(percentage_cold, percentage_hot, active_interferance, total_runs)
  require "NeoPathfinding"

  action_percents = [ percentage_cold, percentage_hot,
                      active_interferance ]
  
  session_versions = [:cold_weather, :hot_weather, :intercepted]
  
  # G is equal to the amount of total runs           
  g = total_runs
  
  cold_weather_actions = action_percents[0], session_versions[0]
  hot_weather_actions  = action_percents[1], session_versions[1]
  intercepted_runs     = action_percents[2], session_versions[2]
  
  #puts session_versions[0].class
  
  cold_weather_rate = cold_weather_actions[0] / total_runs
  hot_weather_rate  = hot_weather_actions[0] / total_runs
  intercepted_rate  = intercepted_runs[0] / total_runs
  
  ## How many intercepted cold and hot?
  intercepted_cold = cold_weather_rate * intercepted_rate
  intercepted_hot  = hot_weather_rate  * intercepted_rate
  
  puts "\nSTANDARD REPORTS"
  2.times do
    get_statistics(session_versions[0],      "The cold weather actions is #{cold_weather_actions}",
                   session_versions[1],         "The hot weather actions is #{hot_weather_actions}",
                   session_versions[2],       "The intercepted rate is #{intercepted_rate}")
                   
                   dynamic_reward_allocation
  end

  previous_rates = [
    [ :hot_weather,            "The hot weather actions is [#{hot_weather_rate}, :hot_weather]", 0.001125127 ],
    [ :cold_weather,         "The cold weather actions is [#{hot_weather_rate}, :cold_weather]", 0.041326975 ],
    [ :intercepted,  "The intercepted actions is [#{intercepted_rate} :#{session_versions[2]}]", 0.094873680 ],
  ]

  hot_weather  = previous_rates[0][0], previous_rates[0][1], previous_rates[0][2]
  cold_weather = previous_rates[1][0], previous_rates[1][1], previous_rates[1][2]
  intercepted  = previous_rates[2][0], previous_rates[2][1], previous_rates[2][2]

  ideal_cold        = cold_weather[2] * $current_probability
  ideal_hot         = hot_weather[2] * $current_probability
  ideal_intercepted = intercepted[2] * $current_probability

  puts "\nTEMPERATURE VARIATION"
  ## Cold Status Report
  status_report = sore_float(ideal_cold > 0.8) do
    puts "Highly Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
  end

  status_report = shikashi_float(status_report, ideal_cold < 0.2) do
    puts "Marginal Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
  end

  status_report = matawa_float(status_report) do
    puts "Middling Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
  end

  ## Hot Status Report
  status_report = sore_float(ideal_hot > 0.8) do
    puts "Highly Variation"
    chart_percentages(ideal_cold, 12, 12)
  
    puts mperiod_sprox(proximity_de_medusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
  end

  status_report = shikashi_float(status_report, ideal_hot < 0.2) do
    puts "Marginal Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
  end

  status_report = matawa_float(status_report) do
    puts "Middling Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
  end

  ## Interception Status Report
  status_report = sore_float(ideal_intercepted > 0.8) do
    puts "Highly Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
  end

  status_report = shikashi_float(status_report, ideal_intercepted < 0.2) do
    puts "Marginal Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
  end

  status_report = matawa_float(status_report) do
    puts "Middling Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
  end
  
  puts "\nINTERCEPTION VARIATIONS"
  ideal_cold_interception = ( cold_weather[2] * intercepted[2] ) * $current_probability
  ideal_hot_interception  = ( hot_weather[2]  * intercepted[2] ) * $current_probability
  standard_interception   = intercepted[2] * $current_probability

  ## Cold Interception
  status_report = sore_float(ideal_cold_interception > 0.8) do
    puts "Highly Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, ideal_cold_interception), proximity_de_memorie(ideal_cold_interception))
  end

  status_report = shikashi_float(status_report, ideal_cold_interception < 0.2) do
    puts "Marginal Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, ideal_cold_interception), proximity_de_memorie(ideal_cold_interception))
  end

  status_report = matawa_float(status_report) do
    puts "Middling Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, ideal_cold_interception), proximity_de_memorie(ideal_cold_interception))
  end
  
  ## Hot Interception
  status_report = sore_float(ideal_hot_interception > 0.8) do
    puts "Highly Variation"
    chart_percentages(ideal_cold, 12, 12)
    
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, ideal_hot_interception), proximity_de_memorie(ideal_hot_interception))
  end

  status_report = shikashi_float(status_report, ideal_hot_interception < 0.2) do
    puts "Marginal Variation"
    chart_percentages(ideal_cold, 12, 12)
    
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, ideal_hot_interception), proximity_de_memorie(ideal_hot_interception))
  end

  status_report = matawa_float(status_report) do
    puts "Middling Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_nemedusahoseki(150, ideal_hot_interception), proximity_de_memorie(ideal_hot_interception))
  end

  ## Standard Interception
  status_report = sore_float(ideal_hot_interception > 0.8) do
    puts "Highly Variation"
    chart_percentages(ideal_cold, 12, 12)
      
    puts mperiod_sprox(proximity_de_medusahoseki(150, ideal_cold_interception), proximity_de_memorie(ideal_cold_interception))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, ideal_hot_interception), proximity_de_memorie(ideal_hot_interception))
  end

  status_report = shikashi_float(status_report, ideal_hot_interception < 0.2) do
    puts "Marginal Variation"
    chart_percentages(ideal_cold, 12, 12)
    
    puts mperiod_sprox(proximity_de_medusahoseki(150, ideal_cold_interception), proximity_de_memorie(ideal_cold_interception))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, ideal_hot_interception), proximity_de_memorie(ideal_hot_interception))
  end

  status_report = matawa_float(status_report) do
    puts "Middling Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, ideal_cold_interception), proximity_de_memorie(ideal_cold_interception))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, ideal_hot_interception), proximity_de_memorie(ideal_hot_interception))
  end
end

def bunesekinurosyweboqos(percentage_cold, percentage_hot, active_interferance, total_runs)
  require "NeoPathfinding"

  action_percents = [ percentage_cold, percentage_hot,
                      active_interferance ]
  
  session_versions = [:cold_weather, :hot_weather, :intercepted]
  
  # G is equal to the amount of total runs           
  g = total_runs
  
  cold_weather_actions = action_percents[0], session_versions[0]
  hot_weather_actions  = action_percents[1], session_versions[1]
  intercepted_runs     = action_percents[2], session_versions[2]
  
  #puts session_versions[0].class
  
  cold_weather_rate = cold_weather_actions[0] / total_runs
  hot_weather_rate  = hot_weather_actions[0] / total_runs
  intercepted_rate  = intercepted_runs[0] / total_runs
  
  ## How many intercepted cold and hot?
  intercepted_cold = cold_weather_rate * intercepted_rate
  intercepted_hot  = hot_weather_rate  * intercepted_rate
  
  puts "\nSTANDARD REPORTS"
  2.times do
    get_statistics(session_versions[0],      "The cold weather actions is #{cold_weather_actions}",
                   session_versions[1],         "The hot weather actions is #{hot_weather_actions}",
                   session_versions[2],       "The intercepted rate is #{intercepted_rate}")
                   
                   dynamic_reward_allocation
  end

  previous_rates = [
    [ :hot_weather,            "The hot weather actions is [#{hot_weather_rate}, :hot_weather]", 0.001125127 ],
    [ :cold_weather,         "The cold weather actions is [#{hot_weather_rate}, :cold_weather]", 0.041326975 ],
    [ :intercepted,  "The intercepted actions is [#{intercepted_rate} :#{session_versions[2]}]", 0.094873680 ],
  ]

  hot_weather  = previous_rates[0][0], previous_rates[0][1], previous_rates[0][2]
  cold_weather = previous_rates[1][0], previous_rates[1][1], previous_rates[1][2]
  intercepted  = previous_rates[2][0], previous_rates[2][1], previous_rates[2][2]

  ideal_cold        = cold_weather[2] * $current_probability
  ideal_hot         = hot_weather[2] * $current_probability
  ideal_intercepted = intercepted[2] * $current_probability

  puts "\nTEMPERATURE VARIATION"
  ## Cold Status Report
  status_report = sore_float(ideal_cold > 0.8) do
    puts "Highly Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
  end

  status_report = shikashi_float(status_report, ideal_cold < 0.2) do
    puts "Marginal Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
  end

  status_report = matawa_float(status_report) do
    puts "Middling Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
  end

  ## Hot Status Report
  status_report = sore_float(ideal_hot > 0.8) do
    puts "Highly Variation"
    chart_percentages(ideal_cold, 12, 12)
  
    puts mperiod_sprox(proximity_de_medusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
  end

  status_report = shikashi_float(status_report, ideal_hot < 0.2) do
    puts "Marginal Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
  end

  status_report = matawa_float(status_report) do
    puts "Middling Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
  end

  ## Interception Status Report
  status_report = sore_float(ideal_intercepted > 0.8) do
    puts "Highly Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
  end

  status_report = shikashi_float(status_report, ideal_intercepted < 0.2) do
    puts "Marginal Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
  end

  status_report = matawa_float(status_report) do
    puts "Middling Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, $current_probability), proximity_de_memorie($current_probability))
  end
  
  puts "\nINTERCEPTION VARIATIONS"
  ideal_cold_interception = ( cold_weather[2] * intercepted[2] ) * $current_probability
  ideal_hot_interception  = ( hot_weather[2]  * intercepted[2] ) * $current_probability
  standard_interception   = intercepted[2] * $current_probability

  ## Cold Interception
  status_report = sore_float(ideal_cold_interception > 0.8) do
    puts "Highly Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, ideal_cold_interception), proximity_de_memorie(ideal_cold_interception))
  end

  status_report = shikashi_float(status_report, ideal_cold_interception < 0.2) do
    puts "Marginal Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, ideal_cold_interception), proximity_de_memorie(ideal_cold_interception))
  end

  status_report = matawa_float(status_report) do
    puts "Middling Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, ideal_cold_interception), proximity_de_memorie(ideal_cold_interception))
  end
  
  ## Hot Interception
  status_report = sore_float(ideal_hot_interception > 0.8) do
    puts "Highly Variation"
    chart_percentages(ideal_cold, 12, 12)
    
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, ideal_hot_interception), proximity_de_memorie(ideal_hot_interception))
  end

  status_report = shikashi_float(status_report, ideal_hot_interception < 0.2) do
    puts "Marginal Variation"
    chart_percentages(ideal_cold, 12, 12)
    
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, ideal_hot_interception), proximity_de_memorie(ideal_hot_interception))
  end

  status_report = matawa_float(status_report) do
    puts "Middling Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_nemedusahoseki(150, ideal_hot_interception), proximity_de_memorie(ideal_hot_interception))
  end

  ## Standard Interception
  status_report = sore_float(ideal_hot_interception > 0.8) do
    puts "Highly Variation"
    chart_percentages(ideal_cold, 12, 12)
      
    puts mperiod_sprox(proximity_de_medusahoseki(150, ideal_cold_interception), proximity_de_memorie(ideal_cold_interception))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, ideal_hot_interception), proximity_de_memorie(ideal_hot_interception))
  end

  status_report = shikashi_float(status_report, ideal_hot_interception < 0.2) do
    puts "Marginal Variation"
    chart_percentages(ideal_cold, 12, 12)
    
    puts mperiod_sprox(proximity_de_medusahoseki(150, ideal_cold_interception), proximity_de_memorie(ideal_cold_interception))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, ideal_hot_interception), proximity_de_memorie(ideal_hot_interception))
  end

  status_report = matawa_float(status_report) do
    puts "Middling Variation"
    chart_percentages(ideal_cold, 12, 12)

    puts mperiod_sprox(proximity_de_medusahoseki(150, ideal_cold_interception), proximity_de_memorie(ideal_cold_interception))
    puts mperiod_sprox(proximity_de_nemedusahoseki(150, ideal_hot_interception), proximity_de_memorie(ideal_hot_interception))
  end
end

growth_rate(0.834403081, 0.165596919, 0.026495507, 25)
