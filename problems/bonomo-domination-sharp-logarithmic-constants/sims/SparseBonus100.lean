import Std

namespace SparseBonus100

-- All numbers are exact: a and b have denominator 20, w denominator 10^9.
structure Strategy where
  lnum : Nat
  lden : Nat
  a20 : Nat
  b20 : Nat
  weight : Nat
  deriving DecidableEq

def strategies : List Strategy := [
  ⟨5, 2, 0, 0, 37⟩,
  ⟨200, 89, 0, 0, 3421654⟩,
  ⟨20, 9, 0, 0, 6528197⟩,
  ⟨200, 91, 0, 0, 6531945⟩,
  ⟨50, 23, 0, 0, 6535683⟩,
  ⟨200, 93, 0, 0, 3478653⟩,
  ⟨100, 47, 0, 0, 6513213⟩,
  ⟨40, 19, 0, 0, 6516979⟩,
  ⟨25, 12, 0, 0, 6520736⟩,
  ⟨200, 97, 0, 0, 6524482⟩,
  ⟨100, 49, 0, 0, 6528218⟩,
  ⟨200, 99, 0, 0, 6531944⟩,
  ⟨2, 1, 0, 0, 6535659⟩,
  ⟨200, 101, 0, 0, 6539365⟩,
  ⟨100, 51, 0, 0, 6543060⟩,
  ⟨200, 103, 0, 0, 6546746⟩,
  ⟨25, 13, 0, 0, 6550422⟩,
  ⟨40, 21, 0, 0, 6554087⟩,
  ⟨100, 53, 0, 0, 6557743⟩,
  ⟨200, 107, 0, 0, 6561389⟩,
  ⟨50, 27, 0, 0, 6565026⟩,
  ⟨200, 109, 0, 0, 6568652⟩,
  ⟨20, 11, 0, 0, 6572269⟩,
  ⟨200, 111, 0, 0, 6575876⟩,
  ⟨25, 14, 0, 0, 6579474⟩,
  ⟨200, 113, 0, 0, 6583062⟩,
  ⟨100, 57, 0, 0, 6586641⟩,
  ⟨40, 23, 0, 0, 6590210⟩,
  ⟨50, 29, 0, 0, 6593769⟩,
  ⟨200, 117, 0, 0, 6597320⟩,
  ⟨100, 59, 0, 0, 6600861⟩,
  ⟨200, 119, 0, 0, 6604392⟩,
  ⟨5, 3, 0, 0, 6607915⟩,
  ⟨200, 121, 0, 0, 6611428⟩,
  ⟨100, 61, 0, 0, 6614932⟩,
  ⟨200, 123, 0, 0, 6618426⟩,
  ⟨50, 31, 0, 0, 6621912⟩,
  ⟨100, 63, 0, 0, 6638786⟩,
  ⟨200, 127, 0, 0, 6642230⟩,
  ⟨25, 16, 0, 0, 6645665⟩,
  ⟨200, 129, 0, 0, 6649091⟩,
  ⟨200, 131, 0, 0, 6669204⟩,
  ⟨50, 33, 0, 0, 6672577⟩,
  ⟨200, 133, 0, 0, 6675942⟩,
  ⟨40, 27, 0, 0, 6692655⟩,
  ⟨25, 17, 0, 0, 6695978⟩,
  ⟨200, 137, 0, 0, 6699293⟩,
  ⟨200, 141, 0, 0, 6752651⟩,
  ⟨100, 71, 0, 0, 6755844⟩,
  ⟨40, 29, 0, 0, 6792379⟩,
  ⟨100, 73, 0, 0, 6795485⟩,
  ⟨200, 147, 0, 0, 6798584⟩,
  ⟨50, 37, 0, 0, 6801674⟩,
  ⟨25, 19, 0, 0, 6864892⟩,
  ⟨200, 153, 0, 0, 6867816⟩,
  ⟨100, 79, 0, 0, 6943910⟩,
  ⟨200, 159, 0, 0, 6946650⟩,
  ⟨100, 83, 0, 0, 7069662⟩,
  ⟨21, 20, 12, 11, 29675445⟩,
  ⟨21, 20, 12, 12, 95076402⟩,
  ⟨11, 10, 12, 12, 78351321⟩,
  ⟨11, 10, 14, 11, 43533745⟩,
  ⟨23, 20, 10, 11, 33193393⟩,
  ⟨23, 20, 12, 10, 53358790⟩,
  ⟨23, 20, 12, 11, 9990413⟩,
  ⟨6, 5, 12, 10, 24931054⟩,
  ⟨6, 5, 12, 11, 58298421⟩,
  ⟨5, 4, 10, 10, 40874499⟩,
  ⟨5, 4, 10, 11, 22164208⟩,
  ⟨13, 10, 8, 9, 19254128⟩,
  ⟨13, 10, 10, 9, 19889856⟩,
  ⟨27, 20, 10, 8, 15712131⟩,
  ⟨27, 20, 10, 9, 14075648⟩,
  ⟨7, 5, 8, 7, 18033666⟩,
  ⟨29, 20, 8, 8, 2946077⟩,
  ⟨29, 20, 8, 9, 23671753⟩,
  ⟨3, 2, 6, 8, 8166248⟩,
  ⟨31, 20, 8, 7, 8627731⟩,
  ⟨8, 5, 6, 6, 7991726⟩]

def valid (s : Strategy) : Bool :=
  decide (0 < s.lden ∧ s.lden ≤ s.lnum ∧ s.lnum ≤ 3*s.lden ∧ s.a20 ≤ 20 ∧ s.b20 ≤ 20)

def T : Nat := 4000

def denominator : Int := 24*(T : Int)^4

-- Even Taylor polynomial Q(x)=1-x+x²/2-x³/6+x⁴/24.
-- At x=a20*i/4000 the denominator is 24*4000^4.
def polynomialNumerator (i a : Nat) : Int :=
  let A : Int := a*i
  let B : Int := T
  24*B^4-24*A*B^3+12*A^2*B^2-4*A^3*B+A^4

def failureNumerator (i : Nat) (s : Strategy) : Int :=
  if s.lden*200 ≤ s.lnum*i then 0
  else if s.lden*4000 ≤ s.lnum*i*20+s.b20*s.lden*200 then
    polynomialNumerator i s.a20
  else denominator

def failureSum (i : Nat) : Int :=
  (strategies.map fun s => (s.weight : Int)*failureNumerator i s).sum

-- Left endpoint probability upper bound versus the right endpoint target.
def intervalOK (i : Nat) : Bool :=
  decide (100*200*failureSum i ≤ 157*(199-(i : Int))*1000000000*denominator)

-- Scale expected cost upwards by 10^6, avoiding rational denominator blowup.
def costUpper (s : Strategy) : Nat :=
  (1000000*s.lnum+s.lden-1)/s.lden+2500*s.a20*s.b20

def costSum : Nat := (strategies.map fun s => s.weight*costUpper s).sum

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certificate_valid : strategies.all valid = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certificate_weight : (strategies.map Strategy.weight).sum = 1000000000 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certificate_cost : 100*costSum ≤ 157*1000000000*1000000 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certificate_intervals : (List.range 200).all intervalOK = true := by decide

-- Normalize row masses before deleting small neighbors.  With b(1-eta)=1,
-- the scaled sum of the retained self term and retained neighbor mass is ≥1.
theorem retain_mass (x large omitted eta b : Rat)
    (hr : 1 ≤ x+large+omitted) (ho : omitted ≤ eta)
    (hb : 0 ≤ b) (hs : b*(1-eta)=1) : 1 ≤ b*x+b*large := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hr hb
  have h2 := Rat.mul_le_mul_of_nonneg_left ho hb
  grind

-- The deterministic residual rule covers the row with the retained scaled
-- neighbor mass even when the real residual is negative.
theorem residual_covers (z p lam f : Rat)
    (hl : 0 ≤ lam) (hp : 1 ≤ z+p)
    (hf : 1-lam*(1-z) ≤ f) : 1 ≤ f+lam*p := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hp hl
  grind

-- The distribution cdf is the minimum over m of affine bounds.  The two
-- endpoint bounds imply every intermediate bound via the sign of 1-C*u? 
-- Precisely: slope in m is C-1-C*u.
theorem cdf_endpoint (C t m u F : Rat)
    (hm : 0 ≤ m) (hmt : m ≤ t-1)
    (h0 : F ≤ C*t*u) (h1 : F ≤ C*u+(C-1)*(t-1)) :
    F ≤ C*(t-m)*u+(C-1)*m := by
  by_cases h : 0 ≤ C-1-C*u
  · have h2 := Rat.mul_nonneg hm h
    grind
  · have h2 := Rat.mul_nonneg (show 0 ≤ t-1-m by grind) (show 0 ≤ C*u-(C-1) by grind)
    grind

-- Lower bound gadget: y>=a and j>=t(1-y), integer j lies either
-- at least t or at most t-1.  Choose c*a = c/t-1.
theorem forced_baseline_lower (t c a y j : Rat)
    (ht : 0 < t) (hct : t ≤ c) (hya : a ≤ y)
    (hrow : t*(1-y) ≤ j) (hbal : t*c*a = c-t)
    (hj : t ≤ j ∨ j ≤ t-1) : t+c*a ≤ c*y+j := by
  rcases hj with hj | hj
  · have h2 := Rat.mul_le_mul_of_nonneg_left hya (show 0 ≤ c by grind)
    grind
  · have h2 := Rat.mul_nonneg (show 0 ≤ c-t by grind) (show 0 ≤ t-1-j by grind)
    have h3 := Rat.mul_le_mul_of_nonneg_left hrow (show 0 ≤ c by grind)
    apply Rat.le_of_mul_le_mul_left _ ht
    grind

#print axioms certificate_valid
#print axioms certificate_weight
#print axioms certificate_cost
#print axioms certificate_intervals
#print axioms retain_mass
#print axioms residual_covers
#print axioms cdf_endpoint
#print axioms forced_baseline_lower

end SparseBonus100
