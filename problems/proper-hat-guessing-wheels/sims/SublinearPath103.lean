import Std

namespace SublinearPath103

-- The two-step balanced-interval recurrence, written in the deviations
-- from the midpoint 2s.  The upper phase never reaches the cap.
def aboveA (s u : Nat) : Nat := u - u*u/(2*s+u)
def aboveB (s u : Nat) : Nat := aboveA s u - aboveA s u * aboveA s u/(2*s+aboveA s u)
def aboveNext (s u : Nat) : Nat := aboveB s u - 1

theorem quotient_lt_self (s x : Nat) (hs : 0 < s) (hx : 0 < x) :
    x*x/(2*s+x) < x := by
  have hden : 0 < 2*s+x := by omega
  have hmul : x*x < x*(2*s+x) :=
    Nat.mul_lt_mul_of_pos_left (by omega) hx
  exact (Nat.div_lt_iff_lt_mul hden).2 hmul

theorem aboveA_pos (s u : Nat) (hs : 0 < s) (hu : 0 < u) :
    0 < aboveA s u := by
  unfold aboveA
  have hq := quotient_lt_self s u hs hu
  omega

theorem aboveB_pos (s u : Nat) (hs : 0 < s) (hu : 0 < u) :
    0 < aboveB s u := by
  unfold aboveB
  have ha := aboveA_pos s u hs hu
  have hy := quotient_lt_self s (aboveA s u) hs ha
  omega

theorem sub_identity (u x y : Nat) (hx : x < u) (hy : y < u-x) :
    u - ((u-x-y)-1) = 1+x+y := by omega

theorem above_drop_eq (s u : Nat) (hs : 0 < s) (hu : 0 < u) :
    u - aboveNext s u =
      1 + u*u/(2*s+u) + aboveA s u * aboveA s u/(2*s+aboveA s u) := by
  let x := u*u/(2*s+u)
  let a := u-x
  let y := a*a/(2*s+a)
  have hx : x < u := by
    dsimp [x]
    exact quotient_lt_self s u hs hu
  have hy : y < u-x := by
    dsimp [y, a]
    exact quotient_lt_self s (u-x) hs (by omega)
  change u - ((u-x-y)-1) = 1+x+y
  exact sub_identity u x y hx hy

theorem above_progress (s u : Nat) (hs : 0 < s) (hu : 0 < u) (hus : u ≤ s) :
    1 ≤ u - aboveNext s u ∧ u*u/(3*s) ≤ u - aboveNext s u := by
  have hdrop := above_drop_eq s u hs hu
  have hden : 2*s+u ≤ 3*s := by omega
  have hdiv : u*u/(3*s) ≤ u*u/(2*s+u) :=
    Nat.div_le_div_left hden (by omega)
  constructor
  · calc
      1 ≤ 1 + u*u/(2*s+u) + aboveA s u * aboveA s u/(2*s+aboveA s u) := by
        simp [Nat.add_assoc]
      _ = u - aboveNext s u := hdrop.symm
  · calc
      u*u/(3*s) ≤ u*u/(2*s+u) := hdiv
      _ ≤ 1 + u*u/(2*s+u) + aboveA s u * aboveA s u/(2*s+aboveA s u) := by
        simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using
          (Nat.le_add_left (u*u/(2*s+u)) (1 + aboveA s u * aboveA s u/(2*s+aboveA s u)))
      _ = u - aboveNext s u := hdrop.symm

-- The lower phase may hit the terminal cap.  Its raw second complement
-- has size 1+belowB, so the deviation is min(2s, 1+belowB).
def belowA (s v : Nat) : Nat := v + v*v/(2*s-v)
def belowB (s v : Nat) : Nat := belowA s v + belowA s v * belowA s v/(2*s-belowA s v)
def belowNext (s v : Nat) : Nat := min (2*s) (1+belowB s v)

theorem below_square_lt (s v : Nat) (hs : 0 < s) (hv : v < s) :
    v*v < s*(2*s-v) := by
  have hvs : v ≤ s := Nat.le_of_lt hv
  have hden : s < 2*s-v := by omega
  have h1 : v*v ≤ v*s := Nat.mul_le_mul_left v hvs
  have h2 : v*s ≤ s*s := Nat.mul_le_mul_right s hvs
  have h3 : s*s < s*(2*s-v) := Nat.mul_lt_mul_of_pos_left hden hs
  omega

theorem belowA_lt_two_s (s v : Nat) (hs : 0 < s) (hv : v < s) :
    belowA s v < 2*s := by
  have hden : 0 < 2*s-v := by omega
  have hq : v*v/(2*s-v) < s :=
    (Nat.div_lt_iff_lt_mul hden).2 (below_square_lt s v hs hv)
  unfold belowA
  omega

theorem below_progress (s v : Nat) (hs : 0 < s) (hv : v < s) :
    v+1 ≤ belowNext s v ∧ v*v/(2*s) ≤ belowNext s v - v := by
  have hden : 0 < 2*s-v := by omega
  have ha : v ≤ belowA s v := by simp [belowA]
  have ha_lt := belowA_lt_two_s s v hs hv
  have hden2 : 0 < 2*s-belowA s v := by omega
  have hdiv : v*v/(2*s) ≤ v*v/(2*s-v) :=
    Nat.div_le_div_left (by omega) hden
  have hA : v + v*v/(2*s) ≤ belowA s v := by
    unfold belowA
    exact Nat.add_le_add_left hdiv v
  have hB : belowA s v ≤ belowB s v := by
    unfold belowB
    exact Nat.le_add_right _ _
  have hraw : v + v*v/(2*s) ≤ 1+belowB s v :=
    Nat.le_trans hA (Nat.le_trans hB (Nat.le_add_left _ _))
  have hcap : v+1 ≤ 2*s := by omega
  have hnext : v+1 ≤ belowNext s v := by
    unfold belowNext
    exact (Nat.le_min).2 ⟨hcap, by omega⟩
  by_cases h : 1+belowB s v ≤ 2*s
  · have heq : belowNext s v = 1+belowB s v := by
      unfold belowNext
      exact Nat.min_eq_right (by omega)
    constructor
    · exact hnext
    · apply (Nat.le_sub_iff_add_le (by omega)).2
      rw [heq]
      simpa [Nat.add_comm] using hraw
  · have heq : belowNext s v = 2*s := by
      unfold belowNext
      exact Nat.min_eq_left (by omega)
    have hqv : v*v/(2*s) ≤ v := by
      apply (Nat.div_le_iff_le_mul (by omega)).2
      have hm : v*v ≤ v*(2*s) := Nat.mul_le_mul_left v (by omega)
      omega
    have hsumcap : v + v*v/(2*s) ≤ 2*s := by
      have hsumv : v + v*v/(2*s) ≤ v+v := Nat.add_le_add_left hqv v
      omega
    constructor
    · exact hnext
    · apply (Nat.le_sub_iff_add_le (by omega)).2
      rw [heq]
      simpa [Nat.add_comm] using hsumcap

theorem below_unit_step (s v : Nat) (hs : 0 < s) (hv : v < s)
    (hvsq : v*v ≤ s) : belowNext s v = v+1 := by
  have hden : 0 < 2*s-v := by omega
  have hquot : v*v/(2*s-v) = 0 := Nat.div_eq_of_lt (by omega)
  have ha : belowA s v = v := by simp [belowA, hquot]
  have hb : belowB s v = v := by simp [belowB, ha, hquot]
  unfold belowNext
  simp [hb, Nat.min_eq_right (by omega)]

#print axioms above_drop_eq
#print axioms above_progress
#print axioms below_progress
#print axioms below_unit_step

end SublinearPath103
