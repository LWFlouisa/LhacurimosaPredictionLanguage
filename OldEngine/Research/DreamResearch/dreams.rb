require "SelfModifiedDecisionTree"

symbolism = RevisedBayes.new(:elf,             :no_elf),
            RevisedBayes.new(:fairy,         :no_fairy),
            RevisedBayes.new(:cyclops,     :no_cyclops),
            RevisedBayes.new(:third_eye, :no_third_eye),
            RevisedBayes.new(:clothing,   :no_clothing),
            RevisedBayes.new(:mortality, :no_mortality)
            
elf_signs     = symbolism[0]
fairy_signs   = symbolism[1]
cyclops_signs = symbolism[2]
third_eye     = symbolism[3]
clothing      = symbolism[4]
mortality     = symbolism[5]

## Elf signs
elf_signs.train(:elf,    "I think she may be an elf.",    "elf")
elf_signs.train(:no_elf,  "I have never seen an elf.", "no elf")

## Fairy signs
fairy_signs.train(:fairy,    "I think she may be a fairy.",    "fairy")
fairy_signs.train(:no_fairy,  "I have never seen a fairy.", "no fairy")

## Cyclops Signs
cyclops_signs.train(:elf,    "That person has one giant eye and is ten feet tall.",    "cyclops")
cyclops_signs.train(:no_elf,     "They seem to be of normal height, and two eyes.", "no cyclops")

## Third Eye
third_eye.train(:third_eye,    "She sees to be able to peer into your thoughts.",    "third eye")
third_eye.train(:no_third_eye,          "That person cannot predict the future.", "no third eye")

## Clothing
clothing.train(:clothing,    "She appears to be wearing a German dress and wooden shoes.",    "clothing")
clothing.train(:no_clothing,            "They seem to be of normal height, and two eyes.", "no clothing")

## Mortality
mortality.train(:mortality,    "I had once dreamed that I had died and went back to life.",    "mortality")
mortality.train(:no_mortality,                          "I dont tend to dream that I die.", "no mortality")

elf_class       = elf_signs.classify("I am darkly dreaming.")
fairy_class     = fairy_signs.classify("I am darkly dreaming.")
cyclops_class   = cyclops_signs.classify("I am darkly dreaming.")
third_eye_class = third_eye.classify("I am darkly dreaming.")
clothing_class  = clothing.classify("I am darkly dreaming.")
mortality_class = mortality.classify("I am darkly dreaming.")
