import Std

namespace MarkerEpigraph50

def coeff (j i : Nat) : Nat := 2^j - 2^(i+1) + 1

def partSum (c : Nat → Nat) (j : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => partSum c j n + coeff j n * c n

def cut (c : Nat → Nat) (j : Nat) : Nat := partSum c j j

theorem partial_zero (c : Nat → Nat) (j n : Nat)
    (hz : ∀ i, i < n → c i = 0) : partSum c j n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [partSum, ih (by intro i hi; exact hz i (by omega)), hz n (by omega)]
    simp

theorem term_le_partial (c : Nat → Nat) (j n i : Nat) (hi : i < n) :
    coeff j i * c i ≤ partSum c j n := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [partSum]
    by_cases h : i = n
    · subst i; omega
    · have hlt : i < n := by omega
      have hh := ih hlt
      omega

theorem first_two_cuts (c : Nat → Nat) (d : Nat)
    (hz : ∀ i, i < d → c i = 0) : cut c d = 0 ∧ cut c (d+1) = c d := by
  constructor
  · exact partial_zero c d d hz
  · unfold cut
    rw [partSum, partial_zero c (d+1) d hz]
    simp [coeff]

theorem marker_epigraph (c : Nat → Nat) (K d m : Nat)
    (hd : d ≤ K) (hp : 0 < c d) (hz : ∀ i, i < d → c i = 0) :
    max (2^d) (2^(d+1)-c d) ≤ m ↔
    ∀ j, j ≤ K+1 → 2^j ≤ m + cut c j := by
  constructor
  · intro hm j hj
    have hm1 : 2^d ≤ m := Nat.le_trans (Nat.le_max_left _ _) hm
    have hm2' : 2^(d+1)-c d ≤ m := Nat.le_trans (Nat.le_max_right _ _) hm
    have hm2 : 2^(d+1) ≤ m + c d := by omega
    by_cases hsmall : j ≤ d
    · have hjd : 2^j ≤ 2^d := Nat.pow_le_pow_right (by decide) hsmall
      omega
    · have hterm : coeff j d * c d ≤ cut c j :=
        term_le_partial c j j d (by omega)
      by_cases heq : j = d+1
      · subst j
        have he : coeff (d+1) d = 1 := by simp [coeff]
        rw [he, Nat.one_mul] at hterm
        omega
      · have hjd : d+2 ≤ j := by omega
        have hpow : 2^(d+2) ≤ 2^j := Nat.pow_le_pow_right (by decide) hjd
        have htwice : 2^(d+2) = 2^(d+1)*2 := by rw [show d+2 = (d+1).succ by omega, Nat.pow_succ]
        rw [htwice] at hpow
        have hpos : 0 < 2^(d+1) := Nat.pow_pos (by decide)
        have hcoeff : coeff j d = 2^j-2^(d+1)+1 := rfl
        by_cases hone : c d = 1
        · rw [hone, Nat.mul_one, hcoeff] at hterm
          omega
        · have htwo : 2 ≤ c d := by omega
          have hmul := Nat.mul_le_mul_left (coeff j d) htwo
          rw [hcoeff] at hmul hterm
          omega
  · intro h
    have hcuts := first_two_cuts c d hz
    have h1 := h d (by omega)
    have h2 := h (d+1) (by omega)
    rw [hcuts.1, Nat.add_zero] at h1
    rw [hcuts.2] at h2
    exact Nat.max_le.mpr ⟨h1, by omega⟩

-- A singleton residual prefix is a witness that each coefficient is necessary.
theorem singleton_coefficient_bound (i j m a : Nat) (hij : i < j)
    (hm : m = 2^(i+1)-1) (hcut : 2^j ≤ m + a) : coeff j i ≤ a := by
  have hpow : 2^(i+1) ≤ 2^j := Nat.pow_le_pow_right (by decide) (by omega)
  have hp : 0 < 2^(i+1) := Nat.pow_pos (by decide)
  unfold coeff
  omega

#print axioms partial_zero
#print axioms term_le_partial
#print axioms first_two_cuts
#print axioms marker_epigraph
#print axioms singleton_coefficient_bound

end MarkerEpigraph50
