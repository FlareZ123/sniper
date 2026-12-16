import Std

namespace Tail93

-- All identities are over actual integers; no numerical approximations.
theorem plotkin_factor (m w : Int) :
    (m - 2*w + 3)*(w*w-m) - w*(w-1)*(w-1) =
      (m-3*w)*(w*w-w-3-m) + 2*w*(w-5) := by grind

theorem size_upper (r m : Nat) (hr : 68 ≤ r) (hm : m < 71*r) :
    (m : Int) ≤ ((r : Int)+2)^2 - ((r : Int)+2) - 3 := by
  have h : 0 ≤ ((r : Int)-68)*(r : Int) := by
    exact Int.mul_nonneg (by omega) (by omega)
  grind

theorem large_region (m w K : Int) (hw : 6 ≤ w)
    (hlo : 3*w ≤ m) (hhi : m ≤ w*w-w-3)
    (hmean : (m-w+2)*(m-w+1) ≤ K*(w-1)*w)
    (hplot : K*(w*w-m) ≤ m*(w-1)) : False := by
  have hD : 0 < w*w-m := by omega
  have hw' : 0 < (w-1)*w := Int.mul_pos (by omega) (by omega)
  have hprod : 0 ≤ (m-3*w)*(w*w-w-3-m) :=
    Int.mul_nonneg (by omega) (by omega)
  have hpos : 0 < 2*w*(w-5) := Int.mul_pos (by omega) (by omega)
  have hfac := plotkin_factor m w
  have hmid : w*(w-1)*(w-1) < (m-2*w+3)*(w*w-m) := by omega
  have hcomp : 0 ≤ (w-2)*(w-1) := Int.mul_nonneg (by omega) (by omega)
  have hmpos : 0 < m := by omega
  have h1 := Int.mul_lt_mul_of_pos_left hmid hmpos
  have h2 := Int.mul_nonneg hcomp (Int.le_of_lt hD)
  have h3 := Int.mul_le_mul_of_nonneg_right hmean (Int.le_of_lt hD)
  have h4 := Int.mul_le_mul_of_nonneg_right hplot (Int.le_of_lt hw')
  grind

-- Pascal recursion, with no division, and the exact adjacent-binomial identity.
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

theorem choose_adjacent (n k : Nat) :
    (k+1)*choose n (k+1) + k*choose n k = n*choose n k := by
  induction n generalizing k with
  | zero => cases k <;> simp [choose]
  | succ n ih =>
    cases k with
    | zero =>
      have h := ih 0
      simp [choose] at h ⊢
      omega
    | succ k =>
      have h0 := ih k
      have h1 := ih (k+1)
      simp only [choose]
      grind

theorem choose_pos (n k : Nat) (hk : k ≤ n) : 0 < choose n k := by
  induction n generalizing k with
  | zero =>
    have heq : k = 0 := by omega
    subst k
    simp [choose]
  | succ n ih =>
    cases k with
    | zero => simp [choose]
    | succ k =>
      have h := ih k (by omega)
      simp only [choose]
      omega

theorem choose_double_step (n k : Nat) (hk : 3*(k+1) ≤ n) :
    2*choose n k ≤ choose n (k+1) := by
  have h := choose_adjacent n k
  have h0 : (2*(k+1)+k)*choose n k ≤ n*choose n k :=
    Nat.mul_le_mul_right _ (by omega)
  have h1 : (k+1)*(2*choose n k) ≤ (k+1)*choose n (k+1) := by grind
  exact Nat.le_of_mul_le_mul_left h1 (by omega)

theorem choose_mono_step (n k : Nat) (hk : 2*(k+1) ≤ n) :
    choose n k ≤ choose n (k+1) := by
  have h := choose_adjacent n k
  have h0 : ((k+1)+k)*choose n k ≤ n*choose n k :=
    Nat.mul_le_mul_right _ (by omega)
  have h1 : (k+1)*choose n k ≤ (k+1)*choose n (k+1) := by grind
  exact Nat.le_of_mul_le_mul_left h1 (by omega)

theorem choose_double_run (n t j : Nat) (h : 3*(t+j) ≤ n) :
    2^j * choose n t ≤ choose n (t+j) := by
  induction j with
  | zero => simp
  | succ j ih =>
    have h0 := ih (by omega)
    have h1 := choose_double_step n (t+j) (by omega)
    have h2 := Nat.mul_le_mul_left 2 h0
    simp only [Nat.pow_succ]
    grind

theorem choose_mono_run (n t j : Nat) (h : 2*(t+j) ≤ n) :
    choose n t ≤ choose n (t+j) := by
  induction j with
  | zero => simp
  | succ j ih =>
    have h0 := ih (by omega)
    have h1 := choose_mono_step n (t+j) (by omega)
    simpa [Nat.add_assoc] using Nat.le_trans h0 h1

theorem pow_square (j : Nat) (hj : 13 ≤ j) : (6*j+8)^2 < 2^j := by
  obtain ⟨k, rfl⟩ : ∃ k : Nat, j = 13 + k := ⟨j-13, by omega⟩
  induction k with
  | zero => decide
  | succ k ih =>
    have h0 : (6*(13+k+1)+8)^2 ≤ 2*(6*(13+k)+8)^2 := by grind
    have hih := ih (by omega)
    have h1 := Nat.mul_lt_mul_of_pos_left hih (by decide : 0 < 2)
    rw [show 13 + (k+1) = (13+k)+1 by omega, Nat.pow_succ]
    grind

theorem pow_linear (j : Nat) (hj : 10 ≤ j) : 45*j+55 < 2^j := by
  obtain ⟨k, rfl⟩ : ∃ k : Nat, j = 10 + k := ⟨j-10, by omega⟩
  induction k with
  | zero => decide
  | succ k ih =>
    have hih := ih (by omega)
    have h1 := Nat.mul_lt_mul_of_pos_left hih (by decide : 0 < 2)
    rw [show 10 + (k+1) = (10+k)+1 by omega, Nat.pow_succ]
    omega

theorem matching_contradiction (r m t j : Nat)
    (hlo : 2*r ≤ m) (ht : t+j ≤ r) (htm : 3*(t+j) ≤ m)
    (hgrowth : (r+1)*m < (t+1)*2^j)
    (hmatch : (t+1)*choose m r ≤ (r+1)*m*choose m t) : False := by
  have hd := choose_double_run m t j htm
  have hmono := choose_mono_run m (t+j) (r-(t+j)) (by omega)
  have heq : t+j+(r-(t+j)) = r := by omega
  rw [heq] at hmono
  have hct := choose_pos m t (by omega)
  have hg := Nat.mul_lt_mul_of_pos_right hgrowth hct
  have hd' := Nat.mul_le_mul_left (t+1) hd
  have hm' := Nat.mul_le_mul_left (t+1) hmono
  grind

theorem small_t_match (r m t : Nat) (hr : 31 ≤ r)
    (hlo : 2*r+2 ≤ m) (hhi : m < 3*(r+2))
    (ht : t+r/2 ≤ r) (htm : 3*(t+r/2) ≤ m)
    (hmatch : (t+1)*choose m r ≤ (r+1)*m*choose m t) : False := by
  let j := r/2
  have hj : 13 ≤ j := by omega
  have hmb : m ≤ 6*j+8 := by omega
  have hp := pow_square j hj
  have hm2 : m*m < 2^j := by
    have h2 := Nat.mul_le_mul hmb hmb
    simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul] at hp
    omega
  have hmr := Nat.mul_le_mul_right m (show r+1 ≤ m by omega)
  have hmul := Nat.mul_le_mul_right (2^j) (show 1 ≤ t+1 by omega)
  simp only [Nat.one_mul] at hmul
  exact matching_contradiction r m t j (by omega) ht htm (by omega) hmatch

theorem large_t_match (r m t : Nat) (hr : 31 ≤ r)
    (hlo : 2*r+2 ≤ m) (hhi : m < 3*(r+2))
    (ht : t+r/3 ≤ r) (htm : 3*(t+r/3) ≤ m)
    (htlarge : r ≤ 4*(t+1))
    (hmatch : (t+1)*choose m r ≤ (r+1)*m*choose m t) : False := by
  let j := r/3
  have hj : 10 ≤ j := by omega
  have hmb : 5*m ≤ 45*j+55 := by omega
  have hp := pow_linear j hj
  have hmul := Nat.mul_lt_mul_of_pos_left (show 5*m < 2^j by omega) (show 0 < t+1 by omega)
  have hmr := Nat.mul_le_mul_right m (show r+1 ≤ 5*(t+1) by omega)
  have hgrowth : (r+1)*m < (t+1)*2^j := by grind
  exact matching_contradiction r m t j (by omega) ht htm hgrowth hmatch

theorem near_three (r m K : Nat) (hr : 31 ≤ r)
    (hlo : 2*r+2 ≤ m) (hhi : m < 3*(r+1)) (hratio : 5*r ≤ 2*m)
    (hmean : (m-r)*(m-r-1) ≤ K*(r+1)*(r+2)) (hK : K ≤ 2) : False := by
  have a : 3*r ≤ 2*(m-r) := by omega
  have b : 3*r-2 ≤ 2*(m-r-1) := by omega
  have h1 := Nat.mul_le_mul a b
  have h2 := Nat.mul_le_mul_right ((r+1)*(r+2)) hK
  have h3 : 8*(r+1)*(r+2) < 3*r*(3*r-2) := by
    apply Int.ofNat_lt.mp
    rw [Int.natCast_mul, Int.natCast_mul, Int.natCast_mul, Int.natCast_sub (show 2 ≤ 3*r by omega)]
    have h4 : 0 ≤ ((r : Int)-31)*((r : Int)+1) := Int.mul_nonneg (by omega) (by omega)
    have h5 : 3*(r:Int)*(3*(r:Int)-2)-8*((r:Int)+1)*((r:Int)+2) = ((r:Int)-31)*((r:Int)+1)+15 := by grind
    simp only [Int.natCast_add, Int.natCast_mul] at *
    grind
  have h4 := Nat.mul_le_mul_left 4 hmean
  grind

-- Unconditional quadratic gap, with only the combinatorial counting
-- premises; no analytic size cutoff enters this theorem.
theorem noncentral_gap (r m K : Nat) (hr : 31 ≤ r)
    (hlo : 2*r+2 ≤ m) (hhi : m+1 ≤ r*r+3*r)
    (hmean : (m-r)*(m-r-1) ≤ K*(r+1)*(r+2))
    (hplot : K*((r+2)^2-m) ≤ m*(r+1))
    (hthree : m < 3*(r+1) → K ≤ 2)
    (hmatch : let q := m/(r+1); let t := m%(r+1);
      (q=2 ∨ q=3) → (t+1)*choose m r ≤ (r+1)*m*choose m t) : False := by
  by_cases hlarge : 3*(r+2) ≤ m
  · have hm : (m : Int) ≤ ((r : Int)+2)^2 - ((r : Int)+2) - 3 := by grind
    apply large_region (m : Int) ((r : Int)+2) (K : Int) (by omega) (by omega) (by simpa [Int.pow_succ] using hm)
    · grind
    · grind
  · have hsmall : m < 3*(r+2) := by omega
    let q := m/(r+1)
    let t := m%(r+1)
    have hq : q = 2 ∨ q = 3 := by
      have hqlo : 2 ≤ q := (Nat.le_div_iff_mul_le (by omega)).2 (by omega)
      have hqhi : q < 4 := (Nat.div_lt_iff_lt_mul (by omega)).2 (by omega)
      omega
    have hdecomp : (r+1)*q+t=m := Nat.div_add_mod m (r+1)
    have htlt : t < r+1 := Nat.mod_lt m (by omega)
    rcases hq with hq | hq
    · have h2 : m < 3*(r+1) := by rw [hq] at hdecomp; omega
      by_cases hratio : 5*r ≤ 2*m
      · exact near_three r m K hr hlo h2 hratio hmean (hthree h2)
      · rw [hq] at hdecomp
        by_cases htlarge : r ≤ 4*(t+1)
        · exact large_t_match r m t hr hlo hsmall (by omega) (by omega) htlarge (hmatch (Or.inl hq))
        · exact small_t_match r m t hr hlo hsmall (by omega) (by omega) (hmatch (Or.inl hq))
    · rw [hq] at hdecomp
      exact small_t_match r m t hr hlo hsmall (by omega) (by omega) (hmatch (Or.inr hq))

-- A15's m<71r and the stronger quadratic gap give A9's tail cutoff.
theorem noncentral_tail (r m K : Nat) (hr : 68 ≤ r)
    (hlo : 2*r+2 ≤ m) (hhi : m < 71*r)
    (hmean : (m-r)*(m-r-1) ≤ K*(r+1)*(r+2))
    (hplot : K*((r+2)^2-m) ≤ m*(r+1))
    (hthree : m < 3*(r+1) → K ≤ 2)
    (hmatch : let q := m/(r+1); let t := m%(r+1);
      (q=2 ∨ q=3) → (t+1)*choose m r ≤ (r+1)*m*choose m t) : False := by
  have hm := size_upper r m hr hhi
  apply noncentral_gap r m K (by omega) hlo (by grind) hmean hplot hthree hmatch

#print axioms plotkin_factor
#print axioms size_upper
#print axioms large_region
#print axioms choose_adjacent
#print axioms choose_pos
#print axioms choose_double_run
#print axioms choose_mono_run
#print axioms pow_square
#print axioms pow_linear
#print axioms matching_contradiction
#print axioms small_t_match
#print axioms large_t_match
#print axioms near_three
#print axioms noncentral_gap
#print axioms noncentral_tail

end Tail93
