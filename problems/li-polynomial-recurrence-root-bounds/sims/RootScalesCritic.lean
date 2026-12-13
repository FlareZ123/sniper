import Std

/-- Source exponent k=j+1, row n=m+1. -/
def p (j : Nat) : Nat := (j+2)*(j+3)
def w (j : Nat) : Nat := (j+2)*(j+3)*(j+4)

def B : Nat → Nat → Nat
  | 0, j => if j == 0 then 1 else 0
  | m+1, 0 => p 0 * B m 0
  | m+1, j+1 => p (j+1) * (B m (j+1) + B m j)

def A24 (m j : Nat) : Nat := w j * B m j

/-- Complete homogeneous coefficients in p(0),...,p(j).
    H m j denotes the coefficient of t^m in the product of geometric series.
    Recursing on m+j implements the standard split on the final variable. -/
def H : Nat → Nat → Nat
  | 0, _ => 1
  | m+1, 0 => p 0 ^ (m+1)
  | m+1, j+1 => H (m+1) j + p (j+1) * H m (j+1)

def P : Nat → Nat
  | 0 => 1
  | j+1 => p (j+1) * P j

theorem B_support (m j : Nat) (h : m < j) : B m j = 0 := by
  induction m generalizing j with
  | zero => simp [B, show j ≠ 0 by omega]
  | succ m ih =>
    cases j with
    | zero => omega
    | succ j => simp [B, ih j (by omega), ih (j+1) (by omega)]

theorem B_diagonal (j : Nat) : B j j = P j := by
  induction j with
  | zero => decide
  | succ j ih => simp [B, P, B_support j (j+1) (by omega), ih]

theorem B_homogeneous (m j : Nat) : B (m+j) j = P j * H m j := by
  induction m, j using H.induct with
  | case1 j => simp [H, B_diagonal]
  | case2 m =>
    simp only [Nat.add_zero, P, Nat.one_mul, H]
    have hbase (v : Nat) : B v 0 = p 0 ^ v := by
      induction v with
      | zero => decide
      | succ v ih => rw [B, ih, Nat.pow_succ, Nat.mul_comm]
    exact hbase (m+1)
  | case3 m j ih1 ih2 =>
    have he : m+1+(j+1) = (m+1+j)+1 := by omega
    have he' : m+1+j = m+(j+1) := by omega
    rw [he, B, he', ih2, ← he', ih1, P, H, Nat.mul_add, Nat.mul_add]
    ac_rfl

theorem source_boundary (m : Nat) : A24 (m+1) 0 = 6*A24 m 0 := by
  simp [A24, B, p, w]
  ac_rfl

theorem source_step (m j : Nat) :
  (j+2)*A24 (m+1) (j+1) = (j+2)*p (j+1)*A24 m (j+1) + w (j+1)*A24 m j := by
  simp only [A24, B, p, w, Nat.add_assoc, show 1+2=3 by decide, show 1+3=4 by decide, show 1+4=5 by decide]
  calc
    _ = ((j+2)*((j+3)*(j+4)*(j+5))*((j+3)*(j+4)))*(B m (j+1) + B m j) := by ac_rfl
    _ = ((j+2)*((j+3)*(j+4)*(j+5))*((j+3)*(j+4)))*B m (j+1) + ((j+2)*((j+3)*(j+4)*(j+5))*((j+3)*(j+4)))*B m j := Nat.mul_add ..
    _ = _ := by ac_rfl

theorem eigen_gap (j i : Nat) (h : i ≤ j) :
    p j = p i + (j-i)*(j+i+5) := by
  unfold p
  have hji : j = i+(j-i) := by omega
  conv => lhs; rw [hji]
  simp only [Nat.add_mul, Nat.mul_add]
  grind

/-- The factor difference between adjacent spectral nodes telescopes. -/
theorem gap_telescope (j i : Nat) :
    (j+1+i+5) = (j+i+5)+1 := by omega

theorem eigen_ratio (j : Nat) : (j+4)*p j = (j+2)*p (j+1) := by
  simp only [p, Nat.add_assoc, show 1+2=3 by decide, show 1+3=4 by decide]
  ac_rfl

/-- Cross-multiplied K_k/K_(k+1) prefactor simplification in exponent index k. -/
theorem prefactor_ratio (k : Nat) :
    ((k+1)*k*((2*k+4)*(2*k+3))) * ((k+3)*(k+4)*(k+4)) =
    (2*k*(k+1)*(2*k+3))*((k+4)*(k+2)*(k+3)*(k+4)) := by
  have h : 2*k+4 = 2*(k+2) := by omega
  rw [h]
  ac_rfl

#print axioms B_support
#print axioms B_diagonal
#print axioms B_homogeneous
#print axioms source_boundary
#print axioms source_step
#print axioms eigen_gap
#print axioms eigen_ratio
#print axioms prefactor_ratio

/-- Cross-multiplied successive scale separation; strict for every k. -/
theorem scale_separation (k : Nat) :
  (k+1)*(k+4)+2 = (k+2)*(k+3) := by
  grind

/-- Product of the five elementary left-edge contraction factors. -/
theorem left_edge_telescope (n : Nat) :
  ((n*(n+1))*(n*(n+1)*(n+2))) * ((n+2)*(n+3)) =
  n*n*((n+1)*(n+2))*((n+1)*(n+2)*(n+3)) := by
  ac_rfl

#print axioms scale_separation
#print axioms left_edge_telescope
