import Std

namespace BellLocal16

-- Multiplicity is represented by repetition of nonzero roots.
def g (x : Rat) (rs : List Rat) := x + (rs.map fun r => x / (x-r)).sum
def gp (x : Rat) (rs : List Rat) := 1 - (rs.map fun r => r / (x-r)^2).sum
def energy (x : Rat) (rs : List Rat) := (rs.map fun r => (x/(x-r))^2).sum

-- Elementary rational identity behind the collision-localization theorem.
theorem one_energy (x r : Rat) (h : x ≠ r) :
    x/(x-r) + x*(r/(x-r)^2) = (x/(x-r))^2 := by
  have hd : x-r ≠ 0 := by grind
  have hc := Rat.mul_inv_cancel (x-r) hd
  have hd2 : (x-r)^2 ≠ 0 := by grind
  have hc2 := Rat.mul_inv_cancel ((x-r)^2) hd2
  simp only [Rat.div_def]
  grind

theorem level_identity (x : Rat) (rs : List Rat) (hn : ∀ r ∈ rs, x ≠ r) :
    g x rs - x*gp x rs = energy x rs := by
  induction rs with
  | nil => simp [g,gp,energy] <;> grind
  | cons r rs ih =>
    have hr : x ≠ r := hn r (by simp)
    have ht : ∀ a ∈ rs, x ≠ a := by
      intro a ha
      exact hn a (by simp [ha])
    have h1 := one_energy x r hr
    have h2 := ih ht
    simp only [g,gp,energy,List.map_cons,List.sum_cons] at h2 ⊢
    grind

-- A negative root lying between x and zero contributes strictly more than 1.
theorem negative_inner_energy (x r : Rat) (hxr : x < r) (hr : r < 0) :
    1 < (x/(x-r))^2 := by
  have hden : 0 < r-x := by grind
  have hnum : r-x < -x := by grind
  have hquot : 1 < (-x)/(r-x) := (Rat.lt_div_iff hden).mpr (by grind)
  have heq : x/(x-r) = (-x)/(r-x) := by
    have hx : x-r ≠ 0 := by grind
    have hy : r-x ≠ 0 := by grind
    have hx1 := Rat.div_mul_cancel (a:=x) hx
    have hy1 := Rat.div_mul_cancel (a:=(-x)) hy
    grind
  rw [heq]
  have hpos : 0 < ((-x)/(r-x)-1)*((-x)/(r-x)+1) := Rat.mul_pos (by grind) (by grind)
  grind

-- A positive root lying between zero and x contributes strictly more than 1.
theorem positive_inner_energy (x r : Rat) (hr : 0 < r) (hrx : r < x) :
    1 < (x/(x-r))^2 := by
  have hden : 0 < x-r := by grind
  have hquot : 1 < x/(x-r) := (Rat.lt_div_iff hden).mpr (by grind)
  have hpos : 0 < (x/(x-r)-1)*(x/(x-r)+1) := Rat.mul_pos (by grind) (by grind)
  grind

theorem energy_nonnegative (x : Rat) (rs : List Rat) : 0 ≤ energy x rs := by
  induction rs with
  | nil => simp [energy]
  | cons r rs ih =>
    have h : 0 ≤ (x/(x-r))^2 := by
      rcases (Rat.le_total : (0:Rat) ≤ x/(x-r) ∨ x/(x-r) ≤ 0) with h | h
      · exact Rat.pow_nonneg h
      · have hp := Rat.mul_nonneg (show 0 ≤ -(x/(x-r)) by grind) (show 0 ≤ -(x/(x-r)) by grind)
        grind
    simp only [energy,List.map_cons,List.sum_cons] at ih ⊢
    grind

-- A list-level bound: arbitrary many poles, counted with multiplicity.
def inner (x r : Rat) : Bool := decide ((x < r ∧ r < 0) ∨ (0 < r ∧ r < x))

theorem square_nonnegative (v : Rat) : 0 ≤ v^2 := by
  rcases (Rat.le_total : (0:Rat) ≤ v ∨ v ≤ 0) with h | h
  · exact Rat.pow_nonneg h
  · have hp := Rat.mul_nonneg (show 0 ≤ -v by grind) (show 0 ≤ -v by grind)
    grind

theorem inner_energy (x r : Rat) (h : inner x r = true) :
    1 < (x/(x-r))^2 := by
  have hh : (x < r ∧ r < 0) ∨ (0 < r ∧ r < x) := of_decide_eq_true h
  rcases hh with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · exact negative_inner_energy x r h1 h2
  · exact positive_inner_energy x r h1 h2

theorem energy_count (x : Rat) (rs : List Rat) :
    (rs.countP (inner x) : Rat) ≤ energy x rs := by
  induction rs with
  | nil => simp [energy]
  | cons r rs ih =>
    rw [List.countP_cons]
    simp only [energy,List.map_cons,List.sum_cons] at ih ⊢
    by_cases h : inner x r = true
    · have he := inner_energy x r h
      simp only [h, ite_true,Rat.natCast_add] 
      grind
    · have he := square_nonnegative (x/(x-r))
      simp only [h]
      grind

theorem energy_count_strict (x : Rat) (rs : List Rat) (hn : 0 < rs.countP (inner x)) :
    (rs.countP (inner x) : Rat) < energy x rs := by
  induction rs with
  | nil => simp at hn
  | cons r rs ih =>
    rw [List.countP_cons] at hn ⊢
    by_cases h : inner x r = true
    · have he := inner_energy x r h
      have hc := energy_count x rs
      simp only [h,ite_true,Rat.natCast_add,energy,List.map_cons,List.sum_cons] at hc ⊢
      grind
    · simp only [h] at hn ⊢
      have hc := ih hn
      have he := square_nonnegative (x/(x-r))
      simp only [energy,List.map_cons,List.sum_cons] at hc ⊢
      grind

-- At a prescribed level at most one, the derivative cannot vanish
-- if a root lies between x and zero. The sign is forced on each side.
theorem negative_crossing (x a : Rat) (rs : List Rat)
    (hn : ∀ r ∈ rs, x ≠ r) (ha : g x rs = a) (ha1 : a ≤ 1)
    (hx : x < 0) (he : 1 < energy x rs) : 0 < gp x rs := by
  have hid := level_identity x rs hn
  by_cases h : 0 < gp x rs
  · exact h
  · exfalso
    have hp := Rat.mul_nonneg (show 0 ≤ -x by grind) (show 0 ≤ -(gp x rs) by grind)
    grind

theorem positive_crossing (x a : Rat) (rs : List Rat)
    (hn : ∀ r ∈ rs, x ≠ r) (ha : g x rs = a) (ha1 : a ≤ 1)
    (hx : 0 < x) (he : 1 < energy x rs) : gp x rs < 0 := by
  have hid := level_identity x rs hn
  by_cases h : gp x rs < 0
  · exact h
  · exfalso
    have hp := Rat.mul_nonneg (Rat.le_of_lt hx) (show 0 ≤ gp x rs by grind)
    grind

-- At any collision level with at least one intervening same-sign root,
-- the integer count is a strict lower bound on the level.
theorem collision_localization (x a : Rat) (rs : List Rat)
    (hn : ∀ r ∈ rs, x ≠ r) (ha : g x rs = a) (hc : gp x rs = 0)
    (hi : 0 < rs.countP (inner x)) : (rs.countP (inner x) : Rat) < a := by
  have h := level_identity x rs hn
  have he := energy_count_strict x rs hi
  grind

-- The exact quartic Bell image of magnitudes 1/20,1/20,1/20,13/20.
def quartic (x : Rat) : Rat := x^4 + (26/5)*x^3 + (941/200)*x^2 + (3/10)*x + 13/160000

theorem quartic_alternates :
    0 < quartic (-5) ∧ quartic (-3) < 0 ∧ 0 < quartic (-1/2) ∧
    quartic (-1/100) < 0 ∧ 0 < quartic 0 := by decide +kernel

theorem quartic_bad_pair : (1-(1/20:Rat)-(13/20))^2 - 4*(1/20)*(13/20) < 0 := by decide +kernel

#print axioms one_energy
#print axioms level_identity
#print axioms negative_inner_energy
#print axioms positive_inner_energy
#print axioms energy_nonnegative
#print axioms square_nonnegative
#print axioms inner_energy
#print axioms energy_count
#print axioms energy_count_strict
#print axioms negative_crossing
#print axioms positive_crossing
#print axioms collision_localization
#print axioms quartic_alternates
#print axioms quartic_bad_pair
end BellLocal16
