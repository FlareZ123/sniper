import Std

set_option maxHeartbeats 1000000

-- The coefficient of the same-character order-two pair block is
-- n(n-4)D - n(n-12)D' at even reduced sizes.
theorem even_lead_split (n D Dp : Int) :
    n * (n - 4) * D - n * (n - 12) * Dp =
      8 * n * D + n * (n - 12) * (D - Dp) := by
  grind

-- Verify the numerator of the exact cancellation at h=2, x in 2G.
-- N is half the group order, j=(k-2)/2, A=N-3-j, B=N-2-j.
-- The left is (L + 4*(N-1)*(Q-fP))/D times A*B*(N-1)*(2*N-3),
-- after replacing adjacent binomial ratios by j/A and j*(j-1)/(A*B).
theorem central_numerator (N j : Int) :
    (let A := N-3-j
     let B := N-2-j
     let Lnum := 2*N*(2*N-4)*A - 2*N*(2*N-12)*j
     let Qnum := A*B - 6*j*B + j*(j-1)
     let Pnum := (N-2)*(N-3)*(2*j+3-N)
     Lnum*B*(N-1)*(2*N-3) +
       4*(N-1)*(Qnum*(N-1)*(2*N-3) - (2*j+1)*Pnum)) =
    4*N*(N-2)*(2*N-1)*(N-2*j-3)*(N-2-j)*(N-1) := by
  grind

#print axioms even_lead_split
#print axioms central_numerator

-- Floor comparisons in the all-size asymptotic proof, independent of n.
theorem pair_high_product_floor (k : Nat) (hk : k ≥ 6) :
    (k - 4) / 4 + 2 ≤ (k - 2) / 2 := by omega

theorem pair_high_cross_floors (k : Nat) (hk : k ≥ 4) :
    (k - 3) / 4 + 1 ≤ (k - 2) / 2 ∧
    (k - 2) / 6 + 1 ≤ (k - 2) / 2 := by omega

theorem pair_deletion_floors (k : Nat) (hk : k ≥ 4) :
    (k - 2) / 3 ≤ (k - 2) / 2 ∧
    k / 3 ≤ (k - 2) / 2 := by omega

theorem singleton_floors (k : Nat) (hk : k ≥ 5) (ho : k % 2 = 1) :
    (k - 2) / 4 + 2 ≤ (k - 1) / 2 ∧
    (k - 1) / 3 + 1 ≤ (k - 1) / 2 := by omega

-- The exact Vandermonde split ranges (for the original and alternative proof).
theorem large_general_ranges (n k : Nat) (hn : n ≥ 512) (he : n % 2 = 0)
    (hk : k ≥ 54) (hr : k ≤ n/2-1) :
    let R := n/2-4-n/3
    let j := (k-2)/2
    let i := k/3
    8 ≤ j-i ∧ j-i+8 ≤ R ∧ n/7 ≤ R-7 ∧
    i ≤ n/3/2 := by omega

theorem large_exp4_ranges (n k : Nat) (hn : n ≥ 512) (he : n % 4 = 0)
    (hk : k ≥ 54) (hr : k ≤ n/2-1) :
    let R := n/2-4-n/4
    let j := (k-2)/2
    let i := k/4
    10 ≤ j-i ∧ j-i+10 ≤ R ∧ n/5 ≤ R-9 ∧
    i ≤ n/4/2 := by omega

theorem general_power_cutoff (n : Nat) (hn : n ≥ 512) :
    100 * 7^8 * 40320 < n^5 := by
  have h : (100 * 7^8 * 40320 : Nat) < 512^5 := by decide
  exact Nat.lt_of_lt_of_le h (Nat.pow_le_pow_left hn 5)

theorem exp4_power_cutoff (n : Nat) (hn : n ≥ 512) :
    100 * 5^10 * 3628800 < n^6 := by
  have h : (100 * 5^10 * 3628800 : Nat) < 512^6 := by decide
  exact Nat.lt_of_lt_of_le h (Nat.pow_le_pow_left hn 6)

-- The positive even-pair leading term is >= 8nD in the reduced range.
theorem even_lead_lower (n D Dp : Int) (hn : 12 ≤ n) (_hD : 0 ≤ D)
    (hp : Dp ≤ D) :
    8*n*D ≤ n*(n-4)*D - n*(n-12)*Dp := by
  rw [even_lead_split]
  have h : 0 ≤ n*(n-12)*(D-Dp) :=
    Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  omega

-- At n=2N divisible by 4 and k=2j+2 <= N-1, the central factor is positive.
theorem central_factor_range (N j : Nat) (hN : N ≥ 256) (he : N % 2 = 0)
    (hk : 2*j+2 ≤ N-1) :
    1 ≤ N-2*j-3 ∧ 0 < N-3-j ∧ N-3-j < N-2 := by omega

-- After multiplication by the positive denominator, the exact total leading
-- magnitude at h=2 and x in 2G exceeds 2nD = 4ND.
theorem central_lead_strict (N j : Int) (hN : 256 ≤ N)
    (hj : 0 ≤ j) (hK : 2*j+3 ≤ N-1) :
    4*N*(2*N-3)*(N-3-j) <
      4*N*(N-2)*(2*N-1)*(N-2*j-3) := by
  have hA : 0 < N-3-j := by omega
  have hB : N-3-j < N-2 := by omega
  have hC : 0 < 2*N-3 := by omega
  have hD : 2*N-3 < 2*N-1 := by omega
  have hE : 1 ≤ N-2*j-3 := by omega
  have hF : 0 < 4*N := by omega
  have h1 := Int.mul_lt_mul_of_pos_left hB hC
  have h2 := Int.mul_lt_mul_of_pos_right hD (show 0 < N-2 by omega)
  have h3 : (2*N-3)*(N-3-j) < (N-2)*(2*N-1) := by
    calc
      (2*N-3)*(N-3-j) < (2*N-3)*(N-2) := h1
      _ = (N-2)*(2*N-3) := Int.mul_comm _ _
      _ = (2*N-3)*(N-2) := Int.mul_comm _ _
      _ < (2*N-1)*(N-2) := h2
      _ = (N-2)*(2*N-1) := Int.mul_comm _ _
  have h4 : (N-2)*(2*N-1) ≤ (N-2)*(2*N-1)*(N-2*j-3) := by
    have hp : 0 ≤ (N-2)*(2*N-1) := Int.mul_nonneg (by omega) (by omega)
    have h := Int.mul_le_mul_of_nonneg_left hE hp
    simpa using h
  have hh := Int.mul_lt_mul_of_pos_left (Int.lt_of_lt_of_le h3 h4) hF
  grind

-- The exact (even k, a in 2G) singleton order-two reduction.
-- Common D=C(N-3,j); Dprev/D=j/(N-2-j), Dnext/D=(N-3-j)/(j+1).
theorem singleton_adjacent_identity (N j : Int) :
    3*(N-1)*(N-2-j) - j*(N-1) -
      (N-3-j)*(N-2-j) + (j+1)*j = 2*N*(N-2-j) := by grind

-- A kernel-checked generic Newton-certificate implication. This does not
-- assume any built-in polynomial or evaluate large untrusted native code.
def fDiff (f : Nat → Int) : Nat → Int := fun t => f (t+1) - f t

def iterFD : Nat → (Nat → Int) → Nat → Int
  | 0, f => f
  | d+1, f => fDiff (iterFD d f)

theorem iterFD_step (d t : Nat) (f : Nat → Int) :
    iterFD d f (t+1) = iterFD d f t + iterFD (d+1) f t := by
  simp [iterFD, fDiff]
  omega

theorem nonneg_differences (f : Nat → Int) (d : Nat)
    (hi : ∀ i, i ≤ d → 0 ≤ iterFD i f 0)
    (hz : ∀ t, iterFD (d+1) f t = 0) :
    ∀ t i, i ≤ d → 0 ≤ iterFD i f t := by
  intro t
  induction t with
  | zero => exact hi
  | succ t ih =>
    intro i hi'
    rw [iterFD_step]
    have hcur := ih i hi'
    by_cases h : i = d
    · subst i
      rw [hz]
      omega
    · have hnext := ih (i+1) (by omega)
      omega

theorem newton_positive (f : Nat → Int) (d : Nat) (hp : 0 < f 0)
    (hi : ∀ i, i ≤ d → 0 ≤ iterFD i f 0)
    (hz : ∀ t, iterFD (d+1) f t = 0) :
    ∀ t, 0 < f t := by
  intro t
  induction t with
  | zero => exact hp
  | succ t ih =>
    have hs := iterFD_step 0 t f
    change f (t+1) = f t + iterFD 1 f t at hs
    rw [hs]
    by_cases hd : d = 0
    · subst d
      rw [hz]
      omega
    · have hn := nonneg_differences f d hi hz t 1 (by omega)
      omega

#print axioms pair_high_product_floor
#print axioms pair_high_cross_floors
#print axioms pair_deletion_floors
#print axioms singleton_floors
#print axioms large_general_ranges
#print axioms large_exp4_ranges
#print axioms general_power_cutoff
#print axioms exp4_power_cutoff
#print axioms even_lead_lower
#print axioms central_factor_range
#print axioms central_lead_strict
#print axioms singleton_adjacent_identity
#print axioms iterFD_step
#print axioms nonneg_differences
#print axioms newton_positive
