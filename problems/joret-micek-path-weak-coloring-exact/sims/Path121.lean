import Std

namespace Path121

-- All natural parameters. The load is the unscaled sum of the two weights
-- before the extra gap is inserted.
def load (P e L : Nat) : Nat := (L - 1) + min (L - 1) (P - e)

/-- P=2p is an even power in the descending spine. -/
theorem even_load_iff (p e L : Nat) (_hp : 0 < p) (he : e <= 2*p)
    (hL : 0 < L) : load (2*p) e L < 2*p ↔ L <= max p e := by
  unfold load
  simp only [Nat.min_def, Nat.max_def]
  split <;> split <;> omega

/-- Last dyadic power: the only feasible interior load is the empty one. -/
theorem unit_load_iff (e L : Nat) (he : e <= 1) (hL : 0 < L) :
    load 1 e L < 1 ↔ L = 1 := by
  unfold load
  simp only [Nat.min_def]
  split <;> omega

/-- Scaling by the positive weight from nonroot boundaries preserves the test. -/
theorem scaled_even_load_iff (a p e L : Nat) (ha : 0 < a) (hp : 0 < p)
    (he : e <= 2*p) (hL : 0 < L) :
    a * load (2*p) e L < a * (2*p) ↔ L <= max p e := by
  rw [Nat.mul_lt_mul_left ha]
  exact even_load_iff p e L hp he hL

/-- After insertion, the root is absent and every nonroot boundary is present. -/
theorem tail_load_iff (a P L : Nat) (ha : 0 < a) (hL : 0 < L) :
    a * (L - 1) < a * P ↔ L <= P := by
  rw [Nat.mul_lt_mul_left ha]
  omega

/-- Absolute coordinate form: s=2m-P, r=2m-e, so exactly P-e
    initial offsets can see the root. -/
theorem root_window (m P e : Nat) (hP : P <= m) (he : e <= P) :
    (2*m-e) - (2*m-P) = P-e := by omega

/-- On the candidate trace every positive prior boundary (position >= m)
    is still within radius, even at the one-larger trial offset. -/
theorem nonroot_survives (m e x y : Nat)
    (he : 2*e <= m) (hx : m <= x) (hxy : x <= y)
    (hy : y <= 2*m+e) : y-x <= 2*m-e := by omega

/-- The extra gap is inserted exactly when e exceeds half the current
    dyadic power, and then the root drops out permanently. -/
theorem extra_drops_root (m P e : Nat) (hP : P <= m)
    (he : e <= P) (hhalf : P < 2*e) :
    2*m-e < (2*m-P)+e := by omega

/-- If the root was discarded, the subsequent positive spine remains
    in the radius and the root cannot reappear. -/
theorem no_root_after_extra (m P e y : Nat) (hP : P <= m)
    (he : e <= P) (hhalf : P < 2*e)
    (hy : (2*m-P)+e <= y) : 2*m-e < y := by omega

/-- In the prefix, both the half-gap and (when applicable) the extra
    gap obey the endpoint count cap q-1=h+1. -/
def endpointCount (j r s L : Nat) : Nat :=
    j + (if s+L <= r then 1 else 0)

theorem prefix_half_endpoint (h j m p e : Nat) (hj : j <= h)
    (_hp : 2*p <= m) :
    endpointCount j (2*m-e) (2*m-2*p) p <= h+1 := by
  unfold endpointCount
  split <;> omega

theorem prefix_extra_endpoint (h j m P e : Nat) (hj : j <= h+1)
    (hP : P <= m) (he : e <= P) (hh : P < 2*e) :
    endpointCount j (2*m-e) (2*m-P) e <= h+1 := by
  unfold endpointCount
  have hd := extra_drops_root m P e hP he hh
  split <;> omega

theorem tail_endpoint (h j r s L : Nat) (hj : j <= h)
    (hr : r < s) : endpointCount (j+1) r s L <= h+1 := by
  unfold endpointCount
  split <;> omega

/-- Unit gap after final dyadic power with no extra: all earlier
    boundaries, including root, still fit, so width fails. -/
theorem stop_without_extra (h m : Nat) (hm : 0 < m) :
    h+1 < endpointCount (h+1) (2*m) (2*m-1) 1 := by
  unfold endpointCount
  split <;> omega

/-- Unit gap after final dyadic power with extra: the nonroot
    boundaries alone violate the width cap. -/
theorem stop_with_extra (h r s : Nat) : h+1 < endpointCount (h+2) r s 1 := by
  unfold endpointCount
  split <;> omega

-- The total of the descending dyadic powers is exactly 2m-1.
def powers : Nat -> List Nat
  | 0 => [1]
  | n+1 => 2^(n+1) :: powers n

theorem power_sum (h : Nat) : (powers h).sum + 1 = 2 * 2^h := by
  induction h with
  | zero => decide
  | succ h ih =>
    simp only [powers, List.sum_cons, Nat.pow_succ]
    omega

/-- ncrit=2T+2, T=(2m-1)+e, r=2m-e. -/
theorem exact_threshold_arithmetic (m e r T : Nat) (hm : 0 < m)
    (he : 2*e <= m) (hr : r = 2*m-e) (hT : T = 2*m-1+e) :
    2*T+2 = 8*m-2*r := by omega

#print axioms even_load_iff
#print axioms unit_load_iff
#print axioms scaled_even_load_iff
#print axioms tail_load_iff
#print axioms root_window
#print axioms nonroot_survives
#print axioms extra_drops_root
#print axioms no_root_after_extra
#print axioms prefix_half_endpoint
#print axioms prefix_extra_endpoint
#print axioms tail_endpoint
#print axioms stop_without_extra
#print axioms stop_with_extra
#print axioms power_sum
#print axioms exact_threshold_arithmetic

end Path121
