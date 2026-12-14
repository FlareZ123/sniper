import Lean
open Lean
open Lean.Grind

namespace OddGapRefinement124

def D (p t : Rat) : Rat := 2 * (1 - t) * (1 - t) - (1 - p) * (1 - 2 * p)
def K (p t : Rat) : Rat := (4 * t - 1) * p + 4 * t * t - 8 * t + 2
def parityAux (t : Rat) : Rat := 1 - 8 * t + 14 * t * t - 8 * t * t * t

def D0 (t : Rat) : Rat := 1 - 4 * t + 2 * t * t

def L (p t : Rat) : Rat := (1 - 4 * t) * p + 4 * t * t

/-- Exact factorization used to sharpen the final square estimate. -/
theorem pL_factorization (p t : Rat) :
    p * L p t - t * t =
      (1 - 4 * t) * (p - t) * (p - t) +
        2 * t * (1 - 2 * t) * (p - t) := by
  grind [L]

/-- Coefficient identity after applying Young's inequality. -/
theorem sharpened_square_coefficient (t : Rat) :
    2 * t * (1 - 4 * t) + 4 * (1 - 2 * t) * (1 - 2 * t) =
      4 - 14 * t + 8 * t * t := by
  grind

/-- Exact lower bound D(p)>=D0 on the normalized pivot interval. -/
theorem D_lower_bound (p t : Rat) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) :
    D0 t ≤ D p t := by
  have h3 : 0 ≤ 3 - 2 * p := by grind
  have hprod : 0 ≤ p * (3 - 2 * p) := Rat.mul_nonneg hp0 h3
  have hid : D p t - D0 t = p * (3 - 2 * p) := by grind [D, D0]
  grind

/-- Uniform D0 lower bound for all odd widths r>=5. -/
theorem D0_lower_bound (t : Rat) (ht0 : 0 ≤ t) (ht5 : 5 * t ≤ 1) :
    (7/25 : Rat) ≤ D0 t := by
  have h1 : 0 ≤ 1/5 - t := by grind
  have h2 : 0 ≤ 9/5 - t := by grind
  have hprod : 0 ≤ 2 * (1/5 - t) * (9/5 - t) :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) h1) h2
  have hid : D0 t - 7/25 = 2 * (1/5 - t) * (9/5 - t) := by grind [D0]
  grind

/-- A positive auxiliary polynomial on the odd-width range r>=7. -/
theorem parityAux_nonneg (t : Rat) (ht0 : 0 ≤ t) (ht7 : 7 * t ≤ 1) :
    0 ≤ parityAux t := by
  have h1 : 0 ≤ 1 - 7 * t := by grind
  have ht2 : 0 ≤ t * t := Rat.mul_nonneg ht0 ht0
  have hlin : -45 ≤ -315 * t := by grind
  have hq : 0 ≤ 196 * t * t - 315 * t + 151 := by grind
  have hprod : 0 ≤ (1 - 7 * t) * (196 * t * t - 315 * t + 151) :=
    Rat.mul_nonneg h1 hq
  have hid : 343 * parityAux t = 41 + 2 * ((1 - 7 * t) * (196 * t * t - 315 * t + 151)) := by grind [parityAux]
  have hterm : 0 ≤ 2 * ((1 - 7 * t) * (196 * t * t - 315 * t + 151)) :=
    Rat.mul_nonneg (by decide) hprod
  have hpos : 0 < 343 * parityAux t := by rw [hid]; grind
  have hf : 0 < parityAux t :=
    Rat.lt_of_mul_lt_mul_left (by simpa using hpos) (by decide)
  exact Rat.le_of_lt hf

/-- For t<=1/7, D/K is bounded by 2(1-t)^2/(1-2t)^2. -/
theorem odd_r_ge7_DK_bound (p t : Rat)
    (hp1 : p ≤ 1) (ht0 : 0 ≤ t) (ht7 : 7 * t ≤ 1) :
    D p t * (1 - 2 * t) * (1 - 2 * t) ≤ 2 * (1 - t) * (1 - t) * K p t := by
  have hp : 0 ≤ 1 - p := by grind
  have ht : 0 ≤ 1 - 2 * t := by grind
  have hf : 0 ≤ parityAux t := parityAux_nonneg t ht0 ht7
  have h2 : 0 ≤ 2 * (1 - p) := Rat.mul_nonneg (by decide) hp
  have h3 : 0 ≤ 2 * (1 - p) * (1 - 2 * t) := Rat.mul_nonneg h2 ht
  have hinner : 0 ≤ 2 * (1 - p) * (1 - 2 * t) * (1 - 2 * t) := Rat.mul_nonneg h3 ht
  have hbracket : 0 ≤ parityAux t + 2 * (1 - p) * (1 - 2 * t) * (1 - 2 * t) := by grind
  have hfactor : 0 ≤ (1 - p) * (parityAux t + 2 * (1 - p) * (1 - 2 * t) * (1 - 2 * t)) :=
    Rat.mul_nonneg hp hbracket
  have hid : 2 * (1 - t) * (1 - t) * K p t - D p t * (1 - 2 * t) * (1 - 2 * t) =
      (1 - p) * (parityAux t + 2 * (1 - p) * (1 - 2 * t) * (1 - 2 * t)) := by grind [D, K, parityAux]
  have hdiff : 0 ≤ 2 * (1 - t) * (1 - t) * K p t - D p t * (1 - 2 * t) * (1 - 2 * t) := by rw [hid]; exact hfactor
  grind

/-- At r=5, a rational completed-square bound suffices. -/
theorem odd_r5_DK_bound (p : Rat) :
    D p (1/5) ≤ (18/5) * K p (1/5) := by
  have hdelta : p - 93/100 ≥ 0 ∨ 0 ≤ 93/100 - p := by grind
  have hsq : 0 ≤ (p - 93/100) * (p - 93/100) := by
    rcases hdelta with h | h
    · exact Rat.mul_nonneg h h
    · have h' : (p - 93/100) * (p - 93/100) = (93/100 - p) * (93/100 - p) := by grind
      rw [h']
      exact Rat.mul_nonneg h h
  have hid : (18/5) * K p (1/5) - D p (1/5) =
      2 * (p - 93/100) * (p - 93/100) + 31/5000 := by grind [D, K]
  have hdiff : 0 ≤ (18/5) * K p (1/5) - D p (1/5) := by rw [hid]; grind
  grind

/-- Cross-multiplied form of beta*D<=6K for odd r>=7. -/
theorem odd_r_ge7_scaled_DK_bound (p t : Rat)
    (hp1 : p ≤ 1) (ht0 : 0 ≤ t) (ht7 : 7 * t ≤ 1) :
    3 * D p t * (1 - 2 * t) * (1 - 2 * t) ≤ 6 * (1 - t) * (1 - t) * K p t := by
  have h := odd_r_ge7_DK_bound p t hp1 ht0 ht7
  grind

/-- beta=5/3 gives beta*D<=6K at r=5. -/
theorem odd_r5_scaled_DK_bound (p : Rat) :
    (5/3) * D p (1/5) ≤ 6 * K p (1/5) := by
  have h := odd_r5_DK_bound p
  grind

/-- Any positive epsilon with epsilon*(1+A)=t^3 makes the terminal
parity estimate strictly smaller than 2t^3. -/
theorem terminal_gap_margin (A eps t : Rat) (heps : 0 < eps)
    (heq : eps * (1 + A) = t * t * t) :
    A * eps < t * t * t := by
  have hstep : A * eps < (1 + A) * eps := by
    have hidentity : (1 + A) * eps = A * eps + eps := by grind
    rw [hidentity]
    grind
  have heq' : (1 + A) * eps = t * t * t := by grind
  exact lt_of_lt_of_eq hstep heq'

theorem terminal_contradiction (t eps A : Rat)
    (hgap : A * eps < t * t * t) :
    t * t * t + A * eps < 2 * t * t * t := by
  grind

#print axioms D_lower_bound
#print axioms pL_factorization
#print axioms sharpened_square_coefficient
#print axioms D0_lower_bound
#print axioms parityAux_nonneg
#print axioms odd_r_ge7_DK_bound
#print axioms odd_r5_DK_bound
#print axioms odd_r_ge7_scaled_DK_bound
#print axioms odd_r5_scaled_DK_bound
#print axioms terminal_gap_margin
#print axioms terminal_contradiction

end OddGapRefinement124
