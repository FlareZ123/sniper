import Std

namespace NoisyRounding124

theorem oneBit (alpha eta C b m : Rat)
    (ha : (7/11 : Rat) ≤ alpha) (he : 0 ≤ eta) (he' : eta ≤ 1)
    (hC : 0 ≤ C) (h : (alpha-(1-alpha)*eta)*C ≤ b+2*m) :
    C ≤ 4*(b+2*m) := by
  have h1 := Rat.mul_nonneg (by grind : 0 ≤ alpha-7/11) (by grind : 0 ≤ 1+eta)
  have h2 := Rat.mul_nonneg (by grind : 0 ≤ 4/11*(1-eta)) (by grind : 0 ≤ (1 : Rat))
  have h3 := Rat.mul_nonneg (by grind : 0 ≤ alpha-(1-alpha)*eta-1/4) hC
  grind

theorem fiveBits (alpha eta C b : Rat)
    (ha : (7/11 : Rat) ≤ alpha) (he : 0 ≤ eta) (he' : eta ≤ 51/2000)
    (hC : 0 ≤ C) (h : (5*alpha-(31-5*alpha)*eta)*C ≤ b) :
    27197*C ≤ 11000*b := by
  have h1 := Rat.mul_nonneg (by grind : 0 ≤ alpha-7/11) (by grind : 0 ≤ 5+5*eta)
  have h2 := Rat.mul_nonneg (by grind : 0 ≤ 31-5*(7/11 : Rat)) (by grind : 0 ≤ 51/2000-eta)
  have h3 := Rat.mul_nonneg (by grind : 0 ≤ 5*alpha-(31-5*alpha)*eta-27197/11000) hC
  grind

theorem coreStar (eta S b : Rat) (he : eta ≤ 51/2000) (hS : 0 ≤ S)
    (h : (2*(7/40 : Rat)-eta)*S ≤ (7/40 : Rat)*(7/40)*b) :
    2596*S ≤ 245*b := by
  have hh := Rat.mul_nonneg (by grind : 0 ≤ 51/2000-eta) hS
  grind

theorem coreCombine (S C b : Rat) (hb : 0 ≤ b)
    (hS : 2596*S ≤ 245*b) (hC : 27197*C ≤ 11000*b) :
    2*S+2*C ≤ b := by grind

theorem massBound (b root eps : Rat) (hb : b ≤ 1/262144)
    (hr : root ≤ 1/512) (h : (4/25 : Rat)*eps ≤ b+root) : eps ≤ 1/80 := by grind

theorem coreBounds (a eps : Rat) (ha : a+eps=1) (he : eps ≤ 1/80) :
    4/25+eps ≤ (7/40 : Rat)*a ∧ (1/40 : Rat) ≤ (51/2000 : Rat)*a ∧ (19/100 : Rat) ≤ a/5 := by grind

theorem smallCross (a eps : Rat) (ha : a+eps=1) (he : eps ≤ 1/80) :
    3 ≤ (19/5 : Rat)*a-4*(4/25)-6*eps := by grind

theorem largeCross (a eps delta : Rat) (ha : a+eps=1) (he : eps ≤ 1/80) (hd : delta ≤ 1/500) :
    3 ≤ 3*a+4/25-3*eps-41*delta := by grind

theorem crossWeight (t delta : Rat) (ht : 79/400 ≤ t) (hd : 0 ≤ delta) :
    8*delta ≤ 41*delta*t := by
  have hh := Rat.mul_nonneg (by grind : 0 ≤ 41*t-8) hd
  grind

#print axioms oneBit
#print axioms fiveBits
#print axioms coreStar
#print axioms coreCombine
#print axioms massBound
#print axioms coreBounds
#print axioms smallCross
#print axioms largeCross
#print axioms crossWeight
end NoisyRounding124
