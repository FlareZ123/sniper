import Std

theorem peel_combine (g R b D : Int) (h1 : g >= R)
    (h2 : g >= D - 4*b - 2 - 2*R) :
    3*g >= D - 4*b - 2 := by omega

theorem random_pack (g b B : Int)
    (h1 : 140*g >= -140 + 12*b - 35*B)
    (h2 : 396*g >= B - 396) :
    3500*g >= 3*b - 3500 := by omega

theorem combine (g b D : Int) (hD : D >= 0)
    (h1 : 3*g >= D - 4*b - 2)
    (h2 : 3500*g >= 3*b - 3500) :
    5000*g >= D - 5000 := by
  have h : 14009*g >= 3*D - 14006 := by omega
  omega

theorem large_exponent (a h s : Int)
    (ha : a >= 10000) (hh : 10000*h <= 30002*a)
    (hs : 10000*(2*s-a-h) <= 10000-2*(h-a)) :
    20000*(s-2*a) <= -a := by omega

theorem tree_exponent (a h s : Int)
    (ha : a >= 10000) (hh : h < a)
    (hs : 2*s <= a+h+1) :
    20000*(s-2*a) <= -a := by omega

theorem small_round (a h : Int) (ha : 1 <= a) (ha' : a < 10000)
    (hh : 10000*h <= 30001*a) : h <= 3*a := by omega

theorem short_cycle_loss (a h s : Int) (hh : h < 3*a)
    (hs : 2*s <= a+h) : s-2*a <= -1 := by omega

theorem short_tree_loss (a h s : Int) (ha : a >= 1)
    (hh : h < a) (hs : 2*s <= a+h+1) :
    s-2*a <= -1 := by omega

theorem parity_gain (v q d p : Int) (hv : v = 4*q)
    (hp : v = 2*p + d) (hd : d >= 1) :
    d >= 2 := by omega

theorem surplus_one_impossible (a h : Int)
    (ha : a = 1) (_hh : h >= 1) (surplus : a+h >= h+2) :
    False := by omega

#print axioms peel_combine
#print axioms random_pack
#print axioms combine
#print axioms large_exponent
#print axioms tree_exponent
#print axioms small_round
#print axioms short_cycle_loss
#print axioms short_tree_loss
#print axioms parity_gain
#print axioms surplus_one_impossible
