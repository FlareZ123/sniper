import Std

namespace MatchingCurve33

-- Counts all binary choices with n components and exactly j positive
-- imbalances. Each bit is a choice of one of the two alternating colors.
def bc : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, j+1 => bc n j + bc n (j+1)

theorem bc_zero (n : Nat) : bc n 0 = 1 := by cases n <;> rfl

theorem bc_outside (n j : Nat) (h : n < j) : bc n j = 0 := by
  induction n generalizing j with
  | zero => cases j <;> first | omega | rfl
  | succ n ih =>
    cases j with
    | zero => omega
    | succ j =>
      rw [bc, ih j (by omega), ih (j+1) (by omega)]

theorem bc_diag (n : Nat) : bc n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [bc,ih,bc_outside n (n+1) (by omega)]

theorem bc_symm (n j : Nat) (h : j ≤ n) : bc n j = bc n (n-j) := by
  induction n generalizing j with
  | zero =>
    have hj : j = 0 := by omega
    subst j
    rfl
  | succ n ih =>
    by_cases hz : j = 0
    · subst j
      rw [Nat.sub_zero,bc_zero,bc_diag]
    by_cases he : j = n+1
    · subst j
      rw [Nat.sub_self,bc_diag,bc_zero]
    obtain ⟨i, rfl⟩ : ∃ i, j = i+1 := ⟨j-1, by omega⟩
    have h₁ : i ≤ n := by omega
    have h₂ : i+1 ≤ n := by omega
    have h₃ : n+1-(i+1) = (n-(i+1))+1 := by omega
    have h₄ : n-i = (n-(i+1))+1 := by omega
    rw [bc, ih i h₁, ih (i+1) h₂, h₃,bc,← h₄]
    omega

theorem bc_left_monotone (n j : Nat) (h : 2*j < n) : bc n j ≤ bc n (j+1) := by
  induction n generalizing j with
  | zero => omega
  | succ n ih =>
    cases j with
    | zero => simp [bc,bc_zero]
    | succ j =>
      rw [bc,bc]
      change bc n j + bc n (j+1) ≤ bc n (j+1) + bc n (j+2)
      have hn : 2*j+2 ≤ n := by omega
      by_cases he : n = 2*j+2
      · have hh := bc_symm n j (by omega)
        have ht : n-j = j+2 := by omega
        rw [ht] at hh
        omega
      · have h₁ := ih j (by omega)
        have h₂ := ih (j+1) (by omega)
        change bc n (j+1) ≤ bc n (j+2) at h₂
        omega

theorem bc_center (r : Nat) : bc (2*r) (r+1) ≤ bc (2*r) r := by
  cases r with
  | zero => decide
  | succ r =>
    have hs := bc_symm (2*(r+1)) (r+1+1) (by omega)
    have ht : 2*(r+1)-(r+1+1) = r := by omega
    rw [ht] at hs
    rw [hs]
    exact bc_left_monotone _ _ (by omega)

-- If an uncolored union has 2r odd alternating paths, a balanced coloring
-- has r positive imbalances; a difference of two has r+1. The factor 2^e
-- counts independently flippable even paths and cycles.
theorem union_balance_count (r e : Nat) :
    2^e * bc (2*r) (r+1) ≤ 2^e * bc (2*r) r :=
  Nat.mul_le_mul_left _ (bc_center r)

-- Degree and entropy arithmetic: no approximated log D coefficient.
-- d, a, ell, z, b stand for log D, log alpha, log delta, log Z,
-- and log(N/(k*nu)); their real-valued analogue is the same ring identity.
theorem entropy_cancel (mu nu k d a ell z b : Int) :
    mu*(d+(k-1)*a-ell+1)+(mu-nu)*(ell+a-z)-nu*(d+b+1)-(mu-nu)*d =
      mu*(k*a+1-z)-nu*(ell+a-z+b+1) := by
  simp only [Int.mul_add,Int.add_mul,Int.sub_mul,Int.mul_sub,Int.one_mul,Int.mul_one,Int.mul_assoc]
  omega

theorem dummy_degree (N s D T : Int) :
    (N-s)*T*D + D*s*T = D*N*T := by
  simp only [Int.sub_mul,Int.mul_assoc]
  have h₁ : N*(T*D) = D*(N*T) := by ac_rfl
  have h₂ : s*(T*D) = D*(s*T) := by ac_rfl
  rw [h₁,h₂]
  omega

-- Product/trace arithmetic of the two-step fractional linear maps.
theorem mobius_trace_disc (l h : Int) :
    (1+2*l-h)*(1+2*l-h)-4*l*(l-h) = (1+h)*(1+h)+4*(l-h) := by
  simp only [Int.add_mul,Int.mul_add,Int.sub_mul,Int.mul_sub,Int.one_mul,Int.mul_one]
  have h₁ : 2*l * (2*l) = 4*(l*l) := by
    calc
      2*l*(2*l) = (2*2)*(l*l) := by ac_rfl
      _ = 4*(l*l) := by rfl
  have h₂ : h * (2*l) = 2*(l*h) := by ac_rfl
  have h₃ : l*h = h*l := Int.mul_comm l h
  rw [h₁,h₂]
  simp only [Int.mul_assoc]
  omega

-- Fixed-point gap follows from the two reciprocal recurrences without
-- approximation. Here p is the shared lambda * lower * upper factor.
theorem fixed_gap (B b a p h : Int)
    (ha : B*a = B-p) (hb : B*b = B-p+h) : B*b-B*a = h := by omega

-- Parameter check for the explicit improved uniform exponent c=1/(5*k^2),
-- b=c+c/20, a=2*c+3*c/20, epsilon=c/20. After clearing
-- denominators the deficit condition is 42*B+172 < 100*k^2,
-- B=2*k*(k-1)+k-1. The size-variance condition is 86*(k-1)<50*k^2.
theorem improved_exponents (k : Int) (hk : 2 ≤ k) :
    let B := 2*k*(k-1)+k-1
    42*B+172 < 100*k*k ∧ 86*(k-1) < 50*k*k ∧
      (k-1)*(2*k-1) < 5*k*k := by
  have hsq : 4 ≤ k*k := by
    have h := Int.mul_nonneg (show 0 ≤ k-2 by omega) (show 0 ≤ k+2 by omega)
    simp only [Int.sub_mul, Int.mul_add] at h
    have hc : k*2 = 2*k := Int.mul_comm k 2
    rw [hc] at h
    omega
  have hlin : 2*k ≤ k*k := by
    have h := Int.mul_nonneg (show 0 ≤ k by omega) (show 0 ≤ k-2 by omega)
    rw [Int.mul_sub,Int.mul_comm k 2] at h
    omega
  dsimp
  simp only [Int.mul_sub, Int.sub_mul, Int.add_mul, Int.mul_add, Int.mul_one, Int.one_mul, Int.mul_assoc]
  have hh : k*(2*k) = 2*(k*k) := by ac_rfl
  rw [hh]
  omega

#print axioms bc_symm
#print axioms bc_left_monotone
#print axioms union_balance_count
#print axioms entropy_cancel
#print axioms dummy_degree
#print axioms mobius_trace_disc
#print axioms fixed_gap
#print axioms improved_exponents
end MatchingCurve33
