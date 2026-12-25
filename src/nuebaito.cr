macro define_module_group(top_module, submodule, class_name, method_name, content)
  module {{top_module}}
    module {{submodule}}
      class {{class_name}}
        def {{method_name}}
          {{content}}
        end
      end
    end
  end
end

module NibaitoBajongestion
  class Bajoneuf
    def self.create_repo(repo_name, main_name, branch_directory, update_folder)
      system("mkdir #{repo_name}; cd #{repo_name}; touch #{main_name}; mkdir #{branch_directory}; mkdir #{update_folder}")
    end
  end

  ############################################################################################
  #                                       Main Timeline                                      #
  ############################################################################################
  # This allows the developer to create the first primary directories for their repository.  #
  ############################################################################################
  class CourantAnnuaire
    def self.create_directory(dir_name)
      system("mkdir #{dir_name}; cd #{dir_name}")
    end

    def self.create_file(dir_name, file_name, initial_contents)
      system("cd #{dir_name}; echo #{initial_contents} > #{file_name}")
    end

    def self.create_repo_courant(dir_name, file_name, initial_contents)
      puts "Creating initial directory."
      NibaitoBajongestion::CourantAnnuaire.create_directory(dir_name)

      puts "Creating initial main."
      NibaitoBajongestion::CourantAnnuaire.create_file(dir_name, file_name, initial_contents)
    end
  end

  ############################################################################################
  #                                        Bifurcation                                       #
  ############################################################################################
  # This allows ones to bifurcate branches away from the primary or main branch in order to  #
  # test out new features that are not yet ready to be intigrated.                           #
  ############################################################################################
  class Biferquer
    def self.create_branch(dir_name)
      system("mkdir #{dir_name}; cd #{dir_name}")
    end

    def self.create_initial_main(dir_name, file_name, initial_contents)
      system("cd #{dir_name}; echo #{initial_contents} > #{file_name}")
    end

    def self.create_branch_repo(dir_name, file_name, initial_contents)
      puts "Creating initial directory."
      NibaitoBajongestion::Biferquer.create_branch(dir_name)

      puts "Creating initial main."
      NibaitoBajongestion::Biferquer.create_initial_main(dir_name, file_name, initial_contents)
    end

    def self.copy_branch(branch_file, destination)
      system("cp #{branch_file} #{destination}")
    end

    def self.archive_branch(archive_name, branch_name, update_dir)
      system("tar -czf #{archive_name}.tar.gz #{branch_name}; cp #{archive_name}.tar.gz #{update_dir}")
    end
  end

  ############################################################################################
  #                                      Stigma Intervals                                    #
  ############################################################################################
  # This functions as a way to keep track of bugs and bad code in the form of stigmatic      #
  # timelines, such as if a particular kind of matrice is broken. Fixed stigmas can return   #
  # back to the standard revisions branch.                                                   #
  ############################################################################################
  class Tabuma
    def self.create_timeline(*args)
      timeline_name, dirname, filename, file_content = args

      system("cd taboos; mkdir #{timeline_name}; cd #{timeline_name}; mkdir #{dirname}; cd #{dirname}; echo #{file_content} > #{filename}")
    end

    def self.copy_taboo(taboo_file, destination)
      system("cp #{taboo_file} #{destination}")
    end

    def self.archive_taboo(taboo_name, taboo_branch, taboo_update)
      system("tar -czf #{taboo_name}.tar.gz #{taboo_branch}; cp #{taboo_name}.tar.gz #{update_dir}")
    end
  end

  ############################################################################################
  #                                       Exclusion Rules                                    #
  ############################################################################################
  # These are exclusion rules that allow you to migrate files based on whether the design is #
  # contains some ambiguities ( lack of clarity ), has broken features, or contains some     #
  # some personal information, so you dont self-dossier.                                     #
  ############################################################################################
  class Tabuvagu
    def self.copy_ambiguous(ambiguous_file, destination)
      system("cp #{ambiguous_file} #{destination}")
    end

    def self.check_file(ambiguous_file, destination)
      if ambiguous_file.exists?
        NibaitoBajongestion::Tabuvagu.copy_ambiguous(ambiguous_file, destination)
      else
        puts "Erreur: Cette #{ambiguous_file} avour ne realite pas."
      end
    end
  end

  class Norovagu
    def self.copy_broken_feature(broken_feature, destination)
      system("cp #{broken_feature} #{destination}")
    end

    def self.check_file(broken_feature, destination)
      if broken_feature.exists?
        NibaitoBajongestion::Tabuvagu.copy_broken_feature(broken_feature, destination)
      else
        puts "Erreur: Cette #{broken_feature} avour ne realite pas."
      end
    end
  end

  class Omevague
    def self.copy_dossier(personal_information, destination)
      system("cp #{personal_information} #{destination}")
    end

    def self.check_file(personal_information, destination)
      if personal_information.exists?
        NibaitoBajongestion::Tabuvagu.copy_dossier(personal_information, destination)
      else
        puts "Erreur: Cette #{personal_information} avour ne realite pas."
      end
    end
  end
end

class LegacyDSL
  macro define_method(name, content)
    def {{name}}
      {{content}}
    end
  end

  define_method self.enc(input), print input
  define_method self.enclg(input), puts input

  ## Negation Logic
  define_method self.ne(first_noun, second_noun), LegacyDSL.enc("Ne #{first_noun} ou #{second_noun}, ")
  define_method self.mais(third_noun), LegacyDSL.enclg("mais c est #{third_noun}.")

  ## Contrastif
  define_method      self.cette(noun, color), LegacyDSL.enc("Cette #{noun} est #{color}. ")
  define_method   self.maisette(noun, color), LegacyDSL.enc("Maisette #{noun} est #{color}. ")
  define_method self.sinon(noun, c1, c2, c3), LegacyDSL.enclg("Sinon cette #{noun} n est #{c1} ou #{c2}, mais c est #{c3}.")

  ## Basic Grammar
  define_method self.osv(o, s, v), "(osv #{o} #{s} #{v})"
  define_method self.sov(s, o, v), "(sov #{s} #{o} #{v})"
  define_method self.vos(v, o, s), "(vos #{v} #{o} #{s})"

  ## Uncertain Use
  define_method self.vso(v, o, s), "(vso #{v} #{s} #{o})"

  ## Lists
  define_method self.liste(*indices), indices

  ## Specialized Types
  define_method self.pgramo(o, s, v), "(obf #{o}, #{s}, #{v})"
  define_method self.ntupeo(o, s, v), "(obf #{o}, #{s}, #{v})"
  define_method self.pgrams(s, o, v), "(suf #{s}, #{o}, #{v})"
  define_method self.ntupes(s, o, v), "(suf #{s}, #{o}, #{v})"
  define_method self.pgramv(v, o, s), "(vof #{v}, #{o}, #{s})"
  define_method self.ntupev(v, o, s), "(vof #{v}, #{o}, #{s})"

  ## Matrice
  define_method self.matrice(a, b, c), [[[a, a, a], [a, a, b], [a, a, c]], [[b, b, a], [b, b, b], [b, b, c]], [[c, c, a], [c, c, b], [c, c, c]]]
  
  ### Selectors
  define_method self.row(a, b, c), [a, b, c].sample
  define_method self.col(a, b, c), [a, b, c].sample
  define_method self.arr(a, b, c), [a, b, c].sample

  ## Liminal Selector
  define_method self.lim(a, b), [a, b].sample

  ## Basic Math
  define_method self.add(fn, sn), LegacyDSL.enclg(fn + sn)
  define_method self.sub(fn, sn), LegacyDSL.enclg(fn - sn)
  define_method self.div(fn, sn), LegacyDSL.enclg(fn / sn)
  define_method self.mul(fn, sn), LegacyDSL.enclg(fn * sn)
  define_method self.mod(fn, sn), LegacyDSL.enclg(fn % sn)

  ## Complex Math
  define_method self.expo(fn, sn), LegacyDSL.enclg(fn ** sn)
  define_method self.gcb(bit_size), LegacyDSL.enclg(bit_size)
  define_method self.gcc(bit_size, channel_count), LegacyDSL.enclg((bit_size ** 2) * channel_count)

  ### Convert probability to odds
  define_method self.cvo(probability, from_one), LegacyDSL.enclg(LegacyDSL.div(from_one, probability))

  ## Player Mechanics
  define_method self.plure(player, enemy_name), LegacyDSL.enclg("#{player} has lured #{enemy_name} in their direction.")
  define_method self.pstun(player, enemy_name), LegacyDSL.enclg("#{player} has stunned #{enemy_name} temporarily.")
  define_method self.ptrap(player, enemy_name, location), LegacyDSL.enclg("#{player} has trapped #{enemy_name} in #{location}.")

  ## Gribatomaton Mechanics
  define_method self.plure(gribatoma, enemy_name), LegacyDSL.enclg("#{gribatoma} has lured #{enemy_name} in their direction.")
  define_method self.pstun(gribatoma, enemy_name), LegacyDSL.enclg("#{gribatoma} has stunned #{enemy_name} temporarily.")
  define_method self.ptrap(gribatoma, enemy_name, location), LegacyDSL.enclg("#{gribatoma} has trapped #{enemy_name} in #{location}.")

  ## Enemy Mechanics
  define_method self.plure(enemy_name, player), LegacyDSL.enclg("#{enemy_name} has lured #{player} in their direction.")
  define_method self.pstun(enemy_name, player), LegacyDSL.enclg("#{enemy_name} has stunned #{player} temporarily.")
  define_method self.ptrap(enemy_name, player, location), LegacyDSL.enclg("#{enemy_name} has trapped #{player} in #{location}.")

  ## Phoneme Color
  define_method self.phoneme_color(r, g, b), "\e[38;2;#{r};#{g};#{b}"
  define_method self.mpxg(string, color),         "#{color}#{string}"

  ## Number Color
  define_method self.num_color(r, g, b), "\e[38;2;#{r};#{g};#{b}"
  define_method self.mpxn(string, color),     "#{color}#{string}"

  # Create affichage tete haute
  def self.cath(symbol, description, offset)
    probabilities = [
      [[0.125, 0.125, 0.125],
       [0.125, 0.125, 0.375],
       [0.125, 0.125, 0.600]],

      [[0.375, 0.375, 0.125],
       [0.375, 0.375, 0.375],
       [0.375, 0.375, 0.600]],

      [[0.600, 0.600, 0.125],
       [0.600, 0.600, 0.375],
       [0.600, 0.600, 0.600]],
    ]

    row_options = [0, 1, 2]
    col_options = [0, 1, 2]
    arr_options = [0, 1, 2]

    cur_row = row_options.sample
    cur_col = col_options.sample
    cur_arr = arr_options.sample

    current_probability = probabilities[cur_row][cur_col][cur_arr] * offset

    current_information = [symbol, description, current_probability]

    print current_information[0]
    print " "
    print current_information[1]
    print " "
    print current_information[2]
    puts
  end
end
#################################################################################
#                           Atoll Of Damnation Cemetary                         #
#################################################################################
# Atoll De Encaved Cimitiere - "Chemin De Hemetsu", Chemihemetsu. A sinking     #
# island that had once been larger that is known to sink faster in the center   #
# of the atoll. Urban legend has it it was used to enterre execution victims    #
# beheaded by the sword, with war prisoner corpses causing the island to        #
# gradually sink.                                                               #
#################################################################################
def wave_data(wl, wh, wp) # length, height, period
  if wl.nil? || wh.nil? || wp.nil?
    "Erreur: Il y n est wl, wh, ou wp."

    abort
  else
    "The wave lasted for a period of #{wp}, at a wave length of #{wl} at height of #{wh}."
  end
end

def waterlight_data(ph, pd, ps)
  if ph.nil? || pd.nil? || ps.nil?
    "Erreur: Il y n est wl, wh, ou wp."

    abort
  else
    "The waterlight has a pole hieght of #{ph}, a pole dpeth of #{pd}, and a stability of #{ps}."
  end
end

def raiteau(*args)
  wavelength, height, period,
  pole_height, pole_depth, pole_stability = args

  pole_stability = pole_stability.tr ")", ""

  waterlight_info = [wave_data(wavelength, height, period), waterlight_data(pole_height, pole_depth, pole_stability)]

  Obelisk::DataRecycling.obelisk(waterlight_info[0])
  Obelisk::DataRecycling.obelisk(waterlight_info[1])
end

def cemetary_metrics(y, x)
  y = y.to_i
  x = x.to_i

  if y.nil? || x.nil?
    puts "Erreur: Il y n est y ou x."

    abort
  else
    y * x
  end
end

def cavern_metrics(y, x)
  if ph.nil? || pd.nil? || ps.nil?
    puts "Erreur: Il y n est y ou x."

    abort
  else
    y * x
  end
end

def atoll(*args)
  cemetary_y, cemetary_x, cemetary_d,
  cavern_y, cavern_x, cavern_d = args

  if cemetary_y.nil?
    puts "Erreur: Il y n est [cemetary Y]"

    abort
  end

  if cemetary_x.nil?
    puts "Erreur: Il y n est [cemetary X]"

    abort
  end

  if cemetary_d.nil?
    puts "Erreur: Il y n est [cemetary Z]"

    abort
  end

  if cavern_y.nil?
    puts "Erreur: Il y n est [cavern Y]"

    abort
  end

  if cavern_x.nil?
    puts "Erreur: Il y n est [cavern X]"

    abort
  end

  if cavern_d.nil?
    puts "Erreur: Il y n est [cavern Z]"

    abort
  end

  cavern_d = cavern_d.tr ")", ""

  cemetary_dance = ["Cemetary is #{cemetary_y} by #{cemetary_x} or #{cemetary_metrics(cemetary_y, cemetary_x)} at depth #{cemetary_d}",
                    "Cavern is #{cavern_y} by #{cavern_x} or #{cemetary_metrics(cavern_y, cavern_x)} at depth #{cavern_d}"]

  Obelisk::DataRecycling.obelisk(cemetary_dance[0])
  Obelisk::DataRecycling.obelisk(cemetary_dance[1])
end

def ground_radar(y, x, z, *kwargs)
  if y.nil? || x.nil? || z.nil? || kwargs.nil?
    "Erreur: Il y n est y, x, z, ou kwargs."

    abort
  else
    features = kwargs

    size_limit = features.size
    index = 0

    size_limit.times do
      selected_feature = features[index]

      puts "#{selected_feature} at #{y} #{x} #{z}"

      Obelisk::DataRecycling.obelisk("#{selected_feature} at #{y} #{x} #{z}")

      index = index + 1
    end

    Obelisk::DataRecycling.scatter_ashes
  end
end

def measure_myth(*args)
  if args.nil?
    "Erreur: Il y n est les values args."

    abort
  else
    a1, a2, b1, b2, c1, c2, search_space = args

    search_space = search_space.to_i

    search_space.times do
      counterfact_selection(a1, a2, b1, b2, c1, c2)

      dynamic_mode_switcher
    end

    caction("reality", "partially mythological", "mythological")
  end
end

def loup_de_foret(wolf_count, *kwargs)
  if wolf_count.nil? || kwargs.nil?
    "Erreur: Il y n est les values wolf_count ou kwargs."

    abort
  else
    anomalous_features = kwargs

    size_limit = anomalous_features.size.to_i
    index = 0

    size_limit.times do
      current_anomaly = anomalous_features[index]

      new_iteration = current_anomaly.size
      new_index = 0

      new_iteration.times do
        puts "The precise wolf count should be #{wolf_count}. The current anomaly is that shouldnt be in this #{current_location} is #{current_anomaly[new_index]}"
 
        urn_logic = "The precise wolf count should be #{wolf_count}. The current anomaly is that shouldnt be in this #{current_location} is #{current_anomaly[new_index]}"

        Obelisk::DataRecycling.obelisk(urn_logic)

        new_index = new_index + 1
      end

      index = index + 1
    end

    Obelisk::DataRecycling.scatter_ashes
  end
end

def black_sheep(sheep_count, *kwargs)
  if sheep_count.nil? || kwargs.nil?
    "Erreur: Il y n est les values sheep_count ou kwargs."

    abort
  else
    anomalous_features = kwargs

    size_limit = anomalous_features.size.to_i
    index = 0

    size_limit.times do
      current_anomaly = anomalous_features[index]

      new_iteration = current_anomaly.size
      new_index = 0

      new_iteration.times do
        puts "The precise sheep count should be #{sheep_count}. The current anomaly is that shouldnt be in this #{current_location} is #{current_anomaly[new_index]}"
 
        urn_logic = "The precise sheep count should be #{sheep_count}. The current anomaly is that shouldnt be in this #{current_location} is #{current_anomaly[new_index]}"

        Obelisk::DataRecycling.obelisk(urn_logic)

        new_index = new_index + 1
      end

      index = index + 1
    end

    Obelisk::DataRecycling.scatter_ashes
  end
end

def tree_count(tree_number, *kwargs)
  if tree_number.nil? || kwargs.nil?
    "Erreur: Il y n est les values tree_number ou kwargs."

    abort
  else
    anomalous_features = kwargs

    size_limit = anomalous_features.size.to_i
    index = 0

    size_limit.times do
      current_anomaly = anomalous_features[index]

      new_iteration = current_anomaly.size
      new_index = 0

      new_iteration.times do
        puts "The precise tree count should be #{tree_number}. The current anomaly is that shouldnt be buried here is #{current_anomaly[new_index]}"
 
        urn_logic = "The precise tree count should be #{tree_number}. The current anomaly is that shouldnt be buried here is #{current_anomaly[new_index]}"

        Obelisk::DataRecycling.obelisk(urn_logic)

        new_index = new_index + 1
      end

      index = index + 1
    end

    Obelisk::DataRecycling.scatter_ashes
  end
end

################################################################################################
#                                Who What When Where Why How                                   #
################################################################################################
def nom(a)
  a = a.tr ")", ""

  if a.nil?
    "Erreur: Il y n est un value [A]"

    abort
  else
    ## pushs who to the obelisk.
    Obelisk::DataRecycling.obelisk("Mes nom est #{a}.")

    ## Scatters the ashes by shuffling, removing duplicates, && resorting remains.
    Obelisk::DataRecycling.scatter_ashes

    File.open("scripts/awamachine/nomdata.awa", "a") { |f|
      f.puts <<-NOMDATA
      nom a
      NOMDATA
    }
  end
end

def buttai(b)
  b = b.tr ")", ""

  if b.nil?
    "Erreur: Il y n est un value [B]"

    abort
  else
    ## pushs what to the obelisk.
    Obelisk::DataRecycling.obelisk("C est un/une #{b}.")

    ## Scatters the ashes by shuffling, removing duplicates, && resorting remains.
    Obelisk::DataRecycling.scatter_ashes

    File.open("scripts/awamachine/buttaidata.awa", "a") { |f|
      f.puts <<-BUTTAIDATA
      buttai b
      BUTTAIDATA
    }
  end
end

def temps(c)
  c = c.tr ")", ""

  if c.nil?
    "Erreur: Il y n est un value [C]"

    abort
  else
    ## pushs when to the obelisk.
    Obelisk::DataRecycling.obelisk("Le temp est #{c}.")

    ## Scatters the ashes by shuffling, removing duplicates, && resorting remains.
    Obelisk::DataRecycling.scatter_ashes

    File.open("scripts/awamachine/tempsdata.awa", "a") { |f|
      f.puts <<-TEMPSDATA
      temps c
      TEMPSDATA
    }
  end
end

# nda nde ndi ndo ndu
def fukin(d)
  d = d.tr ")", ""

  if d.nil?
    "Erreur: Il y n est un value [d]"

    abort
  else
    ## pushs when to the obelisk.
    Obelisk::DataRecycling.obelisk("Je suis en le voisinage de #{d}.")

    ## Scatters the ashes by shuffling, removing duplicates, && resorting remains.
    Obelisk::DataRecycling.scatter_ashes

    File.open("scripts/awamachine/fukindata.awa", "a") { |f|
      f.puts <<-FUKINDATA
      temps c
      FUKINDATA
    }   
  end
end

def motif(e)
  e = e.tr ")", ""

  if e.nil?
    "Erreur: Il y n est un value [e]"

    abort
  else
    puts "Mes raison pour ce est #{e}."
  end
end

def hono(f)
  f = f.tr ")", ""

  if f.nil?
    "Erreur: Il y n est un value [f]"

    abort
  else
    puts "Mois methode pour le fabrication mes objectifs est #{f}."
  end
end

def jiko(a, b, c)
  c = c.tr ")", ""

  if a.nil? || b.nil? || c.nil?
    "Erreur: Il y n est un value [a b c]"

    abort
  else
    puts "Vous avoir damande moi #{a} a propos #{b} par #{c}."
  end
end

## Unite specific people at a time && place
def unir(a, b, c)
  c = c.tr ")", ""

  if a.nil? || b.nil? || c.nil?
    "Erreur: Il y n est un value [a b c]"

    abort
  else
    puts "Je avoir unif avec #{a} avec #{b} a #{c}."
  end
end

def genkei(a)
  a = a.tr ")", ""

  if a.nil?
    "Erreur: Il y n est un value [a]"

    abort
  else
    puts "Je suis un etudiant a propos #{a}."
  end
end

def musee_comprime(a)
  a = a.tr ")", ""

  if a.nil?
    "Erreur: Il y n est un value [a]"

    abort
  else
    puts "Cette musee comprime #{a}."
  end
end

# That is a black expanse / remodel.
def noremodei(a)
  a = a.tr ")", ""

  if a.nil?
    "Erreur: Il y n est un value [a]"

    abort
  else
    puts "Cette #{a} est noermodeios."
  end
end

def ninom(a)
  a = a.tr ")", ""

  if a.nil?
    "Erreur: Il y n est un value [a]"

    abort
  else
    puts "Mes nom est ne #{a}."
  end
end

def nibuttai(b)
  b = b.tr ")", ""

  if b.nil?
    "Erreur: Il y n est un value [b]"

    abort
  else
    puts "C est non un/une #{b}."
  end
end

def netemps(c)
  c = c.tr ")", ""

  if c.nil?
    "Erreur: Il y n est un value [c]"

    abort
  else
    puts "Le temp est ne #{c}."
  end
end

def nifukin(d)
  d = d.tr ")", ""

  if d.nil?
    "Erreur: Il y n est un value [d]"

    abort
  else
    puts "Je suis ne en le voisinage de #{d}."
  end
end

def nemotif(e)
  e = e.tr ")", ""

  if e.nil?
    "Erreur: Il y n est un value [e]"

    abort
  else
    puts "Mes raison pour ce est ne #{e}."
  end
end

def nihono(f)
  f = f.tr ")", ""

  if f.nil?
    "Erreur: Il y n est un value [f]"

    abort
  else
    puts "Mois methode pour le fabrication mes objectifs est ne #{f}."
  end
end

## Disunification
def neunir(a, b, c)
  c = c.tr ")", ""

  if a.nil? || b.nil? || c.nil?
    "Erreur: Il y n est un value [a b c]"

    abort
  else
    puts "Je ne avoir unif avec #{a} avec #{b} a #{c}."
  end
end

def nijiko(a, b, c)
  c = c.tr ")", ""

  if a.nil? || b.nil? || c.nil?
    "Erreur: Il y n est un value [a b c]"

    abort
  else
    puts "Vous ne avoir damande moi #{a} a propos #{b} par #{c}."
  end
end

def nigenkei(a)
  a = a.tr ")", ""

  if a.nil?
    "Erreur: Il y n est un value [a]"

    abort
  else
    puts "Je suis ne un etudiant a propos #{a}."
  end
end

#################################################################################
#                          Clothing Types [ Low Level ]                         #
#################################################################################
## Natural language outfit descriptions.
def arc(*args)
  color, shape, size = args

  size = size.tr ")", ""

  puts "Le archette est #{color}, #{shape}, et #{size}."
end

def cor(*args)
  color, shape, size = args

  size = size.tr ")", ""

  puts "Le corset est #{color}, #{shape}, et #{size}."
end

def jup(*args)
  color, shape, size = args

  size = size.tr ")", ""

  puts "La jupe est #{color}, #{shape}, et #{size}."
end

def bas(*args)
  color, shape, size = args

  size = size.tr ")", ""

  puts "Le sabots de bois est #{color}, #{shape}, et #{size}."
end

def sab(*args)
  color, shape, size = args

  size = size.tr ")", ""

  puts "Le sab est #{color}, #{shape}, et #{size}."
end

######################################################################################
#                            Empilation Command Structure                            #
######################################################################################
def wasbace(input, file_name)
  multibytes = input.split(" ")
  size_limit = multibytes.size
  index      = 0

  File.open(file_name, "w") { |f|
    f.puts "cstack"

    size_limit.times do
      f.puts multibytes[index]

      index = index + 1
    end

    f.puts "pstack"
    f.puts "cstack"
  }
end

def empstr(input, file_name)
  multibytes = input.split("")
  size_limit = multibytes.size
  index      = 0

  File.open(file_name, "w") { |f|
    f.puts "cstack"

    size_limit.times do
      f.puts multibytes[index]

      index = index + 1
    end

    f.puts "pstack"
    f.puts "cstack"
  }
end

def empnib(*kargs)
  multibytes = kargs
  size_limit = multibytes.size
  index      = 0

  File.open("empile_test.nue", "w") { |f|
    f.puts "cstack"

    size_limit.times do
      f.puts multibytes[index]

      index = index + 1
    end

    f.puts "pstack"
    f.puts "cstack"
  }
end

def empint(input, file_name)
  terminators = ["", ]

  multibytes = input.split("")
  size_limit = multibytes.size
  index      = 0

  File.open(file_name, "w") { |f|
    f.puts "zstack"

    size_limit.times do
      f.puts multibytes[index]

      index = index + 1
    end

    f.puts "istack"
    f.puts "zstack"
  }
end
class NibaitoScriptingLanguage
  def self.nibaito_script
    file_name = ARGV[0].to_s

    script      = File.read_lines("#{file_name}")
    total_lines = script.size.to_i
    index = 0

    total_lines.times do
      current_line = script[index].chomp

      nibaito(current_line)

      index = index + 1
    end
  end

  def self.nibaito_repl
    system("clear")

    puts "Welcome to Nibaito, compiled on Linux."

    loop do
      print " >>> "; line = gets.not_nil!.chomp

      nibaito(line)
    end
  end

  def self.nibaito(statement)
    ## Nibaito
    if    statement ==  "ba"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "be"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "bi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "bo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "bu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "ca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "ce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "ci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "co"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "cu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "da"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "de"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "di"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "do"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "du"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "fa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "fe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "fi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "fo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "fu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "ga"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "ge"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "gi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "go"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "gu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "ha"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "he"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "hi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "ho"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "hu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "ka"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "ke"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "ki"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "ko"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "ku"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "qa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "qe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "qi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "qo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "qu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "ta"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "te"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "ti"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "to"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "tu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "va"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "ve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "vi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "vo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "vu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "wa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "we"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "wi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "wo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "wu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "za"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "ze"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "zi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "zo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "zu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

    ## Mitsubaito
    elsif statement == "jca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "jce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "jci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "jco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "jcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "jna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "jne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "jni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "jno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "jnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "jma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "jme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "jmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "jmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "jmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "jva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "jve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "jvi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "jvo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "jvu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "eca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "ece"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "eci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "eco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "ecu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "ema"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "eme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "emi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "emo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "emu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "ema"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "eme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "emi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "emo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "emu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "ena"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "ene"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "eni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "eno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "enu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "eva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "eve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "evi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "evo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "evu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lha"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lhe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lhi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lho"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lhu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lvi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lvo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lvu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mha"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mhe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mhi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mho"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mhu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mwa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mwe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mwi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mwo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mwu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "pba"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "pbe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "pbi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "pbo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "pbu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "dca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "dce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "dci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "dco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "dcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "dfa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "dfe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "dfi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "dfo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "dfu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "dma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "dme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "dmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "dmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "dmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "dna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "dne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "dni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "dno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "dnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sfu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sfa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sfe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sfi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sfo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sfu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sga"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sge"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sgi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sgo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sgu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "smi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "smo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "smu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "snu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "swe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "swi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "swo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "swu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "svi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "svo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "svu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

    ## Nibaito Caps
    elsif statement ==  "Ba"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Be"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Bi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Bo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Bu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Ca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Ce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Ci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Co"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Cu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Da"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "De"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Di"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Do"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Du"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Fa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Fe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Fi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Fo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Fu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Ga"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Ge"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Gi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Go"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Gu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Ha"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "He"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Hi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Ho"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Hu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Ka"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Ke"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Ki"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Ko"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Ku"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Qa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Qe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Qi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Qo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Qu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Ta"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Te"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Ti"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "To"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Tu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Va"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Ve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Vi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Vo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Vu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Wa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "We"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Wi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Wo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Wu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Za"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Ze"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Zi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Zo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "Zu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

    ## Mitsubaito Caps
    elsif statement == "Jca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Jce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Jci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Jco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Jcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Jna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Jne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Jni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Jno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Jnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Jma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Jme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Jmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Jmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Jmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Jva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Jve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Jvi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Jvo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Eca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Ece"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Eci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Eco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Ecu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Ema"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Eme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Emi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Emo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Emu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Ema"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Eme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Emi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Emo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Emu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Ena"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Ene"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Eni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Eno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Enu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Eva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Eve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Evi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Evo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Evu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lha"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lhe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lhi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lho"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lhu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "lve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lvi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lvo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lvu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mha"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mhe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mhi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mho"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mhu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mwa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mwe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mwi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mwo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Mwu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Pba"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Pbe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Pbi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Pbo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Pbu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Dca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Dce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Dci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Dco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Dcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Dfa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Dfe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Dfi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Dfo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Dfu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Dma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Dme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Dmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Dmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Dmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Dna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Dne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Dni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Dno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Dnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sfu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sfa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sfe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sfi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sfo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sfu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sga"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sge"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sgi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sgo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sgu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Smi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Smo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Smu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Snu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Swe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Swi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Swo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Swu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Sve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Svi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Svo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Svu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

    ## Non Latin Characters
    elsif statement == " "
      File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "::"
      File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "."
      File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == ","
      File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == %Q(")
      File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == %Q([)
      File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == %Q(])
      File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "("
      File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == ")"
      File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == %Q(=)
      File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == %Q(;)
      File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

    ## Nombres
    elsif statement == "-9"
      File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-8"
      File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-7"
      File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-6"
      File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-5"
      File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-4"
      File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-3"
      File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-2"
      File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-1"
      File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "0"
      File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "1"
      File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "2"
      File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "3"
      File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "4"
      File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "5"
      File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "6"
      File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "7"
      File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "8"
      File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "9"
      File.open("data/istack/istack.txt", "a") { |f| f.puts statement }

    # Function names
    elsif statement == "enc"
      File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "enclg"
      File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "ne"
      File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "mais"
      File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "cette"
      File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "maisette"
      File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "sinon"
      File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "pgram"
      File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "ntupe"
      File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

    elsif statement == "(ext)"
      abort

    ## Stack Mananagement
    elsif statement ==     "senc";
      old_sstack_index = 0
      old_sstack       = File.read_lines("data/sstack/sstack.txt")
      old_sstack_size  = old_sstack.size.to_i

      total_values = [] of String
      total_size   = 0
      total_index  = 0

      old_sstack_size.times do
      new_value = old_sstack[old_sstack_index]

      total_values = total_values.push(new_value)
        total_size = total_size + 1

        old_sstack_index = old_sstack_index + 1
      end

      total_size.times do
        print total_values[total_index].chomp

        total_index = total_index + 1
      end

      print " "
    elsif statement ==     "senclg";
      old_sstack_index = 0
      old_sstack       = File.read_lines("data/sstack/sstack.txt")
      old_sstack_size  = old_sstack.size.to_i

      total_values = [] of String
      total_size   = 0
      total_index  = 0

      old_sstack_size.times do
      new_value = old_sstack[old_sstack_index]

      total_values = total_values.push(new_value)
        total_size = total_size + 1

        old_sstack_index = old_sstack_index + 1
      end

      total_size.times do
        print total_values[total_index].chomp

        total_index = total_index + 1
      end

      puts " "
    elsif statement == "sccran"
      File.open("data/sstack/sstack.txt", "w") { |f| f.print "\n" }
    elsif statement == "ienc";
      old_istack_index = 0
      old_istack       = File.read_lines("data/istack/istack.txt")
      old_istack_size  = old_istack.size.to_i

      total_values = [] of Int64

      old_istack_size.times do
        new_value = old_istack[old_istack_index].strip
        new_value = new_value.to_i

        total_values = total_values.push(new_value)

        old_istack_index = old_istack_index + 1
      end

      print total_values.sum
      puts " "
    elsif statement == "ienclg";
      old_istack_index = 0
      old_istack       = File.read_lines("data/istack/istack.txt")
      old_istack_size  = old_istack.size.to_i

      total_values = [] of Int64

      old_istack_size.times do
        new_value = old_istack[old_istack_index].strip
        new_value = new_value.to_i

        total_values = total_values.push(new_value)

        old_istack_index = old_istack_index + 1
      end

      puts total_values.sum
    elsif statement == "fccran"
      File.open("data/fstack/fstack.txt", "w") { |f| f.print "\n" }
    elsif statement == "fenc"
      old_istack_index = 0
      old_istack       = File.read_lines("data/istack/istack.txt")
      old_istack_size  = old_istack.size.to_i

      total_values = [] of Int64

      old_istack_size.times do
        new_value = old_istack[old_istack_index].strip
        new_value = new_value.to_i

        total_values = total_values.push(new_value)

        old_istack_index = old_istack_index + 1
      end

      print LegacyDSL.div(1, total_values.sum)

      a = 1 / total_values.sum

      File.open("data/fstack/fstack.txt", "a") { |f|
        f.puts a
      }
    elsif statement == "fenclg"
      old_istack_index = 0
      old_istack       = File.read_lines("data/istack/istack.txt")
      old_istack_size  = old_istack.size.to_i

      total_values = [] of Int64

      old_istack_size.times do
        new_value = old_istack[old_istack_index].strip
        new_value = new_value.to_i

        total_values = total_values.push(new_value)

        old_istack_index = old_istack_index + 1
      end

      puts LegacyDSL.div(1, total_values.sum)

      a = 1 / total_values.sum

      File.open("data/fstack/fstack.txt", "a") { |f|
        f.puts a
      }
    elsif statement == "iccran"
      File.open("data/istack/istack.txt", "w") { |f| print " " }
    elsif statement == "mpx" # mwephexoka, ala phantom stack.
      old_sstack_index = 0
      old_sstack       = File.read_lines("data/sstack/sstack.txt")
      old_sstack_size  = old_sstack.size.to_i

      total_values = [] of String
      total_size   = 0
      total_index  = 0

      old_sstack_size.times do
      new_value = old_sstack[old_sstack_index]

      total_values = total_values.push(new_value)
        total_size = total_size + 1

        old_sstack_index = old_sstack_index + 1
      end

      total_size.times do
        print "\e[38;2;160;0;0m#{total_values[total_index].chomp}"

        total_index = total_index + 1
      end

      print "\e[38;2;255;255;255m"
    elsif statement == "mpxlg" # mwephexoka, ala phantom stack.
      old_sstack_index = 0
      old_sstack       = File.read_lines("data/sstack/sstack.txt")
      old_sstack_size  = old_sstack.size.to_i

      total_values = [] of String
      total_size   = 0
      total_index  = 0

      old_sstack_size.times do
      new_value = old_sstack[old_sstack_index]

      total_values = total_values.push(new_value)
        total_size = total_size + 1

        old_sstack_index = old_sstack_index + 1
      end

      total_size.times do
        print "\e[38;2;160;0;0m#{total_values[total_index].chomp}"

        total_index = total_index + 1
      end

      puts "\e[38;2;255;255;255m"
    else
      ####################################################################################################
      #                                      Primary Lisp Interpreter                                    #
      ####################################################################################################
      statement = statement.tr %Q("), %Q()
      statement = statement.tr ")", %Q()

      statement = statement.split(" ")
      final_token = statement[-1]
      subtoken    = final_token.split("")
 
      size_limit = statement.size.to_i 

      if    statement[0][0] == "#"
      elsif statement[0][0] == ";"
      elsif statement[0][0] == "/"
      elsif statement[0][0] == "-"
      elsif statement[0] == ""
      elsif statement[0][0] == " "
      elsif statement[0] == "
"
      elsif statement[0] == "(enco"
        byte_size     = statement[1]

        if    byte_size == 1
          file_name     = statement[1]
          function_name = statement[2]
          first_phoneme = statement[3]

          standard_string = <<-STRING
          sccran
          #{function_name}
     
          "
          #{first_phoneme}
          "
          mpxlg
          sccran
          STRING

          File.open(file_name, "w") { |f|
            f.puts standard_string
          }
        elsif byte_size == 2
          file_name      = statement[1]
          function_name  = statement[2]
          first_phoneme  = statement[3]
          second_phoneme = statement[4]

          standard_string = <<-STRING
          sccran
          #{function_name}

          "
          #{first_phoneme}
          #{second_phoneme}
          "
          mpxlg
          sccran
          STRING

          File.open(file_name, "w") { |f|
            f.puts standard_string
          }
        elsif byte_size == 3
          file_name      = statement[1]
          function_name  = statement[2]
          first_phoneme  = statement[3]
          second_phoneme = statement[4]
          third_phoneme  = statement[5]

          standard_string = <<-STRING
          sccran
          #{function_name}
 
          "
          #{first_phoneme}
          #{second_phoneme}
         #{third_phoneme}
          "
          mpxlg
          sccran
          STRING

          File.open(file_name, "w") { |f|
            f.puts standard_string
          }
        elsif byte_size == 4
          file_name      = statement[1]
          function_name  = statement[2]
          first_phoneme  = statement[3] 
          second_phoneme = statement[4]
          third_phoneme  = statement[5]
          fourth_phoneme = statement[6]

          standard_string = <<-STRING
          sccran
          #{function_name}
 
          "
          #{first_phoneme}
          #{second_phoneme}
          #{third_phoneme}
          #{fourth_phoneme}
          "
          mpxlg
          sccran
          STRING

          File.open(file_name, "w") { |f|
            f.puts standard_string
          }
        elsif byte_size == 5
          file_name      = statement[1]
          function_name  = statement[2]
          first_phoneme  = statement[3]
          second_phoneme = statement[4]
          third_phoneme  = statement[5]
          fourth_phoneme = statement[6]
          fifth_phoneme  = statement[7]

          standard_string = <<-STRING
          sccran
          #{function_name}
 
          "
          #{first_phoneme}
          #{second_phoneme}
          #{third_phoneme}
          #{fourth_phoneme}
          #{fifth_phoneme}
          "
          mpxlg
          sccran
          STRING

          File.open(file_name, "w") { |f|
            f.puts standard_string
          }
        elsif byte_size == 6
          file_name      = statement[1]
          function_name  = statement[2]
          first_phoneme  = statement[3]
          second_phoneme = statement[4]
          third_phoneme  = statement[5]
          fourth_phoneme = statement[6]
          fifth_phoneme  = statement[7]
          sixth_phoneme  = statement[8]

          standard_string = <<-STRING
          sccran
          #{function_name}

          "
          #{first_phoneme}
          #{second_phoneme}
          #{third_phoneme}
          #{fourth_phoneme}
          #{fifth_phoneme}
          #{sixth_phoneme}
          "
          mpxlg
          sccran
          STRING

          File.open(file_name, "w") { |f|
            f.puts standard_string
          }
        elsif byte_size == 7
          file_name       = statement[1]
          function_name   = statement[2]
          first_phoneme   = statement[3]
          second_phoneme  = statement[4]
          third_phoneme   = statement[5]
          fourth_phoneme  = statement[6]
          fifth_phoneme   = statement[7]
          sixth_phoneme   = statement[8]
          seventh_phoneme = statement[9]

          standard_string = <<-STRING
          sccran
          #{function_name}
 
          "
          #{first_phoneme}
          #{second_phoneme}
          #{third_phoneme}
          #{fourth_phoneme}
          #{fifth_phoneme}
          #{sixth_phoneme}
          #{seventh_phoneme}
          "
          mpxlg
          sccran
          STRING

          File.open(file_name, "w") { |f|
            f.puts standard_string
          }
        elsif byte_size == 8
          file_name       = statement[1]
          function_name   = statement[2]
          first_phoneme   = statement[3]
          second_phoneme  = statement[4]
          third_phoneme   = statement[5]
          fourth_phoneme  = statement[6]
          fifth_phoneme   = statement[7]
          sixth_phoneme   = statement[8]
          seventh_phoneme = statement[9]
          eighth_phoneme  = statement[10]

          standard_string = <<-STRING
          sccran
          #{function_name}
 
          "
          #{first_phoneme}
          #{second_phoneme}
          #{third_phoneme}
          #{fourth_phoneme}
          #{fifth_phoneme}
          #{sixth_phoneme}
          #{seventh_phoneme}
          #{eighth_phoneme}
          "
          mpxlg
          sccran
          STRING

          File.open(file_name, "w") { |f|
            f.puts standard_string
          }
        elsif byte_size == 9
          file_name       =  statement[1]
          function_name   =  statement[2]
          first_phoneme   =  statement[3]
          second_phoneme  =  statement[4]
          third_phoneme   =  statement[5]
          fourth_phoneme  =  statement[6]
          fifth_phoneme   =  statement[7]
          sixth_phoneme   =  statement[8]
          seventh_phoneme =  statement[9]
          eighth_phoneme  = statement[10]
          nineth_phoneme  = statement[10]

          standard_string = <<-STRING
          sccran
          #{function_name}
 
          "
          #{first_phoneme}
          #{second_phoneme}
          #{third_phoneme}
          #{fourth_phoneme}
          #{fifth_phoneme}
          #{sixth_phoneme}
          #{seventh_phoneme}
          #{eighth_phoneme}
          #{nineth_phoneme}
          "
          mpxlg
          sccran
          STRING

          File.open(file_name, "w") { |f|
            f.puts standard_string
          }
        else
          puts "Erreur: Il y n est un bien size de baito."
        end
      elsif statement[0] == "(shg" # sangehommage
        input = statement[1]

        File.open("data/player/player_input/input.txt", "w") { |f|
          f.puts
        }
      elsif statement[0] == "(add"
        num1 = statement[1].to_i

        num2 = statement[2].tr ")", ""
        num2 = num2.to_i

        LegacyDSL.add(num1, num2)
      elsif statement[0] == "(sub"
        num1 = statement[1].to_i

        num2 = statement[2].tr ")", ""
        num2 = num2.to_i

        LegacyDSL.sub(num1, num2)
      elsif statement[0] == "(mul"
        num1 = statement[1].to_i

        num2 = statement[2].tr ")", ""
        num2 = num2.to_i

        LegacyDSL.mul(num1, num2)
      elsif statement[0] == "(div"
        num1 = statement[1].to_i
 
        num2 = statement[2].tr ")", ""
        num2 = num2.to_i

        LegacyDSL.div(num1, num2)
      elsif statement[0] == "(mod"
        num1 = statement[1].to_i

        num2 = statement[2].tr ")", ""
        num2 = num2.to_i

        LegacyDSL.mod(num1, num2)
      elsif statement[0] == "(expo"
        num1 = statement[1].to_i

        num2 = statement[2].tr ")", ""
        num2 = num2.to_i

        LegacyDSL.expo(num1, num2)

      elsif statement[0] == "(gcb"
        num1 = statement[1].tr ")", ""
        num1 = num1.to_i

        LegacyDSL.gcb(num1)
      elsif statement[0] == "(gcc"
        num1 = statement[1].to_i

        num2 = statement[2].tr ")", ""
        num2 = num2.to_i

        LegacyDSL.gcc(num1, num2)
      elsif statement[0] == "(cvo"
        probability = statement[1].to_i

        from_one = statement[2].tr ")", ""
        from_one = from_one.to_i

        LegacyDSL.cvo(probability, from_one)

      elsif statement[0] == "(gnu1"
        file_name = statement[1]
        iv        = statement[2].tr ")", ""

        EmpilationCommandStructure.gnu1(file_name, iv)
      elsif statement[0] == "(gnu2"
        file_name = statement[1]
        iv        = statement[2].tr ")", ""

        EmpilationCommandStructure.gnu2(file_name, iv)
      elsif statement[0] == "(mpx"
        exact_bytes = statement[1].to_i

        if    exact_bytes == 1
          file_name     = statement[2]
          first_phoneme = statement[3].tr ")", ""

          File.open("scripts/#{file_name}.niba", "a") { |f|
            f.puts "sccran"
            f.puts first_phoneme
            f.puts "mpx"
          } 
        elsif exact_bytes == 2
          file_name      = statement[2]

          first_phoneme  = statement[3]
          second_phoneme = statement[4].tr ")", ""

          File.open("scripts/#{file_name}.niba", "a") { |f|
            f.puts "sccran"
            f.puts first_phoneme
            f.puts second_phoneme
            f.puts "mpx"
          }
        elsif exact_bytes == 3
          file_name      = statement[2]

          first_phoneme  = statement[3]
          second_phoneme = statement[4]
          third_phoneme  = statement[5].tr ")", ""

          File.open("scripts/#{file_name}.niba", "a") { |f|
            f.puts "sccran"
            f.puts first_phoneme
            f.puts second_phoneme
            f.puts third_phoneme
            f.puts "mpx"
          } 
        elsif exact_bytes == 4
          file_name      = statement[2]

          first_phoneme  = statement[3]
          second_phoneme = statement[4]
          third_phoneme  = statement[4]
          fourth_phoneme = statement[5].tr ")", ""

          File.open("scripts/#{file_name}.niba", "a") { |f|
            f.puts "sccran"
            f.puts first_phoneme
            f.puts second_phoneme
            f.puts third_phoneme
            f.puts fourth_phoneme
            f.puts "mpx"
          } 
        elsif exact_bytes == 5
          file_name      = statement[2]

          first_phoneme  = statement[3]
          second_phoneme = statement[4]
          third_phoneme  = statement[4]
          fourth_phoneme = statement[5]
          fifth_phoneme  = statement[6].tr ")", ""

          File.open("scripts/#{file_name}.niba", "a") { |f|
            f.puts "sccran"
            f.puts first_phoneme
            f.puts second_phoneme
            f.puts third_phoneme
            f.puts fourth_phoneme
            f.puts fifth_phoneme
            f.puts "mpx"
          } 
        elsif exact_bytes == 6
          file_name      = statement[2]

          first_phoneme  = statement[3]
          second_phoneme = statement[4]
          third_phoneme  = statement[4]
          fourth_phoneme = statement[5]
          fifth_phoneme  = statement[6]
          sixth_phoneme  = statement[7].tr ")", ""

          File.open("scripts/#{file_name}.niba", "a") { |f|
            f.puts "sccran"
            f.puts first_phoneme
            f.puts second_phoneme
            f.puts third_phoneme
            f.puts fourth_phoneme
            f.puts fifth_phoneme
            f.puts sixth_phoneme
            f.puts "mpx"
          } 
        elsif exact_bytes == 7
          file_name      = statement[2]

          first_phoneme   = statement[3]
          second_phoneme  = statement[4]
          third_phoneme   = statement[4]
          fourth_phoneme  = statement[5]
          fifth_phoneme   = statement[6]
          sixth_phoneme   = statement[7]
          seventh_phoneme = statement[8].tr ")", ""

          File.open("scripts/#{file_name}.niba", "a") { |f|
            f.puts "sccran"
            f.puts first_phoneme
            f.puts second_phoneme
            f.puts third_phoneme
            f.puts fourth_phoneme
            f.puts fifth_phoneme
            f.puts sixth_phoneme
            f.puts seventh_phoneme
            f.puts "mpx"
          } 
        elsif exact_bytes == 8
          file_name      = statement[2]

          first_phoneme   = statement[3]
          second_phoneme  = statement[4]
          third_phoneme   = statement[4]
          fourth_phoneme  = statement[5]
          fifth_phoneme   = statement[6]
          sixth_phoneme   = statement[7]
          seventh_phoneme = statement[8]
          eighth_phoneme  = statement[9].tr ")", ""

          File.open("scripts/#{file_name}.niba", "a") { |f|
            f.puts "sccran"
            f.puts first_phoneme
            f.puts second_phoneme
            f.puts third_phoneme
            f.puts fourth_phoneme
            f.puts fifth_phoneme
            f.puts sixth_phoneme
            f.puts seventh_phoneme
            f.puts eighth_phoneme
            f.puts "mpx"
          } 
        elsif exact_bytes == 9
          file_name      = statement[2]

          first_phoneme   = statement[3]
          second_phoneme  = statement[4]
          third_phoneme   = statement[4]
          fourth_phoneme  = statement[5]
          fifth_phoneme   = statement[6]
          sixth_phoneme   = statement[7]
          seventh_phoneme = statement[8]
          eighth_phoneme  = statement[9]
          nineth_phoneme  = statement[10].tr ")", ""

          File.open("scripts/#{file_name}.niba", "a") { |f|
            f.puts "sccran"
            f.puts first_phoneme
            f.puts second_phoneme
            f.puts third_phoneme
            f.puts fourth_phoneme
            f.puts fifth_phoneme
            f.puts sixth_phoneme
            f.puts seventh_phoneme
            f.puts eighth_phoneme
            f.puts nineth_phoneme
            f.puts "mpx"
          } 
        else
          puts "Erreur: Byte count is to small or large."
        end

      ## Obelisk Mechanics
      #elsif statement[0] == "(obe1"
      #  trimmed_token = statement[1].tr ")", ""

      #  Obelisk::DataRecycling.obelisk_script(trimmed_token)
      #elsif statement[0] == "(obe2"
      #  trimmed_token = statement[2].tr ")", ""

      #  new_string = statement[1] + " " + trimmed_token

      #  Obelisk::DataRecycling.obelisk_script(new_string)
      #elsif statement[0] == "(obe3"
      #  trimmed_token = statement[3].tr ")", ""

      #  new_string = statement[1] + " " + statement[2] + " " + trimmed_token

      #  Obelisk::DataRecycling.obelisk_script(new_string)
      elsif statement[0] == "(obe4"
        new_string = statement[1] + " " + statement[2] + " " + statement[3] + " " + statement[4]

        Obelisk::DataRecycling.obelisk_script(new_string)
      elsif statement[0] == "(obe5"
        new_string = statement[1] + " " + statement[2] + " " + statement[3] + " " + statement[4] + " " + statement[5]

        Obelisk::DataRecycling.obelisk_script(new_string)
      elsif statement[0] == "(obe6"
        new_string = statement[1] + " " + statement[2] + " " + statement[3] + " " + statement[4] + " " + statement[5] + " " + statement[6]

        Obelisk::DataRecycling.obelisk_script(new_string)
      elsif statement[0] == "(obe7"
        new_string = statement[1] + " " + statement[2] + " " + statement[3] + " " + statement[4] + " " + statement[5] + " " + statement[6] + " " + statement[7]

        Obelisk::DataRecycling.obelisk_script(new_string)
      elsif statement[0] == "(obebyte"
        new_script = <<-OBESCRIPT
        (bpr #{statement[1]} #{statement[2]} #{statement[3]} #{statement[4]} #{statement[5]} #{statement[6]})
        (dms #{statement[7]})
        OBESCRIPT

        Obelisk::DataRecycling.obelisk_script(new_script)
      elsif statement[0] == "(obetorigaru"
        new_script = <<-OBESCRIPT
        (torigaru :garou_une #{statement[1]} :garou_deux #{statement[2]} :garou_trois #{statement[3]})
        (dms #{statement[4]})
        OBESCRIPT

        Obelisk::DataRecycling.obelisk_script(new_script)
      elsif statement[0] == "(obebyte"

        new_script = <<-OBESCRIPT
        (bpr #{statement[1]} #{statement[2]} #{statement[3]} #{statement[4]} #{statement[5]} #{statement[6]})
        (dms #{statement[7]})
        OBESCRIPT

        Obelisk::DataRecycling.obelisk_script(new_script)
      elsif statement[0] == "(obetorigaru"

        new_script = <<-OBESCRIPT
        (torigaru :garou_une #{statement[1]} :garou_deux #{statement[2]} :garou_trois #{statement[3]})
        (dms #{statement[4]})
        OBESCRIPT

        Obelisk::DataRecycling.obelisk_script(new_script)
      elsif statement[0] == "(sca"
        search_space = statement[1].tr ")", ""
        search_space = statement[1].size.to_i

        search_space.times do
          Obelisk::DataRecycling.scatter_ashes
        end
      elsif statement[0] == "(snu"
        search_space = statement[1].tr ")", ""
        search_space = statement[1].size.to_i

        file_limit = statement[2].tr ")", ""
        file_limit = file_limit.to_i

        search_space.times do
          Obelisk::DataRecycling.scatter_script(file_limit)
        end

      ## Second Generation Predictioneering
      elsif statement[0] == "(gfloat"
        current_bytesize = statement[1].to_i

        if    current_bytesize == 1
          file_name = statement[2]

          first_integer = statement[3].tr ")", ""
          first_integer = first_integer.to_i

          File.open(file_name, "w") { |f|
            f.puts "iccran"
            f.puts first_integer
            f.puts "fenclg"
            f.puts "iccran"
          }
        elsif current_bytesize == 2
          file_name     = statement[2]
          first_integer = statement[3].to_i

          second_integer = statement[4].tr ")", ""
          second_integer = second_integer.to_i

          File.open(file_name, "w") { |f|
            f.puts "iccran"
            f.puts first_integer
            f.puts second_integer
            f.puts "fenclg"
            f.puts "iccran"
          }
        elsif current_bytesize == 3
          file_name      = statement[2]
          first_integer  = statement[3].to_i
          second_integer = statement[4].to_i

          third_integer = statement[5].tr ")", ""
          third_integer = third_integer.to_i

          File.open(file_name, "w") { |f|
            f.puts "iccran"
            f.puts first_integer
            f.puts second_integer
            f.puts third_integer
            f.puts "fenclg"
            f.puts "iccran"
          }
        elsif current_bytesize == 4
          file_name      = statement[2]
          first_integer  = statement[3].to_i
          second_integer = statement[4].to_i
          third_integer  = statement[5].to_i

          fourth_integer = statement[6].tr ")", ""
          fourth_integer = fourth_integer.to_i

          File.open(file_name, "w") { |f|
            f.puts "iccran"
            f.puts first_integer
            f.puts second_integer
            f.puts third_integer
            f.puts fourth_integer
            f.puts "fenclg"
            f.puts "iccran"
          }
        elsif current_bytesize == 5
          file_name      = statement[2]
          first_integer  = statement[3].to_i
          second_integer = statement[4].to_i
          third_integer  = statement[5].to_i
          fourth_integer = statement[6].to_i

          fifth_integer = statement[7].tr ")", ""
          fifth_integer = fifth_integer.to_i

          File.open(file_name, "w") { |f|
            f.puts "iccran"
            f.puts first_integer
            f.puts second_integer
            f.puts third_integer
            f.puts fourth_integer
            f.puts fifth_integer
            f.puts "fenclg"
            f.puts "iccran"
          }
        elsif current_bytesize == 6
          file_name      = statement[2]
          first_integer  = statement[3].to_i
          second_integer = statement[4].to_i
          third_integer  = statement[5].to_i
          fourth_integer = statement[6].to_i
          fifth_integer  = statement[7].to_i

          sixth_integer = statement[8].tr ")", ""
          sixth_integer = sixth_integer.to_i

          File.open(file_name, "w") { |f|
            f.puts "iccran"
            f.puts first_integer
            f.puts second_integer
            f.puts third_integer
            f.puts fourth_integer
            f.puts fifth_integer
            f.puts sixth_integer
            f.puts "fenclg"
            f.puts "iccran"
          }
        elsif current_bytesize == 7
          file_name      = statement[2]
          first_integer  = statement[3].to_i
          second_integer = statement[4].to_i
          third_integer  = statement[5].to_i
          fourth_integer = statement[6].to_i
          fifth_integer  = statement[7].to_i
          sixth_integer  = statement[8].to_i

          seventh_integer = statement[9].tr ")", ""
          seventh_integer = seventh_integer.to_i

          File.open(file_name, "w") { |f|
            f.puts "iccran"
            f.puts first_integer
            f.puts second_integer
            f.puts third_integer
            f.puts fourth_integer
            f.puts fifth_integer
            f.puts sixth_integer
            f.puts seventh_integer
            f.puts "fenclg"
            f.puts "iccran"
          }
        elsif current_bytesize == 8
          file_name       = statement[2]
          first_integer   = statement[3].to_i
          second_integer  = statement[4].to_i
          third_integer   = statement[5].to_i
          fourth_integer  = statement[6].to_i
          fifth_integer   = statement[7].to_i
          sixth_integer   = statement[8].to_i
          seventh_integer = statement[9].to_i

          eighth_integer = statement[10].tr ")", ""
          eighth_integer = eighth_integer.to_i

          File.open(file_name, "w") { |f|
            f.puts "iccran"
            f.puts first_integer
            f.puts second_integer
            f.puts third_integer
            f.puts fourth_integer
            f.puts fifth_integer
            f.puts sixth_integer
            f.puts seventh_integer
            f.puts eighth_integer
            f.puts "fenclg"
            f.puts "iccran"
          }
        elsif current_bytesize == 9
          file_name       = statement[2]
          first_integer   = statement[3].to_i
          second_integer  = statement[4].to_i
          third_integer   = statement[5].to_i
          fourth_integer  = statement[6].to_i
          fifth_integer   = statement[7].to_i
          sixth_integer   = statement[8].to_i
          seventh_integer = statement[9].to_i
          eighth_integer  = statement[10].to_i

          nineth_integer = statement[11].tr ")", ""
          nineth_integer = nineth_integer.to_i

          File.open(file_name, "w") { |f|
            f.puts "iccran"
            f.puts first_integer
            f.puts second_integer
            f.puts third_integer
            f.puts fourth_integer
            f.puts fifth_integer
            f.puts sixth_integer
            f.puts seventh_integer
            f.puts eighth_integer
            f.puts nineth_integer
            f.puts "fenclg"
            f.puts "iccran"
          }
        else
          LegacyDSL.enclg("Erreur: Byte size is to large or small.")
        end

      ## Ahuzacos Logic
      elsif statement[0] == "(nema"
        first_noun  = statement[1]
        second_noun = statement[2]
        third_noun  = statement[3].tr ")", ""

        # Negates two nouns
        LegacyDSL.ne(first_noun, second_noun)

        # Confirms one noun
        LegacyDSL.mais(third_noun)
      elsif statement[0] == "(cemase"
        first_noun      = statement[1]
        first_adjective = statement[2]

        second_noun      = statement[3]
        second_adjective = statement[4]

        third_noun = statement[5]
        third_adj1 = statement[6]
        third_adj2 = statement[7]
        third_adj3 = statement[8].tr ")", ""

        # Specifies that and but_that
        LegacyDSL.cette(first_noun, first_adjective)
        LegacyDSL.maisette(second_noun, second_adjective)

        # Specifies the otherwise condition
        LegacyDSL.sinon(third_noun, third_adj1, third_adj2, third_adj3)
      elsif statement[0] == "(osv"
        object  = statement[1]
        subject = statement[2]
        verb    = statement[3].tr ")", ""

        LegacyDSL.enclg(LegacyDSL.sov(object, subject, verb))
      elsif statement[0] == "(sov"
        subject = statement[1]
        object  = statement[2]
        verb    = statement[3].tr ")", ""

        LegacyDSL.enclg(LegacyDSL.sov(subject, object, verb))
      elsif statement[0] == "(vos"
        verb    = statement[1]
        object  = statement[2]
        subject = statement[3].tr ")", ""

        LegacyDSL.enclg(LegacyDSL.vos(verb, object, verb))

      ## Specialized Lists
      elsif statement[0] == "(pgramo"
        o = statement[1]
        s = statement[2]
        v = statement[3].tr ")", ""

        LegacyDSL.pgramo(o, s, v)
      elsif statement[0] == "(pgrams"
        s = statement[1]
        o = statement[2]
        v = statement[3].tr ")", ""

        LegacyDSL.pgrams(s, o, v)
      elsif statement[0] == "(pgramv"
        v = statement[1]
        o = statement[2]
        s = statement[3].tr ")", ""

        LegacyDSL.pgramv(v, o, s)
      elsif statement[0] == "(ntupeo"
        o = statement[1]
        s = statement[2]
        v = statement[3].tr ")", ""

        LegacyDSL.ntupeo(o, s, v)
      elsif statement[0] == "(ntupes"
        s = statement[1]
        o = statement[2]
        v = statement[3].tr ")", ""

        LegacyDSL.ntupes(s, o, v)
      elsif statement[0] == "(ntupev"
        v = statement[1]
        o = statement[2]
        s = statement[3].tr ")", ""

        LegacyDSL.ntupev(v, o, s)

      ##########################################################################################
      #                                     Current ML Systems                                 #
      ##########################################################################################
      # These are the most current models are more designed to work as native primitive        #
      # structures for the programming / scripting language. One of the reasons this is, is    #
      # that one of the tasks the more complex models will be is to manage and control these   #
      # simpler machine learning models.                                                       #
      ##########################################################################################
      # Machine Learning Mechanics
      elsif statement[0] == "(bpr"
        first_symbol      = statement[1]
        first_description = statement[2]

        second_symbol      = statement[3]
        second_description = statement[4]

        third_symbol       = statement[5]
        third_description  = statement[6]

        bytepre(first_symbol, first_description,
                second_symbol, second_description,
                third_symbol, third_description)
      elsif statement[0] == "(dms"
        search_limit = statement[1].tr ")", ""
        search_limit = search_limit.to_i

        search_limit.times do
          ReinforcementStructures.dynamic_mode_switcher
        end

        current_probability = File.read("data/statistics/probability/current_probability.txt").to_f
        current_information = File.read("data/statistics/label/current_information.txt")

        first_odds = 1 / current_probability
        second_odds = 1 / (1 - current_probability)

        puts "#{current_information} is #{first_odds} in favor and #{second_odds} against."
      elsif statement[0] == "(cath"
        symbol      = statement[1]
        description = statement[2]

        offset = statement[3].tr ")", ""
        offset = offset.to_f

        if symbol.nil?
          puts "Error: No Symbol"

          abort
        end

        if description.nil?
          puts "Error: No Description"

          abort
        end

        if offset.nil?
          puts "Error: No Offset"

          abort
        end

        LegacyDSL.cath(symbol, description, offset)

      ##########################################################################################
      #                             Legacy Machine Learning Features                           #
      ##########################################################################################
      # These are the legacy machine learning features while I work on optimizing the way that #
      # they work under the hood.                                                              #
      ##########################################################################################
      elsif statement[0] == "(hlim"
        search_space = statement[1].to_i

        search_space.times do
          LegacyML.hyper_statistics(statement[2], statement[3],
                                    statement[4], statement[5],
                                    statement[6], statement[7])

          ReinforcementStructures.dynamic_mode_switcher
        end
      elsif statement[0] == "(suivi"
        p = File.read("data/statistics/probability/current_probability.txt").to_f

        question1 = statement[1]
        question2 = statement[2]
        question3 = statement[3]
        question4 = statement[4]
        question5 = statement[5].tr ")", ""

        TreeStructure.inference(p, question1,
                                   question2,
                                   question3,
                                   question4,
                                   question4)

      ##########################################################################################
      #                                   Bajongestion Nibaito                                 #
      ##########################################################################################
      elsif statement[0] == "(crp" # Create repo
        repo_name        = statement[1]
        main_name        = statement[2]
        branch_directory = statement[3]
        update_folder    = statement[4].tr ")", ""

        NibaitoBajongestion::Bajoneuf.create_repo(repo_name, main_name, branch_directory, update_folder)
      elsif statement[0] == "(cdr" # Create directory
        dir_name = statement[1].tr ")", ""

        NibaitoBajongestion::CourantAnnuaire.create_directory(dir_name)
      elsif statement[0] == "(crc" # Create repo courant
        dir_name         = statement[1]
        file_name        = statement[2]
        initial_contents = statement[3].tr ")", ""

        NibaitoBajongestion::CourantAnnuaire.create_repo_courant(dir_name, file_name, initial_contents)
      elsif statement[0] == "(cbr" # Create branch repo
        dir_name         = statement[1]
        file_name        = statement[2]
        initial_contents = statement[3].tr ")", ""

        NibaitoBajongestion::Biferquer.create_branch_repo(dir_name, file_name, initial_contents)
      elsif statement[0] == "(cpb" # Copy Branch
        branch_file = statement[1]
        destination = statement[2].tr ")", ""

        NibaitoBajongestion::Biferquer.copy_branch(branch_file, destination)
      elsif statement[0] == "(arb" # Archive Branch
        archive_name = statement[1]
        branch_name  = statement[2]
        update_dir   = statement[3].tr ")", ""

        NibaitoBajongestion::Biferquer.archive_branch(archive_name, branch_name, update_dir)
      elsif statement[0] == "(tct"
        timeline_name = statement[1]
        dirname       = statement[2]
        filename      = statement[3]
        file_content  = statement[4].tr ")", ""

        NibaitoBajongestion::Tabuma.create_timeline(timeline_name, dirname, filename, file_content)
      elsif statement[0] == "(cpt"
        taboo_file  = statement[1]
        destination = statement[2].tr ")", ""

        NibaitoBajongestion::Tabuma.copy_taboo(taboo_file, destination)
      else
        puts "Erreur: Non fonction"
      end
    end
  end
end

class NuebyteScriptingLanguage
  ######################################################################################
  #                            Interpreters And Interactivia                           #
  ######################################################################################
  def self.nuebyte_repl
    puts "Welcome to the Nuebyte Interpreter, compiled on Linux."

    loop do
      print " >>> "
      line = gets.not_nil!.chomp

      repl_script(line)
    end
  end

  def self.from_script
    file_name = ARGV[0].to_s

    script      = File.read_lines("#{file_name}")
    total_lines = script.size.to_i
    index = 0

    total_lines.times do
      current_line = script[index].chomp

      repl_script(current_line)

      index = index + 1
    end
  end

  def self.repl_script(line)
    istack = File.read_lines("data/istack/istack.txt")
    sstack = File.read_lines("data/sstack/sstack.txt")

    statement = line

    # Checks for function names && does further processing.
    if statement == "cls"; system("clear")

    # Checks for numbers
    elsif statement == "-9"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-8"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-7"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-6"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-5"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-4"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-3"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-2"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-1"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-0"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "0"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "1"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "2"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "3"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "4"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "5"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "6"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "7"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "8"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "9"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }

    # Checks for letters.
    elsif statement == "A"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "B"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "C"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "D"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "E"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "F"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "G"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "H"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "I"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "J"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "K"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "L"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "M"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "N"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "O"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "P"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Q"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "R"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "S"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "T"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "U"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "V"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "W"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "X"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Y"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Z"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "a"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "b"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "c"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "d"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "e"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "f"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "g"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "h"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "i"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "j"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "k"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "l"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "m"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "n"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "o"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "p"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "q"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "r"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "s"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "t"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "u"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "v"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "w"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "x"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "y"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "z"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == " "; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "_"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

    ## Search Space
    elsif statement == "two"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "2" }
    elsif statement == "fro"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "4" }
    elsif statement == "six"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "6" }
    elsif statement == "eit"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "8" }

    ## Prime Numbers
    elsif statement == "tre"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "3" }
    elsif statement == "fiv"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "5" }
    elsif statement == "sev"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "7" }
    elsif statement == "nin"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "9" }

    ## symbols
    elsif statement == "("; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == ")"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == ":"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "\n"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "
" }

    elsif statement ==          "."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==         ".."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==        "..."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==        "..|"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==       "..|."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==      "..|.."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==     "..|..."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==    "..|...."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==   "..|....."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "..|......"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "..|......."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "..||......"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "..|||....."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "..||||...."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "..|||||..."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "..||||||.."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "..|||||||."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == ".|.|.|...."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == ".|.|.||..."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == ".|.|..||.."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == ".|.|...||."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "..|..|..|."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == ".||.||.||."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "|||.|||.||"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "||.|||.||."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "||...||.||"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

    ## Stack Mananagement
    elsif statement ==     "pstack";
      old_sstack_index = 0
      old_sstack       = File.read_lines("data/sstack/sstack.txt")
      old_sstack_size  = old_sstack.size.to_i

      total_values = [] of String
      total_size   = 0
      total_index  = 0

      old_sstack_size.times do
      new_value = old_sstack[old_sstack_index]

      total_values = total_values.push(new_value)
        total_size = total_size + 1

        old_sstack_index = old_sstack_index + 1
      end

      total_size.times do
        print total_values[total_index].chomp

        total_index = total_index + 1
      end

      puts " "
    elsif statement == "cstack"
      File.open("data/sstack/sstack.txt", "w") { |f| f.puts "" }
    elsif statement == "istack";
      old_istack_index = 0
      old_istack       = File.read_lines("data/istack/istack.txt")
      old_istack_size  = old_istack.size.to_i

      total_values = [] of Int64

      old_istack_size.times do
        new_value = old_istack[old_istack_index].strip
        new_value = new_value.to_i

        total_values = total_values.push(new_value)

        old_istack_index = old_istack_index + 1
      end

      puts total_values.sum
    elsif statement == "zstack"
      File.open("data/istack/istack.txt", "w") { |f| }
    elsif statement == "ext"
      abort
    else
      ####################################################################################################
      #                                      Primary Lisp Interpreter                                    #
      ####################################################################################################
      statement = statement.tr %Q("), %Q()
      statement = statement.tr ")", %Q()

      statement = statement.split(" ")
      final_token = statement[-1]
      subtoken    = final_token.split("")
 
      size_limit = statement.size.to_i 

      if    statement[0] == "#"
      elsif statement[0] == ";"
      elsif statement[0] == "//"
      elsif statement[0] == "--"
      elsif statement[0] == ""
      elsif statement[0] == "
"
      # Legacy Encrire
      elsif statement[0] == "(enc"
        size_limit = statement.size.to_i
        index = 0

      size_limit.times do
        if    statement[index] == "(enc"
        else
          expression = statement[index].tr ")", ""

          print "#{expression} "
        end

        index = index + 1
      end
        
      puts " "

    ## Everything Else
    elsif statement[0] == "(encf"
      new_stm1 = statement[1].tr "(", ""
      new_stm1 = new_stm1.tr ")", ""

      new_stm2 = statement[2].tr "(", ""
      new_stm2 = new_stm2.tr ")", ""

      new_stm3 = statement[3].tr "(", ""
      new_stm3 = new_stm3.tr ")", ""

      empstr("#{new_stm1} #{new_stm2}", new_stm3)
    elsif statement[0] == "(dun"
      num_one = statement[1].to_i

      num_two = statement[2].tr ")", ""
      num_two = statement[2].to_i

      numbers = [num_one, num_two] of Int64

      puts " => #{numbers.sum}"
    elsif statement[0] == "(trn"
      num_one = statement[1].to_i

      num_two = statement[2].to_i

      num_tre = statement[3].tr ")", ""
      num_tre = statement[3].to_i

      numbers = [num_one, num_two, num_tre] of Int64

      puts " => #{numbers.sum}"
    elsif statement[0] == "(shn"
      smaller_percent = statement[1].to_f
      larger_percent  = statement[2].to_f

      surprise = smaller_percent / larger_percent

      puts " => #{surprise}"
    elsif statement[0] == "(gcb" # Get color count for any given color palette.
      power = 2

      bit_size      = statement[1].tr ")", ""
      bit_size      = bit_size.to_i

      data = [power, bit_size] of Int64

      total_size = power**bit_size

      puts total_size
    elsif statement[0] == "(gcc" # Get color count for any given color palette.
      power = 2
      bit_size      = statement[1].to_i

      if bit_size > 48
        puts "Error: Bit Size To High"
      else
        channel_count = statement[2].tr ")", ""
        channel_count = channel_count.to_i

        data = [power, bit_size, channel_count] of Int64

        total_size = ((data[0] ** data[1]) * data[2]) #.to_s

        puts " => For any given channel of #{power**bit_size} colors, factoring all channels: #{total_size}."
      end

    ## Atoll
    elsif statement[0] == "(rae"
      raiteau(statement[1], statement[2], statement[3],
              statement[4], statement[5], statement[6])
    elsif statement[0] == "(ato"
      atoll(statement[1], statement[2], statement[3],
            statement[4], statement[5], statement[6])
    elsif statement[0] == "(gro"
      y = statement[1].to_i
      x = statement[2].to_i
      z = statement[3].to_i

      vault_one = statement[4]
      vault_two = statement[5]
      vault_tre = statement[6]

      ground_radar(y, x, z, [ vault_one, vault_two, vault_tre ])

    ## Investigatif
    elsif statement[0] == "(nom"
      nom(statement[1])
    elsif statement[0] == "(but"
      buttai(statement[1])
    elsif statement[0] == "(tem"
      temps(statement[1])
    elsif statement[0] == "(fuk"
      fukin(statement[1])
    elsif statement[0] == "(mot"
      motif(statement[1])
    elsif statement[0] == "(hon"
      hono(statement[1])
    elsif statement[0] == "(jik"
      jiko(statement[1], statement[2], statement[3])

    ## Clothing Types
    elsif statement[0] == "(arc"
      arc(statement[1], statement[2], statement[3])
    elsif statement[0] == "(cor"
      cor(statement[1], statement[2], statement[3])
    elsif statement[0] == "(jup"
      jup(statement[1], statement[2], statement[3])
    elsif statement[0] == "(bas"
      bas(statement[1], statement[2], statement[3])
    elsif statement[0] == "(sab"
      sab(statement[1], statement[2], statement[3])

    ## Obelisk Mechanics
    elsif statement[0] == "(obe1"
      trimmed_token = statement[1].tr ")", ""

      Obelisk::DataRecycling.obelisk(trimmed_token)
    elsif statement[0] == "(obe2"
      trimmed_token = statement[2].tr ")", ""

      new_string = statement[1] + " " + trimmed_token

      Obelisk::DataRecycling.obelisk(new_string)
    elsif statement[0] == "(obe3"
      trimmed_token = statement[3].tr ")", ""

      new_string = statement[1] + " " + statement[2] + " " + trimmed_token

      Obelisk::DataRecycling.obelisk(new_string)
    elsif statement[0] == "(obe4"
      trimmed_token = statement[3].tr ")", ""

      new_string = statement[1] + " " + statement[2] + " " + statement[3] + " " + trimmed_token

      Obelisk::DataRecycling.obelisk(new_string)
    elsif statement[0] == "(obe5"
      trimmed_token = statement[3].tr ")", ""

      new_string = statement[1] + " " + statement[2] + " " + statement[3] + " " + statement[4] + " " + trimmed_token

      Obelisk::DataRecycling.obelisk(new_string)
    elsif statement[0] == "(obe6"
      trimmed_token = statement[3].tr ")", ""

      new_string = statement[1] + " " + statement[2] + " " + statement[3] + " " + statement[4] + " " + statement[5] + " " + trimmed_token

      Obelisk::DataRecycling.obelisk(new_string)
    elsif statement[0] == "(obe7"
      trimmed_token = statement[3].tr ")", ""

      new_string = statement[1] + " " + statement[2] + " " + statement[3] + " " + statement[4] + " " + statement[5] + " " + statement[6] + trimmed_token

      Obelisk::DataRecycling.obelisk(new_string)
    elsif statement[0] == "(obebyte"
      new_script = <<-OBESCRIPT
      (bytepre #{statement[1]} #{statement[2]} #{statement[3]} #{statement[4]} #{statement[5]} #{statement[6]})
      (dms #{statement[7]})
      OBESCRIPT

      Obelisk::DataRecycling.obelisk_script(new_script)
    elsif statement[0] == "(obetorigaru"
      new_script = <<-OBESCRIPT
      (torigaru :garou_une #{statement[1]} :garou_deux #{statement[2]} :garou_trois #{statement[3]})
      (dms #{statement[4]})
      OBESCRIPT

      Obelisk::DataRecycling.obelisk_script(new_script)
    elsif statement[0] == "(obespon"
      person_one_left_finger  = statement[1]
      person_one_right_finger = statement[2]
      person_two_left_finger  = statement[3]
      person_two_right_finger = statement[4].tr ")", ""

      two_magic_tricks = "(spon #{person_one_left_finger} #{person_one_right_finger} #{person_two_left_finger} #{person_two_right_finger})"

      Obelisk::DataRecycling.obelisk_script(two_magic_tricks)
    elsif statement[0] == "(sca"
      search_space = statement[1].tr ")", ""
      search_space = statement[1].size.to_i

      search_space.times do
        Obelisk::DataRecycling.scatter_ashes
      end
    elsif statement[0] == "(snu"
      search_space = statement[1].tr ")", ""
      search_space = statement[1].size.to_i

      file_limit = statement[2].tr ")", ""
      file_limit = file_limit.to_i

      search_space.times do
        Obelisk::DataRecycling.scatter_script(file_limit)
      end

    ############################################################################################
    #                                 Prolog Like Declarative Logic                            #
    ############################################################################################
    # This declares statements in different word orders for different kinds of logical         #
    # logical operations are arent related to pure string operations.                          #
    ############################################################################################
    elsif statement[0] == "(obf"
      object  = statement[1].tr "(", ""
      subject = statement[2].tr ",", ""
      verb    = statement[3].tr ")", ""

      if object.nil?
        puts "Erreur: Il y n est un objet."
      end

      if subject.nil?
        puts "Erreur: Il y n est un sujet."
      end

      if verb.nil?
        puts "Erreur: Il y n est un verb."
      end

      print osv(object, subject, verb)
    elsif statement[0] == "(suf"
      subject = statement[1].tr "(", ""
      object  = statement[2].tr ",", ""
      verb    = statement[3].tr ")", ""

      if subject.nil?
        puts "Erreur: Il y n est un sujet."
      end

      if object.nil?
        puts "Erreur: Il y n est un objet."
      end

      if verb.nil?
        puts "Erreur: Il y n est un verb."
      end

      puts sov(subject, object, verb)
    elsif statement[0] == "(vof"
      verb    = statement[1].tr "(", ""
      object  = statement[2].tr ",", ""
      subject = statement[3].tr ")", ""

      if verb.nil?
        puts puts "Erreur: Il y n est un verb."
      end

      if object.nil?
        puts "Erreur: Il y n est un objet."
      end

      if subject.nil?
        puts "Erreur: Il y n est un sujet."
      end

      puts vos(verb, object, subject)
    elsif statement[0] == "(opre"
      # First OSV
      object1  = statement[1].tr "(", ""
      object1  = object1.tr ")", ""

      subject1 = statement[2].tr ",", ""
      subject1 = subject1.tr "(", ""
      subject1 = subject1.tr ")", ""

      verb1 = statement[3].tr ")", ""
      verb1 = verb1.tr ")", ""

      if object1.nil?
        puts "Erreur: Il y n est un objet 1."
      end

      if subject1.nil?
        puts "Erreur: Il y n est un sujet 1."
      end

      if verb1.nil?
        puts "Erreur: Il y n est un verb 1."
      end

      # Second OSV
      object2 = statement[4].tr "(", ""
      object2 = object2.tr ")", ""

      subject2 = statement[5].tr ",", ""
      subject2 = subject2.tr "(", ""
      subject2 = subject2.tr ")", ""

      verb2 = statement[6].tr ")", ""
      verb2 = verb2.tr ")", ""

      if object2.nil?
        puts "Erreur: Il y n est un objet 2."
      end

      if subject2.nil?
        puts "Erreur: Il y n est un sujet 2."
      end

      if verb2.nil?
        puts "Erreur: Il y n est un verb 2."
      end

      # Third OSV
      object3 = statement[7].tr "(", ""
      object3 = object3.tr ")", ""

      subject3 = statement[8].tr ",", ""
      subject3 = subject3.tr "(", ""
      subject3 = subject3.tr ")", ""

      verb3 = statement[9].tr ")", ""
      verb3 = verb3.tr ")", ""

      if object3.nil?
        puts "Erreur: Il y n est un objet 3."
      end

      if subject3.nil?
        puts "Erreur: Il y n est un sujet 3."
      end

      if verb3.nil?
        puts "Erreur: Il y n est un verb 3."
      end

      a = osv(object1, subject1, verb1)
      b = osv(object2, subject2, verb2)
      c = osv(object3, subject3, verb3)

      bytepre(:osv_une, a, :osv_deux, b, :osv_trois, c)

    ############################################################################################
    #                                      Game Mechanics                                      #
    ############################################################################################
    elsif statement[0] == "(slp"
      wait_tick = statement[1].tr ")", ""
      wait_tick = wait_tick.to_i

      sleep wait_tick.seconds
    elsif statement[0] == "(fwt)"
      gets.not_nil!.chomp

    ############################################################################################
    #                                  Targeted Hallucinations                                 #
    ############################################################################################
    # This allows the developer to do controlled or targeted hallucinations rather than the    #
    # model completely letting loose and having factually innaccurate data trickle throughout  #
    # the rest of the program.                                                                 #
    ############################################################################################
    elsif statement[0] == "(spon"
      person_one_left_finger  = statement[1]
      person_one_right_finger = statement[2]
      person_two_left_finger  = statement[3]
      person_two_right_finger = statement[4].tr ")", ""

      Filters.ocasbesce(person_one_left_finger, person_one_right_finger,
                        person_two_left_finger, person_two_right_finger)

    elsif statement[0] == "(prespon"
      trimmed_datapoint = statement[12].tr ")", ""

      Filters.predict_spoons(statement[1],  statement[2],  statement[3],      statement[4],
                             statement[5],  statement[6],  statement[7],      statement[8],
                             statement[9], statement[10], statement[11], trimmed_datapoint)

    # Machine Learning Mechanics
    elsif statement[0] == "(bytepre"
      first_symbol      = statement[1]
      first_description = statement[2]

      second_symbol      = statement[3]
      second_description = statement[4]

      third_symbol       = statement[5]
      third_description  = statement[6]

      bytepre(first_symbol, first_description,
              second_symbol, second_description,
              third_symbol, third_description)
    elsif statement[0] == "(byteques"
      first_symbol  = statement[1]; first_description = statement[2]
      second_symbol = statement[3]; second_description = statement[4]
      third_symbol  = statement[5]; third_description  = statement[6]

      bytepre(first_symbol, first_description,
              second_symbol, second_description,
              third_symbol, third_description)

      current_probability = File.read("data/statistics/probability/current_probability.txt").to_f

      TreeStructure.inference(current_probability, [statement[7],  statement[8],
                                                    statement[9], statement[10],
                                                                  statement[11]])
    elsif statement[0] == "(papre"
      first_symbol      = statement[1]
      first_description = statement[2]

      second_symbol      = statement[3]
      second_description = statement[4]

      third_symbol       = statement[5]
      third_description  = statement[6].tr ")", ""

      papre(first_symbol, first_description,
            second_symbol, second_description,
            third_symbol, third_description)
    elsif statement[0] == "(dms"
      search_limit = statement[1].tr ")", ""
      search_limit = search_limit.to_i

      search_limit.times do
        dynamic_mode_switcher
      end

      current_probability = File.read("data/statistics/probability/current_probability.txt").to_f
      current_information = File.read("data/statistics/label/current_information.txt")

      first_odds = 1 / current_probability
      second_odds = 1 / (1 - current_probability)

      puts "#{current_information} is #{first_odds} in favor and #{second_odds} against."

    ##############################################################################################
    #                                         Metaempilation                                     #
    ##############################################################################################
    # This is for creating new scripts that do empilation, the distinction being that these      #
    # are written to nuebyte script rather than directly to crystal and compiled. Standard math  #
    # empilation writes to the stack directly, while metaempilation uses Nuescript as its IR     #
    # representation.                                                                            #
    ##############################################################################################
    elsif statement[0] == "(es2"
      new_stm1 = statement[1].tr "(", ""
      new_stm1 = new_stm1.tr ")", ""

      new_stm2 = statement[2].tr "(", ""
      new_stm2 = new_stm2.tr ")", ""

      new_stm3 = statement[3].tr "(", ""
      new_stm3 = new_stm3.tr ")", ""

      empstr("#{new_stm1} #{new_stm2}", new_stm3)
    elsif statement[0] == "(es3"
      new_stm1 = statement[1].tr "(", ""
      new_stm1 = new_stm1.tr ")", ""

      new_stm2 = statement[2].tr "(", ""
      new_stm2 = new_stm2.tr ")", ""

      new_stm3 = statement[3].tr "(", ""
      new_stm3 = new_stm3.tr ")", ""

      new_stm4 = statement[4].tr "(", ""
      new_stm4 = new_stm4.tr ")", ""

      empstr("#{new_stm1} #{new_stm2} #{new_stm3}", new_stm4)
    elsif statement[0] == "(es4"
      new_stm1 = statement[1].tr "(", ""
      new_stm1 = new_stm1.tr ")", ""

      new_stm2 = statement[2].tr "(", ""
      new_stm2 = new_stm2.tr ")", ""

      new_stm3 = statement[3].tr "(", ""
      new_stm3 = new_stm3.tr ")", ""

      new_stm4 = statement[4].tr "(", ""
      new_stm4 = new_stm4.tr ")", ""

      new_stm5 = statement[5].tr "(", ""
      new_stm5 = new_stm5.tr ")", ""

      empstr("#{new_stm1} #{new_stm2} #{new_stm3} #{new_stm4}", new_stm5)
    elsif statement[0] == "(es5"
      new_stm1 = statement[1].tr "(", ""
      new_stm1 = new_stm1.tr ")", ""

      new_stm2 = statement[2].tr "(", ""
      new_stm2 = new_stm2.tr ")", ""

      new_stm3 = statement[3].tr "(", ""
      new_stm3 = new_stm3.tr ")", ""

      new_stm4 = statement[4].tr "(", ""
      new_stm4 = new_stm4.tr ")", ""

      new_stm5 = statement[5].tr "(", ""
      new_stm5 = new_stm5.tr ")", ""

      new_stm6 = statement[6].tr "(", ""
      new_stm6 = new_stm6.tr ")", ""

      empstr("#{new_stm1} #{new_stm2} #{new_stm3} #{new_stm4} #{new_stm5}", new_stm6)

    #######################################################################################
    #                                    Empile Nombres                                   #
    #######################################################################################
    elsif statement[0] == "(en2"
      new_number1 = statement[1].to_i
      new_number2 = statement[2].to_i

      file_name = statement[3].tr ")", ""

      empint("#{new_number1} #{new_number2}", file_name)
    elsif statement[0] == "(en3"
      new_number1 = statement[1].to_i
      new_number2 = statement[2].to_i
      new_number3 = statement[3].to_i

      file_name = statement[4].tr ")", ""

      empint("#{new_number1} #{new_number2} #{new_number3}", file_name)
    elsif statement[0] == "(en4"
      new_number1 = statement[1].to_i
      new_number2 = statement[2].to_i
      new_number3 = statement[3].to_i
      new_number4 = statement[4].to_i

      file_name = statement[5].tr ")", ""

      empint("#{new_number1} #{new_number2} #{new_number3} #{new_number4}", file_name)
    elsif statement[0] == "(en5"
      new_number1 = statement[1].to_i
      new_number2 = statement[2].to_i
      new_number3 = statement[3].to_i
      new_number4 = statement[4].to_i

      new_number5 = statement[5].to_i

      file_name = statement[6].tr ")", ""

      empint("#{new_number1} #{new_number2} #{new_number3} #{new_number4} #{new_number5}", file_name)

    #######################################################################################
    #                                Nibaito And Mitsubaito                               #
    #######################################################################################
    # This is an experimental for of empiled code that allows for empiling sets of        #
    # consonant and vowel clusters.                                                       #
    #######################################################################################
    elsif statement[0] == "(empnib"
      new_stm1 = statement[1].tr "(", ""
      new_stm1 = new_stm1.tr ")", ""

      new_stm2 = statement[2].tr "(", ""
      new_stm2 = new_stm2.tr ")", ""

      new_stm3 = statement[3].tr "(", ""
      new_stm3 = new_stm3.tr ")", ""

      new_stm4 = statement[4].tr "(", ""
      new_stm4 = new_stm4.tr ")", ""

      new_stm5 = statement[5].tr "(", ""
      new_stm5 = new_stm5.tr ")", ""

      new_stm6 = statement[6].tr "(", ""
      new_stm6 = new_stm6.tr ")", ""

      empnib(new_stm1, new_stm2, new_stm3, new_stm4, new_stm5, new_stm6)

    #######################################################################################
    #                       Culturally Specific Idiomatic Expressions                     #
    #######################################################################################
    elsif statement[0] == "(torigaru"
      wolf_one = statement[1]
      wolf_two = statement[2]
      wolf_tre = statement[3].tr ")", ""

      # The loup-garou one remembers in cursed places that were once sacred.
      bytepre(:tgo_une,   statement[1],
              :tgo_deux,  statement[2],
              :tgo_trois, statement[3])

    elsif statement[0] == "(wasbace" # An uncommon morse code format for hearing voices of the dead.
      file_name = statement[1]

      first_phoneme = statement[2].tr "("
      first_phoneme = first_phoneme.tr ")"

      second_phoneme = statement[3].tr "("
      second_phoneme = second_phoneme.tr ")"

      third_phoneme = statement[4].tr "("
      third_phoneme = third_phoneme.tr ")"

      fourth_phoneme = statement[5].tr "("
      fourth_phoneme = fourth_phoneme.tr ")"

      fifth_phoneme = statement[6].tr "("
      fifth_phoneme = fifth_phoneme.tr ")"

      sixth_phoneme = statement[7].tr "("
      sixth_phoneme = sixth_phoneme.tr ")"

      wasbace()
    elsif statement[0] == "(ext)"
      abort
    else
      "Error: No such function."
    end
  end
end
