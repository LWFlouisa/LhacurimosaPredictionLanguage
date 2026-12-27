class LegacyMath:
  def add(fn, sn):
    return fn + sn

  def sub(fn, sn):
    return fn - sn

  def mul(fn, sn):
    return fn * sn

  def div(fn, sn):
    return fn / sn

  def exp(fn, sn):
    return fn ** sn

  def mod(fn, sn):
    return fn % sn

  def gcc(byte_size):
    return byte_size * 2

  def gcc(byte_size, channel_count):
    single_channel = byte_size * 2

    return single_channel * channel_count

class MathGeneration:
  def add(fn, sn):
    phase = "(add " + fn + " " + sn + ")"

    return fn + sn

  def sub(fn, sn):
    phase = "(sub " + fn + " " + sn + ")"

    return fn + sn

  def mul(fn, sn):
    phase = "(mul " + fn + " " + sn + ")"

    return fn + sn

  def div(fn, sn):
    phase = "(div " + fn + " " + sn + ")"

    return fn + sn

  def exp(fn, sn):
    phase = "(expo " + fn + " " + sn + ")"

    return fn + sn

  def mod(fn, sn):
    phase = "(mod " + fn + " " + sn + ")"

    return fn + sn

  def gcb(fn, sn):
    phase = "(gcb " + fn + " " + sn + ")"

    return fn + sn

  def gcc(fn, sn):
    phase = "(gcc " + fn + " " + sn + ")"

    return fn + sn

  def gfloat(fn, sn):
    phase = "(gfloat " + fn + " " + sn + ")"

    return fn + sn

  def rand(fn, sn)
    phase = "(rand 2 " + fn + " " + sn + ")"

    return fn + sn

  def rand(fn, sn)
    phase = "(rprob 2 " + fn + " " + sn + ")"

    return fn + sn

class LegacyGrammaire:
  def osv(o, s, v):
    phrase = "(osv " + o + " " + s + " " + v + ")"

    return phrase

  def sov(s, o, v):
    phrase = "(sov " + s + " " + o + " " + v + ")"

    return phrase

  def vos(v, o, s):
    phrase = "(vos " + v + " " + o + " " + s + ")"

    return phrase

  def pgramo(o, s, v):
    phrase = "(pgramo " + o + " " + s + " " + v + ")"

    return phrase

  def pgrams(s, o, v):
    phrase = "(pgrams " + s + " " + o + " " + v + ")"

    return phrase

  def pgramv(v, o, s):
    phrase = "(pgramv " + v + " " + o + " " + s + ")"

    return phrase

  def ntupeo(o, s, v):
    phrase = "(ntupeo " + o + " " + s + " " + v + ")"

    return phrase

  def ntupes(s, o, v):
    phrase = "(ntupes " + s + " " + o + " " + v + ")"

    return phrase

  def ntupev(v, o, s):
    phrase = "(ntupev " + v + " " + o + " " + s + ")"

    return phrase

class PredictionGeneration:
  def bpr(symbol_one, description_one, symbol_two, description_two, symbol_tre, description_tre):
    byte_prediction = "(bytepre" + first_symbol + " " + description_one + " " + symbol_two + " " + description_two + " " + symbol_tre + " " + description_tre + ")"
