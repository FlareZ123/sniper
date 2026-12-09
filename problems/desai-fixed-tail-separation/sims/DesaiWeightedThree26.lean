import Std

namespace DesaiWeightedThree26

/-- The arithmetic transfer used in the exact reduced-denominator grid. -/
theorem forced_divisor (Q R Z A : Nat)
    (hc : Nat.Coprime Q R) (he : A * Q = R * Z) : Q ∣ Z := by
  apply hc.dvd_of_dvd_mul_left
  rw [← he, Nat.mul_comm]
  exact Nat.dvd_mul_right Q A

/-- A nonzero integer cannot have a positive divisor larger than its upper bound. -/
theorem strict_grid (Q Z B : Nat) (hz : 0 < Z) (hdiv : Q ∣ Z)
    (hub : Z ≤ B) (hgap : B < Q) : False := by
  have h := Nat.le_of_dvd hz hdiv
  omega

/-- First denominator hit before the first odd numerator hit gives both endpoint bounds. -/
theorem first_odd_hit (d j k P a : Nat) (hj : 0 < j) (hk : 2*j ≤ k)
    (hp : 2*j + 1 ≤ P) (he : a*P = 4*d + 2*j + 1) :
    4*d < a*P ∧ a*P ≤ 4*d+k+1 ∧ a*P ≤ 4*d+P := by
  omega

/-- The large-prime interval is disjoint from every possible beta denominator factor. -/
theorem prime_window (d s p f : Nat) (hp : 2*d+s+1 < p) (hup : p ≤ 3*d)
    (hlo : 4*d+1 ≤ f) (hhi : f ≤ 4*d+2*s+1) : p < f ∧ f < 2*p := by
  omega

/-- Widening a finite block gives safe first-hit intervals. -/
theorem block_hit (a b d k K P j : Nat) (ha : a ≤ d) (hb : d ≤ b)
    (hk : k ≤ K) (h1 : 4*d < j*P) (h2 : j*P ≤ 4*d+k+1)
    (h3 : j*P ≤ 4*d+P) :
    4*a < j*P ∧ j*P ≤ 4*b+K+1 ∧ j*P ≤ 4*b+P := by
  omega

/-- Rational arithmetic by cross multiplication on natural numbers. -/
structure Frac where
  num : Nat
  den : Nat

def Frac.add (a b : Frac) : Frac := ⟨a.num*b.den+b.num*a.den,a.den*b.den⟩
def Frac.mul (a b : Frac) : Frac := ⟨a.num*b.num,a.den*b.den⟩
def Frac.lt (a b : Frac) : Bool := a.num*b.den < b.num*a.den

def thetaLowerFactor (h : Nat) : Frac :=
  if 4000000 ≥ 1155901*h then ⟨998697,1000000⟩ else
  if 4000000 ≥ 487381*h then ⟨998,1000⟩ else
  if 4000000 ≥ 89387*h then ⟨995,1000⟩ else ⟨99,100⟩

def intervalUpper (i : Nat) : Frac :=
  let h := 2*i+1
  let u : Frac := if h=1 ∨ 4305*(h-1) ≤ 4000*h then ⟨4305,1000*h⟩ else ⟨4,h-1⟩
  (⟨50000001,50000000⟩ : Frac).mul u

def intervalLower (i : Nat) : Frac :=
  let h := 2*i+1
  (thetaLowerFactor h).mul ⟨4,h⟩

def upperTotal : Frac :=
  ((List.range 50).foldl (fun (s : Frac) i => s.add (intervalUpper i)) ⟨0,1⟩).add
    ((⟨50000001,50000000⟩ : Frac).mul ⟨4305,101000⟩)

def lowerTotal : Frac :=
  (List.range 50).foldl (fun (s : Frac) i => s.add (intervalLower i)) ⟨0,1⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem interval_margin : upperTotal.lt (lowerTotal.add ⟨81,100⟩) = true := by decide

/-- Conservative Markov and strict remainder estimates. -/
theorem markov_margin : 15^250*10000000000 < 17^250 := by decide

theorem remainder_margin : 3*2^100*10000000000 < 2*3^100 := by decide

theorem degree_margin :
  ((⟨304,1000⟩ : Frac).mul ⟨19999999999,20000000000⟩).lt
    ((⟨1001,3303⟩ : Frac).add ⟨1,9999999998⟩) = false := by decide

theorem mass_margin : 5*100*100*4 < 3*8*199*49 := by decide
theorem power_margin : 50000001*(2240+172+23*48)*1000 < 4*50000000*1000000 := by decide
theorem numerator_margin :
  ((⟨814,1000⟩ : Frac).add ⟨304^2,8000000⟩ |>.add ⟨1,10000⟩).lt ⟨826,1000⟩ = true := by decide

theorem prime_product_margin :
  (((⟨50000001,50000000⟩ : Frac).mul ⟨2152001,1000000⟩).add ⟨1,10000⟩ |>.add ⟨843,1000⟩).lt
    ⟨2996091,1000000⟩ = true := by decide

#print axioms forced_divisor
#print axioms strict_grid
#print axioms first_odd_hit
#print axioms prime_window
#print axioms block_hit
#print axioms markov_margin
#print axioms remainder_margin
#print axioms degree_margin
#print axioms mass_margin
#print axioms interval_margin
#print axioms power_margin
#print axioms numerator_margin
#print axioms prime_product_margin

end DesaiWeightedThree26
