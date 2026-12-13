import Std

namespace TwoAnchorTail5

-- The exact one-secondary-hub occupation tail telescopes.
def mass (a : Rat) : Nat -> Rat
  | 0 => a / (1 + 2*a)
  | n+1 => mass a n * ((n : Rat)+1+a) / ((n : Rat)+2+2*a)

def tail (a : Rat) (n : Nat) : Rat := ((n : Rat)+1+2*a)*mass a n/a

theorem tail_zero (a : Rat) (ha : 0 < a) : tail a 0 = 1 := by
  have h0 : a ≠ 0 := by grind
  have h1 : 1+2*a ≠ 0 := by grind
  simp [tail, mass]
  grind [Rat.div_def, Rat.mul_inv_cancel]

theorem tail_diff (a : Rat) (ha : 0 < a) (n : Nat) :
    tail a n - tail a (n+1) = mass a n := by
  have hn : (0 : Rat) ≤ (n : Rat) := Rat.natCast_nonneg
  have h0 : a ≠ 0 := by grind
  have h1 : (n : Rat)+2+2*a ≠ 0 := by grind
  simp only [tail, mass, Rat.natCast_add, Rat.natCast_ofNat]
  have he : (n : Rat)+1+1+2*a = (n : Rat)+2+2*a := by grind
  rw [he]
  grind [Rat.div_def, Rat.mul_inv_cancel]

def sumMass (a : Rat) : Nat -> Rat
  | 0 => 0
  | n+1 => sumMass a n + mass a n

theorem finite_tail (a : Rat) (ha : 0 < a) (n : Nat) :
    sumMass a n + tail a n = 1 := by
  induction n with
  | zero => simp [sumMass, tail_zero a ha]; decide +kernel
  | succ n ih =>
    have h := tail_diff a ha n
    rw [sumMass]
    grind

-- Normalized two-anchor occupation flux: (e-2)I=C, C'=C+2I.
theorem flux_bounds (j e I C : Rat)
    (hj : 3 ≤ j) (_he₁ : 3 ≤ e) (he₂ : e ≤ j)
    (hI : 0 ≤ I) (hC : (j-1)*(j-2) ≤ C)
    (hflux : (e-2)*I=C) :
    j-1 ≤ I ∧ j*(j-1) ≤ C+2*I := by
  have hnon : 0 ≤ (j-e)*I := Rat.mul_nonneg (by grind) hI
  have hprod : (j-1)*(j-2) ≤ (j-2)*I := by grind
  have hpos : 0 < j-2 := by grind
  have hlow : j-1 ≤ I := by
    by_cases h : j-1 ≤ I
    · exact h
    · have hneg : 0 < (j-2)*((j-1)-I) := Rat.mul_pos hpos (by grind)
      grind
  constructor
  · exact hlow
  · grind

theorem flux_upper (e I C B : Rat) (he : 3 ≤ e) (hI : 0 ≤ I)
    (hC : C ≤ B) (hflux : (e-2)*I=C) :
    I ≤ B ∧ C+2*I ≤ 3*B := by
  have hnon : 0 ≤ (e-3)*I := Rat.mul_nonneg (by grind) hI
  grind

-- Exact level-3 constant and level-4 chain correction.
theorem level3 (I : Rat) (h : (3-2:Rat)*I=2) : I=2 := by grind

theorem chain_extra (a : Rat) (ha : 0 < a) :
    1/(1+2*a)+(1+a)/(1+2*a)/(2*a) = 1/(2*a)+1/(2*(1+2*a)) := by
  have h1 : 1+2*a ≠ 0 := by grind
  have h2 : 2*a ≠ 0 := by grind
  have h3 : 2*(1+2*a) ≠ 0 := by grind
  grind [Rat.div_def, Rat.mul_inv_cancel]

theorem level4_bounds (a x I : Rat)
    (hxlo : a^2/(1+2*a)^2 < x)
    (hxhi : x < 2*a^2/(1+2*a)^2)
    (hI : I=3+a^2/(1+2*a)^2+x) :
    3+2*a^2/(1+2*a)^2 < I ∧ I < 3+3*a^2/(1+2*a)^2 := by
  grind [Rat.div_def, Rat.pow_succ]

#print axioms tail_zero
#print axioms tail_diff
#print axioms finite_tail
#print axioms flux_bounds
#print axioms flux_upper
#print axioms level3
#print axioms chain_extra
#print axioms level4_bounds
end TwoAnchorTail5
