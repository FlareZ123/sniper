import Lean

namespace PeriodModDirector

-- Number of positive odd multiples of d up to 2*j+1 (d odd),
-- before excluding the creation exponent. This is the count of odd
-- integers up to the quotient. The second term is the active pole flag.
def activeFlag (j d : Nat) : Nat := if d / 2 ≤ j % d then 1 else 0

theorem odd_multiple_count (j d : Nat) (hd : 0 < d) (ho : d % 2 = 1) :
    ((2*j+1)/d + 1)/2 = j/d + activeFlag j d := by
  have hdiv := Nat.mod_add_div j d
  have hrem := Nat.mod_lt j hd
  have hdform : d = 2*(d/2)+1 := by omega
  have hj : 2*j+1 = d*(2*(j/d)) + (2*(j%d)+1) := by
    rw [Nat.mul_left_comm]
    omega
  have hquot : (2*j+1)/d = 2*(j/d) + (2*(j%d)+1)/d := by
    rw [hj, Nat.mul_add_div hd, Nat.add_comm]
  rw [hquot]
  by_cases h : d/2 ≤ j%d
  · have hq : (2*(j%d)+1)/d = 1 := by
      apply Nat.div_eq_of_lt_le
      · omega
      · omega
    simp [activeFlag,h,hq] <;> omega
  · have hq : (2*(j%d)+1)/d = 0 := Nat.div_eq_of_lt (by omega)
    simp [activeFlag,h,hq] <;> omega

-- If d is an odd order in the upper half, it is the only positive
-- multiple of d among the odd exponents through 2*j+1.
theorem upper_half_unique {j d u : Nat} (hd : j+1 ≤ d) (hu : u ≤ 2*j+1)
    (hp : 0 < u) (hdu : d ∣ u) : u = d := by
  obtain ⟨a,ha⟩ := hdu
  have hdpos : 0 < d := by omega
  have ha0 : 0 < a := by
    cases a with
    | zero => simp at ha; omega
    | succ a => omega
  have ha2 : a < 2 := by
    by_cases h : a < 2
    · exact h
    · have hh : d*2 ≤ d*a := Nat.mul_le_mul_left d (by omega)
      omega
  have : a = 1 := by omega
  simpa [this] using ha

-- The valuation obstruction: even if only Phi_(r*p^e) survives,
-- its characteristic-p multiplicity p^e-p^(e-1) forces the full p^e.
theorem prime_power_forced {p e v : Nat} (hp : 3 ≤ p) (he : 0 < e)
    (h : p^e-p^(e-1) ≤ p^v) : e ≤ v := by
  by_cases hn : e ≤ v
  · exact hn
  exfalso
  have hev : v ≤ e-1 := by omega
  have hpow : p^v ≤ p^(e-1) := Nat.pow_le_pow_right (by omega) hev
  have hpos : 0 < p^(e-1) := Nat.pow_pos (by omega)
  have heq : p^e = p^(e-1)*p := by
    have hh : e-1+1 = e := by omega
    calc
      p^e = p^(e-1+1) := by rw [hh]
      _ = p^(e-1)*p := Nat.pow_succ ..
  have hmul : 3*p^(e-1) ≤ p*p^(e-1) := Nat.mul_le_mul_right _ hp
  rw [Nat.mul_comm p] at hmul
  omega

-- Upper-half odd order is the lcm witness: every active d divides
-- an upper-half odd exponent. Stated in terms of actual common multiples.
def Active (j d : Nat) : Prop := 0 < d ∧ d % 2 = 1 ∧ d/2 ≤ j%d
def Upper (j d : Nat) : Prop := j+1 ≤ d ∧ d ≤ 2*j+1 ∧ d%2 = 1

theorem upper_active {j d : Nat} (h : Upper j d) : Active j d := by
  rcases h with ⟨hl,hu,ho⟩
  refine ⟨by omega,ho,?_⟩
  rw [Nat.mod_eq_of_lt (by omega : j<d)]
  omega

theorem active_has_upper {j d : Nat} (h : Active j d) : ∃ u, Upper j u ∧ d∣u := by
  rcases h with ⟨hp,ho,hr⟩
  have heq := Nat.mod_add_div j d
  have hlt := Nat.mod_lt j hp
  let u := d*(2*(j/d)+1)
  have hex : u=2*(d*(j/d))+d := by
    dsimp [u]
    rw [Nat.mul_add,Nat.mul_one,←Nat.mul_assoc,Nat.mul_comm d 2,Nat.mul_assoc]
  refine ⟨u,⟨?_,?_,?_⟩,⟨2*(j/d)+1,rfl⟩⟩
  · rw [hex];omega
  · rw [hex];omega
  · dsimp [u]; rw [Nat.mul_mod,ho];omega

theorem same_period_multiples (j T : Nat) :
    (∀ d, Active j d → d∣T) ↔ (∀ d, Upper j d → d∣T) := by
  constructor
  · intro h d hd; exact h d (upper_active hd)
  · intro h d hd
    obtain ⟨u,hu,hdu⟩ := active_has_upper hd
    exact Nat.dvd_trans hdu (h u hu)

#print axioms odd_multiple_count
#print axioms upper_half_unique
#print axioms prime_power_forced
#print axioms upper_active
#print axioms active_has_upper
#print axioms same_period_multiples
end PeriodModDirector
