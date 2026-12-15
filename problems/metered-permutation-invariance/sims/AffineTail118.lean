import Std

namespace AffineTail118

-- All scores use signed integer numerators. The denominator h is positive
-- except for the one-point h=0 fibre, treated separately by the implementation.
def interp (h r a b : Int) : Int := (h-r)*a+r*b

theorem interp_lower (h r a b m : Int) (hr : 0 <= r) (rh : r <= h)
    (ha : m <= a) (hb : m <= b) : h*m <= interp h r a b := by
  have p := Int.mul_le_mul_of_nonneg_left ha (show 0 <= h-r by omega)
  have q := Int.mul_le_mul_of_nonneg_left hb hr
  unfold interp
  simp only [Int.sub_mul] at p ⊢
  omega

theorem interp_upper (h r a b M : Int) (hr : 0 <= r) (rh : r <= h)
    (ha : a <= M) (hb : b <= M) : interp h r a b <= h*M := by
  have p := Int.mul_le_mul_of_nonneg_left ha (show 0 <= h-r by omega)
  have q := Int.mul_le_mul_of_nonneg_left hb hr
  unfold interp
  simp only [Int.sub_mul] at p ⊢
  omega

-- With a common scale, the two endpoint inequalities imply the entire line.
theorem interpolation_preserves_bound (h r a b A B : Int)
    (hr : 0 <= r) (rh : r <= h) (ha : a <= A) (hb : b <= B) :
    interp h r a b <= interp h r A B := by
  exact Int.add_le_add (Int.mul_le_mul_of_nonneg_left ha (by omega))
    (Int.mul_le_mul_of_nonneg_left hb hr)

-- If the left endpoint is infeasible even with the minimum permitted right
-- endpoint, it is infeasible with every permissible right endpoint.
theorem left_endpoint_obstruction (h r a b m v : Int)
    (hr : 0 <= r) (rh : r <= h) (hb : m <= b)
    (bad : h*v < interp h r a m) : h*v < interp h r a b := by
  have := interpolation_preserves_bound h r a m a b hr rh (by omega) hb
  omega

def line (a b x : Int) : Int := a+b*x

-- Entire hidden row, not a sum of independent per-letter minima.
theorem ordinary_correction (a b r s G : Int) :
    (G-r)*line a b r + (s+1)*(line a b (r+s+1)-line a b r)
      = (G-r)*line a b r + (s+1)*(s+1)*b := by
  have diff : line a b (r+s+1)-line a b r = b*(s+1) := by
    unfold line
    simp only [Int.mul_add]
    omega
  rw [diff, Int.mul_comm b (s+1), ← Int.mul_assoc]

theorem outside_correction (a b r s q G : Int) :
    (G-r)*line a b r + (s+1)*(line a b (r+1+q)-line a b r)
      = (G-r)*line a b r + (s+1)*(q+1)*b := by
  have diff : line a b (r+1+q)-line a b r = b*(q+1) := by
    unfold line
    simp only [Int.mul_add]
    omega
  rw [diff, Int.mul_comm b (q+1), ← Int.mul_assoc]

-- The exact extreme products when there are at least two tail holes.
theorem outside_far_bounds (d s : Nat) (hs : s < d) :
    1 <= (s+1)*(s+1) ∧ (s+1)*(s+1) <= d*(d+1) := by
  constructor
  · exact Nat.mul_pos (by omega) (by omega)
  · exact Nat.mul_le_mul (by omega) (by omega)

theorem outside_second_bounds (d s q : Nat)
    (hs : s <= d) (hq : q < s) :
    1 <= (s+1)*(q+1) ∧ (s+1)*(q+1) <= d*(d+1) := by
  constructor
  · exact Nat.mul_pos (by omega) (by omega)
  · rw [Nat.mul_comm d (d+1)]
    exact Nat.mul_le_mul (by omega) (by omega)

theorem outside_onehole_bounds (d q : Nat) (hq : q < d) :
    d+1 <= (d+1)*(q+1) ∧ (d+1)*(q+1) <= d*(d+1) := by
  constructor
  · simpa using Nat.mul_le_mul_left (d+1) (show 1 <= q+1 by omega)
  · rw [Nat.mul_comm d (d+1)]
    exact Nat.mul_le_mul_left (d+1) (by omega)

theorem outside_endpoints (d : Nat) (hd : 1 <= d) :
    (0+1)*(0+1) = 1 ∧ (d+1)*((d-1)+1) = d*(d+1) := by
  have h : d-1+1=d := by omega
  simp [h, Nat.mul_comm]

theorem signed_extreme (lo hi x k : Int) (hl : lo <= x) (hh : x <= hi) :
    (if 0 <= k then lo*k else hi*k) <= x*k := by
  split
  · exact Int.mul_le_mul_of_nonneg_right hl (by assumption)
  · have hk : k <= 0 := by omega
    exact Int.mul_le_mul_of_nonpos_right hh hk

-- Threshold selections survive restriction to the frozen survivor fibre.
theorem threshold_insert (r r' u u' : Nat) (hr : r <= r') (hu : u' <= u)
    (sel : r' < u') : r < u := by omega

theorem prefix_insert (j k i j' k' : Nat)
    (hj : j' = j + (if i <= j then 1 else 0))
    (hk : k' = k ∨ (k'=k+1 ∧ i<k')) (hs : j'<k') : j<k := by
  split at hj <;> omega

#print axioms interp_lower
#print axioms interp_upper
#print axioms interpolation_preserves_bound
#print axioms left_endpoint_obstruction
#print axioms ordinary_correction
#print axioms outside_correction
#print axioms outside_far_bounds
#print axioms outside_second_bounds
#print axioms outside_onehole_bounds
#print axioms outside_endpoints
#print axioms signed_extreme
#print axioms threshold_insert
#print axioms prefix_insert
end AffineTail118
