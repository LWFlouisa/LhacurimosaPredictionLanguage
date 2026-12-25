class Empilation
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

  def self.empstr(input, file_name)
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

  def self.empnib(*kargs)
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

  def self.empint(input, file_name)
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
end

class Globals
  macro define_method(name, content)
    def {{name}}
      {{content}}
    end
  end

  define_method self.create_global(file_name, file_content), File.open(file_name, "w") { |f| f.puts file_content }
end

class Filters
  # wane bhineb [ window pane shines brightly ]
  # bat larts [ black cat farts loudly ]
  # wlays qhess [ winona plays chess quietly ]
  # lookshelf parries [ large bookshelf carries pamphlets ]
  # boffee rug [ big coffee mug rests ]
  # brinks silk [ bianca drinks milk shakes ]
  # sright qarkens [ starlight bright darkens quickly ]
  # wat fuman [ werebears eat human flesh ]

  def self.floating_finger(a, b)
    right = [":right_finger", a.split(" ")]
    left  = [":left_finger",  b.split(" ")]

    floating = [":floating_finger", right[1][1], left[1][0]]

    puts "#{floating[0]} #{floating[1]}_#{floating[2]}"
  end

  def self.floating_finger_null(a, b)
    right = [":right_finger", a.split(" ")]
    left  = [":left_finger",  b.split(" ")]

    floating = [":floating_finger", right[1][1], left[1][0]]

    "#{floating[0]} #{floating[1]}_#{floating[2]}"
  end

  def self.spooney(first_word, second_word)
    first_replacement = first_word.split("")
    second_replacement = second_word.split("")

    spooned_first = first_word.tr first_replacement[0], second_replacement[0]
    spooned_second = second_word.tr second_replacement[0], first_replacement[0]

    "#{spooned_first} #{spooned_second}"
  end

  def self.transpile(file_name, file_contents)
    new_file = <<-TRANSPILE
    #{file_contents}
    TRANSPILE

    File.open(file_contents, "w") { |f|
      f.puts new_file
    }
  end

  # The collission between floating fingers and spoonerisms.
  def self.ocasbesce(a, b, c, d) # ocaoh_sbeliskr
    if a.nil?
      puts "Erreur: Il y es ne ocasbesce de [A]."
    end

    if b.nil?
      puts "Erreur: Il y es ne ocasbesce de [B]."
    end

    if c.nil?
      puts "Erreur: Il y es ne ocasbesce de [C]."
    end

    if d.nil?
      puts "Erreur: Il y es ne ocasbesce de [D]."
    end

    Filters.floating_finger(spooney(a, b), spooney(c, d))
  end

  def self.ocasbesce_null(a, b, c, d) # ocaoh_sbeliskr
    if a.nil?
      puts "Erreur: Il y es ne ocasbesce de [A]."
    end

    if b.nil?
      puts "Erreur: Il y es ne ocasbesce de [B]."
    end

    if c.nil?
      puts "Erreur: Il y es ne ocasbesce de [C]."
    end

    if d.nil?
      puts "Erreur: Il y es ne ocasbesce de [D]."
    end

    Filters.floating_finger_null(spooney(a, b), spooney(c, d))
  end

  def self.cana_sunos(a, b, c, d)
    if a.nil?
      puts "Erreur: Il y es ne cana_sunos de [A]."
    end

    if b.nil?
      puts "Erreur: Il y es ne cana_sunos de [B]."
    end

    if c.nil?
      puts "Erreur: Il y es ne cana_sunos de [C]."
    end

    if d.nil?
      puts "Erreur: Il y es ne cana_sunos de [D]."
    end

    floating_finger(spooney(a, b), spooney(c, d))
  end

  def self.ocatfasba(a, b, c, d)
    if a.nil?
      puts "Erreur: Il y es ne ocatfasba de [A]."
    end

    if b.nil?
      puts "Erreur: Il y es ne ocatfasba de [B]."
    end

    if c.nil?
      puts "Erreur: Il y es ne ocatfasba de [C]."
    end

    if d.nil?
      puts "Erreur: Il y es ne ocatfasba de [D]."
    end

    Filters.floating_finger(spooney(a, b), spooney(c, d))
  end

  def self.predict_spoons(*args)
    a, b, c, d,
    e, f, g, h,
    i, j, k, l = args

    first_finger  = floating_finger(spooney(a, b), spooney(c, d))
    second_finger = floating_finger(spooney(e, f), spooney(g, h))
    third_finger  = floating_finger(spooney(i, j), spooney(k, l))

    bytepre(:hallucination_one,  first_finger,
            :hallucination_two, second_finger,
            :hallucination_tre,  third_finger)
  end

  def self.transpile_spoons(*args)
    search_space, file_name, a, b, c, d,
                             e, f, g, h,
                             i, j, k, l = args

    first_finger  = floating_finger(spooney(a, b), spooney(c, d))
    second_finger = floating_finger(spooney(e, f), spooney(g, h))
    third_finger  = floating_finger(spooney(i, j), spooney(k, l))

    Filters.transpile(file_name, "hlim #{search_space} #{first_finger} #{second_finger} #{third_finger}")
  end
end

class Metadoc
  def self.doc_outfit(*args)
    meta_fname, fname, color,
    shape,      size = args

    File.open("scripts/#{meta_fname}.awa", "a") { |f|
      f.puts "#{fname} #{color} #{shape} #{size}"
    }
  end

  ## Metadocumentation
  #def self.doc_outfit2(file_name, file_contents), File.open("scripts/#{meta_fname}.awa", "a") { |f| f.puts file_contents }

  ## Document machine learning
  #define_method self.doc_cfs(file_name, file_output), File.open(file_name, "w") { |f| f.puts file_output }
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
