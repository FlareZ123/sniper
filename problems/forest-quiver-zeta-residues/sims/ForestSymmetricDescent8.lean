import Std

/-! Scalar arithmetic for the isolated-denominator/degree-descent proof.
The rational tree transfer, Bang--Zsigmondy, finite-field specialization,
Eisenstein and the algebraic degree argument are proved on paper. -/
namespace ForestSymmetricDescent8

-- Using R=r*M rather than a variable product keeps linear constraints explicit.
def early (R M j b B : Int) : Int := j * R - M + j * b + B

def terminal (R M j b : Int) : Int := (j - 1) * R - M + j * b

-- The denominator groups lie in disjoint open intervals.
theorem early_interval (R M j b B : Int)
    (hR : M <= R) (hj : 0 <= j) (hb : 0 < b) (hB : 0 < B)
    (hbudget : j * b + B < M) :
    j * R - M < early R M j b B ∧ early R M j b B < j * R := by
  have hnon := Int.mul_nonneg hj (by omega : 0 <= b)
  unfold early
  omega

theorem terminal_interval (R M j b : Int)
    (hj : 1 <= j) (hb : 0 < b) (hbudget : j * b < M) :
    (j - 1) * R - M < terminal R M j b ∧
      terminal R M j b < (j - 1) * R := by
  have hp := Int.mul_pos (by omega : 0 < j) hb
  unfold terminal
  omega

-- The greatest denominator with exactly one omitted incoming fork.
theorem second_positive (R M k b B : Int)
    (hR : M <= R) (hM : 0 < M) (hk : 3 <= k)
    (hb : 0 < b) (hB : 0 < B) :
    M < early R M (k - 1) b B ∧
      R + b < early R M (k - 1) b B := by
  have hkr : 2 * R <= (k - 1) * R :=
    Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
  have hkb : 2 * b <= (k - 1) * b :=
    Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
  unfold early
  omega

-- No higher denominator is twice the second candidate, including the full tree.
theorem second_dominates (R M k b B : Int)
    (hR : M <= R) (hM : 0 < M) (hk : 3 <= k)
    (hb : 0 < b) (hB : 0 < B) :
    early R M k b B < 2 * early R M (k - 1) b B ∧
      R + M < 2 * early R M (k - 1) b B := by
  have hr : R <= (k - 2) * R := by
    simpa using Int.mul_le_mul_of_nonneg_right
      (show (1 : Int) <= k - 2 by omega) (show 0 <= R by omega)
  have hb' : b <= (k - 2) * b := by
    simpa using Int.mul_le_mul_of_nonneg_right
      (show (1 : Int) <= k - 2 by omega) (show 0 <= b by omega)
  have h1 : (k - 1) * R = k * R - R := by rw [Int.sub_mul, Int.one_mul]
  have h2 : (k - 1) * b = k * b - b := by rw [Int.sub_mul, Int.one_mul]
  have h3 : (k - 2) * R = k * R - 2 * R := Int.sub_mul ..
  have h4 : (k - 2) * b = k * b - 2 * b := Int.sub_mul ..
  have h5 : 2 * R <= (k - 1) * R :=
    Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
  have h6 : 0 < (k - 1) * b := Int.mul_pos (by omega) hb
  unfold early
  omega

-- The only possible equality with the next group's terminal denominator.
theorem second_terminal_collision (R M k b B : Int) :
    early R M (k - 1) b B = terminal R M k b ↔ B = b := by
  have h : (k - 1) * b = k * b - b := by rw [Int.sub_mul, Int.one_mul]
  unfold early terminal
  omega

-- Primitive order d=f*v*K/M; no upper bound on f is presumed.
theorem second_primitive_order (k M K f v d : Nat)
    (hk : 3 <= k) (hm : 0 < M) (hf : 0 < f) (hv : 0 < v)
    (hfv : 2 <= f * v) (hK : (k - 2) * M < K)
    (hd : d * M = (f * v) * K) : 2 * (k - 2) < d := by
  have hh : (f * v) * ((k - 2) * M) < (f * v) * K :=
    Nat.mul_lt_mul_of_pos_left hK (Nat.mul_pos hf hv)
  have hh' : (2 * (k - 2)) * M <= (f * v) * ((k - 2) * M) := by
    rw [Nat.mul_assoc]
    exact Nat.mul_le_mul_right ((k - 2) * M) hfv
  have hmul : (2 * (k - 2)) * M < d * M := by omega
  exact Nat.lt_of_mul_lt_mul_right hmul

theorem second_primitive_prime (k d ell : Nat)
    (hk : 3 <= k) (hd : 2 * (k - 2) < d) (hell : d < ell) : k < ell := by
  omega

-- The sole possible Bang--Zsigmondy exceptional order 6 still forces v<P.
theorem exception_v (k M K f v P : Nat)
    (hk : 3 <= k) (hm : 0 < M) (hf : 0 < f) (hv : 0 < v)
    (hP : 7 <= P) (hK : (k - 2) * M < K)
    (hd : 6 * M = (f * v) * K) : v < P := by
  have hKM : M < K := by
    have h := Nat.mul_le_mul_right M (show 1 <= k - 2 by omega)
    simp at h
    omega
  have hvf : v <= f * v := by
    simpa using Nat.mul_le_mul_right v (show 1 <= f by omega)
  have hh : (f * v) * M < (f * v) * K :=
    Nat.mul_lt_mul_of_pos_left hKM (Nat.mul_pos hf hv)
  have hfvl : f * v < 6 := Nat.lt_of_mul_lt_mul_right (by omega : (f * v) * M < 6 * M)
  omega

-- The top order's exceptional case is impossible for B>=2.
theorem top_order_not_six (B M K f v : Nat)
    (hB : 2 <= B) (hM : 0 < M) (hfv : 2 <= f * v)
    (hlo : B * M < K) (hhi : K < (B + 1) * M) :
    6 * M ≠ (f * v) * K := by
  intro h6
  have hpos : 0 < f * v := by omega
  have h1 := Nat.mul_lt_mul_of_pos_left hlo hpos
  have h2 := Nat.mul_lt_mul_of_pos_left hhi hpos
  rw [← Nat.mul_assoc] at h1 h2
  have hlow : f * v * B < 6 := Nat.lt_of_mul_lt_mul_right (by omega : f * v * B * M < 6 * M)
  have hhigh : 6 < f * v * (B + 1) := Nat.lt_of_mul_lt_mul_right (by omega : 6 * M < f * v * (B + 1) * M)
  have hB2 : B = 2 := by
    by_cases hb : B = 2
    · exact hb
    · have h := Nat.mul_le_mul hfv (show 3 <= B by omega)
      omega
  have hfv2 : f * v = 2 := by
    simp [hB2] at hlow
    omega
  simp [hfv2, hB2] at hhigh

-- Dividing both isolated exponents by H forces the private sink mass.
theorem descent_sink (M R k b B H : Int)
    (hR : H ∣ R)
    (htop : H ∣ early R M k b B)
    (hsecond : H ∣ early R M (k - 1) b B) : H ∣ b := by
  have hsub := Int.dvd_sub htop hsecond
  have h1 : (k - 1) * R = k * R - R := by rw [Int.sub_mul, Int.one_mul]
  have h2 : (k - 1) * b = k * b - b := by rw [Int.sub_mul, Int.one_mul]
  have heq : early R M k b B - early R M (k - 1) b B = R + b := by
    unfold early
    omega
  rw [heq] at hsub
  have h := Int.dvd_sub hsub hR
  have hx : R + b - R = b := by omega
  rwa [hx] at h

-- A57's rank>=3 leading term repair, using integer-scaled exponents.
theorem three_fork_gap (M R f D : Int)
    (hM : 0 < M) (hR : 2 * M <= R) (hf : 1 <= f)
    (hD : M < D + 2) :
    M < f * (D + 2) ∧
      M < f * (2 * R - M - 1) := by
  have hDmul : D + 2 <= f * (D + 2) := by
    simpa using Int.mul_le_mul_of_nonneg_right hf (show 0 <= D + 2 by omega)
  have hRmul : 2 * R - M - 1 <= f * (2 * R - M - 1) := by
    simpa using Int.mul_le_mul_of_nonneg_right hf (show 0 <= 2 * R - M - 1 by omega)
  omega

#print axioms early_interval
#print axioms terminal_interval
#print axioms second_positive
#print axioms second_dominates
#print axioms second_terminal_collision
#print axioms second_primitive_order
#print axioms second_primitive_prime
#print axioms exception_v
#print axioms top_order_not_six
#print axioms descent_sink
#print axioms three_fork_gap
end ForestSymmetricDescent8
