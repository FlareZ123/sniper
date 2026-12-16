import Std

namespace WeightedShiftMoment23

-- The strict geometric-sum bound for all even n=2*m >= 4.
theorem geom_base : (2+1)*3^(2*2) < (4:Nat)^(2*2) := by decide

theorem geom_from2 (k : Nat) : (2+k+1)*3^(2*(2+k)) < (4:Nat)^(2*(2+k)) := by
  induction k with
  | zero => exact geom_base
  | succ k ih =>
    let m := 2+k
    have hm : 2 ≤ m := by omega
    change (m+1+1)*3^(2*(m+1)) < (4:Nat)^(2*(m+1))
    have he : 2*(m+1) = 2*m+2 := by omega
    rw [he, Nat.pow_add, Nat.pow_add]
    have h : (m+2)*3^2 < (m+1)*4^2 := by omega
    calc
      (m+1+1)*(3^(2*m)*3^2) = 3^(2*m)*((m+2)*3^2) := by
        rw [show m+1+1=m+2 by omega]; ac_rfl
      _ < 3^(2*m)*((m+1)*4^2) := Nat.mul_lt_mul_of_pos_left h (Nat.pow_pos (by decide))
      _ = ((m+1)*3^(2*m))*4^2 := by ac_rfl
      _ < 4^(2*m)*4^2 := Nat.mul_lt_mul_of_pos_right ih (by decide)

theorem geom_all (m : Nat) (h : 2 ≤ m) : (m+1)*3^(2*m) < (4:Nat)^(2*m) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  exact geom_from2 k

-- The lower bound on the reciprocal-root sum uses 2^n >= 2*n+2.
theorem pow2_from4 (k : Nat) : 2*(4+k)+2 ≤ (2:Nat)^(4+k) := by
  induction k with
  | zero => decide
  | succ k ih =>
    let n := 4+k
    change 2*(n+1)+2 ≤ (2:Nat)^(n+1)
    rw [Nat.pow_succ]
    change 2*n+2 ≤ (2:Nat)^n at ih
    omega

theorem pow2_all (n : Nat) (h : 4 ≤ n) : 2*n+2 ≤ (2:Nat)^n := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  exact pow2_from4 k

-- Tail ratio at k=3: 3*(7/5)^(n+2) < 8*(2^n-2) for n >= 2.
-- Avoid subtraction by adding the term 16*5^(n+2) on both sides.
theorem tail_base : 3*7^(2+2)+16*5^(2+2) < 8*(2:Nat)^2*5^(2+2) := by decide

theorem tail_from2 (k : Nat) :
    3*7^(2+k+2)+16*5^(2+k+2) < 8*(2:Nat)^(2+k)*5^(2+k+2) := by
  induction k with
  | zero => exact tail_base
  | succ k ih =>
    let n := 2+k
    have hpow7 : 7^(n+1+2) = 7^(n+2)*7 := by
      rw [show n+1+2=(n+2)+1 by omega, Nat.pow_succ]
    have hpow5 : 5^(n+1+2) = 5^(n+2)*5 := by
      rw [show n+1+2=(n+2)+1 by omega, Nat.pow_succ]
    change 3*7^(n+1+2)+16*5^(n+1+2) < 8*(2:Nat)^(n+1)*5^(n+1+2)
    rw [hpow7,hpow5,Nat.pow_succ 2 n]
    change 3*7^(n+2)+16*5^(n+2) < 8*(2:Nat)^n*5^(n+2) at ih
    have h1 := Nat.mul_lt_mul_of_pos_right ih (by decide : 0 < 10)
    have h2 : 3*7^(n+2)*7 + 16*(5^(n+2)*5) ≤ (3*7^(n+2)+16*5^(n+2))*10 := by
      rw [Nat.add_mul]
      have ha := Nat.mul_le_mul_left (3*7^(n+2)) (by decide : 7 ≤ 10)
      have hb := Nat.mul_le_mul_left (16*5^(n+2)) (by decide : 5 ≤ 10)
      rw [← Nat.mul_assoc]
      exact Nat.add_le_add ha hb
    calc
      3*(7^(n+2)*7)+16*(5^(n+2)*5) = 3*7^(n+2)*7+16*(5^(n+2)*5) := by rw [Nat.mul_assoc]
      _ ≤ (3*7^(n+2)+16*5^(n+2))*10 := h2
      _ < (8*2^n*5^(n+2))*10 := h1
      _ = 8*(2^n*2)*(5^(n+2)*5) := by
        have h : (10:Nat)=2*5 := by decide
        rw [h]; ac_rfl

theorem tail_all (n : Nat) (h : 2 ≤ n) :
    3*7^(n+2)+16*5^(n+2) < 8*(2:Nat)^n*5^(n+2) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  exact tail_from2 k

-- Exact polynomial identity behind the degree-two transition, valid over
-- every rational x>=0 (and identically over the real field by expansion).
theorem degree_two_expansion (x : Rat) :
    2*(x+3)^8 - (x+2)^2*(2*x+7)^4 =
      2*x^8+48*x^7+488*x^6+2736*x^5+9204*x^4+18872*x^3+22743*x^2+14412*x+3518 := by
  grind

theorem degree_two_positive (x : Rat) (h : 0 ≤ x) :
    (x+2)^2*(2*x+7)^4 < 2*(x+3)^8 := by
  have h8 : 0 ≤ 2*x^8 := Rat.mul_nonneg (by decide) (Rat.pow_nonneg h)
  have h7 : 0 ≤ 48*x^7 := Rat.mul_nonneg (by decide) (Rat.pow_nonneg h)
  have h6 : 0 ≤ 488*x^6 := Rat.mul_nonneg (by decide) (Rat.pow_nonneg h)
  have h5 : 0 ≤ 2736*x^5 := Rat.mul_nonneg (by decide) (Rat.pow_nonneg h)
  have h4 : 0 ≤ 9204*x^4 := Rat.mul_nonneg (by decide) (Rat.pow_nonneg h)
  have h3 : 0 ≤ 18872*x^3 := Rat.mul_nonneg (by decide) (Rat.pow_nonneg h)
  have h2 : 0 ≤ 22743*x^2 := Rat.mul_nonneg (by decide) (Rat.pow_nonneg h)
  have h1 : 0 ≤ 14412*x := Rat.mul_nonneg (by decide) h
  have he := degree_two_expansion x
  grind

-- Finite power-sum moment inequality, with an explicit positive induction.
def ps (k : Nat) : List Rat → Rat
  | [] => 0
  | x :: xs => x^k + ps k xs

def skew (x : Rat) : List Rat → Rat
  | [] => 0
  | y :: ys => y*(y-x)^2 + skew x ys

theorem ps_nonneg (k : Nat) (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ ps k xs := by
  induction xs with
  | nil => change (0:Rat) ≤ 0; exact Rat.le_refl
  | cons x xs ih =>
    have hx := h x List.mem_cons_self
    have ht : ∀ y ∈ xs, 0 ≤ y := fun y hy => h y (List.mem_cons_of_mem x hy)
    exact Rat.add_nonneg (Rat.pow_nonneg hx) (ih ht)

theorem rat_square_nonneg (x : Rat) : 0 ≤ x^2 := by
  by_cases h : 0 ≤ x
  · exact Rat.pow_nonneg h
  · have hn : 0 ≤ -x := by grind
    have hh : 0 ≤ (-x)^2 := Rat.pow_nonneg hn
    grind

theorem skew_nonneg (x : Rat) (xs : List Rat) (h : ∀ y ∈ xs, 0 ≤ y) : 0 ≤ skew x xs := by
  induction xs with
  | nil => change (0:Rat) ≤ 0; exact Rat.le_refl
  | cons y ys ih =>
    have hy := h y List.mem_cons_self
    have ht : ∀ z ∈ ys, 0 ≤ z := fun z hz => h z (List.mem_cons_of_mem y hz)
    exact Rat.add_nonneg (Rat.mul_nonneg hy (rat_square_nonneg (y-x))) (ih ht)

theorem skew_identity (x : Rat) (xs : List Rat) :
    skew x xs = ps 3 xs - 2*x*ps 2 xs + x^2*ps 1 xs := by
  induction xs with
  | nil => simp [skew, ps]; grind
  | cons y ys ih => simp only [skew, ps, ih]; grind

theorem moment_hankel (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) :
    (ps 2 xs)^2 ≤ ps 1 xs * ps 3 xs := by
  induction xs with
  | nil => simp only [ps]; grind
  | cons x xs ih =>
    have hx := h x List.mem_cons_self
    have ht : ∀ y ∈ xs, 0 ≤ y := fun y hy => h y (List.mem_cons_of_mem x hy)
    have hi := ih ht
    have hs := skew_nonneg x xs ht
    have hh := Rat.mul_nonneg hx hs
    rw [skew_identity] at hh
    simp only [ps]
    grind

-- The actual third-coefficient obstruction, written without division.
-- P_j are the generating-series coefficients; S_j are power sums of
-- the nonnegative reciprocal roots; nu=n+a>0.
theorem third_coefficient_bound
    (p1 p2 p3 s1 s2 s3 nu : Rat)
    (hp1 : 0 < p1) (hnu : 0 < nu)
    (_hs1 : 0 ≤ s1) (hs3 : 0 ≤ s3) (hs2 : nu ≤ s2)
    (hhankel : s2^2 ≤ s1*s3)
    (h1 : p1 = s1+nu)
    (h2 : p1^2-2*p2 = s2-nu)
    (h3 : p1^3-3*p1*p2+3*p3 = s3+nu) :
    4*p2^2 < p1^2*p2+3*p1*p3 := by
  have ha : 0 ≤ s2-nu := by grind
  have hb : 0 ≤ s2 := by grind
  have hc : s2-nu ≤ s2 := by grind
  have hsq1 := Rat.mul_le_mul_of_nonneg_left hc ha
  have hsq2 := Rat.mul_le_mul_of_nonneg_right hc hb
  have hsq : (s2-nu)^2 ≤ s2^2 := by grind
  have hprod1 : s1*s3 ≤ p1*s3 := Rat.mul_le_mul_of_nonneg_right (by grind) hs3
  have hprod2 := Rat.mul_pos hp1 hnu
  have hprod : s1*s3 < p1*(s3+nu) := by grind
  have hh : (s2-nu)^2 < p1*(s3+nu) := by grind
  rw [← h2, ← h3] at hh
  grind

#print axioms moment_hankel
#print axioms third_coefficient_bound

#print axioms geom_all
#print axioms pow2_all
#print axioms tail_all
#print axioms degree_two_expansion
#print axioms degree_two_positive

end WeightedShiftMoment23
