import Std

namespace JacobiFinite114

def rise (a : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => rise a n * (a+n)

def fall (a : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => fall a n * (a-n)

theorem fall_nonneg (c : Rat) (n : Nat) (h : ∀ j : Nat, j<n → (j : Rat)≤c) :
    0 ≤ fall c n := by
  induction n with
  | zero => change (0 : Rat)≤1; decide
  | succ n ih =>
    rw [fall]
    have hp := ih (by intro j hj; exact h j (by omega))
    have hh := h n (by omega)
    have hq : 0 ≤ c-(n : Rat) := by grind
    exact Rat.mul_nonneg hp hq

theorem fall_pos (c : Rat) (n : Nat) (h : ∀ j : Nat, j<n → (j : Rat)<c) :
    0 < fall c n := by
  induction n with
  | zero => change (0 : Rat)<1; decide
  | succ n ih =>
    rw [fall]
    apply Rat.mul_pos (ih (by intro j hj; exact h j (by omega)))
    have := h n (by omega)
    grind

theorem fall_negative (c : Rat) (m : Nat) (h₁ : (m : Rat)<c) (h₂ : c<(m : Rat)+1) :
    fall c (m+2) < 0 := by
  have h : 0 < fall c (m+1) := by
    apply fall_pos
    intro j hj
    have hj' : j≤m := by omega
    have hj'' : (j : Rat)≤(m : Rat) := Rat.natCast_le_natCast.mpr hj'
    grind
  rw [fall]
  push_cast
  have hh : c-((m : Rat)+1)<0 := by grind
  have hm := Rat.mul_lt_mul_of_pos_left hh h
  grind

theorem integer_zero (m k : Nat) (h : m<k) : fall (m : Rat) k=0 := by
  induction k with
  | zero => omega
  | succ k ih =>
    rw [fall]
    by_cases hmk : m=k
    · subst k; grind
    · have hlt : m<k := by omega
      rw [ih hlt]
      grind

theorem integer_nonneg (m k : Nat) : 0≤fall (m : Rat) k := by
  by_cases h : m<k
  · rw [integer_zero m k h]
    grind
  · apply fall_nonneg
    intro j hj
    exact Rat.natCast_le_natCast.mpr (by omega)

-- Sharp endpoint-sign criterion through degree N: either integer c≥0 or c≥N−1.
theorem finite_sign_iff (c : Rat) (N : Nat) (hN : 1≤N) :
    (∀ k : Nat, k≤N → 0≤fall c k) ↔
    ((∃ m : Nat, c=(m : Rat)) ∨ ((N-1 : Nat) : Rat)≤c) := by
  constructor
  · intro h
    have hc : 0≤c := by
      have hh := h 1 hN
      change 0 ≤ 1*(c-0) at hh
      grind
    have hf : 0≤c.floor := Rat.le_floor_iff.mpr (by simpa using hc)
    let m : Nat := c.floor.toNat
    have hm : (m : Int)=c.floor := Int.toNat_of_nonneg hf
    have hcast : (m : Rat)=(c.floor : Rat) := by exact_mod_cast hm
    have hlo := Rat.floor_le c
    have hhi := Rat.lt_floor_add_one c
    push_cast at hhi
    rw [← hcast] at hlo hhi
    by_cases he : c=(m : Rat)
    · exact Or.inl ⟨m,he⟩
    · have hlt : (m : Rat)<c := by grind
      have hbad := fall_negative c m hlt hhi
      have hnk : N<m+2 := by
        by_cases hk : m+2≤N
        · have hh := h (m+2) hk
          grind
        · omega
      right
      have hmn : N-1≤m := by omega
      have hr : ((N-1 : Nat) : Rat)≤(m : Rat) := Rat.natCast_le_natCast.mpr hmn
      grind
  · intro h k hk
    cases h with
    | inl h => obtain ⟨m,rfl⟩ := h; exact integer_nonneg m k
    | inr h =>
      apply fall_nonneg
      intro j hj
      have hnm : j≤N-1 := by omega
      have hr : (j : Rat)≤((N-1 : Nat) : Rat) := Rat.natCast_le_natCast.mpr hnm
      grind

-- Gaussian fractional integral moment ratio, at integer moment shifts.
-- With p=2A and b=(p+m)/2, I(p+2)/I(p)=p(p+1)/(4b).
theorem moment_step (p m : Rat) (hp : 0<p) (hm : 0≤m) :
    p*(p+1)/(2*(p+m)) = (p/2)*((p+1)/2)/((p+m)/2) := by
  have h1 : 2*(p+m) ≠ 0 := by grind
  have h2 : (p+m)/2 ≠ 0 := by grind
  have h3 := Rat.div_mul_cancel (a := p*(p+1)) h1
  have h4 := Rat.div_mul_cancel (a := (p/2)*((p+1)/2)) h2
  grind

-- Successive moment coefficients agree with hypergeometric (A)_j(B)_j/(b)_j.
def gaussianMoments (p m : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => gaussianMoments p m n * ((p+2*n)*(p+2*n+1)/(2*(p+m+2*n)))

theorem moment_match (p m : Rat) (hp : 0<p) (hm : 0≤m) (n : Nat) :
    gaussianMoments p m n = rise (p/2) n * rise ((p+1)/2) n / rise ((p+m)/2) n := by
  have risePositive : ∀ k : Nat, 0<rise ((p+m)/2) k := by
    intro k
    induction k with
    | zero => change (0 : Rat)<1; decide
    | succ k ih => rw [rise]; apply Rat.mul_pos ih; grind
  induction n with
  | zero => simp [gaussianMoments,rise]; grind
  | succ n ih =>
    rw [gaussianMoments,ih]
    simp only [rise]
    have hstep := moment_step (p+2*n) m (by grind) hm
    have hden : 2*(p+m+2*n)≠0 := by grind
    have hd : rise ((p+m)/2) n ≠ 0 := by have := risePositive n; grind
    have hd2 : (p+m)/2+n ≠ 0 := by grind
    have hd3 : rise ((p+m)/2) n * ((p+m)/2+n) ≠ 0 := by grind
    have hh1 := Rat.div_mul_cancel (a := (p+2*n)*(p+2*n+1)) hden
    have hh2 := Rat.div_mul_cancel (a := rise (p/2) n * rise ((p+1)/2) n) hd
    have hh3 := Rat.div_mul_cancel (a := (rise (p/2) n * (p/2+n))*(rise ((p+1)/2) n * ((p+1)/2+n))) hd3
    grind

#print axioms fall_nonneg
#print axioms fall_pos
#print axioms fall_negative
#print axioms integer_zero
#print axioms integer_nonneg
#print axioms finite_sign_iff
#print axioms moment_step
#print axioms moment_match

end JacobiFinite114
