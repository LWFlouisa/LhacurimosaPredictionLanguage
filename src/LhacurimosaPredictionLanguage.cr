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

######################################################################################
#                                     Basic DSL                                      #
######################################################################################
# These are the basic tools for the general purpose aspects of the scripting system, #
# that don't cover more complex use cases. For now these are grouped into a module   #
# group for ease of organization.                                                    #
######################################################################################
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.encrire(input), print input
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.encrireln(input), puts input

define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.ne2(first_noun, second_noun), print "Ne #{first_noun} ou #{second_noun}, "
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.mais2(first_noun, second_noun), puts "mais c'est #{third_noun}."

define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.cette2(noun, color), SuccessorDSL.enc("Cette #{noun} est #{color}. ")
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.maisette2(noun, color), SuccessorDSL.enc("Maisette #{noun} est #{color}. ")
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.sinon2(noun, c1, c2, c3), SuccessorDSL.enclg("Sinon cette #{noun} n'est #{c1} ou #{c2}, mais c'est #{c3}.")

define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.osv2(o, s, v), "(osv #{o} #{s} #{v})"
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.sov2(s, o, v), "(sov #{s} #{o} #{v})"
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.vos2(v, o, s), "(vos #{v} #{o} #{s})"

## Uncertain Use
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.vso2(v, o, s), "(vso #{v} #{s} #{o})"

## Lists
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.liste2(*indices), indices

## Specialized Types
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.pgramo2(o, s, v), "(obf #{o}, #{s}, #{v})"
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.ntupeo2(o, s, v), "(obf #{o}, #{s}, #{v})"
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.pgrams2(s, o, v), "(suf #{s}, #{o}, #{v})"
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.ntupes2(s, o, v), "(suf #{s}, #{o}, #{v})"
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.pgramv2(v, o, s), "(vof #{v}, #{o}, #{s})"
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.ntupev2(v, o, s), "(vof #{v}, #{o}, #{s})"

## Matrice
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.matrice2(a, b, c), [[[a, a, a], [a, a, b], [a, a, c]], [[b, b, a], [b, b, b], [b, b, c]], [[c, c, a], [c, c, b], [c, c, c]]]

### Selectors
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.row1_2(a, b, c), [a, b, c].sample
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.col1_2(a, b, c), [a, b, c].sample
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.arr1_2(a, b, c), [a, b, c].sample

## Color Science
#   p1 p2 p3 p4 p5 p6 p7
# r r1 r2 r3 r4 r5 r6 r7
# g g1 g2 g3 g4 g5 g6 g7
# b b1 b2 b3 b4 b5 b6 b7

# define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.color_science(), [[a1, b1, c1, d1, e1, f1, g1, h1, i1], [a2, b2, c2, d2, e2, f2, g2, h2, i2], [a3, b3, c3, d3, e3, f3, g3, h3, i3]]

## Color Selectors
# define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.color_row(a, b, c), [a, b, c].sample
# define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.color_col(a, b, c, d, e, fu, g, h, i), [a, b, c, d, e, fu, g, h, i].sample

## Liminal Selector
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.lim1_2(a, b), [a, b].sample

## Basic Math
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.add1_2(fn, sn), SuccessorDSL.enclg(fn + sn)
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.sub1_2(fn, sn), SuccessorDSL.enclg(fn - sn)
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.div1_2(fn, sn), SuccessorDSL.enclg(fn / sn)
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.mul1_2(fn, sn), SuccessorDSL.enclg(fn * sn)
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.mod1_2(fn, sn), SuccessorDSL.enclg(fn % sn)

## Complex Math
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.expo2(fn, sn), SuccessorDSL.enclg(fn ** sn)
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.gcb2(bit_size), SuccessorDSL.enclg(bit_size)
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.gcc2(bit_size, channel_count), SuccessorDSL.enclg((bit_size ** 2) * channel_count)

### Convert probability to odds
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.cvo1(probability, from_one), SuccessorDSL.enclg(SuccessorDSL.div(from_one, probability))

################################################################################################
#                            French Terms And Idioms That Might Change                         #
################################################################################################
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.flaner(a, b), puts "Vous flaner pour #{a} a #{b}."
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.buisaut(a, b), puts "Vous buisaut de #{a} a #{b}."

## To hold onto a rock ledge.
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.entreintiwadano(a, b), puts "Vous entraintiwadano de #{a} a #{b}."
    
## Break into a portion of the estate of the Atana's at a specific location.
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.entreintatana(a, b), puts "Vous entraint de #{a} a #{b}."

## Transfer blood from monster to maid.
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.morsurenekku(a, b), puts "Vous manger ana nekku #{a}, souhaitez-vous transferer a #{b}?"
    
## Merci kill a specific dying monster.
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.coup_de_grace(a), puts "Vous coupe un coupe de grace sur #{a}."

## Disarm trap at desired location.
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.busokaijoplege(a, b), puts "Vous busokaiplege un plege #{a} #{b}."

## Exit current menu and switch to desired menu.
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.viola(a), puts "Viola cette menu #{a}, ouvert #{b}."

## Play example scenes ahead of time to know what wrong paths are without risking MC's life.
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.appel_du_vide(a, b), puts "En cette vide, vous mort en #{a}, par #{b}."

#######################################################################################################################
#                                                Dystopian Command Structure                                          #
#######################################################################################################################
# The context of this commaand structure assumes a Franco-Japanese War context in my science fic setting, and         #
# therefore are not intended as a good thing, but representative of how much society has left to go before men and    #
# women are truly equal. Neuter honorifics are a special case, as they can take on a women's form, and yet have all   #
# of the abilities that any male unit can have in campaign structures.                                                #
#                                                                                                                     #
# In context, this specific DSL evolved out of a mental excercise for managing how people change the context around a #
# word rather than the word directly in order to rapidly alter its meaning. Here the "toxic mushroom" being used as   #
# an example to indicate that which contains a literal meaning, and meaning where someone refers to someone as being  #
# a "toxic mushroom."                                                                                                 #
#######################################################################################################################
#                                                Masculine Gender Honorifics                                          #
#######################################################################################################################
# Masculine honorifics are the main honorific system, with the implicit assumption that such units default to         #
# masculine oriented units of command. Women only very recently became able to join resistance paramilitaries in this #
# science fiction setting, with the expectation that they use feminine honorifics. Therefore part of a mens units     #
# training is in detecting infiltrators that are female in gender, and therefore require different processing.        #
#######################################################################################################################
#                                                  Feminine Gender Honorifics                                         #
#######################################################################################################################
# Feminine honorifics largely match the masculine system, except that feminine honorific units are their own system   #
# of command organizationally. This has implications down the road such as the kind of missions they might be sent    #
# on to get information about enemy militaries.                                                                       #
#                                                                                                                     #
# This has sense been baked into general Ahuzacos culture by having otherwise anarchist groups still using said       #
# systems of command when getting information about fascists, and other types of male dominated units.                #
#######################################################################################################################
#                                                    Neuter Gender Honorifics                                         #
#######################################################################################################################
# Nuetral honorifcs are used primarily to refer to machines like AI systems and androids, and noteable for being the  #
# only category where baby AI systems can speak and obey authority when ones honorific is Kun.                        #
#######################################################################################################################

#######################################################################################################################
#                                                  Male Intellgence                                                   #
#######################################################################################################################
define_module_group HonorificActions, Samu, CemotuObjet,         self.fruit(nom_de_fruit), nom_de_fruit     #.strip
define_module_group HonorificActions, Samu, CemotuObjet,       self.viande(nom_de_viande), nom_de_viande    #.strip
define_module_group HonorificActions, Samu, CemotuObjet, self.chaussure(nom_de_chaussure), nom_de_chaussure #.strip

define_module_group HonorificActions, Samu, CemotuSujet,  self.moi(acteur), acteur #.strip
define_module_group HonorificActions, Samu, CemotuSujet,  self.toi(acteur), acteur #.strip
define_module_group HonorificActions, Samu, CemotuSujet,  self.ils(acteur), acteur #.strip
define_module_group HonorificActions, Samu, CemotuSujet, self.ells(acteur), acteur #.strip
define_module_group HonorificActions, Samu, CemotuSujet,  self.noi(acteur), acteur #.strip

define_module_group HonorificActions, Samu, CemotuVerb,   self.mange(food_type),   food_type #.strip
define_module_group HonorificActions, Samu, CemotuVerb, self.coupe(target_type), target_type #.strip

define_module_group HonorificActions, Samu, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Samu, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Samu, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Samu, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Samu, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one} #{clause_two}."
define_module_group HonorificActions, Samu, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one} #{clause_two}."
define_module_group HonorificActions, Samu, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one} #{clause_two}."
define_module_group HonorificActions, Samu, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one} #{clause_two}."

define_module_group HonorificActions, Samu, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Samu, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Samu, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Samu, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Samu, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Samu, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Samu, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Samu, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Samu, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Samu, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

define_module_group HonorificActions, Hikasu, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Hikasu, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Hikasu, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Hikasu, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Hikasu, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Hikasu, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Hikasu, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Hikasu, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Hikasu, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Hikasu, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Hikasu, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasu, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Hikasu, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasu, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasu, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasu, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Hikasu, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Hikasu, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Hikasu, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Hikasu, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Hikasu, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Hikasu, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Hikasu, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Hikasu, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Hikasu, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Hikasu, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Sanu, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Sanu, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Sanu, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Sanu, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Sanu, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Sanu, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Sanu, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Sanu, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Sanu, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Sanu, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Sanu, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sanu, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Sanu, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sanu, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sanu, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sanu, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Sanu, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Sanu, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Sanu, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Sanu, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Sanu, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Sanu, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Sanu, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Sanu, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Sanu, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Sanu, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Senpu, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Senpu, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Senpu, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Senpu, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Senpu, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Senpu, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Senpu, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Senpu, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Senpu, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Senpu, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Senpu, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpu, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Senpu, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpu, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpu, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpu, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Senpu, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Senpu, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Senpu, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Senpu, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Senpu, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Senpu, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Senpu, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Senpu, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Senpu, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Senpu, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Chanu, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Chanu, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Chanu, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Chanu, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Chanu, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Chanu, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Chanu, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Chanu, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Chanu, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Chanu, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Chanu, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chanu, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Chanu, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chanu, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chanu, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chanu, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Chanu, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Chanu, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Chanu, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Chanu, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Chanu, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Chanu, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Chanu, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Chanu, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Chanu, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Chanu, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

#######################################################################################################################
#                                                Female Intellgence                                                   #
#######################################################################################################################
define_module_group HonorificActions, Sama, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Sama, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Sama, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Sama, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Sama, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Sama, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Sama, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Sama, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Sama, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Sama, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Sama, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sama, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Sama, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sama, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sama, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sama, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Sama, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Sama, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Sama, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Sama, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Sama, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Sama, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Sama, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Sama, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Sama, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Sama, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Hikasa, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Hikasa, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Hikasa, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Hikasa, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Hikasa, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Hikasa, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Hikasa, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Hikasa, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Hikasa, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Hikasa, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Hikasa, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasa, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Hikasa, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasa, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasa, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasa, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Hikasa, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Hikasa, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Hikasa, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Hikasa, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Hikasa, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Hikasa, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Hikasa, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Hikasa, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Hikasa, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Hikasa, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Sana, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Sana, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Sana, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Sana, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Sana, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Sana, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Sana, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Sana, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Sana, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Sana, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Sana, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sana, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Sana, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sana, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sana, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sana, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Sana, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Sana, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Sana, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Sana, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Sana, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Sana, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Sana, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Sana, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Sana, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Sana, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Senpa, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Senpa, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Senpa, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Senpa, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Senpa, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Senpa, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Senpa, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Senpa, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Senpa, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Senpa, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Senpa, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpa, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Senpa, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpa, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpa, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpa, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Senpa, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Senpa, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Senpa, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Senpa, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Senpa, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Senpa, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Senpa, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Senpa, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Senpa, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Senpa, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Chana, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Chana, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Chana, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Chana, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Chana, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Chana, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Chana, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Chana, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Chana, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Chana, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Chana, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chana, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Chana, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chana, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chana, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chana, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Chana, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Chana, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Chana, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Chana, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Chana, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Chana, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Chana, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Chana, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Chana, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Chana, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

#######################################################################################################################
#                                               Machine Intellgence                                                   #
#######################################################################################################################
## Honorific Actions
define_module_group HonorificActions, Samos, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Samos, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Samos, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Samos, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Samos, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Samos, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Samos, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Samos, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Samos, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Samos, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Samos, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Samos, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Samos, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Samos, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Samos, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Samos, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Samos, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Samos, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Samos, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Samos, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Samos, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Samos, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Samos, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Samos, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Samos, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Samos, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Hikasos, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Hikasos, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Hikasos, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Hikasos, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Hikasos, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Hikasos, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Hikasos, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Hikasos, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Hikasos, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Hikasos, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Hikasos, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasos, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Hikasos, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasos, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasos, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasos, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Hikasos, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Hikasos, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Hikasos, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Hikasos, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Hikasos, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Hikasos, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Hikasos, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Hikasos, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Hikasos, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Hikasos, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Sanos, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Sanos, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Sanos, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Sanos, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Sanos, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Sanos, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Sanos, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Sanos, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Sanos, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Sanos, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Sanos, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sanos, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Sanos, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sanos, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sanos, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sanos, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Sanos, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Sanos, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Sanos, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Sanos, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Sanos, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Sanos, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Sanos, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Sanos, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Sanos, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Sanos, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Senpos, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Senpos, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Senpos, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Senpos, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Senpos, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Senpos, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Senpos, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Senpos, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Senpos, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Senpos, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Senpos, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpos, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Senpos, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpos, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpos, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpos, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Senpos, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Senpos, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Senpos, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Senpos, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Senpos, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Senpos, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Senpos, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Senpos, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Senpos, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Senpos, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Chanos, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Chanos, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Chanos, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Chanos, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Chanos, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Chanos, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Chanos, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Chanos, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Chanos, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Chanos, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Chanos, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chanos, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Chanos, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chanos, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chanos, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chanos, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Chanos, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Chanos, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Chanos, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Chanos, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Chanos, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Chanos, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Chanos, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Chanos, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Chanos, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Chanos, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Kunos, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Kunos, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Kunos, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Kunos, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Kunos, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Kunos, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Kunos, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Kunos, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Kunos, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Kunos, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Kunos, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Kunos, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Kunos, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Kunos, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Kunos, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Kunos, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Kunos, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Kunos, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Kunos, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Kunos, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Kunos, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Kunos, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Kunos, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Kunos, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Kunos, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Kunos, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Tunos, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Tunos, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Tunos, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Tunos, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Tunos, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Tunos, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Tunos, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Tunos, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Tunos, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Tunos, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Tunos, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Tunos, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Tunos, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Tunos, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Tunos, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Tunos, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Tunos, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Tunos, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Tunos, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Tunos, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Tunos, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Tunos, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Tunos, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Tunos, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Tunos, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Tunos, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

#################################################################################################
#                                        Legacy Functionality                                   #
#################################################################################################
module AhuzacosLanguage
  #########################################################################################
  #                                   Subjects And Verbs                                  #
  #########################################################################################
  # The rest of the French grammar that doesn't need to have a specific word class.       #
  #########################################################################################
  class Subject
    def self.pronoun(specify_pronoun)
      specify_pronoun
    end
  end

  class Verb
    def self.mange(specify_eaten)
      "un / une mange #{specify_eaten}"
    end

    def self.coupe(specify_chopped)
      "un / une coupe #{specify_chopped}"
    end

    def self.tombe(specify_fallen)
      "un / une tombe #{specify_fallen}"
    end

    def self.caresse(specify_caressed)
      "un / une caresse #{specify_caressed}"
    end
  end

  #########################################################################################
  #                                  Genders de Francais                                  #
  #########################################################################################
  # This is where the basic word classes from Francais goes, for classifying everything   #
  # in the current language of prestige. There is a few exceptions that either denote     #
  # Japanese of origin on are supernatural or cursed in nature.                           #
  #########################################################################################
  class Le
    macro define_method(name, content)
      def {{name}}
        {{content}}
      end
    end

    #########################################################################################
    #                                     Les Coloures                                      #
    #########################################################################################
    # These color sets are based on RGB and CYMK rather than the full color spectrum. I     #
    # will gradually expand these color names to include the full French color spectrum     #
    # that are covered in the masculine gender.                                             #
    #########################################################################################
    ## Shades
    define_method self.noir_one(black_thing),   "Le #{black_thing} noir"
    define_method self.gris_one(grey_thing),     "Le #{grey_thing} gris"
    define_method self.blanc_one(white_thing), "Le #{white_thing} blanc"

    ## Primary Colours
    define_method self.rouge_one(red_thing),   "Le #{red_thing} rouge"
    define_method self.vert_one(green_thing), "Le #{green_thing} vert"
    define_method self.bleu_one(blue_thing),   "Le #{blue_thing} bleu"

    define_method self.rouge_two(red_thing),   "Le #{red_thing} rouge"
    define_method self.vert_two(green_thing), "Le #{green_thing} vert"
    define_method self.bleu_two(blue_thing),   "Le #{blue_thing} bleu"
  
    ## Secondary Colors
    define_method self.jaune(yellow_thing),       "Le #{yellow_thing} jaune"
    define_method self.magenta(magenta_thing), "Le #{magenta_thing} magenta"
    define_method self.cyan(cyan_thing),             "Le #{cyan_thing} cyan"
  
    ## Other Colors
    define_method self.violette(purple_thing),     "Le #{purple_thing} violette"
    define_method self.citrone(lime_thing),        "Le #{lime_thing} citrone"
    define_method self.orange(orange_thing),       "Le #{orange_thing} orange"
    define_method self.vermillon(vermillon_thing), "Le #{vermillon} vermillon"
    define_method self.ambre(amber_thing),         "Le #{amber_thing} ambre"

    #########################################################################################
    #                                       Le Pets                                         #
    #########################################################################################
    define_method self.chat(cat_adjective),                          "Le chat #{cat_adjective} " # A cat
    define_method self.chien(dog_adjective),                        "Le chien #{dog_adjective} " # A dog
    define_method self.cochon_d_inde(gpig_adjective),      "Le cochon_d'inde #{gpig_adjective} " # A guinea pig
    define_method self.hamster(hamster_adjective),            "Le hamster #{hamster_adjective}" # A hamster
    define_method self.lapin(rabbit_adjective),                  "Le lapin #{rabbit_adjective}" # A rabbit
    define_method self.lezard(lizard_adjective),                "Le lezard #{lizard_adjective}" # A lizard
    define_method self.perroquet(parrot_adjective),          "Le perroquet #{parrot_adjective}" # A parrot
    define_method self.poisson_orange(goldfish_adjective),   "Le poisson #{goldfish_adjective}" # A goldfish

    #############################################################################################
    #                                    Select Farm Animals                                    #
    #############################################################################################
    define_method self.loup(wolf_adjective),                         "Le loup #{wolf_adjective}"
    define_method self.renard(fox_adjective),                          "Le fox #{fox_adjective}"
    define_method self.agneau(lamb_adjective),                     "Le agneau #{lamb_adjective}"
    define_method self.ane(donkey_adjective),                       "Le ane #{donkey_adjective}"
    define_method self.canard(duck_adjective),                     "Le canard #{duck_adjective}"
    define_method self.cheval(horse_adjective),                   "Le cheval #{horse_adjective}"
    define_method self.chevre(goat_adjective),                     "Le chevre #{goat_adjective}"
    define_method self.cochon(pig_adjective),                       "Le cochon #{pig_adjective}"
    define_method self.coq(rooster_adjective),                     "Le coq #{rooster_adjective}"
    define_method self.mouton(sheep_adjective),                   "Le mouton #{sheep_adjective}"
    define_method self.poney(pony_adjective),                       "Le poney #{pony_adjective}"
    define_method self.poussin(chick_adjective),                 "Le poussin #{chick_adjective}"
    define_method self.veau(calf_adjective),                         "Le veau #{celf_adjective}"

    #########################################################################################
    #                               Les Animeux De Le Foret                                 #
    #########################################################################################
    # This is for generating strings for animals into Francais. Note that this may also     #
    # include animals of fantasy and fantistique origin. ( Fantastique is a specific sub    #
    # genre of fantasy fiction. These animals utilize the masculine word class.             #
    #########################################################################################
    define_method self.cerf(deer_adjective),                         "Le cerf #{deer_adjective}"
    define_method self.ours(bear_adjective),                         "Le ours #{bear_adjective}"
    define_method self.raton_laveur(racoon_adjective),     "Le raton laveur #{racoon_adjective}"

    #############################################################################################
    #                                     Dungeon Crawling                                      #
    #############################################################################################
    define_method self.rat(rat_adjective),          "Le rat #{rat_adjective}"
    define_method self.araignee(spider_adjective),  "Le araignee #{spider_adjective}"
    define_method self.gobelin(goblin_adjective),   "Le gobelin #{goblin_adjective}"
    define_method self.squelette(undead_adjective), "Le squelette #{undead_adjective}" # consider inventing a term
    define_method self.limon(sludge_adjective),      "La limon #{sludge_adjective}"

    ## Specifies a quality for a specific one-way dungeon.
    define_method self.donjon_unique(passage_adjective), "Le donjon a sens unique #{passage_adjective}"
  
    #############################################################################################
    #                                      Les Familles                                         #
    #############################################################################################

    #############################################################################################
    #                                 Masculine Class Monsters                                  #
    #############################################################################################
    define_method self.wancien(cthulhu_adjective), "Le wancien #{cthulhu_adjective}"
  
    #############################################################################################
    #                                  Masculine Class Traps                                    #
    #############################################################################################
    define_method self.mien_poison(mine_adjective), "Le mien poison #{mine_adjective}"
    define_method self.pointe_de_le_radeau(raft_adjective), "Pointe De Le Radeau, c'est #{raft_adjective}."

    #############################################################################################
    #                                Food Items For Journeying                                  #
    #############################################################################################
    define_method self.pizza(topingu), "Topingu pour le pizza est #{topingu}."
  end

  class La
    macro define_method(name, content)
      def {{name}}
        {{content}}
      end
    end

    #########################################################################################
    #                                     Les Coloures                                      #
    #########################################################################################
    # These color sets are based on RGB and CYMK rather than the full color spectrum. I     #
    # will gradually expand these color names to include the full French color spectrum     #
    # that are covered in the masculine gender.                                             #
    #########################################################################################
    define_method self.chartreuse(chartreuse_thing), "La #{chartreuse_thing} chartreuse"

    #############################################################################################
    #                                    Select Farm Animals                                    #
    #############################################################################################
    define_method self.poule(chicken_adjective),         "La poule #{chicken_adjective}"
    define_method self.souris(mouse_adjective),           "La souris #{mouse_adjective}"
    define_method self.vache(cow_adjective),                 "La vache #{cow_adjective}"
  
    #########################################################################################
    #                               Les Animeux De Le Foret                                 #
    #########################################################################################
    # This is for generating strings for animals into Francais. Note that this may also     #
    # include animals of fantasy and fantistique origin. ( Fantastique is a specific sub    #
    # genre of fantasy fiction. These animals utilize the feminine word class.              #
    #########################################################################################
    define_method self.chouette(owl_adjective),           "La chouette #{owl_adjective}"

    #############################################################################################
    #                                     Dungeon Crawling                                      #
    #############################################################################################
    define_method self.chauve_souris(bat_adjective), "La chauve-souris #{bat_adjective}"

    #############################################################################################
    #                                         Unclear                                           #
    #############################################################################################
    # These are for terms where its unclear whether its referring to the ceramic or the thing   #
    # that a ceramic holds.                                                                     #
    #############################################################################################
    define_method self.vase(vase_adjective), "La vase #{vase_adjective}"
  end

  class Les
    macro define_method(name, content)
      def {{name}}
        {{content}}
      end
    end

    #########################################################################################
    #                                     Les Animeux                                       #
    #########################################################################################
    # This is for generating strings for animals into Francais. Note that this may also     #
    # include animals of fantasy and fantistique origin. ( Fantastique is a specific sub    #
    # genre of fantasy fiction. These animals utilize the plural word class.                #
    #########################################################################################
    define_method self.troupeau(herd_adjective), "Les troupeaus #{herd_adjective}"

    #########################################################################################
    #                                  Execution Methods                                    #
    #########################################################################################
    define_method self.faiseur_de_veuves(widowed_adjective), "Les feaiseur de veuves #{widowed_adjective}"
  
    #########################################################################################
    #                                  Plural Class Gear                                    #
    #########################################################################################
    define_method self.axes_de_urgence(ax_adjective), "Les Axes De Urgence #{ax_adjective}"
  
    define_method self.pizzas(topingos), "Anos topingos pour les pizzas sont #{topingos}."
  end

  ## Les genders de feux pour Nihongo
  class Anu
    macro define_method(name, content)
      def {{name}}
        {{content}}
      end
    end

    #########################################################################################
    #                               Pseudo Masculine Class Monsters                         #
    ######################################################################################### 
    define_method self.umigarugu(gargoyal_adjective), "Anu Umigarugo #{gargoyal_adjective}"
  end

  class Ana
    macro define_method(name, content)
      def {{name}}
        {{content}}
      end
    end

    #########################################################################################
    #                              Pseudo Feminine Class Monsters                           #
    #########################################################################################
    define_method self.girocinopeqa(plate_adjective), "Ana girocinopeqa #{plate_adjective}" # Girochin Plaque
  end

  class Anos
    macro define_method(name, content)
      def {{name}}
        {{content}}
      end
    end

    #########################################################################################
    #                                  Format Of Narrative                                  #
    #########################################################################################
    # This refers to a four-frame manga like format styled kind 4-koma, but specialized in  #
    # serious and morbid topics in ki-sho-ten-ketsu in a French dialect.                    #
    #########################################################################################
    define_method self.qutarocaderos(format_adjective), "Anos qutarocaderos #{format_adjective}"
    define_method        self.manfra(format_adjective), "Le manfra #{format_adjective}"
  
    #########################################################################################
    #                                  Pseudo Plural Class Gear                             #
    #########################################################################################
    define_method self.kaidokuzaios(antidote_adjective), "Anos Kaidokuzaios #{antidote_adjective}"
  end

  #############################################################################################
  #                                     Hybrid PortManteau                                    #
  #############################################################################################
  class Te
    macro define_method(name, content)
      def {{name}}
        {{content}}
      end
    end

    ###########################################################################################
    #                       Masculine Class Hybrid Port Manteau Monster                       #
    ###########################################################################################
    define_method self.sepeceterekimige(spectre_adjective),  "Te sepeceterekimige #{spectre_adjective}" # spectre_de_kimigayo
    define_method self.acideserupenete(serpent_adjective),   "Te acideserupenete #{serpent_adjective}" # Acid Serpent
    define_method self.acideduragone(dragon_adjective),      "Te acideduragone #{dragon_adjective}"

    ###########################################################################################
    ##
    ###########################################################################################
  end

  class Ta
    macro define_method(name, content)
      def {{name}}
        {{content}}
      end
    end

    ###########################################################################################
    #                       Feminine Class Hybrid Port Manteau Monster                       #
    ###########################################################################################
    define_method self.sepecetere_imeperaterica(spectre_adjective), "Ta sepecetere iweperaterica #{spectre_adjective}" # spectre de imperatrice
    define_method self.noneseturasona(nun_adjective),               "Ta noneseturasona #{nun_adjective}"
    define_method self.habucorosa(female_elder_god_adjective),      "Ta habucorosa #{female_elder_god_adjective}"
  end

  class Deso
    macro define_method(name, content)
      def {{name}}
        {{content}}
      end
    end

    ###########################################################################################
    #                         Hybrid Plural Class Monsters And Traps                          #
    ###########################################################################################
    define_method self.teruposva(teruposva_adjective), "Deso teruposva #{teruposva_adjective}" # troupeau de sale
    define_method self.kokenopo(moss_adjective),             "Deso kokenopo #{moss_adjective}" # Koke No Poison
  end
  
  class Language
    def self.generate_phrase
      word_classes = [[
        [
          [["Le",  "Le"], ["Le",  "La"], ["Le",  "Les"]],
          [["La",  "Le"], ["La",  "La"], ["La",  "Les"]],
          [["Les", "Le"], ["Les", "La"], ["Les", "Les"]],
        ], [
          [["Anu",  "Anu"], ["Anu",  "Ana"], ["Anu",  "Anos"]],
          [["Ana",  "Anu"], ["Ana",  "Ana"], ["Ana",  "Anos"]],
          [["Anos", "Anu"], ["Anos", "Ana"], ["Anos", "Anus"]],
        ], [
          [["Lanu",  "Lanu"], ["Lanu",  "Lana"], ["Lanu",  "Lanos"]],
          [["Lana",  "Lanu"], ["Lana",  "Lana"], ["Lana",  "Lanos"]],
          [["Lanos", "Lanu"], ["Lanos", "Lana"], ["Lanos", "Lanos"]],
        ],
      ], [
        [
          [["El",  "El"], ["El",  "Al"], ["El",  "Els"]],
          [["Al",  "El"], ["Al",  "Al"], ["Al",  "Els"]],
          [["Els", "El"], ["Els", "Al"], ["Els", "Els"]],
        ], [
          [["Nua",  "Naa"], ["Nua",  "Naa"], ["Nua",  "Nosa"]],
          [["Naa",  "Naa"], ["Naa",  "Naa"], ["Naa",  "Nosa"]],
          [["Nosa", "Naa"], ["Nosa", "Naa"], ["Nosa", "Nosa"]],
        ], [
          [["Nula",  "Nula"], ["Nula",  "Nala"], ["Nula",  "Nosal"]],
          [["Nala",  "Nula"], ["Nala",  "Nala"], ["Nala",  "Nosal"]],
          [["Nosal", "Nula"], ["Nosal", "Nala"], ["Nosal", "Nosal"]],
        ],
      ]]

      context_window = [0, 1, 2]
      row_options    = [0, 1, 2]
      col_options    = [0, 1, 2]
      arr_options    = [0, 1]

      # Modifies word genders based on sanity state.
      current_sanity  = File.read("data/npc/dialogue/sanity.txt").to_i

      cur_con = context_window.sample
      cur_row =    row_options.sample
      cur_col =    col_options.sample
      cur_arr =    arr_options.sample

      chosen_word_class = word_classes[current_sanity][cur_con][cur_row][cur_col][cur_arr]

      ## This covers the generation of classified nouns.
      ho   = ["homme",        "ommehay"]
      fe   = ["femme",        "emmefay"]
      fi   = ["fille",        "illefay"]
      ga   = ["garcon",       "arcongay"]
      ta   = ["tante",        "antetay"]
      oj   = ["oncle",        "cleoney"]
      cofi = ["cousinfille",  "ousincay illefay"]
      coga = ["cousingarcon", "ousincay arcongay"]
      grm  = [ "grandmere",   "randgay eremay"]
      grp  = [ "grandpere",   "randgay erepay"]

      ct   = [    "chat",      "atchay"]
      ch   = [   "chien",     "ienchay"]
      oi   = [  "oiseau",    "seauoiay"]
      gr   = [  "souris",     "ourisay"]
      ou   = [    "ours",      "ursoay"]
      wo   = [ "orgueil",   "gueiloray"]
      pr   = ["ostritch", "ritchostray"]
      po   = [  "jiraff",    "iraffjay"]
      pi   = ["écureuil",  "ureuilecay"]

      m    = ["maison", "aisonmay"]
      c    = [ "cabin",  "abincay"]
      e    = [ "ecole",   "coleay"]

      oju  = [   "ojijaku",    "jijakuoay"]
      neo  = ["ne ojijaku", "ne jijakuoay"]

      nouns_sanity = [[
        [[ho[0],   ho[0]], [ho[0],   fe[0]], [ho[0],   fi[0]], [ho[0],   ga[0]], [ho[0],   ta[0]], [ho[0],   oj[0]], [ho[0],   cofi[0]], [ho[0],   coga[0]], [ho[0],   grm[0]], [ho[0],   grp[0]]],
        [[fe[0],   ho[0]], [fe[0],   fe[0]], [fe[0],   fi[0]], [fe[0],   ga[0]], [fe[0],   ta[0]], [fe[0],   oj[0]], [fe[0],   cofi[0]], [fe[0],   coga[0]], [fe[0],   grm[0]], [fe[0],   grp[0]]],
        [[fi[0],   ho[0]], [fi[0],   fe[0]], [fi[0],   fi[0]], [fi[0],   ga[0]], [fi[0],   ta[0]], [fi[0],   oj[0]], [fi[0],   cofi[0]], [fi[0],   coga[0]], [fi[0],   grm[0]], [fi[0],   grp[0]]],
        [[ga[0],   ho[0]], [ga[0],   fe[0]], [ga[0],   fi[0]], [ga[0],   ga[0]], [ga[0],   ta[0]], [ga[0],   oj[0]], [ga[0],   cofi[0]], [ga[0],   coga[0]], [ga[0],   grm[0]], [ga[0],   grp[0]]],
        [[ta[0],   ho[0]], [ta[0],   fe[0]], [ta[0],   fi[0]], [ta[0],   ga[0]], [ta[0],   ta[0]], [ta[0],   oj[0]], [ta[0],   cofi[0]], [ta[0],   coga[0]], [ta[0],   grm[0]], [ta[0],   grp[0]]],
        [[oj[0],   ho[0]], [oj[0],   fe[0]], [oj[0],   fi[0]], [oj[0],   ga[0]], [oj[0],   ta[0]], [oj[0],   oj[0]], [oj[0],   cofi[0]], [oj[0],   coga[0]], [oj[0],   grm[0]], [oj[0],   grp[0]]],
        [[cofi[0], ho[0]], [cofi[0], fe[0]], [cofi[0], fi[0]], [cofi[0], ga[0]], [cofi[0], ta[0]], [cofi[0], oj[0]], [cofi[0], cofi[0]], [cofi[0], coga[0]], [cofi[0], grm[0]], [cofi[0], grp[0]]],
        [[coga[0], ho[0]], [coga[0], fe[0]], [coga[0], fi[0]], [coga[0], ga[0]], [coga[0], ta[0]], [coga[0], oj[0]], [coga[0], cofi[0]], [coga[0], coga[0]], [coga[0], grm[0]], [coga[0], grp[0]]],
        [[grm[0],  ho[0]], [grm[0],  fe[0]], [grm[0],  fi[0]], [grm[0],  ga[0]], [grm[0],  ta[0]], [grm[0],  oj[0]], [grm[0],  cofi[0]], [grm[0],  coga[0]], [grm[0],  grm[0]], [grm[0],  grp[0]]],
        [[grp[0],  ho[0]], [grp[0],  fe[0]], [grp[0],  fi[0]], [grp[0],  ga[0]], [grp[0],  ta[0]], [grp[0],  oj[0]], [grp[0],  cofi[0]], [grp[0],  coga[0]], [grp[0],  grm[0]], [grp[0],  grp[0]]],
      ], [
        [[ct[0], ct[0]], [ct[0], ch[0]], [ct[0], oi[0]], [ct[0], gr[0]], [ct[0], wo[0]], [ct[0], ou[0]], [ct[0], pr[0]], [ct[0], po[0]]],
        [[ch[0], ct[0]], [ch[0], ch[0]], [ch[0], oi[0]], [ch[0], gr[0]], [ch[0], wo[0]], [ch[0], ou[0]], [ch[0], pr[0]], [ch[0], po[0]]],
        [[oi[0], ct[0]], [oi[0], ch[0]], [oi[0], oi[0]], [pi[0], gr[0]], [oi[0], wo[0]], [oi[0], ou[0]], [oi[0], pr[0]], [oi[0], po[0]]],
        [[gr[0], ct[0]], [gr[0], ch[0]], [gr[0], oi[0]], [gr[0], gr[0]], [gr[0], wo[0]], [gr[0], ou[0]], [gr[0], pr[0]], [gr[0], po[0]]],
      ], [
        [[m[0], m[0]], [m[0], c[0]], [m[0], e[0]]],
        [[c[0], m[0]], [c[0], c[0]], [c[0], e[0]]],
        [[e[0], m[0]], [e[0], c[0]], [e[0], e[0]]],
      ], [
        [[oju[0], oju[0]], [oju[0], neo[0]]],
        [[neo[0], oju[0]], [neo[0], neo[0]]],
      ]]

      nouns_insanity = [[
        [[ho[1],   ho[1]], [ho[1],   fe[1]], [ho[1],   fi[1]], [ho[1],   ga[1]], [ho[1],   ta[1]], [ho[1],   oj[1]], [ho[1],   cofi[1]], [ho[1],   coga[1]], [ho[1],   grm[1]], [ho[1],   grp[1]]],
        [[fe[1],   ho[1]], [fe[1],   fe[1]], [fe[1],   fi[1]], [fe[1],   ga[1]], [fe[1],   ta[1]], [fe[1],   oj[1]], [fe[1],   cofi[1]], [fe[1],   coga[1]], [fe[1],   grm[1]], [fe[1],   grp[1]]],
        [[fi[1],   ho[1]], [fi[1],   fe[1]], [fi[1],   fi[1]], [fi[1],   ga[1]], [fi[1],   ta[1]], [fi[1],   oj[1]], [fi[1],   cofi[1]], [fi[1],   coga[1]], [fi[1],   grm[1]], [fi[1],   grp[1]]],
        [[ga[1],   ho[1]], [ga[1],   fe[1]], [ga[1],   fi[1]], [ga[1],   ga[1]], [ga[1],   ta[1]], [ga[1],   oj[1]], [ga[1],   cofi[1]], [ga[1],   coga[1]], [ga[1],   grm[1]], [ga[1],   grp[1]]],
        [[ta[1],   ho[1]], [ta[1],   fe[1]], [ta[1],   fi[1]], [ta[1],   ga[1]], [ta[1],   ta[1]], [ta[1],   oj[1]], [ta[1],   cofi[1]], [ta[1],   coga[1]], [ta[1],   grm[1]], [ta[1],   grp[1]]],
        [[oj[1],   ho[1]], [oj[1],   fe[1]], [oj[1],   fi[1]], [oj[1],   ga[1]], [oj[1],   ta[1]], [oj[1],   oj[1]], [oj[1],   cofi[1]], [oj[1],   coga[1]], [oj[1],   grm[1]], [oj[1],   grp[1]]],
        [[cofi[1], ho[1]], [cofi[1], fe[1]], [cofi[1], fi[1]], [cofi[1], ga[1]], [cofi[1], ta[1]], [cofi[1], oj[1]], [cofi[1], cofi[1]], [cofi[1], coga[1]], [cofi[1], grm[1]], [cofi[1], grp[1]]],
        [[coga[1], ho[1]], [coga[1], fe[1]], [coga[1], fi[1]], [coga[1], ga[1]], [coga[1], ta[1]], [coga[1], oj[1]], [coga[1], cofi[1]], [coga[1], coga[1]], [coga[1], grm[1]], [coga[1], grp[1]]],
        [[grm[1],  ho[1]], [grm[1],  fe[1]], [grm[1],  fi[1]], [grm[1],  ga[1]], [grm[1],  ta[1]], [grm[1],  oj[1]], [grm[1],  cofi[1]], [grm[1],  coga[1]], [grm[1],  grm[1]], [grm[1],  grp[1]]],
        [[grp[1],  ho[1]], [grp[1],  fe[1]], [grp[1],  fi[1]], [grp[1],  ga[1]], [grp[1],  ta[1]], [grp[1],  oj[1]], [grp[1],  cofi[1]], [grp[1],  coga[1]], [grp[1],  grm[1]], [grp[1],  grp[1]]],
      ], [
        [[ct[1], ct[1]], [ct[1], ch[1]], [ct[1], oi[1]], [ct[1], gr[1]], [ct[1], wo[1]], [ct[1], ou[1]], [ct[1], pr[1]], [ct[1], po[1]]],
        [[ch[1], ct[1]], [ch[1], ch[1]], [ch[1], oi[1]], [ch[1], gr[1]], [ch[1], wo[1]], [ch[1], ou[1]], [ch[1], pr[1]], [ch[1], po[1]]],
        [[oi[1], ct[1]], [oi[1], ch[1]], [oi[1], oi[1]], [pi[1], gr[1]], [oi[1], wo[1]], [oi[1], ou[1]], [oi[1], pr[1]], [oi[1], po[1]]],
        [[gr[1], ct[1]], [gr[1], ch[1]], [gr[1], oi[1]], [gr[1], gr[1]], [gr[1], wo[1]], [gr[1], ou[1]], [gr[1], pr[1]], [gr[1], po[1]]],
      ], [
        [[m[1], m[1]], [m[1], c[1]], [m[1], e[1]]],
        [[c[1], m[1]], [c[1], c[1]], [c[1], e[1]]],
        [[e[1], m[1]], [e[1], c[1]], [e[1], e[1]]],
      ], [
        [[oju[1], oju[1]], [oju[1], neo[1]]],
        [[neo[1], oju[1]], [neo[1], neo[1]]],
      ]]

      nouns       = [nouns_sanity, nouns_insanity]
      current_sanity  = File.read("_data/npc/dialogue/sanity.txt").to_i # sanity_context.sample

      context_window = [0, 1, 2, 3]
      cur_con    = context_window.sample

      if    cur_con == 0
        row_options    = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
        col_options    = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
        arr_options    = [0, 1]

        #cur_con = context_window.sample
        cur_row =    row_options.sample
        cur_col =    col_options.sample
        cur_arr =    arr_options.sample

        chosen_noun = nouns[current_sanity][cur_con][cur_row][cur_col][cur_arr]  
      elsif cur_con == 1
        row_options    = [0, 1, 2, 3]
        col_options    = [0, 1, 2, 3]
        arr_options    = [0, 1]

        #cur_con = context_window.sample
        cur_row =    row_options.sample
        cur_col =    col_options.sample
        cur_arr =    arr_options.sample

        chosen_noun = nouns[current_sanity][cur_con][cur_row][cur_col][cur_arr]
      elsif cur_con == 2
        row_options    = [0, 1, 2]
        col_options    = [0, 1, 2]
        arr_options    = [0, 1]

        # Modifies word genders based on sanity state.
        #cur_san = 0

        #cur_con = context_window.sample
        cur_row =    row_options.sample
        cur_col =    col_options.sample
        cur_arr =    arr_options.sample

        chosen_noun = nouns[current_sanity][cur_con][cur_row][cur_col][cur_arr]
      elsif cur_con == 3
        row_options    = [0, 1]
        col_options    = [0, 1]
        arr_options    = [0, 1]

        #cur_con = context_window.sample
        cur_row =    row_options.sample
        cur_col =    col_options.sample
        cur_arr =    arr_options.sample

        chosen_noun = nouns[current_sanity][cur_con][cur_row][cur_col][cur_arr]
      end

      ## This covers the adjectives that follows the nouns.
      t  = ["tsin",            "sintway"] # Possibly an ox
      p  = ["petite",         "etitepay"]
      s1 = ["sucré",           "ucrepay"]
      r  = ["roudy",           "oudyray"]
      l  = ["l'éducation", "ducationley"]
      s2 = ["sages",            "agesay"]

      adjectives_sanity = [[
        [[t[0],  t[0]], [t[0],  p[0]], [t[0],  s1[0]], [t[0],  r[0]], [t[0],  l[0]], [t[0],  s2[0]]],
        [[p[0],  t[0]], [p[0],  p[0]], [p[0],  s1[0]], [p[0],  r[0]], [p[0],  l[0]], [p[0],  s2[0]]],
        [[s1[0], t[0]], [s1[0], p[0]], [s1[0], s1[0]], [s1[0], r[0]], [s1[0], l[0]], [s1[0], s2[0]]],
        [[r[0],  t[0]], [r[0],  p[0]], [r[0],  s1[0]], [r[0],  r[0]], [r[0],  l[0]], [r[0],  s2[0]]],
        [[l[0],  t[0]], [l[0],  p[0]], [l[0],  s1[0]], [l[0],  r[0]], [l[0],  l[0]], [l[0],  s2[0]]],
        [[s2[0], t[0]], [s2[0], p[0]], [s2[0], s1[0]], [s2[0], r[0]], [s2[0], l[0]], [s2[0], s2[0]]],
      ], [
        [[p[0],  t[0]], [p[0],  p[0]], [p[0],  s1[0]], [p[0],  r[0]], [p[0],  l[0]], [p[0],  s2[0]]],
        [[s1[0], t[0]], [s1[0], p[0]], [s1[0], s1[0]], [s1[0], r[0]], [s1[0], l[0]], [s1[0], s2[0]]],
        [[r[0],  t[0]], [r[0],  p[0]], [r[0],  s1[0]], [r[0],  r[0]], [r[0],  l[0]], [r[0],  s2[0]]],
        [[l[0],  t[0]], [l[0],  p[0]], [l[0],  s1[0]], [l[0],  r[0]], [l[0],  l[0]], [l[0],  s2[0]]],
        [[s2[0], t[0]], [s2[0], p[0]], [s2[0], s1[0]], [s2[0], r[0]], [s2[0], l[0]], [s2[0], s2[0]]],
        [[t[0],  t[0]], [t[0],  p[0]], [t[0],  s1[0]], [t[0],  r[0]], [t[0],  l[0]], [t[0],  s2[0]]],
      ], [
        [[s1[0], t[0]], [s1[0], p[0]], [s1[0], s1[0]], [s1[0], r[0]], [s1[0], l[0]], [s1[0], s2[0]]],
        [[r[0],  t[0]], [r[0],  p[0]], [r[0],  s1[0]], [r[0],  r[0]], [r[0],  l[0]], [r[0],  s2[0]]],
        [[l[0],  t[0]], [l[0],  p[0]], [l[0],  s1[0]], [l[0],  r[0]], [l[0],  l[0]], [l[0],  s2[0]]],
        [[s2[0], t[0]], [s2[0], p[0]], [s2[0], s1[0]], [s2[0], r[0]], [s2[0], l[0]], [s2[0], s2[0]]],
        [[t[0],  t[0]], [t[0],  p[0]], [t[0],  s1[0]], [t[0],  r[0]], [t[0],  l[0]], [t[0],  s2[0]]],
        [[p[0],  t[0]], [p[0],  p[0]], [p[0],  s1[0]], [p[0],  r[0]], [p[0],  l[0]], [p[0],  s2[0]]],
      ], [
        [[r[0],  t[0]], [r[0],  p[0]], [r[0],  s1[0]], [r[0],  r[0]], [r[0],  l[0]], [r[0],  s2[0]]],
        [[l[0],  t[0]], [l[0],  p[0]], [l[0],  s1[0]], [l[0],  r[0]], [l[0],  l[0]], [l[0],  s2[0]]],
        [[s2[0], t[0]], [s2[0], p[0]], [s2[0], s1[0]], [s2[0], r[0]], [s2[0], l[0]], [s2[0], s2[0]]],
        [[t[0],  t[0]], [t[0],  p[0]], [t[0],  s1[0]], [t[0],  r[0]], [t[0],  l[0]], [t[0],  s2[0]]],
        [[p[0],  t[0]], [p[0],  p[0]], [p[0],  s1[0]], [p[0],  r[0]], [p[0],  l[0]], [p[0],  s2[0]]],
        [[s1[0], t[0]], [s1[0], p[0]], [s1[0], s1[0]], [s1[0], r[0]], [s1[0], l[0]], [s1[0], s2[0]]],
      ], [
        [[l[0],  t[0]], [l[0],  p[0]], [l[0],  s1[0]], [l[0],  r[0]], [l[0],  l[0]], [l[0],  s2[0]]],
        [[s2[0], t[0]], [s2[0], p[0]], [s2[0], s1[0]], [s2[0], r[0]], [s2[0], l[0]], [s2[0], s2[0]]],
        [[t[0],  t[0]], [t[0],  p[0]], [t[0],  s1[0]], [t[0],  r[0]], [t[0],  l[0]], [t[0],  s2[0]]],
        [[p[0],  t[0]], [p[0],  p[0]], [p[0],  s1[0]], [p[0],  r[0]], [p[0],  l[0]], [p[0],  s2[0]]],
        [[s1[0], t[0]], [s1[0], p[0]], [s1[0], s1[0]], [s1[0], r[0]], [s1[0], l[0]], [s1[0], s2[0]]],
        [[r[0],  t[0]], [r[0],  p[0]], [r[0],  s1[0]], [r[0],  r[0]], [r[0],  l[0]], [r[0],  s2[0]]],
      ], [
        [[s2[0], t[0]], [s2[0], p[0]], [s2[0], s1[0]], [s2[0], r[0]], [s2[0], l[0]], [s2[0], s2[0]]],
        [[t[0],  t[0]], [t[0],  p[0]], [t[0],  s1[0]], [t[0],  r[0]], [t[0],  l[0]], [t[0],  s2[0]]],
        [[p[0],  t[0]], [p[0],  p[0]], [p[0],  s1[0]], [p[0],  r[0]], [p[0],  l[0]], [p[0],  s2[0]]],
        [[s1[0], t[0]], [s1[0], p[0]], [s1[0], s1[0]], [s1[0], r[0]], [s1[0], l[0]], [s1[0], s2[0]]],
        [[r[0],  t[0]], [r[0],  p[0]], [r[0],  s1[0]], [r[0],  r[0]], [r[0],  l[0]], [r[0],  s2[0]]],
        [[l[0],  t[0]], [l[0],  p[0]], [l[0],  s1[0]], [l[0],  r[0]], [l[0],  l[0]], [l[0],  s2[0]]],
      ]]

      adjectives_insanity = [[
        [[t[1],  t[1]], [t[1],  p[1]], [t[1],  s1[1]], [t[1],  r[1]], [t[1],  l[1]], [t[1],  s2[1]]],
        [[p[1],  t[1]], [p[1],  p[1]], [p[1],  s1[1]], [p[1],  r[1]], [p[1],  l[1]], [p[1],  s2[1]]],
        [[s1[1], t[1]], [s1[1], p[1]], [s1[1], s1[1]], [s1[1], r[1]], [s1[1], l[1]], [s1[1], s2[1]]],
        [[r[1],  t[1]], [r[1],  p[1]], [r[1],  s1[1]], [r[1],  r[1]], [r[1],  l[1]], [r[1],  s2[1]]],
        [[l[1],  t[1]], [l[1],  p[1]], [l[1],  s1[1]], [l[1],  r[1]], [l[1],  l[1]], [l[1],  s2[1]]],
        [[s2[1], t[1]], [s2[1], p[1]], [s2[1], s1[1]], [s2[1], r[1]], [s2[1], l[1]], [s2[1], s2[1]]],
      ], [
        [[p[1],  t[1]], [p[1],  p[1]], [p[1],  s1[1]], [p[1],  r[1]], [p[1],  l[1]], [p[1],  s2[1]]],
        [[s1[1], t[1]], [s1[1], p[1]], [s1[1], s1[1]], [s1[1], r[1]], [s1[1], l[1]], [s1[1], s2[1]]],
        [[r[1],  t[1]], [r[1],  p[1]], [r[1],  s1[1]], [r[1],  r[1]], [r[1],  l[1]], [r[1],  s2[1]]],
        [[l[1],  t[1]], [l[1],  p[1]], [l[1],  s1[1]], [l[1],  r[1]], [l[1],  l[1]], [l[1],  s2[1]]],
        [[s2[1], t[1]], [s2[1], p[1]], [s2[1], s1[1]], [s2[1], r[1]], [s2[1], l[1]], [s2[1], s2[1]]],
        [[t[1],  t[1]], [t[1],  p[1]], [t[1],  s1[1]], [t[1],  r[1]], [t[1],  l[1]], [t[1],  s2[1]]],
      ], [
        [[s1[1], t[1]], [s1[1], p[1]], [s1[1], s1[1]], [s1[1], r[1]], [s1[1], l[1]], [s1[1], s2[1]]],
        [[r[1],  t[1]], [r[1],  p[1]], [r[1],  s1[1]], [r[1],  r[1]], [r[1],  l[1]], [r[1],  s2[1]]],
        [[l[1],  t[1]], [l[1],  p[1]], [l[1],  s1[1]], [l[1],  r[1]], [l[1],  l[1]], [l[1],  s2[1]]],
        [[s2[1], t[1]], [s2[1], p[1]], [s2[1], s1[1]], [s2[1], r[1]], [s2[1], l[1]], [s2[1], s2[1]]],
        [[t[1],  t[1]], [t[1],  p[1]], [t[1],  s1[1]], [t[1],  r[1]], [t[1],  l[1]], [t[1],  s2[1]]],
        [[p[1],  t[1]], [p[1],  p[1]], [p[1],  s1[1]], [p[1],  r[1]], [p[1],  l[1]], [p[1],  s2[1]]],
      ], [
        [[r[1],  t[1]], [r[1],  p[1]], [r[1],  s1[1]], [r[1],  r[1]], [r[1],  l[1]], [r[1],  s2[1]]],
        [[l[1],  t[1]], [l[1],  p[1]], [l[1],  s1[1]], [l[1],  r[1]], [l[1],  l[1]], [l[1],  s2[1]]],
        [[s2[1], t[1]], [s2[1], p[1]], [s2[1], s1[1]], [s2[1], r[1]], [s2[1], l[1]], [s2[1], s2[1]]],
        [[t[1],  t[1]], [t[1],  p[1]], [t[1],  s1[1]], [t[1],  r[1]], [t[1],  l[1]], [t[1],  s2[1]]],
        [[p[1],  t[1]], [p[1],  p[1]], [p[1],  s1[1]], [p[1],  r[1]], [p[1],  l[1]], [p[1],  s2[1]]],
        [[s1[1], t[1]], [s1[1], p[1]], [s1[1], s1[1]], [s1[1], r[1]], [s1[1], l[1]], [s1[1], s2[1]]],
      ], [
        [[l[1],  t[1]], [l[1],  p[1]], [l[1],  s1[1]], [l[1],  r[1]], [l[1],  l[1]], [l[1],  s2[1]]],
        [[s2[1], t[1]], [s2[1], p[1]], [s2[1], s1[1]], [s2[1], r[1]], [s2[1], l[1]], [s2[1], s2[1]]],
        [[t[1],  t[1]], [t[1],  p[1]], [t[1],  s1[1]], [t[1],  r[1]], [t[1],  l[1]], [t[1],  s2[1]]],
        [[p[1],  t[1]], [p[1],  p[1]], [p[1],  s1[1]], [p[1],  r[1]], [p[1],  l[1]], [p[1],  s2[1]]],
        [[s1[1], t[1]], [s1[1], p[1]], [s1[1], s1[1]], [s1[1], r[1]], [s1[1], l[1]], [s1[1], s2[1]]],
        [[r[1],  t[1]], [r[1],  p[1]], [r[1],  s1[1]], [r[1],  r[1]], [r[1],  l[1]], [r[1],  s2[1]]],
      ], [
        [[s2[1], t[1]], [s2[1], p[1]], [s2[1], s1[1]], [s2[1], r[1]], [s2[1], l[1]], [s2[1], s2[1]]],
        [[t[1],  t[1]], [t[1],  p[1]], [t[1],  s1[1]], [t[1],  r[1]], [t[1],  l[1]], [t[1],  s2[1]]],
        [[p[1],  t[1]], [p[1],  p[1]], [p[1],  s1[1]], [p[1],  r[1]], [p[1],  l[1]], [p[1],  s2[1]]],
        [[s1[1], t[1]], [s1[1], p[1]], [s1[1], s1[1]], [s1[1], r[1]], [s1[1], l[1]], [s1[1], s2[1]]],
        [[r[1],  t[1]], [r[1],  p[1]], [r[1],  s1[1]], [r[1],  r[1]], [r[1],  l[1]], [r[1],  s2[1]]],
        [[l[1],  t[1]], [l[1],  p[1]], [l[1],  s1[1]], [l[1],  r[1]], [l[1],  l[1]], [l[1],  s2[1]]],
      ]]

      adjectives = [ adjectives_sanity, adjectives_insanity ]

      context_window = [0, 1, 2, 3, 4, 5]

      row_options    = [0, 1, 2, 3, 4, 5]
      col_options    = [0, 1, 2, 3, 4, 5]
      arr_options    = [0, 1]

      # Modifies word genders based on sanity state.
      current_sanity  = File.read("_data/npc/dialogue/sanity.txt").to_i # sanity_context.sample

      cur_con = context_window.sample
      cur_row =    row_options.sample
      cur_col =    col_options.sample
      cur_arr =    arr_options.sample

      chosen_adjective = adjectives[current_sanity][cur_con][cur_row][cur_col][cur_arr].strip

      subjects = [[
        [["es",    "es"], ["es",    "es ne"]],
        [["es ne", "es"], ["es ne", "es ne"]],
      ], [
        [["es",    "es"], ["es",    "es ne"]],
        [["es ne", "es"], ["es ne", "es ne"]],
      ]]
  
      context_window = [0, 1]

      row_options    = [0, 1]
      col_options    = [0, 1]
      arr_options    = [0, 1]

      cur_con = context_window.sample
      cur_row =    row_options.sample
      cur_col =    col_options.sample
      cur_arr =    arr_options.sample

      chosen_subject = subjects[cur_con][cur_row][cur_col][cur_arr]

      ## This covers the verbs that come before the adverbs.
      avo = ["avoir",        "voiray"]
      cou = ["coupe",       "oupecay"]
      ser = ["serrure",       "erruresay"]
      dev = ["deverrouillage", "everrouillageday"]

      verbs_sanity = [[
        [[avo[0], avo[0]], [avo[0], cou[0]], [avo[0], ser[0]], [avo[0], dev[0]]],
        [[cou[0], avo[0]], [cou[0], cou[0]], [cou[0], ser[0]], [cou[0], dev[0]]],
        [[ser[0], avo[0]], [ser[0], cou[0]], [ser[0], ser[0]], [ser[0], dev[0]]],
        [[dev[0], avo[0]], [dev[0], cou[0]], [dev[0], ser[0]], [dev[0], dev[0]]],
      ], [
        [[cou[0], avo[0]], [cou[0], cou[0]], [cou[0], ser[0]], [cou[0], dev[0]]],
        [[ser[0], avo[0]], [ser[0], cou[0]], [ser[0], ser[0]], [ser[0], dev[0]]],
        [[dev[0], avo[0]], [dev[0], cou[0]], [dev[0], ser[0]], [dev[0], dev[0]]],
        [[avo[0], avo[0]], [avo[0], cou[0]], [avo[0], ser[0]], [avo[0], dev[0]]],
      ], [
        [[ser[0], avo[0]], [ser[0], cou[0]], [ser[0], ser[0]], [ser[0], dev[0]]],
        [[dev[0], avo[0]], [dev[0], cou[0]], [dev[0], ser[0]], [dev[0], dev[0]]],
        [[avo[0], avo[0]], [avo[0], cou[0]], [avo[0], ser[0]], [avo[0], dev[0]]],
        [[cou[0], avo[0]], [cou[0], cou[0]], [cou[0], ser[0]], [cou[0], dev[0]]],
      ], [
        [[dev[0], avo[0]], [dev[0], cou[0]], [dev[0], ser[0]], [dev[0], dev[0]]],
        [[avo[0], avo[0]], [avo[0], cou[0]], [avo[0], ser[0]], [avo[0], dev[0]]],
        [[cou[0], avo[0]], [cou[0], cou[0]], [cou[0], ser[0]], [cou[0], dev[0]]],
        [[ser[0], avo[0]], [ser[0], cou[0]], [ser[0], ser[0]], [ser[0], dev[0]]],
      ]]

      verbs_insanity = [[
        [[avo[1], avo[1]], [avo[1], cou[1]], [avo[1], ser[1]], [avo[1], dev[1]]],
        [[cou[1], avo[1]], [cou[1], cou[1]], [cou[1], ser[1]], [cou[1], dev[1]]],
        [[ser[1], avo[1]], [ser[1], cou[1]], [ser[1], ser[1]], [ser[1], dev[1]]],
        [[dev[1], avo[1]], [dev[1], cou[1]], [dev[1], ser[1]], [dev[1], dev[1]]],
      ], [
        [[cou[1], avo[1]], [cou[1], cou[1]], [cou[1], ser[1]], [cou[1], dev[1]]],
        [[ser[1], avo[1]], [ser[1], cou[1]], [ser[1], ser[1]], [ser[1], dev[1]]],
        [[dev[1], avo[1]], [dev[1], cou[1]], [dev[1], ser[1]], [dev[1], dev[1]]],
        [[avo[1], avo[1]], [avo[1], cou[1]], [avo[1], ser[1]], [avo[1], dev[1]]],
      ], [
        [[ser[1], avo[1]], [ser[1], cou[1]], [ser[1], ser[1]], [ser[1], dev[1]]],
        [[dev[1], avo[1]], [dev[1], cou[1]], [dev[1], ser[1]], [dev[1], dev[1]]],
        [[avo[1], avo[1]], [avo[1], cou[1]], [avo[1], ser[1]], [avo[1], dev[1]]],
        [[cou[1], avo[1]], [cou[1], cou[1]], [cou[1], ser[1]], [cou[1], dev[1]]],
      ], [
        [[dev[1], avo[1]], [dev[1], cou[1]], [dev[1], ser[1]], [dev[1], dev[1]]],
        [[avo[1], avo[1]], [avo[1], cou[1]], [avo[1], ser[1]], [avo[1], dev[1]]],
        [[cou[1], avo[1]], [cou[1], cou[1]], [cou[1], ser[1]], [cou[1], dev[1]]],
        [[ser[1], avo[1]], [ser[1], cou[1]], [ser[1], ser[1]], [ser[1], dev[1]]],
      ]]

      verbs = [ verbs_sanity, verbs_insanity]

      # Modifies word genders based on sanity state.
      current_sanity  = File.read("_data/npc/dialogue/sanity.txt").to_i # sanity_context.sample

      context_window = [0, 1, 2, 3]
      row_options    = [0, 1, 2, 3]
      col_options    = [0, 1, 2, 3]
      arr_options    = [0, 1]

      # Modifies word genders based on sanity state.
      cur_san = 0

      cur_con = context_window.sample
      cur_row =    row_options.sample
      cur_col =    col_options.sample
      cur_arr =    arr_options.sample

      chosen_verb = verbs[current_sanity][cur_con][cur_row][cur_col][cur_arr]

      r = ["rapidement.",     "apidementray."]
      l = ["lentement.",    "tementelay."]
      a = ["assurement.",     "surementasay."]
      t = ["tranquillement.", "quillementtranay."]

      adverbs_sanity   = [[
        [[r[0], r[0]], [r[0], l[0]], [r[0], a[0]], [r[0], t[0]]],
        [[l[0], r[0]], [l[0], l[0]], [l[0], a[0]], [l[0], t[0]]],
        [[a[0], r[0]], [a[0], l[0]], [a[0], a[0]], [a[0], t[0]]],
        [[t[0], r[0]], [t[0], l[0]], [t[0], a[0]], [t[0], t[0]]],
      ], [
        [[l[0], r[0]], [l[0], l[0]], [l[0], a[0]], [l[0], t[0]]],
        [[a[0], r[0]], [a[0], l[0]], [a[0], a[0]], [a[0], t[0]]],
        [[t[0], r[0]], [t[0], l[0]], [t[0], a[0]], [t[0], t[0]]],
        [[r[0], r[0]], [r[0], l[0]], [r[0], a[0]], [r[0], t[0]]],
      ], [
        [[a[0], r[0]], [a[0], l[0]], [a[0], a[0]], [a[0], t[0]]],
        [[t[0], r[0]], [t[0], l[0]], [t[0], a[0]], [t[0], t[0]]],
        [[r[0], r[0]], [r[0], l[0]], [r[0], a[0]], [r[0], t[0]]],
        [[l[0], r[0]], [l[0], l[0]], [l[0], a[0]], [l[0], t[0]]],
      ], [
        [[t[0], r[0]], [t[0], l[0]], [t[0], a[0]], [t[0], t[0]]],
        [[r[0], r[0]], [r[0], l[0]], [r[0], a[0]], [r[0], t[0]]],
        [[l[0], r[0]], [l[0], l[0]], [l[0], a[0]], [l[0], t[0]]],
        [[a[0], r[0]], [a[0], l[0]], [a[0], a[0]], [a[0], t[0]]],
      ]]

      adverbs_insanity = [[
        [[r[1], r[1]], [r[1], l[1]], [r[1], a[1]], [r[1], t[1]]],
        [[l[1], r[1]], [l[1], l[1]], [l[1], a[1]], [l[1], t[1]]],
        [[a[1], r[1]], [a[1], l[1]], [a[1], a[1]], [a[1], t[1]]],
        [[t[1], r[1]], [t[1], l[1]], [t[1], a[1]], [t[1], t[1]]],
      ], [
        [[l[1], r[1]], [l[1], l[1]], [l[1], a[1]], [l[1], t[1]]],
        [[a[1], r[1]], [a[1], l[1]], [a[1], a[1]], [a[1], t[1]]],
        [[t[1], r[1]], [t[1], l[1]], [t[1], a[1]], [t[1], t[1]]],
        [[r[1], r[1]], [r[1], l[1]], [r[1], a[1]], [r[1], t[1]]],
      ], [
        [[a[1], r[1]], [a[1], l[1]], [a[1], a[1]], [a[1], t[1]]],
        [[t[1], r[1]], [t[1], l[1]], [t[1], a[1]], [t[1], t[1]]],
        [[r[1], r[1]], [r[1], l[1]], [r[1], a[1]], [r[1], t[1]]],
        [[l[1], r[1]], [l[1], l[1]], [l[1], a[1]], [l[1], t[1]]],
      ], [
        [[t[1], r[1]], [t[1], l[1]], [t[1], a[1]], [t[1], t[1]]],
        [[r[1], r[1]], [r[1], l[1]], [r[1], a[1]], [r[1], t[1]]],
        [[l[1], r[1]], [l[1], l[1]], [l[1], a[1]], [l[1], t[1]]],
        [[a[1], r[1]], [a[1], l[1]], [a[1], a[1]], [a[1], t[1]]],
      ]]

      adverbs     = [ adverbs_sanity, adverbs_insanity ]
      current_sanity  = File.read("_data/npc/dialogue/sanity.txt").to_i # sanity_context.sample

      context_window = [0, 1, 2, 3]
      row_options    = [0, 1, 2, 3]
      col_options    = [0, 1, 2, 3]
      arr_options    = [0, 1]

      cur_con = context_window.sample
      cur_row =    row_options.sample
      cur_col =    col_options.sample
      cur_arr =    arr_options.sample

      chosen_adverb = adverbs[current_sanity][cur_con][cur_row][cur_col][cur_arr]

      current_phrase = "#{chosen_word_class}_#{chosen_noun}_#{chosen_adjective}_#{chosen_subject}_#{chosen_verb}_#{chosen_adverb}".downcase
  
      current_phrase
    end
  end
end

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
        Obelisk::ObeliskNibaito.bytepre(:esu,     "Esu",
                                        :roi,     "Roi",
                                        :reine, "Reine")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:jakku, "Jakku",
                                        :dix,     "Dix",
                                        :huit,   "Huit")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:seibun, "Seibun",
                                        :six,       "Six",
                                        :cinq,     "Cinq")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:seibun, "Seibun",
                                        :six,       "Six",
                                        :cinq,     "Cinq")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:quatre, "Quatre",
                                        :trois,   "Trois",
                                        :deux,     "Deux")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher
      end
    end

    def self.scroll_of_electricity
      require "MaisettelinguaLite"
      
      2.times do
        Obelisk::ObeliskNibaito.bytepre(:esu,     "Esu",
                                        :roi,     "Roi",
                                        :reine, "Reine")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:jakku, "Jakku",
                                        :dix,     "Dix",
                                        :huit,   "Huit")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:seibun, "Seibun",
                                        :six,       "Six",
                                        :cinq,     "Cinq")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:seibun, "Seibun",
                                        :six,       "Six",
                                        :cinq,     "Cinq")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:quatre, "Quatre",
                                        :trois,   "Trois",
                                        :deux,     "Deux")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher
      end
    end

    def self.scroll_of_healing
      require "MaisettelinguaLite"
      
      2.times do
        Obelisk::ObeliskNibaito.bytepre(:esu,     "Esu",
                                        :roi,     "Roi",
                                        :reine, "Reine")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:jakku, "Jakku",
                                        :dix,     "Dix",
                                        :huit,   "Huit")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:seibun, "Seibun",
                                        :six,       "Six",
                                        :cinq,     "Cinq")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:seibun, "Seibun",
                                        :six,       "Six",
                                        :cinq,     "Cinq")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:quatre, "Quatre",
                                        :trois,   "Trois",
                                        :deux,     "Deux")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher
      end
    end

    def self.scroll_of_poison
      require "MaisettelinguaLite"
      
      2.times do
        Obelisk::ObeliskNibaito.bytepre(:esu,     "Esu",
                                        :roi,     "Roi",
                                        :reine, "Reine")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:jakku, "Jakku",
                                        :dix,     "Dix",
                                        :huit,   "Huit")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:seibun, "Seibun",
                                        :six,       "Six",
                                        :cinq,     "Cinq")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:seibun, "Seibun",
                                        :six,       "Six",
                                        :cinq,     "Cinq")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:quatre, "Quatre",
                                        :trois,   "Trois",
                                        :deux,     "Deux")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher
      end
    end

    def self.scroll_of_stone
      require "MaisettelinguaLite"
      
      2.times do
        Obelisk::ObeliskNibaito.bytepre(:esu,     "Esu",
                                        :roi,     "Roi",
                                        :reine, "Reine")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:jakku, "Jakku",
                                        :dix,     "Dix",
                                        :huit,   "Huit")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:seibun, "Seibun",
                                        :six,       "Six",
                                        :cinq,     "Cinq")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:seibun, "Seibun",
                                        :six,       "Six",
                                        :cinq,     "Cinq")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:quatre, "Quatre",
                                        :trois,   "Trois",
                                        :deux,     "Deux")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher
      end
    end

    def self.scroll_of_death
      require "MaisettelinguaLite"
      
      2.times do
        Obelisk::ObeliskNibaito.bytepre(:esu,     "Esu",
                                        :roi,     "Roi",
                                        :reine, "Reine")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:jakku, "Jakku",
                                        :dix,     "Dix",
                                        :huit,   "Huit")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:seibun, "Seibun",
                                        :six,       "Six",
                                        :cinq,     "Cinq")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:seibun, "Seibun",
                                        :six,       "Six",
                                        :cinq,     "Cinq")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:quatre, "Quatre",
                                        :trois,   "Trois",
                                        :deux,     "Deux")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher
      end
    end

    def self.scroll_of_divinity
      require "MaisettelinguaLite"
      
      2.times do
        Obelisk::ObeliskNibaito.bytepre(:esu,     "Esu",
                                        :roi,     "Roi",
                                        :reine, "Reine")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:jakku, "Jakku",
                                        :dix,     "Dix",
                                        :huit,   "Huit")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:seibun, "Seibun",
                                        :six,       "Six",
                                        :cinq,     "Cinq")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:seibun, "Seibun",
                                        :six,       "Six",
                                        :cinq,     "Cinq")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:quatre, "Quatre",
                                        :trois,   "Trois",
                                        :deux,     "Deux")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher
      end
    end

    def self.scroll_of_binding
      require "MaisettelinguaLite"
      
      2.times do
        Obelisk::ObeliskNibaito.bytepre(:esu,     "Esu",
                                        :roi,     "Roi",
                                        :reine, "Reine")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:jakku, "Jakku",
                                        :dix,     "Dix",
                                        :huit,   "Huit")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:seibun, "Seibun",
                                        :six,       "Six",
                                        :cinq,     "Cinq")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:seibun, "Seibun",
                                        :six,       "Six",
                                        :cinq,     "Cinq")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher

        Obelisk::ObeliskNibaito.bytepre(:quatre, "Quatre",
                                        :trois,   "Trois",
                                        :deux,     "Deux")
                       
        AIMechanics::ReinforcementStructures.dynamic_mode_switcher
      end
    end
  end
end

module Obelisk
  class ObeliskNibaito
    def draw_map(map, p_y, p_x, p_char)
      map.each_with_index do |row, y|
        row.each_with_index do |tile, x|
    
          if y == p_y && x == p_x
            print p_char
          else
            print tile
          end
        end

        puts "" # Move to the next line
      end
    end  

    def display_p_map(player_pos_y, player_pos_x, p_char)
      map = [
        ["#", "#", "#", "#", "#", "#", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", "#", "#", "#", "#", "#", "#"],
      ]

      player_y = player_pos_y
      player_x = player_pos_x
      player_char = p_char

      draw_map(map, player_y, player_x, enemy_char)
    end

    def display_e_map(enemy_pos_y, enemy_pos_x, e_char)
      map = [
        ["#", "#", "#", "#", "#", "#", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", "#", "#", "#", "#", "#", "#"],
      ]

      enemy_y    = enemy_pos_y
      enemy_x    = enemy_pos_x
      enemy_char = e_char

      draw_map(map, enemy_y, enemy_x, enemy_char)
    end

    def display_l_map(loot_pos_y, loot_pos_x, l_char)
      map = [
        ["#", "#", "#", "#", "#", "#", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", "#", "#", "#", "#", "#", "#"],
      ]

      loot_y    = loot_pos_y
      loot_x    = loot_pos_x
      loot_char = l_char

      draw_map(map, loot_y, loot_x, loot_char)
    end

    def display_t_map(trap_pos_y, trap_pos_x, t_char)
      map = [
        ["#", "#", "#", "#", "#", "#", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", "#", "#", "#", "#", "#", "#"],
      ]

      trap_y    = trap_pos_y
      trap_x    = trap_pos_x
      trap_char = t_char

      draw_map(map, trap_y, trap_x, trap_char)
    end

    ###################################################################################################
    #                                         Byte Predictor                                          #
    ###################################################################################################
    # This drastically alters the machine learning implementation so that it can be used in the       #
    # bytecode interpreter.                                                                           #
    ###################################################################################################
    def self.bytepre(a1, a2, b1, b2, c1, c2)
      ## Labels
      labels = MatrixTypes.level_three_negative(a1, b1, c1)

      ## Descriptions
      descriptions = MatrixTypes.level_three_negative(a2, b2, c2)

      ## Probabilities
      probabilities = MatrixTypes.level_three_negative(-0.999, -0.125, 0.999)

      nrow = SelectorTypes.row1(-1, -2, -3)
      ncol = SelectorTypes.col1(-1, -2, -3)
      narr = SelectorTypes.arr1(-1, -2, -3)

      nlim = SelectorTypes.lim1(-1, -2)

      row = [0, 1, 2]
      col = [0, 1, 2]
      arr = [0, 1, 2]

      lim = [0, 1]

      active_row = row[nrow]
      active_col = col[ncol]
      active_arr = arr[narr]
      active_lim = lim[nlim]

      current_label        = labels[active_row][active_col][active_arr][active_lim]
      current_descriptions = descriptions[active_row][active_col][active_arr][active_lim]
      current_probability  = probabilities[active_row][active_col][active_arr][active_lim]

      current_information  = "[#{current_label}, #{current_descriptions}]"

      print "#{current_information} #{current_probability}\n"

      converted_first  = 1 / current_probability
      converted_second = 1 / (1-current_probability)

      File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
      File.write("data/statistics/label/current_information.txt",       current_information)

      [current_label, current_descriptions, current_probability, converted_first, converted_second]
    end

    def self.obelisk_de_nuebaito(statement)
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

      ## Nibaito
      elsif statement ==  "ba"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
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

      ## Morse Code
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
        else
          puts "Erreur: Non fonction"
        end
      end
    end
  end

  class UnitRecycling
    ################################################################################################
    #                                Military Rank Specific FE Burials                             #
    ################################################################################################
    # Here the ranks of male officers && grunts is what designs the burial plot where their ashes #
    # remain for eternity.                                                                         #
    ################################################################################################

    ################################################################################################
    #                                Military Rank Specific FE Burials                             #
    ################################################################################################
    # Here the rank of female officers && grunts is what designates the burial plot where their   #
    # ashes remain for eternity.                                                                   #
    ################################################################################################
    def self.obelisk_de_sama
      old_graveyard = File.read_lines("mce/female/sama_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/female/sama_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_de_hikasa
      old_graveyard = File.read_lines("mce/female/hikasa_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/female/hikasa_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_de_sana
      old_graveyard = File.read_lines("mce/female/sana_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/female/sana_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_de_senpa
      old_graveyard = File.read_lines("mce/female/senpa_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/female/senpa_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_de_chana
      old_graveyard = File.read_lines("mce/female/chana_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/female/chana_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_de_tuna
      old_graveyard = File.read_lines("mce/female/tuna_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/female/tuna_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    ################################################################################################
    #                                Military Rank Specific AI Burials                             #
    ################################################################################################
    # Here the rank of the intelligent machines final battle is what designates the burial plot    #
    # where their ashes remains for eternity.                                                      #
    ################################################################################################
    def self.obelisk_de_samos
      old_graveyard = File.read_lines("mce/ai/samos_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/ai/samos_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_de_hikasos
      old_graveyard = File.read_lines("mce/ai/hikasos_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/ai/hikasos_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_de_sanos
      old_graveyard = File.read_lines("mce/ai/sanos_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/ai/sanos_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_de_senpos
      old_graveyard = File.read_lines("mce/ai/senpos_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/ai/senpos_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_de_chanos
      old_graveyard = File.read_lines("mce/ai/chanos_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/ai/chanos_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_de_tunos
      old_graveyard = File.read_lines("mce/ai/tunos_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/ai/tunos_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_de_kunos
      old_graveyard = File.read_lines("mce/ai/kunos_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/ai/kunos_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end
  end

  class DataRecycling
    #################################################################################################################
    #                                                Memoricimetiere                                                #
    #################################################################################################################
    def self.obelisk(old_data)
      old_graveyard = File.read_lines("mce/urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_shell(old_data)
      old_graveyard = File.read_lines("mce/surn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/surn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_script(old_data)
      old_graveyard = File.read_lines("mce/aurn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/aurn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    ## Group Burial
    def self.three_plot_burial(father, mother, child)
      buried_fathers  = File.read_lines("mce/family/father.txt").shuffle.uniq.sort
      buried_mothers  = File.read_lines("mce/family/mother.txt").shuffle.uniq.sort
      buried_children = File.read_lines("mce/family/child.txt").shuffle.uniq.sort

      File.open("mce/family/father.txt", "w") { |f|
        f.puts father
        f.puts buried_fathers
      }
  
      File.open("mce/family/mother.txt", "w") { |f|
        f.puts mother
        f.puts buried_mothers
      }
  
      File.open("mce/family/child.txt", "w") { |f|
        f.puts child
        f.puts buried_children
      }
    end

    def self.four_plot_burial(father, mother, brother, sister)
      buried_fathers  = File.read_lines("mce/family/father.txt").shuffle.uniq.sort
      buried_mothers  = File.read_lines("mce/family/mother.txt").shuffle.uniq.sort
      buried_brothers = File.read_lines("mce/family/brother.txt").shuffle.uniq.sort
      buried_sisters  = File.read_lines("mce/family/sister.txt").shuffle.uniq.sort

      File.open("mce/family/father.txt", "w") { |f|
        f.puts father
        f.puts buried_fathers
      }
  
      File.open("mce/family/mother.txt", "w") { |f|
        f.puts mother
        f.puts buried_mothers
      }
  
      File.open("mce/family/brother.txt", "w") { |f|
        f.puts brother
        f.puts buried_brothers
      }

      File.open("mce/family/sister.txt", "w") { |f|
        f.puts sister
        f.puts buried_sisters
      }
    end

    def self.scatter_ashes
      old_graveyard = File.read_lines("mce/urn.txt").uniq.sort
      size_limit    = old_graveyard.size.to_i
      index         = 0
  
      size_limit.times do
        puts old_graveyard[index]
  
        index = index + 1
      end
    end

    def self.scatter_shells
      old_graveyard = File.read_lines("mce/surn.txt").uniq.sort
      size_limit    = old_graveyard.size.to_i
      index         = 0
  
      size_limit.times do
        system("#{old_graveyard[index]}")
  
        index = index + 1
      end
    end

    def self.scatter_script(file_limit)
      old_graveyard = File.read_lines("mce/aurn.txt").uniq.sort
      total_lines = old_graveyard.size.to_i
      index = 0

      total_lines.times do
        if index > file_limit
          abort
        else
          current_line = old_graveyard[index].chomp

          repl_script(current_line)

          index = index + 1
        end
      end
    end

    def self.chopstick(deceased_process, archive_name)
      urn      = File.read_lines("mce/urn.txt")
      urn_size = urn.size.to_i

      sampled_index = rand(urn_size)
      select_bone   = urn[sampled_index]

      archive = <<-HISTORICAL
      #{select_bone}
      HISTORICAL

      File.open(archive_name, "a") { |f|
        f.puts archive
      }

      "Vous est dormie, oyasumi #{deceased_process} de indice #{sampled_index}."
    end

    def self.scatter_three_ashes
      old_fathers  = File.read_lines(%Q(mce/family/father.txt)).uniq.sort.shuffle
      old_mothers  = File.read_lines(%Q(mce/family/mother.txt)).uniq.sort.shuffle
      old_children = File.read_lines(%Q(mce/family/child.txt)).uniq.sort.shuffle

      size_limit    = old_fathers.size.to_i
      index         = 0
  
      ## Scatters fathers ashes in the wind.
      size_limit.times do
        puts old_fathers[index]
  
        index = index + 1
      end
  
      ## Scatters mothers ashes in the wind
      size_limit    = old_mothers.size.to_i
      index         = 0
  
      size_limit.times do
        puts old_mothers[index]
  
        index = index + 1
      end

      ## Scatters childrens ashes in the wind.
      size_limit    = old_children.size.to_i
      index         = 0
  
      size_limit.times do
        puts old_children[index]
  
        index = index + 1
      end
    end

    def self.scatter_four_ashes
      old_fathers  = File.read_lines(%Q(mce/family/father.txt)).uniq.sort.shuffle
      old_mothers  = File.read_lines(%Q(mce/family/mother.txt)).uniq.sort.shuffle
      old_brothers = File.read_lines(%Q(mce/family/brother.txt)).uniq.sort
      old_sister   = File.read_lines(%Q(mce/family/sister.txt)).uniq.sort

      size_limit    = old_fathers.size.to_i
      index         = 0
  
      ## Scatters fathers ashes in the wind.
      size_limit.times do
        puts old_fathers[index]
  
        index = index + 1
      end
  
      ## Scatters mothers ashes in the wind
      size_limit    = old_mothers.size.to_i
      index         = 0
  
      size_limit.times do
        puts old_mothers[index]
  
        index = index + 1
      end

      ## Scatters brothers ashes in the wind.
      size_limit    = old_brothers.size.to_i
      index         = 0
  
      size_limit.times do
        puts old_brothers[index]
  
        index = index + 1
      end

      ## Scatters sisters ashes in the wind.
      size_limit    = old_sister.size.to_i
      index         = 0
  
      size_limit.times do
        puts old_sister[index]
  
        index = index + 1
      end
    end

    def self.yonagumi(current_year, specific_event)
      age_of_yonagumi = 11000.0
  
      age_percent = age_of_yonagumi - current_year
  
      %Q( For a point of comparison: Yonagumi is #{age_percent} years old as of #{current_year}.)

      Obelisk::DataRecycling.obelisk(%Q(For a point of comparison: Yonagumi is #{age_percent} years old as of #{current_year}.))
      Obelisk::DataRecycling.scatter_ashes
    end

    def self.age_comparison(current_year, age_historical, specific_event)
      years_ago = current_year - age_historical
  
      print %Q(The current year is #{current_year}, #{specific_event} is #{years_ago} years ago.)
      puts Obelisk::DataRecycling.yonagumi(2026.0, %Q(#{specific_event}))
      
      Obelisk::DataRecycling.obelisk(%Q(The current year is #{current_year}, #{specific_event} is #{years_ago} years ago.))
    end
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

class MatrixTypes
  macro dmatrice(name, content)
    def {{name}}
      {{content}}
    end
  end

  dmatrice self.level_three(a, b, c), [[[a, a, a], [a, a, b], [a, a, c]], [[b, b, a], [b, b, b], [b, b, c]], [[c, c, a], [c, c, b], [c, c, c]]]
  dmatrice self.level_three_negative(a, b, c), [[[[a, a], [a, a], [a, a]], [[a, a], [a, a], [a, b]], [[c, a], [b, a], [a, c]]], [[[b, b], [b, b], [b, a]], [[b, b], [b, b], [b, b]], [[c, b], [b, b], [a, c]]], [[[c, c], [c, c], [c, a]], [[c, c], [c, c], [c, b]], [[c, c], [b, c], [a, c]]]]

  dmatrice self.level_six(a, b, c, d, e, f), [[[[a, a, a, a, a, a], [a, a, a, a, a, e], [a, a, a, a, a, b], [a, a, a, a, a, d], [a, a, a, a, a, f], [a, a, a, a, a, c]], [[e, e, e, e, e, a], [e, e, e, e, e, e], [e, e, e, e, e, b], [e, e, e, e, e, d], [e, e, e, e, e, f], [e, e, e, e, e, c]], [[b, b, b, b, b, a], [b, b, b, b, b, e], [b, b, b, b, b, b], [b, b, b, b, b, d], [b, b, b, b, b, f], [b, b, b, b, b, c]], [[d, d, d, d, d, a], [d, d, d, d, d, e], [d, d, d, d, d, b], [d, d, d, d, d, d], [d, d, d, d, d, f], [d, d, d, d, d, c]], [[f, f, f, f, f, a], [f, f, f, f, f, e], [f, f, f, f, f, b], [f, f, f, f, f, d], [f, f, f, f, f, f], [f, f, f, f, f, c]], [[c, c, c, c, c, a], [c, c, c, c, c, e], [c, c, c, c, c, b], [c, c, c, c, c, d], [c, c, c, c, c, f], [c, c, c, c, c, c]]]]

  dmatrice self.level_eg(a1, a2, b1, b2, c1, c2, d1, d2, e1, e2, f1, f2), [[ [ a1, e1, b1, d1, f1, c1 ], [ e1, b1, d1, f1, c1, a1 ], [ b1, d1, f1, c1, a1, e1 ], [ d1, f1, c1, a1, e1, b1 ], [ f1, c1, a1, b1, d1, e1 ], [ c1, a1, e1, b1, d1, f1 ], ], [ [ a2, e2, b2, d2, f2, c2 ], [ e2, b2, d2, f2, c2, a2 ], [ b2, d2, f2, c2, a2, e2 ], [ d2, f2, c2, a2, e2, b2 ], [ f2, c2, a2, b2, d2, e2 ], [ c2, a2, e2, b2, d2, f2 ], ]]

  ## Specialized Models
  dmatrice self.nuitmarcheuse(n, i, g, h, t, w, a, l, k, e, r, b, c, d, f, j, m, o, p, q, s, u, v), [[[n, i, g], [e, r, a], [j, k, m], [h, t, w], [b, c, d], [o, p, q], [a, l, k], [e, f, g], [s, u, v]], [[j, k, m], [n, i, g], [e, r, a], [o, p, q], [h, t, w], [b, c, d], [s, u, v], [a, l, k], [e, f, g]], [[e, r, a], [j, k, m], [n, i, g], [b, c, d], [o, p, q], [h, t, w], [e, f, g], [s, u, v], [a, l, k]]]

  dmatrice self.marcheuse_de_jour(d, a, y, w, l, k, e, r, b, c, f, g, h, i, j, m, n, o, p, q, s, t, u, v, x), [[[d, a, y], [c, f, g], [p, q, s], [w, l, k], [h, i, j], [t, u, v], [e, r, b], [m, n, o], [w, x, y]], [[p, q, s], [d, a, y], [c, f, g], [t, u, v], [w, l, k], [h, i, j], [w, x, y], [e, r, b], [m, n, o]], [[c, f, g], [p, q, s], [d, a, y], [h, i, j], [t, u, v], [w, l, k], [m, n, o], [w, x, y], [e, r, b]]]

  dmatrice self.devesfukyana(d, e, v, s, f, u, k, y, a, n, b, c, g, h, i, j, m, o, p, q, t, w, x, z), [[[ d, e, v ], [ n, b, c ], [ o, pu, q ], [ s, f, u ], [ g, h, i ], [ t,  w, x ], [ k, y, a ], [ j, l, m ], [ z,  d, e ]], [[ o, pu, q ], [ d, e, v ], [ n, b, c ], [ t,  w, x ], [ s, f, u ], [ g, h, i ], [ z,  d, e ], [ k, y, a ], [ j, l, m ]], [ [ n, b, c ], [ o, pu, q ], [ d, e, v ], [ g, h, i ], [ t,  w, x ], [ s, f, u ], [ j, l, m ], [ z,  d, e ], [ k, y, a ]]]
end

class SelectorTypes
  macro selector_set(name, content)
    def {{name}}
      {{content}}
    end
  end

  # Basic Selectors
  selector_set self.row1(a, b, c), [a, b, c].sample
  selector_set self.col1(a, b, c), [a, b, c].sample
  selector_set self.arr1(a, b, c), [a, b, c].sample
  selector_set self.lim1(a, b),       [a, b].sample

  # Basic Two
  selector_set self.row2(a, b, c, d, e, f), [a, b, c, d, e, f].sample
  selector_set self.col2(a, b, c, d, e, f), [a, b, c, d, e, f].sample
  selector_set self.arr2(a, b, c, d, e, f), [a, b, c, d, e, f].sample

  # Edge Cases
  selector_set self.row3(a, b, c, d, e, f), [a, b, c, d, e, f].sample
  selector_set self.col3(a, b, c, d, e, f), [a, b, c, d, e, f].sample
end

class TreeStructure
  def self.inference(p, *kwargs)
    q = kwargs[0]

    case p
    when -0.0003..0.1250; puts q[0]
    when  0.1260..0.3330; puts q[1]
    when  0.3331..0.5659; puts q[2]
    when  0.5660..0.7500; puts q[3]
    when  0.7501..0.9999; puts q[4]
    else
      " [ I'm not sure the right question to ask. ]"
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

module AIMechanics
  class LesMonofides
    def self.monofido(a1, a2, a3, b1, b2, b3,
                      c1, c2, c3, d1, d2, d3,
                      e1, e2, e3, f1, f2, f3,
                      g1, g2, g3, h1, h2, h3,
                      i1, i2, i3, j1, j2, j3,
                      k1, k2, k3, l1, l2, l3,
                      m1, m2, m3, n1, n2, n3,
                      o1, o2, o3, p1, p2, p3,
                      q1, q2, q3, r1, r2, r3,
                      s1, s2, s3, t1, t2, t3)

      matrix = [[
        [[a[0], f[0], i[0], h[0], e[0]],
         [j[0], b[0], g[0], d[0], n[0]],
         [o[0], k[0], c[0], m[0], r[0]],
         [s[0], p[0], l[0], q[0], t[0]]],

        [[s[0], p[0], l[0], q[0], t[0]],
         [a[0], f[0], i[0], h[0], e[0]],
         [j[0], b[0], g[0], d[0], n[0]],
         [o[0], k[0], c[0], m[0], r[0]]],

        [[o[0], k[0], c[0], m[0], r[0]],
         [s[0], p[0], l[0], q[0], t[0]],
         [a[0], f[0], i[0], h[0], e[0]],
         [j[0], b[0], g[0], d[0], n[0]]],

        [[j[0], b[0], g[0], d[0], n[0]],
         [o[0], k[0], c[0], m[0], r[0]],
         [s[0], p[0], l[0], q[0], t[0]],
         [a[0], f[0], i[0], h[0], e[0]]],
      ], [
        [[a[1], f[1], i[1], h[1], e[1]],
         [j[1], b[1], g[1], d[1], n[1]],
         [o[1], k[1], c[1], m[1], r[1]],
         [s[1], p[1], l[1], q[1], t[1]]],

        [[s[1], p[1], l[1], q[1], t[1]],
         [a[1], f[1], i[1], h[1], e[1]],
         [j[1], b[1], g[1], d[1], n[1]],
         [o[1], k[1], c[1], m[1], r[1]]],

        [[o[1], k[1], c[1], m[1], r[1]],
         [s[1], p[1], l[1], q[1], t[1]],
         [a[1], f[1], i[1], h[1], e[1]],
         [j[1], b[1], g[1], d[1], n[1]]],

        [[j[1], b[1], g[1], d[1], n[1]],
         [o[1], k[1], c[1], m[1], r[1]],
         [s[1], p[1], l[1], q[1], t[1]],
         [a[1], f[1], i[1], h[1], e[1]]],
      ], [
        [[a[2], f[2], i[2], h[2], e[2]],
         [j[2], b[2], g[2], d[2], n[2]],
         [o[2], k[2], c[2], m[2], r[2]],
         [s[2], p[2], l[2], q[2], t[2]]],

        [[s[2], p[2], l[2], q[2], t[2]],
         [a[2], f[2], i[2], h[2], e[2]],
         [j[2], b[2], g[2], d[2], n[2]],
         [o[2], k[2], c[2], m[2], r[2]]],

        [[o[2], k[2], c[2], m[2], r[2]],
         [s[2], p[2], l[2], q[2], t[2]],
         [a[2], f[2], i[2], h[2], e[2]],
         [j[2], b[2], g[2], d[2], n[2]]],

        [[j[2], b[2], g[2], d[2], n[2]],
         [o[2], k[2], c[2], m[2], r[2]],
         [s[2], p[2], l[2], q[2], t[2]],
         [a[2], f[2], i[2], h[2], e[2]]],
      ]]

      probabilities = [[
        [[0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05]],

        [[0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05]],

        [[0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05]],

        [[0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05]],
      ]]

      symbols           = matrix[0]
      established_canon = matrix[1]
      counterfactuals   = matrix[2]

      intervals = [-0.8991, -0.8982, -0.79865, -0.6991,
                      -0.5, -0.3750,  -0.1250,  0.1250,
                    0.3750,     0.5,   0.6991, 0.79865,
                    0.8982,  0.8991,  0.89955,  0.9000]

      row_options = [0, 1, 2, 3]
      col_options = [0, 1, 2, 3]
      arr_options = [0, 1, 2, 3, 4]

      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample

      current_interval = intervals.sample

      current_symbol         = symbols[cur_row][cur_col][cur_arr]
      current_canon          = established_canon[cur_row][cur_col][cur_arr]
      current_counterfactual = counterfactuals[cur_row][cur_col][cur_arr]
      current_probability    = probabilities[cur_row][cur_col][cur_arr] * current_interval
    end

    def self.monofido_liminal(a1, a2, a3, b1, b2, b3,
                              c1, c2, c3, d1, d2, d3,
                              e1, e2, e3, f1, f2, f3,
                              g1, g2, g3, h1, h2, h3,
                              i1, i2, i3, j1, j2, j3,
                              k1, k2, k3, l1, l2, l3,
                              m1, m2, m3, n1, n2, n3,
                              o1, o2, o3, p1, p2, p3,
                              q1, q2, q3, r1, r2, r3,
                              s1, s2, s3, t1, t2, t3)

      matrix = [[
        [[[t[0], a[0]], [q[0], f[0]], [l[0], i[0]], [p[0], h[0]], [s[0], e[0]]],
         [[r[0], j[0]], [m[0], b[0]], [c[0], g[0]], [k[0], d[0]], [o[0], n[0]]],
         [[o[0], o[0]], [b[0], k[0]], [g[0], c[0]], [d[0], m[0]], [n[0], r[0]]],
         [[e[0], s[0]], [h[0], p[0]], [i[0], l[0]], [f[0], q[0]], [a[0], t[0]]]],

        [[[e[0], s[0]], [h[0], p[0]], [i[0], l[0]], [f[0], q[0]], [a[0], t[0]]],
         [[t[0], a[0]], [q[0], f[0]], [l[0], i[0]], [p[0], h[0]], [s[0], e[0]]],
         [[r[0], j[0]], [m[0], b[0]], [c[0], g[0]], [k[0], d[0]], [o[0], n[0]]],
         [[o[0], o[0]], [b[0], k[0]], [g[0], c[0]], [d[0], m[0]], [n[0], r[0]]]],

        [[[o[0], o[0]], [b[0], k[0]], [g[0], c[0]], [d[0], m[0]], [n[0], r[0]]],
         [[e[0], s[0]], [h[0], p[0]], [i[0], l[0]], [f[0], q[0]], [a[0], t[0]]],
         [[t[0], a[0]], [q[0], f[0]], [l[0], i[0]], [p[0], h[0]], [s[0], e[0]]],
         [[r[0], j[0]], [m[0], b[0]], [c[0], g[0]], [k[0], d[0]], [o[0], n[0]]]],

        [[[r[0], j[0]], [m[0], b[0]], [c[0], g[0]], [k[0], d[0]], [o[0], n[0]]],
         [[o[0], o[0]], [b[0], k[0]], [g[0], c[0]], [d[0], m[0]], [n[0], r[0]]],
         [[e[0], s[0]], [h[0], p[0]], [i[0], l[0]], [f[0], q[0]], [a[0], t[0]]],
         [[t[0], a[0]], [q[0], f[0]], [l[0], i[0]], [p[0], h[0]], [s[0], e[0]]]],
      ], [
        [[[t[1], a[1]], [q[1], f[1]], [l[1], i[1]], [p[1], h[1]], [s[1], e[1]]],
         [[r[1], j[1]], [m[1], b[1]], [c[1], g[1]], [k[1], d[1]], [o[1], n[1]]],
         [[o[1], o[1]], [b[1], k[1]], [g[1], c[1]], [d[1], m[1]], [n[1], r[1]]],
         [[e[1], s[1]], [h[1], p[1]], [i[1], l[1]], [f[1], q[1]], [a[1], t[1]]]],

        [[[e[1], s[1]], [h[1], p[1]], [i[1], l[1]], [f[1], q[1]], [a[1], t[1]]],
         [[t[1], a[1]], [q[1], f[1]], [l[1], i[1]], [p[1], h[1]], [s[1], e[1]]],
         [[r[1], j[1]], [m[1], b[1]], [c[1], g[1]], [k[1], d[1]], [o[1], n[1]]],
         [[o[1], o[1]], [b[1], k[1]], [g[1], c[1]], [d[1], m[1]], [n[1], r[1]]]],

        [[[o[1], o[1]], [b[1], k[1]], [g[1], c[1]], [d[1], m[1]], [n[1], r[1]]],
         [[e[1], s[1]], [h[1], p[1]], [i[1], l[1]], [f[1], q[1]], [a[1], t[1]]],
         [[t[1], a[1]], [q[1], f[1]], [l[1], i[1]], [p[1], h[1]], [s[1], e[1]]],
         [[r[1], j[1]], [m[1], b[1]], [c[1], g[1]], [k[1], d[1]], [o[1], n[1]]]],

        [[[r[1], j[1]], [m[1], b[1]], [c[1], g[1]], [k[1], d[1]], [o[1], n[1]]],
         [[o[1], o[1]], [b[1], k[1]], [g[1], c[1]], [d[1], m[1]], [n[1], r[1]]],
         [[e[1], s[1]], [h[1], p[1]], [i[1], l[1]], [f[1], q[1]], [a[1], t[1]]],
         [[t[1], a[1]], [q[1], f[1]], [l[1], i[1]], [p[1], h[1]], [s[1], e[1]]]],
      ], [
        [[[t[2], a[2]], [q[2], f[2]], [l[2], i[2]], [p[2], h[2]], [s[2], e[2]]],
         [[r[2], j[2]], [m[2], b[2]], [c[2], g[2]], [k[2], d[2]], [o[2], n[2]]],
         [[o[2], o[2]], [b[2], k[2]], [g[2], c[2]], [d[2], m[2]], [n[2], r[2]]],
         [[e[2], s[2]], [h[2], p[2]], [i[2], l[2]], [f[2], q[2]], [a[2], t[2]]]],

        [[[e[2], s[2]], [h[2], p[2]], [i[2], l[2]], [f[2], q[2]], [a[2], t[2]]],
         [[t[2], a[2]], [q[2], f[2]], [l[2], i[2]], [p[2], h[2]], [s[2], e[2]]],
         [[r[2], j[2]], [m[2], b[2]], [c[2], g[2]], [k[2], d[2]], [o[2], n[2]]],
         [[o[2], o[2]], [b[2], k[2]], [g[2], c[2]], [d[2], m[2]], [n[2], r[2]]]],

        [[[o[2], o[2]], [b[2], k[2]], [g[2], c[2]], [d[2], m[2]], [n[2], r[2]]],
         [[e[2], s[2]], [h[2], p[2]], [i[2], l[2]], [f[2], q[2]], [a[2], t[2]]],
         [[t[2], a[2]], [q[2], f[2]], [l[2], i[2]], [p[2], h[2]], [s[2], e[2]]],
         [[r[2], j[2]], [m[2], b[2]], [c[2], g[2]], [k[2], d[2]], [o[2], n[2]]]],

        [[[r[2], j[2]], [m[2], b[2]], [c[2], g[2]], [k[2], d[2]], [o[2], n[2]]],
         [[o[2], o[2]], [b[2], k[2]], [g[2], c[2]], [d[2], m[2]], [n[2], r[2]]],
         [[e[2], s[2]], [h[2], p[2]], [i[2], l[2]], [f[2], q[2]], [a[2], t[2]]],
         [[t[2], a[2]], [q[2], f[2]], [l[2], i[2]], [p[2], h[2]], [s[2], e[2]]]],
      ]]

      probabilities = [[
        [[[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]],

        [[[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]],

        [[[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]],

        [[[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]],
      ]]

      intervals = [-0.8991, -0.8982, -0.79865, -0.6991,
                      -0.5, -0.3750,  -0.1250,  0.1250,
                    0.3750,     0.5,   0.6991, 0.79865,
                    0.8982,  0.8991,  0.89955,  0.9000]

      symbols           = matrix[0]
      established_canon = matrix[1]
      counterfactuals   = matrix[2]

      row_options = [0, 1, 2, 3]
      col_options = [0, 1, 2, 3]
      arr_options = [0, 1, 2, 3, 4]
      lim_options = [0, 1]

      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample
      cur_lim = lim_options.sample

      current_interval = intervals.sample

      current_symbol         = symbols[cur_row][cur_col][cur_arr][cur_lim]
      current_canon          = established_canon[cur_row][cur_col][cur_arr][cur_lim]
      current_counterfactual = counterfactuals[cur_row][cur_col][cur_arr][cur_lim]
      current_probability    = probabilities[cur_row][cur_col][cur_arr][cur_lim] * current_interval
    end
  end

  ###################################################################################################
  #                                  Floor Plan Prediction Algorithm                                #
  ###################################################################################################
  # This is a floor plan prediction algorithm that allows you to predict what tile combination are  #
  # likely to happen when all possible tiles are in superposition of each other. Which can also be  #
  # used in tandem with Ocabesce to imagine new tile combination that get predicted by the baysian  #
  # algorithm                                                                                       #
  #                                                                                                 #
  # The future plan is to have probabilities from this used to create more informed followup        #
  # questions and base player stat progression and regressions on the current floor plan of specifc #
  # vault layout.                                                                                   #
  ###################################################################################################
  class FloorPlanPredictions
    def self.floor_plan_prediction(*args)
      a1, a2, a3, b1, b2, b3, c1, c2, c3 = args

      a = [a1, a2, a3]
      b = [b1, b2, b3]
      c = [c1, c2, c3]

      cur_row = SelectorTypes.row1(0, 1, 2)
      cur_col = SelectorTypes.col1(0, 1, 2)
      cur_arr = SelectorTypes.arr1(0, 1, 2)
      cur_lim = SelectorTypes.lim1(0, 1)

      base_one = MatrixTypes.level_three_negative(0.125,  0.3125, 0.999)[cur_row][cur_col][cur_arr][cur_lim]

      cur_row = SelectorTypes.row1(0, 1, 2)
      cur_col = SelectorTypes.col1(0, 1, 2)
      cur_arr = SelectorTypes.arr1(0, 1, 2)
      cur_lim = SelectorTypes.lim1(0, 1)

      base_two = MatrixTypes.level_three_negative( 0.125, 0.3125, 0.999)[cur_row][cur_col][cur_arr][cur_lim]

      cur_row = SelectorTypes.row1(0, 1, 2)
      cur_col = SelectorTypes.col1(0, 1, 2)
      cur_arr = SelectorTypes.arr1(0, 1, 2)
      cur_lim = SelectorTypes.lim1(0, 1)

      base_tre = MatrixTypes.level_three_negative(0.125,  0.3125, 0.999)[cur_row][cur_col][cur_arr][cur_lim]

      matrix = [MatrixTypes.level_three_negative(a[0], b[0], c[0]),
                MatrixTypes.level_three_negative(a[1], b[1], c[1]),
                MatrixTypes.level_three_negative(a[2], b[2], c[2])]

      cur_row = SelectorTypes.row1(0, 1, 2)
      cur_col = SelectorTypes.col1(0, 1, 2)
      cur_arr = SelectorTypes.arr1(0, 1, 2)
      cur_lim = SelectorTypes.lim1(0, 1)

      current_y = matrix[0][cur_row][cur_col][cur_arr][cur_lim]

      cur_row = SelectorTypes.row1(0, 1, 2)
      cur_col = SelectorTypes.col1(0, 1, 2)
      cur_arr = SelectorTypes.arr1(0, 1, 2)
      cur_lim = SelectorTypes.lim1(0, 1)

      current_x = matrix[1][cur_row][cur_col][cur_arr][cur_lim]

      cur_row = SelectorTypes.row1(0, 1, 2)
      cur_col = SelectorTypes.col1(0, 1, 2)
      cur_arr = SelectorTypes.arr1(0, 1, 2)
      cur_lim = SelectorTypes.lim1(0, 1)

      current_z = matrix[2][cur_row][cur_col][cur_arr][cur_lim]

      ## Current Information
      current_information = "[#{current_y}][#{current_x}][#{current_z}]"

      current_probability = base_one * base_two * base_tre

      # Predict counterfactual symbol
      File.write("data/statistics/symbol/current_label.txt",                 current_symbol)

      # Predict counterfactual score
      File.write("data/statistics/probability/current_probability.txt", current_probability)

      # Assign information as counterfactual label
      File.write("data/statistics/label/current_information.txt",            current_information)

      # Create counterfactual description
      File.write("data/statistics/description/current_description.txt",      current_description)

      puts [current_symbol, current_description, current_probability]

      [current_x, current_y, current_z]
    end
  end

  class ComplexSimulations
    def self.night_walker(*args)
      n1, n2, i1, i2, g1, g2,
      h1, h2, t1, t2, w1, w2,
      a1, a2, l1, l2, k1, k2,
      e1, e2, r1, r2, b1, b2,
      c1, c2, d1, d2, f1, f2,
      j1, j2, m1, m2, o1, o2,
      p1, p2, q1, q2, s1, s2,
      u1, u2,         v1, v2 = args

      ## Mapping To Arrays
      n = [n1, n2, 0.00008218955290540]; i = [t1, t2, 0.00008218955290540];
      g = [g1, g2, 0.00008218955290540]; h = [h1, h2, 0.00008218955290540];
      t = [t1, t2, 0.00008218955290540]; w = [w1, w2, 0.00008218955290540];
      a = [a1, a2, 0.00008218955290540]; l = [l1, l2, 0.00008218955290540];
      k = [k1, k2, 0.00008218955290540]; e = [e1, e2, 0.00008218955290540];
      r = [r1, r2, 0.00008218955290540]; b = [b1, b2, 0.00008218955290540];
      c = [c1, c2, 0.00008218955290540]; d = [d1, d2, 0.00008218955290540];
      f = [f1, f2, 0.00008218955290540]; j = [j1, j2, 0.00008218955290540];
      m = [m1, m2, 0.00008218955290540]; o = [o1, o2, 0.00008218955290540];
      p = [p1, p2, 0.00008218955290540]; q = [q1, q2, 0.00008218955290540];
      s = [s1, s2, 0.00008218955290540]; u = [u1, u2, 0.00008218955290540];
      v = [v1, v2, 0.00008218955290540];

      symbols     = MatrixTypes.nuitmarcheuse(n[0], i[0], g[0], h[0], t[0],
                                              w[0], a[0], l[0], k[0], e[0],
                                              r[0], b[0], c[0], d[0], f[0],
                                              j[0], m[0], o[0], p[0], q[0],
                                              s[0],       u[0],       v[0])

      description = MatrixTypes.nuitmarcheuse(n[1], i[1], g[1], h[1], t[1],
                                              w[1], a[1], l[1], k[1], e[1],
                                              r[1], b[1], c[1], d[1], f[1],
                                              j[1], m[1], o[1], p[1], q[1],
                                              s[1],       u[1],       v[1])

      confidence_scores = MatrixTypes.nuitmarcheuse(n[2], i[2], g[2], h[2], t[2],
                                                    w[2], a[2], l[2], k[2], e[2],
                                                    r[2], b[2], c[2], d[2], f[2],
                                                    j[2], m[2], o[2], p[2], q[2],
                                                    s[2],       u[2],       v[2])

      balancer     = [-0.999, -0.874, -0.449, -0.2245, -0.125, 0.125, 0.2245, 0.449, 0.874, 0.999].sample

      nrow = selector(-1, -2, -3)
      ncol = selector(-1, -2, -3)
      narr = selector(-1, -2, -3)

      nlim = lselector(-1, -2)

      row = [0, 1, 2]
      col = [0, 1, 2]
      arr = [0, 1, 2]

      lim = [0, 1]

      active_row = row[nrow]
      active_col = col[ncol]
      active_arr = arr[narr]
      active_lim = lim[nlim]

      current_symbol      = symbols[active_row][active_col][active_lim]
      current_description = description[active_row][active_col][active_lim]
      current_probability = confidence_scores[active_row][active_col][active_lim] * balancer
    end
  end

  ###################################################################################################
  #                                         Byte Predictor                                          #
  ###################################################################################################
  # This drastically alters the machine learning implementation so that it can be used in the       #
  # bytecode interpreter.                                                                           #
  ###################################################################################################
  class StandardModel
    def self.bytepre(a1, a2, b1, b2, c1, c2)
      ## Labels
      labels = MatrixTypes.level_three_negative(a1, b1, c1)

      ## Descriptions
      descriptions = MatrixTypes.level_three_negative(a2, b2, c2)

      ## Probabilities
      probabilities = MatrixTypes.level_three_negative(0.125, 0.3625, 0.60)

      nrow = SelectorTypes.row1(-1, -2, -3)
      ncol = SelectorTypes.col1(-1, -2, -3)
      narr = SelectorTypes.arr1(-1, -2, -3)

      nlim = SelectorTypes.lim1(-1, -2)

      row = [0, 1, 2]
      col = [0, 1, 2]
      arr = [0, 1, 2]

      lim = [0, 1]

      active_row = row[nrow]
      active_col = col[ncol]
      active_arr = arr[narr]
      active_lim = lim[nlim]

      current_label        = labels[active_row][active_col][active_arr][active_lim]
      current_descriptions = descriptions[active_row][active_col][active_arr][active_lim]
      current_probability  = probabilities[active_row][active_col][active_arr][active_lim]

      converted_chances    = 1 / current_probability

      current_information  = "[#{current_label}, #{current_descriptions}]"

      print "#{current_information} #{current_probability}\n"

      converted_chances    = 1 / current_probability

      File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
      File.write("data/statistics/label/current_information.txt",       current_information)

      current_information = [current_label, current_descriptions, current_probability]

      if current_probability > 0.9
        current_probability = 1 - current_probability

        current_probability
      else
        current_probability
      end
    end
  end

  class ReinforcementStructures
    def self.loss
      current_probability = File.read("data/statistics/probability/current_probability.txt").to_f
      current_information = File.read("data/statistics/label/current_information.txt")

      if current_probability > 0.999999999999999999
        current_probability = 0.9 / current_probability
      end
  
      case current_probability
      when -0.003921569000000000..0.287225000000000000
        "Im confident it is not [ #{current_information} ] as its only #{current_probability}."
      when 0.287225000000000001..0.522225000000000000
        "Im less unconfident it is not [ #{current_information} ] as its only #{current_probability}."
      when 0.522225000000000001..0.756112500000000000
        "Im almost sure it is [ #{current_information} ] because it has #{current_probability}."
      when 0.756112500000000001..0.999999999999999999
        "Im sure it is [ #{current_information} ] after all it has #{current_probability}."

      else
        "The probability is either to low or to large, so I cant determine exactly."
      end
  
      current_probability    = current_probability * 0.95
  
      File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
      File.write("data/statistics/label/current_information.txt",       current_information)
    end

    def self.gain
      current_probability = File.read("data/statistics/probability/current_probability.txt").to_f
      current_information = File.read("data/statistics/label/current_information.txt")

      if current_probability > 0.999999999999999999
        current_probability = 0.9 / current_probability
      end
  
      case current_probability
      when -0.003921569000000000..0.287225000000000000
        "Im confident it is not [ #{current_information} ] as its only #{current_probability}."
      when 0.287225000000000001..0.522225000000000000
        "Im less unconfident it is not [ #{current_information} ] as its only #{current_probability}."
      when 0.522225000000000001..0.756112500000000000
        "Im almost sure it is [ #{current_information} ] because it has #{current_probability}."
      when 0.756112500000000001..0.999999999999999999
        "Im sure it is [ #{current_information} ] after all it has #{current_probability}."

      else
        "The probability is either to low or to large, so I cant determine exactly."
      end
  
      current_probability    = current_probability + 0.15
  
      File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
      File.write("data/statistics/label/current_information.txt",       current_information)
    end

    def self.dynamic_guillotine_allocation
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

      if    current_reward_structure == l1_reasses;            AIMechanics::ReinforcementStructures.loss
      elsif current_reward_structure == l2_reasses; 2.times do AIMechanics::ReinforcementStructures.loss end
      elsif current_reward_structure == l3_reasses; 3.times do AIMechanics::ReinforcementStructures.loss end
      elsif current_reward_structure == l4_reasses; 4.times do AIMechanics::ReinforcementStructures.loss end
      else
        AIMechanics::ReinforcementStructures.loss
      end
    end

    def self.dynamic_reward_allocation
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

      if    current_reward_structure == l1_reasses;            AIMechanics::ReinforcementStructures.gain
      elsif current_reward_structure == l2_reasses; 2.times do AIMechanics::ReinforcementStructures.gain end
      elsif current_reward_structure == l3_reasses; 3.times do AIMechanics::ReinforcementStructures.gain end
      elsif current_reward_structure == l4_reasses; 4.times do AIMechanics::ReinforcementStructures.gain end
      else
        AIMechanics::ReinforcementStructures.gain
      end
    end

    def self.dynamic_mode_switcher
      modes = [
        [["deposit", "deposit"], ["deposit", "extract"]],
        [["extract", "deposit"], ["extract", "extract"]],
      ]
  
      row_options = [0, 1]
      col_options = [0, 1]
      arr_options = [0, 1]

      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample

      current_mode = modes[cur_row][cur_col][cur_arr]

      if    current_mode == "deposit"; AIMechanics::ReinforcementStructures.dynamic_reward_allocation
      elsif current_mode == "extract"; AIMechanics::ReinforcementStructures.dynamic_guillotine_allocation
      else
        AIMechanics::ReinforcementStructures.dynamic_guillotine_allocation
      end
    end
  end

  ###################################################################################################
  #                                   Dynamic Enemy Stat Allocation                                 #
  ###################################################################################################
  class MetricsOfAnalyticIncrementDiagnostics
    macro stat_display(name, content)
      def {{name}}
        {{content}}
      end
    end

    macro set_enemy_stats(name, content)
      def {{name}}
        {{content}}
      end
    end

    # Assymetric battle counters
    stat_display self.lure_count(lures, character_name), puts "#{character_name} has deceptively mimmicked #{lures} times."
    stat_display self.stun_count(stuns, character_name), puts "#{character_name} has stunned #{stuns} times."
    stat_display self.trap_count(traps, character_name), puts "#{character_name} has trapped #{lures} times."

    # Standard battle counters
    stat_display self.epee_count(epees, character_name), puts "#{character_name} has stabbbed #{epees} times."
    stat_display self.ishi_count(ishis, character_name), puts "#{character_name} has stabbbed #{ishis} times."
    stat_display self.bache_count(baches, character_name), puts "#{character_name} has stabbbed #{baches} times."

    # Dynamically adjusts enemy stats
    set_enemy_stats   enemy_hp(enemy_level, player_hp, percent_increment),  (player_hp * ( player_hp * percent_increment )) * enemy_level
    set_enemy_stats enemy_atk(enemy_level, player_atk, percent_increment), (player_atk * ( player_atk * percent_increment )) * enemy_level
    set_enemy_stats enemy_def(enemy_level, player_def, percent_increment), (player_def * ( player_def * percent_increment )) * enemy_level
  end

  class PlayerTracking
    def self.find_candidate
      ## Determining user data and user choice.
      value = File.read("_input/user/user_choice.txt").to_s.to_i

      user_data   = File.readlines("_data/user/candidates.txt")
      user_choice = user_data[value]

      ## Processing AI focused data
      ai_choice            = File.read("_data/ai/ai_choice.txt").to_s.to_i
      ai_initial_candidate = user_data[ai_choice]
      ai_search_limit      = user_data.size.to_i

      ## Create AI data from user data.
      ai_search_limit.times do
        if ai_choice == user_choice
          puts "The specific candidate was found. Terminating selection..."

          ai_data      = user_data.slice!(ai_choice)

          File.open("_data/ai/candidates.txt", "w") { |f|
            f.puts ai_data
          }
        else
          puts "The specific candidate is not found..."
        end
      end

      ## AI processing data.
      ai_choice            = File.read("_data/ai/ai_choice.txt").to_s.to_i
      ai_data              = File.readlines("_data/ai/candidates.txt")
      ai_search_limit      = ai_data.size.to_i
      ai_next_candidate    = ai_data[ai_choice]

      ai_search_limit.times do
        if ai_next_candidate == user_choice
          ai_final_candidate = ai_next_candidate
    
          puts "Candidate found, processing input..."; sleep(1)

          File.open("_posts/input.md", "w") { |f|
            f.puts "## #{date_title}"
            f.puts "By process of elimination, the bot chose: #{ai_final_candidate}"
          }
        else
          puts "Candidate is not yet found..."

          ai_choice            = File.read("_data/ai/ai_choice.txt").to_s.to_i
          ai_data              = File.readlines("_data/ai/candidates.txt")
          ai_search_limit      = ai_data.size.to_i
          ai_next_candidate    = ai_data[ai_choice]

          ai_data      = user_data.slice!(ai_choice)

          open("_data/ai/candidates.txt", "w") { |f|
            f.puts ai_data
          }
        end
      end
    end

    def self.determine_damage(player_level, player_hp, base_gravity)
      # player_level = player_level.to_i
      # player_hp    = player_hp * player_level
      # base_gravity = base_gravity.to_f

      current_probability1 = 0.015
      current_probability2 = 0.015
      current_probability3 = 0.015

      gravitic1 = base_gravity * current_probability1 # -0.0000015 # current_probability1
      gravitic2 = base_gravity * current_probability2 # -0.0000015 # current_probability2
      gravitic3 = base_gravity * current_probability3 # -0.0000015 # current_probability3

      scaled_damage1 = 1.0 - gravitic1
      scaled_damage2 = 1.0 - gravitic2
      scaled_damage3 = 1.0 - gravitic3

      sum_of_each = ( scaled_damage1 + scaled_damage2 + scaled_damage3 ) / 3

      damage_rate = 10 - ( player_hp * ( 1.0 - sum_of_each ) )

      print "The players damage rate is: [ "
      print player_hp - damage_rate
      puts " ]"
    end
  end

  class EnemyTracking
    def self.find_candidate
      ## Determining user data and user choice.
      value = File.read("_input/user/user_choice.txt").to_s.to_i

      user_data   = File.readlines("_data/user/candidates.txt")
      user_choice = user_data[value]

      ## Processing AI focused data
      ai_choice            = File.read("_data/ai/ai_choice.txt").to_s.to_i
      ai_initial_candidate = user_data[ai_choice]
      ai_search_limit      = user_data.size.to_i

      ## Create AI data from user data.
      ai_search_limit.times do
        if ai_choice == user_choice
          puts "The specific candidate was found. Terminating selection..."

          ai_data      = user_data.slice!(ai_choice)

          File.open("_data/ai/candidates.txt", "w") { |f|
            f.puts ai_data
          }
        else
          puts "The specific candidate is not found..."
        end
      end

      ## AI processing data.
      ai_choice            = File.read("_data/ai/ai_choice.txt").to_s.to_i
      ai_data              = File.readlines("_data/ai/candidates.txt")
      ai_search_limit      = ai_data.size.to_i
      ai_next_candidate    = ai_data[ai_choice]

      ai_search_limit.times do
        if ai_next_candidate == user_choice
          ai_final_candidate = ai_next_candidate
    
          puts "Candidate found, processing input..."; sleep(1)

          File.open("_posts/input.md", "w") { |f|
            f.puts "## #{date_title}"
            f.puts "By process of elimination, the bot chose: #{ai_final_candidate}"
          }
        else
          puts "Candidate is not yet found..."

          ai_choice            = File.read("_data/ai/ai_choice.txt").to_s.to_i
          ai_data              = File.readlines("_data/ai/candidates.txt")
          ai_search_limit      = ai_data.size.to_i
          ai_next_candidate    = ai_data[ai_choice]

          ai_data      = user_data.slice!(ai_choice)

          File.open("_data/ai/candidates.txt", "w") { |f|
            f.puts ai_data
          }
        end
      end
    end

    def self.determine_damage(player_level, player_hp, base_gravity)
      # player_level = player_level.to_i
      # player_hp    = player_hp * player_level
      # base_gravity = base_gravity.to_f

      current_probability1 = 0.015
      current_probability2 = 0.015
      current_probability3 = 0.015

      gravitic1 = base_gravity * current_probability1 # -0.0000015 # current_probability1
      gravitic2 = base_gravity * current_probability2 # -0.0000015 # current_probability2
      gravitic3 = base_gravity * current_probability3 # -0.0000015 # current_probability3

      scaled_damage1 = 1.0 - gravitic1
      scaled_damage2 = 1.0 - gravitic2
      scaled_damage3 = 1.0 - gravitic3

      sum_of_each = ( scaled_damage1 + scaled_damage2 + scaled_damage3 ) / 3

      damage_rate = 10 - ( player_hp * ( 1.0 - sum_of_each ) )

      print "The players damage rate is: [ "
      print player_hp - damage_rate
      puts " ]"
    end
  end
end

class NarrativeElements
  def self.convert_from_piano_to_percent(fake_percent)
    # if number is 0.eaaaaf, convert to real percent
    real_percent = fake_percent.tr ".cdefgab", ".0123456"
    real_percent = real_percent.to_f
  
    real_percent
  end

  ## Closer to the original intent, where each head represents unfalsifiable probability.
  def self.cerberus_piano(a, b, c, d)
    first_value  = convert_from_piano_to_percent(a) # a.tr ".cdefgab", ".0123456"  #.to_f
    second_value = convert_from_piano_to_percent(b) # b.tr ".cdefgab", ".0123456" #.to_f
    third_value  = convert_from_piano_to_percent(c) # c.tr ".cdefgab", ".0123456"  #.to_f
  
    first_value  = ( 1 / first_value ) ** d
    second_value = ( 1 / second_value ) ** d
    third_value  = ( 1 / third_value ) ** d

    "#{a}, #{b}, #{c} is processed in parallel."

    cerberus = [ first_value, second_value, third_value ]
  end

  ## This handles coverted probabilities.
  def self.cerberus(a, b, c, d)  
    first_value  = ( 1 / a ) ** d
    second_value = ( 1 / b ) ** d
    third_value  = ( 1 / c ) ** d

    "#{a}, #{b}, #{c} is processed in parallel."
    
    [ first_value, second_value, third_value ]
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
  def self.wave_data(wl, wh, wp) # length, height, period
    if wl.nil? || wh.nil? || wp.nil?
      "Erreur: Il y n est wl, wh, ou wp."

      abort
    else
      "The wave lasted for a period of #{wp}, at a wave length of #{wl} at height of #{wh}."
    end
  end

  def self.waterlight_data(ph, pd, ps)
    if ph.nil? || pd.nil? || ps.nil?
      "Erreur: Il y n est wl, wh, ou wp."

      abort
    else
      "The waterlight has a pole hieght of #{ph}, a pole dpeth of #{pd}, and a stability of #{ps}."
    end
  end

  def self.raiteau(*args)
    wavelength, height, period,
    pole_height, pole_depth, pole_stability = args

    pole_stability = pole_stability.tr ")", ""

    waterlight_info = [wave_data(wavelength, height, period), waterlight_data(pole_height, pole_depth, pole_stability)]

    Obelisk::DataRecycling.obelisk(waterlight_info[0])
    Obelisk::DataRecycling.obelisk(waterlight_info[1])
  end

  def self.cemetary_metrics(y, x)
    y = y.to_i
    x = x.to_i

    if y.nil? || x.nil?
      puts "Erreur: Il y n est y ou x."

      abort
    else
      y * x
    end
  end

  def self.cavern_metrics(y, x)
    if ph.nil? || pd.nil? || ps.nil?
      puts "Erreur: Il y n est y ou x."

      abort
    else
      y * x
    end
  end

  def self.atoll(*args)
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

  def self.ground_radar(y, x, z, *kwargs)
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

  def self.measure_myth(*args)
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

  def self.black_sheep(sheep_count, *kwargs)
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

  def self.tree_count(tree_number, *kwargs)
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
  def self.nom(a)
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

  def self.buttai(b)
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

  def self.temps(c)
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

  def self.fukin(d)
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

  def self.motif(e)
    e = e.tr ")", ""

    if e.nil?
      "Erreur: Il y n est un value [e]"

      abort
    else
      puts "Mes raison pour ce est #{e}."
    end
  end

  def self.hono(f)
    f = f.tr ")", ""

    if f.nil?
      "Erreur: Il y n est un value [f]"

      abort
    else
      puts "Mois methode pour le fabrication mes objectifs est #{f}."
    end
  end

  def self.jiko(a, b, c)
    c = c.tr ")", ""

    if a.nil? || b.nil? || c.nil?
      "Erreur: Il y n est un value [a b c]"

      abort
    else
      puts "Vous avoir damande moi #{a} a propos #{b} par #{c}."
    end
  end

  ## Unite specific people at a time && place
  def self.unir(a, b, c)
    c = c.tr ")", ""

    if a.nil? || b.nil? || c.nil?
      "Erreur: Il y n est un value [a b c]"

      abort
    else
      puts "Je avoir unif avec #{a} avec #{b} a #{c}."
    end
  end

  def self.genkei(a)
    a = a.tr ")", ""

    if a.nil?
      "Erreur: Il y n est un value [a]"

      abort
    else
      puts "Je suis un etudiant a propos #{a}."
    end
  end

  def self.musee_comprime(a)
    a = a.tr ")", ""

    if a.nil?
      "Erreur: Il y n est un value [a]"

      abort
    else
      puts "Cette musee comprime #{a}."
    end
  end

  # That is a black expanse / remodel.
  def self.noremodei(a)
    a = a.tr ")", ""

    if a.nil?
      "Erreur: Il y n est un value [a]"

      abort
    else
      puts "Cette #{a} est noermodeios."
    end
  end

  def self.ninom(a)
    a = a.tr ")", ""

    if a.nil?
      "Erreur: Il y n est un value [a]"

      abort
    else
      puts "Mes nom est ne #{a}."
    end
  end

  def self.nibuttai(b)
    b = b.tr ")", ""

    if b.nil?
      "Erreur: Il y n est un value [b]"

      abort
    else
      puts "C est non un/une #{b}."
    end
  end

  def self.netemps(c)
    c = c.tr ")", ""

    if c.nil?
      "Erreur: Il y n est un value [c]"

      abort
    else
      puts "Le temp est ne #{c}."
    end
  end

  def self.nifukin(d)
    d = d.tr ")", ""

    if d.nil?
      "Erreur: Il y n est un value [d]"

      abort
    else
      puts "Je suis ne en le voisinage de #{d}."
    end
  end

  def self.nemotif(e)
    e = e.tr ")", ""

    if e.nil?
      "Erreur: Il y n est un value [e]"

      abort
    else
      puts "Mes raison pour ce est ne #{e}."
    end
  end

  def self.nihono(f)
    f = f.tr ")", ""

    if f.nil?
      "Erreur: Il y n est un value [f]"

      abort
    else
      puts "Mois methode pour le fabrication mes objectifs est ne #{f}."
    end
  end

  ## Disunification
  def self.neunir(a, b, c)
    c = c.tr ")", ""

    if a.nil? || b.nil? || c.nil?
      "Erreur: Il y n est un value [a b c]"

      abort
    else
      puts "Je ne avoir unif avec #{a} avec #{b} a #{c}."
    end
  end

  def self.nijiko(a, b, c)
    c = c.tr ")", ""

    if a.nil? || b.nil? || c.nil?
      "Erreur: Il y n est un value [a b c]"

      abort
    else
      puts "Vous ne avoir damande moi #{a} a propos #{b} par #{c}."
    end
  end

  def self.nigenkei(a)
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
  def self.arc(*args)
    color, shape, size = args

    size = size.tr ")", ""

    puts "Le archette est #{color}, #{shape}, et #{size}."
  end

  def self.cor(*args)
    color, shape, size = args

    size = size.tr ")", ""

    puts "Le corset est #{color}, #{shape}, et #{size}."
  end

  def self.jup(*args)
    color, shape, size = args

    size = size.tr ")", ""

    puts "La jupe est #{color}, #{shape}, et #{size}."
  end

  def self.bas(*args)
    color, shape, size = args

    size = size.tr ")", ""

    puts "Le sabots de bois est #{color}, #{shape}, et #{size}."
  end

  def self.sab(*args)
    color, shape, size = args

    size = size.tr ")", ""

    puts "Le sab est #{color}, #{shape}, et #{size}."
  end
end

module Nehangyaku
  class Daemonology
    def self.port_de_entre(value)
      value = value.to_i

      if value == 6660
        puts "Connecting to eternal torment..."

        system("ruby -run -ehttpd . -p #{value}")
      elsif value == 3330
        puts "Connecting to purgatory..."

        system("ruby -run -ehttpd . -p #{value}")
      else
        puts "Il y n'est un papier pour vous. Vous sont en Nehangyaku."
      end
    end
  end

  class Numerologique
    def self.ennemie_trois(en_name)
      puts "Il y est trois de #{en_name}."
    end

    def self.ennemie_six(en_name)
      puts "Il y est six de #{en_name}."
    end

    def self.ennemie_nueve(en_name)
      puts "Il y est nueve de #{en_name}."
    end
  end

  class Worship
    def self.worship_dakupreiste
      god_favor = [
        [["favor",    "favor"], ["favor", "disfavor"]],
        [["disfavor", "favor"], ["disfavor", "favor"]],
      ]

      row_options = [0, 1]
      col_options = [0, 1]
      arr_options = [0, 1]

      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample

      current_favor = god_favor[cur_row][cur_col][cur_arr]

      if    current_favor ==    "favor"; StealthDieties::DietyPower.dakupreiste_reward
      elsif current_favor == "disfavor"; StealthDieties::DietyPower.dakupreiste_punish
      end
    end

    def self.worship_mort_naussance
      god_favor = [
        [["favor",    "favor"], ["favor", "disfavor"]],
        [["disfavor", "favor"], ["disfavor", "favor"]],
      ]

      row_options = [0, 1]
      col_options = [0, 1]
      arr_options = [0, 1]

      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample

      current_favor = god_favor[cur_row][cur_col][cur_arr]

      if    current_favor ==    "favor"; StealthDieties::DietyPower.mort_naussance_reward
      elsif current_favor == "disfavor"; StealthDieties::DietyPower.mort_naussance_punish
      end
    end

    def self.bourreau_de_karma
      god_favor = [
        [["favor",    "favor"], ["favor", "disfavor"]],
        [["disfavor", "favor"], ["disfavor", "favor"]],
      ]

      row_options = [0, 1]
      col_options = [0, 1]
      arr_options = [0, 1]

      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample

      current_favor = god_favor[cur_row][cur_col][cur_arr]

      if    current_favor ==    "favor"; StealthDieties::DietyPower.bourreau_de_karma_reward
      elsif current_favor == "disfavor"; StealthDieties::DietyPower.bourreau_de_karma_punish 
      end
    end

    def self.horyo_de_noir
      god_favor = [
        [["favor",    "favor"], ["favor", "disfavor"]],
        [["disfavor", "favor"], ["disfavor", "favor"]],
      ]

      row_options = [0, 1]
      col_options = [0, 1]
      arr_options = [0, 1]

      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample

      current_favor = god_favor[cur_row][cur_col][cur_arr]

      if    current_favor ==    "favor"; StealthDieties::DietyPower.horyo_de_noir_reward
      elsif current_favor == "disfavor"; StealthDieties::DietyPower.horyo_de_noir_punish
      end
    end
  end

  #################################################################################
  #                        Standard Rewards && Punishments                       #
  #################################################################################
  # Standard rewards && punishments that may evntually be replaced by a sanity   #
  # or trust detriment. While sometimes also having a random curse status effect. #
  #################################################################################
  class DietyPower

    # dakupreiste
    def self.dakupreiste_reward
    end

    def self.dakupreiste_punish
      puts "< The dark priest curses you && you turn into a vampire."
    end

    # mort naussance
    def self.mort_naussance_reward
    end

    def self.mort_naussance_punish
      puts "< The karada duplicata curses you to have every baby be stillborn."
    end

    # borreau de karma
    def self.bourreau_de_karma_reward
    end

    def self.bourreau_de_karma_punish
      puts "< The eexecutioner of karma chops your head off."

      puts "GAMEOVER"

      abort
    end

    # horyo_de_noir
    def self.horyo_de_noir_reward
    end

    def self.horyo_de_noir_punish
      puts "< The prisoner in black tries to stab you in the back."
    end

  end

  #################################################################################
  #                    Outside of standard worship sequences                      #
  #################################################################################
  # Sometimes in battles you might have a random status effect from a different   #
  # diety that gives you a distinct drawback that you have to manage.             #
  #################################################################################
  class DietyCurse
    def self.vampire_curse
      puts "The dark preist curses you into becoming a vampire."
    end

    def self.doll_curse
      puts "The haunted doll curses you into becoming a porcelain doll."
    end

    def self.living_purgatory
      puts "The executioner of karma does not give you the release of Saint Peter."
    end

    def self.bleeding_yen
      puts "You lost some yen. You lose yen every turn."
    end

    def self.curse_dice
      #            vampire  doll  purgatory  bleedingy
      # vampire    v,v      v,d   v,p        v,b
      # doll       d,v      d,d   d,p        d,b
      # purgatory  p,v      p,d   p,p        p,b
      # bleedingy  b,v      b,d   b,p        b,b

      curse_effects = [
        [["vampire",      "vampire"], ["vampire",     "doll"], ["vampire",      "purgatory"], ["vampire",      "bleeding yen"]],
        [["doll",         "vampire"], ["doll",        "doll"], ["doll",         "purgatory"], ["doll",         "bleeding yen"]],
        [["purgatory",    "vampire"], ["purgatory",   "doll"], ["purgatory",    "purgatory"], ["purgatory",    "bleeding yen"]],
        [["bleeding yen", "vampire"], ["bleedng yen", "doll"], ["bleeding yen", "purgatory"], ["bleeding yen", "bleeding yen"]],
      ]

      row_options = [0, 1, 2, 3]
      col_options = [0, 1, 2, 3]
      arr_options = [0, 1]

      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample

      current_curse = curse_effects[cur_row][cur_col][cur_arr]

      if    current_curse ==      "vampire"; StealthMutations::DietyCurses.vampire_curse
      elsif current_curse ==         "doll"; StealthMutations::DietyCurses.doll_curse
      elsif current_curse ==    "purgatory"; StealthMutations::DietyCurses.living_purgatory
      elsif current_curse == "bleeding yen"; StealthMutations::DietyCurses.bleeding_yen
      else
      end
    end
  end
end

class NuebaitoScriptingLanguage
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

  def self.nuebaito_repl
    system("clear")

    puts "Welcome to Nibaito, compiled on Linux."

    loop do
      print " >>> "; line = gets.not_nil!.chomp

      nibaito(line)
    end
  end

  def self.nuebaito(statement)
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

    ## Nibaito
    elsif statement ==  "ba"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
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

    ## Morse Code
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
      else
        puts "Erreur: Non fonction"
      end
    end
  end
end
