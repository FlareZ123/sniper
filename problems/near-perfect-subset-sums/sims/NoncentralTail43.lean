import Std
set_option maxRecDepth 4096
set_option maxHeartbeats 4000000

/- Q12 noncentral matching/Plotkin tail. No mathlib or compiler axioms. -/
namespace Q12Tail43

private theorem mulmono {a b c d : Int} (ha : 0 ≤ a) (hc : 0 ≤ c)
    (hab : a ≤ b) (hcd : c ≤ d) : a*c ≤ b*d := by
  have hb : 0 ≤ b := by omega
  exact Int.le_trans (Int.mul_le_mul_of_nonneg_right hab hc)
    (Int.mul_le_mul_of_nonneg_left hcd hb)

/-- The superlayer denominator is strictly positive in the entire tail. -/
theorem denom_pos (w m : Int) (hw : 70 ≤ w) (hm : m < 71*(w-2)) : 0 < w*w-m := by
  by_cases h : w = 70
  · subst w; omega
  · have h1 : 0 ≤ w-71 := by omega
    have h2 : 0 ≤ w*(w-71) := Int.mul_nonneg (by omega) h1
    have h3 : w*(w-71) = w*w-71*w := by grind
    omega

/-- Integer form of the strict Plotkin obstruction at m >= 3w. -/
theorem large_plotkin (w m : Int) (hw : 70 ≤ w) (hm : m < 71*(w-2))
    (h3 : 3*w ≤ m) :
    m*(w-1)^2*w < (m-w+2)*(m-w+1)*(w*w-m) := by
  have hw0 : 0 < w := by omega
  have hm0 : 0 < m := by omega
  have hw2 : 0 < w*w := Int.mul_pos hw0 hw0
  let A := m*m-3*m*w+w*w
  let B := w*w-m-w
  have hA : A = m*(m-3*w)+w*w := by dsimp [A]; grind
  have hAn : w*w ≤ A := by
    have h := Int.mul_nonneg (a := m) (b := m-3*w) (by omega) (by omega)
    omega
  have hab : (2*m-w)*w*w < A*B := by
    by_cases h5 : m ≤ 5*w
    · have h64 : 0 ≤ w*(w-70) := Int.mul_nonneg (by omega) (by omega)
      have h64' : w*(w-70) = w*w-70*w := by grind
      have hB : 64*w ≤ B := by dsimp [B]; omega
      have hpos : 0 ≤ 64*w := by omega
      have hprod := mulmono (a := w*w) (b := A) (c := 64*w) (d := B)
        (by omega) hpos hAn hB
      have hc : (2*m-w)*w*w ≤ 9*w*w*w := by
        have h1 := Int.mul_le_mul_of_nonneg_right (a := 2*m-w) (b := 9*w) (c := w*w)
          (by omega) (by omega)
        grind
      have hd : 9*w*w*w < (w*w)*(64*w) := by
        have h := Int.mul_pos (a := w*w) (b := 55*w) hw2 (by omega)
        grind
      omega
    · have hA' : (2*m-w)*w < A := by
        have hp := Int.mul_nonneg (a := m) (b := m-5*w) (by omega) (by omega)
        have he : A-(2*m-w)*w = m*(m-5*w)+2*(w*w) := by dsimp [A]; grind
        omega
      by_cases hB : w ≤ B
      · have hmul := Int.mul_lt_mul_of_pos_right hA' hw0
        have hprod := Int.mul_le_mul_of_nonneg_left hB (a := w) (b := B)
          (c := A) (by omega)
        grind
      · have hw70 : w = 70 := by
          by_cases hw71 : 71 ≤ w
          · have hp := Int.mul_nonneg (a := w-2) (b := w-71) (by omega) (by omega)
            have he : (w-2)*(w-71)=w*w-73*w+142 := by grind
            dsimp [B] at hB
            omega
          · omega
        subst w
        dsimp [A,B] at *
        have hmlo : 4760 < m := by omega
        have hmhi : m ≤ 4827 := by omega
        have hAm : 4761*4551 ≤ m*(m-210) := mulmono (by decide) (by decide) (by omega) (by omega)
        have hAl : 4761*4551+4900 ≤ m*m-3*m*70+70*70 := by grind
        have hBl : 3 ≤ 70*70-m-70 := by omega
        have hprod := mulmono (a := 4761*4551+4900) (b := m*m-3*m*70+70*70)
          (c := 3) (d := 70*70-m-70) (by decide) (by decide) hAl hBl
        have he : (m*m-3*m*70+70*70)*(70*70-m-70) = (m*m-3*m*70+4900)*(4900-m-70) := by grind
        omega
  have he : (m-w)^2*(w*w-m)-m*w*w*(w-1) = A*B-(2*m-w)*w*w := by dsimp [A,B]; grind
  have hcore : m*w*w*(w-1) < (m-w)^2*(w*w-m) := by omega
  have hD := denom_pos w m hw hm
  have hnum : (m-w)^2 ≤ (m-w+2)*(m-w+1) := by
    have h := mulmono (a := m-w) (b := m-w+2) (c := m-w) (d := m-w+1)
      (by omega) (by omega) (by omega) (by omega)
    grind
  have hnum' := Int.mul_le_mul_of_nonneg_right hnum (show 0 ≤ w*w-m by omega)
  have hright : m*(w-1)^2*w ≤ m*w*w*(w-1) := by
    have hp := Int.mul_nonneg (a := m*w) (b := w-1) (Int.mul_nonneg (by omega) (by omega)) (by omega)
    have he : m*w*w*(w-1)-m*(w-1)^2*w = m*w*(w-1) := by grind
    omega
  omega

/-- When the radius is at most 2m/5 the average superlayer load is > 2. -/
theorem three_word_contradiction (r m : Int) (hr : 68 ≤ r) (hm : 2*r+2 ≤ m)
    (h : 5*r ≤ 2*m) : 2*(r+1)*(r+2) < (m-r)*(m-r-1) := by
  have hm138 : 138 ≤ m := by omega
  have h1 := mulmono (a := 3*m) (b := 5*(m-r)) (c := 3*m-5) (d := 5*(m-r-1))
    (by omega) (by omega) (by omega) (by omega)
  have h2 := mulmono (a := 5*(r+1)) (b := 2*m+5) (c := 5*(r+2)) (d := 2*m+10)
    (by omega) (by omega) (by omega) (by omega)
  have h3 := mulmono (a := 138) (b := m) (c := 63) (d := m-75)
    (by decide) (by decide) (by omega) (by omega)
  have h4 : 2*(2*m+5)*(2*m+10) < (3*m)*(3*m-5) := by
    have he : (3*m)*(3*m-5)-2*(2*m+5)*(2*m+10)=m*(m-75)-100 := by grind
    omega
  have he1 : 5*(m-r)*(5*(m-r-1)) = 25*((m-r)*(m-r-1)) := by grind
  have he2 : 5*(r+1)*(5*(r+2)) = 25*((r+1)*(r+2)) := by grind
  have he3 : 2*(2*m+5)*(2*m+10)=2*((2*m+5)*(2*m+10)) := by grind
  have he4 : 2*(r+1)*(r+2)=2*((r+1)*(r+2)) := by grind
  omega

/-- Exponential growth bound for the matching-complement ratio. -/
theorem pow_square (k : Nat) : 64*(k+18)*(k+18) < 2^(k+17) := by
  induction k with
  | zero => decide
  | succ k ih =>
    have hp : 64*(k+19)*(k+19) ≤ 2*(64*(k+18)*(k+18)) := by
      have h0 : 0 ≤ k*k+34*k+287 := Nat.zero_le _
      have h1 : 2*(64*(k+18)*(k+18)) = 64*(k+19)*(k+19)+64*(k*k+34*k+287) := by grind
      omega
    have hi := Nat.mul_lt_mul_of_pos_left ih (show 0 < 2 by decide)
    have hp2 : 2^(k+1+17) = 2*2^(k+17) := by rw [show k+1+17=k+17+1 by omega, Nat.pow_succ]; omega
    change 64*(k+1+18)*(k+1+18) < 2^(k+1+17)
    have he : k+1+18=k+19 := by omega
    rw [he, hp2]
    exact Nat.lt_of_le_of_lt hp hi

theorem exp_domination (m j : Nat) (hj : 17 ≤ j) (hm : m < 8*(j+1)) : m*m < 2^j := by
  have h := pow_square (j-17)
  have he1 : j-17+18 = j+1 := by omega
  have he2 : j-17+17 = j := by omega
  rw [he1,he2] at h
  have hmul := Nat.mul_le_mul (show m ≤ 8*(j+1) by omega) (show m ≤ 8*(j+1) by omega)
  have hh : (8*(j+1))*(8*(j+1)) = 64*(j+1)*(j+1) := by grind
  omega

/-- A positive binomial row obeys the adjacent-layer identity. -/
def Row (m : Nat) (C : Nat → Nat) : Prop :=
  C 0 = 1 ∧ ∀ k, k < m → (k+1)*C (k+1) = (m-k)*C k

theorem row_pos (m : Nat) (C : Nat → Nat) (H : Row m C) (k : Nat) (hk : k ≤ m) : 0 < C k := by
  induction k with
  | zero => rw [H.1]; decide
  | succ k ih =>
    have hh : k < m := by omega
    have hp := Nat.mul_pos (Nat.sub_pos_of_lt hh) (ih (by omega))
    have h := H.2 k hh
    by_cases hz : C (k+1) = 0
    · simp [hz] at h
      omega
    · omega

theorem row_double (m : Nat) (C : Nat → Nat) (H : Row m C) (k : Nat)
    (hk : 3*(k+1) ≤ m) : 2*C k < C (k+1) := by
  have hlt : k < m := by omega
  have hpos := row_pos m C H k (by omega)
  have h := H.2 k hlt
  have h1 := Nat.mul_lt_mul_of_pos_right (show 2*(k+1) < m-k by omega) hpos
  have h2 : (2*(k+1))*C k = (k+1)*(2*C k) := by grind
  exact Nat.lt_of_mul_lt_mul_left (show (k+1)*(2*C k) < (k+1)*C (k+1) by omega)

theorem row_growth (m : Nat) (C : Nat → Nat) (H : Row m C) (t j : Nat)
    (hj : 0 < j) (ht : 3*(t+j) ≤ m) : 2^j*C t < C (t+j) := by
  induction j with
  | zero => omega
  | succ j ih =>
    have hs : t+j+1=t+(j+1) := by omega
    have h1 := row_double m C H (t+j) (by omega)
    have h2 : 2^j*C t ≤ C (t+j) := by
      by_cases hj0 : j = 0
      · subst j; simp
      · exact Nat.le_of_lt (ih (by omega) (by omega))
    have h3 := Nat.mul_le_mul_left 2 h2
    have h4 : 2^(j+1)*C t = 2*(2^j*C t) := by rw [Nat.pow_succ]; grind
    change 2^(j+1)*C t < C (t+(j+1))
    rw [← hs]
    omega

theorem row_increasing (m : Nat) (C : Nat → Nat) (H : Row m C) (t j : Nat)
    (ht : 2*(t+j) ≤ m) : C t ≤ C (t+j) := by
  induction j with
  | zero => simp
  | succ j ih =>
    have hk : t+j < m := by omega
    have h := H.2 (t+j) hk
    have h1 := Nat.mul_le_mul_right (C (t+j)) (show t+j+1 ≤ m-(t+j) by omega)
    have h2 : (t+j+1)*C (t+j) ≤ (t+j+1)*C (t+j+1) := by omega
    have h3 := Nat.le_of_mul_le_mul_left h2 (by omega)
    have h4 := ih (by omega)
    change C t ≤ C (t+(j+1))
    have he : t+j+1=t+(j+1) := by omega
    rw [← he]
    exact Nat.le_trans h4 h3

/-- The matching-complement bound is incompatible with the tail interval. -/
theorem matching_tail (m r t : Nat) (C : Nat → Nat) (H : Row m C)
    (hr : 68 ≤ r) (hm : 2*r+2 ≤ m)
    (hsmall : m < 3*(r+2))
    (ht : (m = 2*(r+1)+t ∧ 5*r > 2*m) ∨ (m = 3*(r+1)+t)) :
    (r+1)*m*C t < (t+1)*C r := by
  let j := m/8
  have hdiv := Nat.div_add_mod m 8
  have hmod := Nat.mod_lt m (show 0 < 8 by decide)
  have hj17 : 17 ≤ j := by dsimp [j]; omega
  have htw : t+j ≤ r ∧ 3*(t+j) ≤ m := by
    rcases ht with h | h <;> dsimp [j] <;> omega
  have hE := exp_domination m j hj17 (by dsimp [j]; omega)
  have hg := row_growth m C H t j (by omega) htw.2
  have hi := row_increasing m C H (t+j) (r-(t+j)) (by omega)
  have he : t+j+(r-(t+j))=r := by omega
  rw [he] at hi
  have hp := row_pos m C H t (by omega)
  have hE2 := Nat.mul_lt_mul_of_pos_right hE hp
  have h1 : (r+1)*m ≤ m*m := Nat.mul_le_mul_right m (by omega)
  have h2 := Nat.mul_le_mul_right (C t) h1
  have h3 : C r ≤ (t+1)*C r := by
    have hh := Nat.mul_le_mul_right (C r) (show 1 ≤ t+1 by omega)
    simpa using hh
  omega

/-- Complete unbounded arithmetic tail: three exact necessary conditions suffice.
The hypotheses are the integer superlayer Plotkin condition, the three-word
bound, and the full-matching complement bound for prime q=2,3. -/
theorem noncentral_tail (m r : Nat) (C : Nat → Nat) (H : Row m C)
    (hm : 2*r+2 ≤ m) (hcut : m < 71*r)
    (hP : (m-r)*(m-r-1)*((r+2)^2-m) ≤ m*(r+1)^2*(r+2))
    (h3 : m < 3*(r+1) → (m-r)*(m-r-1) ≤ 2*(r+1)*(r+2))
    (hF : ∀ t, t < r+1 → (m=2*(r+1)+t ∨ m=3*(r+1)+t) → (t+1)*C r ≤ (r+1)*m*C t) :
    r ≤ 67 := by
  by_cases hr : 68 ≤ r
  · have hsmall : m < 3*(r+2) := by
      by_cases hb : 3*(r+2) ≤ m
      · have hp := large_plotkin (((r : Int)+2)) ((m : Int)) (by omega) (by omega) (by omega)
        have hD := denom_pos (((r : Int)+2)) ((m : Int)) (by omega) (by omega)
        have h1 : m ≤ (r+2)^2 := by
          have he : (((r+2)^2 : Nat) : Int) = ((r : Int)+2)*((r : Int)+2) := by grind
          omega
        have hpi : (((m-r)*(m-r-1)*((r+2)^2-m) : Nat) : Int) ≤ ((m*(r+1)^2*(r+2) : Nat) : Int) := by exact Int.ofNat_le.mpr hP
        have hleft : (((m-r)*(m-r-1)*((r+2)^2-m) : Nat) : Int) =
            ((m : Int)-((r : Int)+2)+2)*((m : Int)-((r : Int)+2)+1)*(((r : Int)+2)*((r : Int)+2)-(m : Int)) := by
          simp [Int.ofNat_sub (show r ≤ m by omega),Int.ofNat_sub (show 1 ≤ m-r by omega),Int.ofNat_sub h1]
          grind
        have hright : ((m*(r+1)^2*(r+2) : Nat) : Int) = (m : Int)*(((r : Int)+2)-1)^2*((r : Int)+2) := by grind
        omega
      · omega
    by_cases hq : m < 3*(r+1)
    · have hgt : 5*r > 2*m := by
        by_cases hb : 5*r ≤ 2*m
        · have hh := three_word_contradiction ((r : Int)) ((m : Int)) (by omega) (by omega) (by omega)
          have hhi : (((m-r)*(m-r-1) : Nat) : Int) ≤ ((2*(r+1)*(r+2) : Nat) : Int) := Int.ofNat_le.mpr (h3 hq)
          have hl : (((m-r)*(m-r-1) : Nat) : Int) = ((m : Int)-(r : Int))*((m : Int)-(r : Int)-1) := by
            simp [Int.ofNat_sub (show r ≤ m by omega), Int.ofNat_sub (show 1 ≤ m-r by omega)]
          have hr' : ((2*(r+1)*(r+2) : Nat) : Int) = 2*((r : Int)+1)*((r : Int)+2) := by grind
          omega
        · omega
      let t := m-2*(r+1)
      have he : m=2*(r+1)+t := by dsimp [t]; omega
      have ht := matching_tail m r t C H hr hm hsmall (Or.inl ⟨he,hgt⟩)
      have hf := hF t (by omega) (Or.inl he)
      omega
    · let t := m-3*(r+1)
      have he : m=3*(r+1)+t := by dsimp [t]; omega
      have ht := matching_tail m r t C H hr hm hsmall (Or.inr he)
      have hf := hF t (by omega) (Or.inr he)
      omega
  · omega

/-- Literal Pascal row. Its recurrence is proved, not assumed in the final theorem. -/
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | m+1, k+1 => choose m k + choose m (k+1)

theorem choose_gt (m k : Nat) (h : m < k) : choose m k = 0 := by
  induction m generalizing k with
  | zero => cases k <;> simp [choose] at *
  | succ m ih =>
    cases k with
    | zero => omega
    | succ k => simp [choose, ih k (by omega), ih (k+1) (by omega)]

theorem choose_one (m : Nat) : choose m 1 = m := by
  induction m with
  | zero => rfl
  | succ m ih => simp [choose, ih]; omega

theorem choose_step (m k : Nat) : (k+1)*choose m (k+1) = (m-k)*choose m k := by
  induction m generalizing k with
  | zero => cases k <;> simp [choose]
  | succ m ih =>
    by_cases h : k ≤ m
    · cases k with
      | zero => simp [choose, choose_one, Nat.add_comm]
      | succ k =>
        have h1 := ih k
        have h2 := ih (k+1)
        have h3 : m-k=m-(k+1)+1 := by omega
        have h4 : m+1-(k+1)=m-k := by omega
        have h5 : (k+1)+1=k+2 := by omega
        have h6 : (k+1)+(m-k)=m+1 := by omega
        have h7 : (k+2)+(m-(k+1))=m+1 := by omega
        change (k+2)*(choose m (k+1)+choose m (k+2)) =
          (m+1-(k+1))*(choose m k+choose m (k+1))
        rw [h4]
        rw [Nat.mul_add, Nat.mul_add]
        rw [h5] at h2
        rw [h2, ← h1]
        have hL : (k+2)*choose m (k+1)+(m-(k+1))*choose m (k+1) = (m+1)*choose m (k+1) := by rw [← Nat.add_mul, h7]
        have hR : (k+1)*choose m (k+1)+(m-k)*choose m (k+1) = (m+1)*choose m (k+1) := by rw [← Nat.add_mul, h6]
        rw [hL,hR]
    · have hgt : m+1 < k+1 := by omega
      have hz : m+1-k=0 := by omega
      simp [choose_gt _ _ hgt, hz]

theorem choose_row (m : Nat) : Row m (choose m) := by
  exact ⟨by simp [choose], fun k _ => choose_step m k⟩

/-- Tail for the literal binomial coefficients. Only the three combinatorial
necessary inequalities and the independently established linear cutoff are assumed. -/
theorem noncentral_tail_choose (m r : Nat)
    (hm : 2*r+2 ≤ m) (hcut : m < 71*r)
    (hP : (m-r)*(m-r-1)*((r+2)^2-m) ≤ m*(r+1)^2*(r+2))
    (h3 : m < 3*(r+1) → (m-r)*(m-r-1) ≤ 2*(r+1)*(r+2))
    (hF : ∀ t, t < r+1 → (m=2*(r+1)+t ∨ m=3*(r+1)+t) →
       (t+1)*choose m r ≤ (r+1)*m*choose m t) : r ≤ 67 :=
  noncentral_tail m r (choose m) (choose_row m) hm hcut hP h3 hF

#print axioms choose_gt
#print axioms choose_one
#print axioms choose_step
#print axioms choose_row
#print axioms noncentral_tail_choose
#print axioms pow_square
#print axioms exp_domination
#print axioms row_pos
#print axioms row_double
#print axioms row_growth
#print axioms row_increasing
#print axioms matching_tail
#print axioms noncentral_tail
#print axioms denom_pos
#print axioms large_plotkin
#print axioms three_word_contradiction
end Q12Tail43
