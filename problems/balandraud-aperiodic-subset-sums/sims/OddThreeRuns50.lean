import Std
namespace OddThreeRuns50

-- The three occupied quotient cosets have distinct 0,+1,-1,+2 labels
-- at index >= 5. Their capped lengths already exceed twice the envelope + 1.
theorem capped_three_runs (a b h : Nat)
    (ha : 1 <= a) (hb : 1 <= b) (ha' : a < h) (hb' : b < h)
    (hsize : 29 <= a+2*b) (hh : a+2*b+3 <= 2*h) :
    min h (2*max a b-1) + 2*min h (a+b-1) + min h (2*b-1) >
      2*(a+2*b)+1 := by
  by_cases hab : a <= b <;> by_cases hj0 : 2*max a b-1 <= h <;>
    by_cases hj1 : a+b-1 <= h <;> by_cases hj2 : 2*b-1 <= h <;>
    omega

-- The two equal-length outside contributions determine the exact imbalance.
theorem balance (a b U : Nat)
    (hU : U + max a b = a+2*b+1)
    (h1 : a+b-1 <= U) (h2 : 2*b-1 <= U) :
    a <= b+2 /\ b <= a+2 := by omega

-- Twice the absolute displacement is v. The two centered projected runs
-- have radii (3*(b-1)+v)/2 and 3*r in generator coordinates.
theorem projected_radius (r b v : Nat) (hb : 1 <= b)
    (ha : 2*r+1 <= b+2) (hb' : b <= 2*r+3)
    (hv : v+((2*r+1)-b)+(b-(2*r+1)) <= 4) :
    3*r <= r+b+1 /\ 3*(b-1)+v <= 2*(r+b+1) := by omega

theorem odd_bin_expansion (a b : Nat)
    (ha : a <= b+2) (hb : b <= a+2) :
    3*max a b <= a+2*b+4 := by omega

theorem even_bin_expansion (a b : Nat)
    (ha : a <= b+1) (hb : b <= a+1) :
    3*max a (b+1) <= a+2*b+4 := by omega

-- For an intersecting pair of sum intervals in a cyclic group, the
-- multiplier is 1,2,3 or 4. All four radius bounds are <= 4*k-4.
-- We use doubled radii, with B=b-1 and k=r+B+1.
theorem intersecting_pair_radii (r B : Nat) :
    max (6*r+2*B) (2*r+4*B) <= 8*(r+B) /\
    max (4*r+4*B) (6*B) <= 8*(r+B) /\
    2*r+6*B <= 8*(r+B) /\
    8*B <= 8*(r+B) /\ 8*r <= 8*(r+B) := by omega

theorem quarter_arc (k : Nat) (hk : 14 <= k) :
    4*(4*k-4) < k*k+k+1 := by
  have h : 14*k <= k*k := Nat.mul_le_mul_right k hk
  by_cases h15 : 15 <= k
  · have h' : 15*k <= k*k := Nat.mul_le_mul_right k h15
    omega
  · have he : k=14 := by omega
    subst k
    decide

theorem positive_weight_no_wrap (k : Nat) (hk : 3 <= k) :
    (k+1)*(k+2)/2 < k*k+k+1 := by
  have h : 3*k <= k*k := Nat.mul_le_mul_right k hk
  have hex : (k+1)*(k+2)=k*k+3*k+2 := by
    simp [Nat.add_mul, Nat.mul_add, Nat.mul_comm, Nat.add_assoc]
    omega
  omega

theorem endpoint_index_three (k h : Nat) (hk : 37 <= k)
    (hh : 3*h=k*k+k+1) : 12*k <= h := by
  have h0 : 37*k <= k*k := Nat.mul_le_mul_right k hk
  omega

#print axioms capped_three_runs
#print axioms balance
#print axioms projected_radius
#print axioms odd_bin_expansion
#print axioms even_bin_expansion
#print axioms intersecting_pair_radii
#print axioms quarter_arc
#print axioms positive_weight_no_wrap
#print axioms endpoint_index_three
end OddThreeRuns50
