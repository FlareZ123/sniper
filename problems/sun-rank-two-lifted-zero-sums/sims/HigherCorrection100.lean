import Std

/-! Capacity and degree arithmetic for the higher-carry-rigidity theorem.
The interpolation, matroid, Kneser and group-algebra arguments remain analytic. -/
namespace HigherCorrection100

def kMax (p : Nat) : Nat := (p + 6 - (p-1)/3)/6

theorem k_bounds (p k : Nat) (hp : p >= 17) (hk : k <= kMax p) :
    8*k <= p+8 ∧ 6*k+(p-1)/3 <= p+6 ∧
    14*k <= 2*p+13 ∧ 4*k <= p := by
  unfold kMax at hk
  omega

theorem three_admissible (p : Nat) (hp : p >= 17) : 3 <= kMax p := by
  unfold kMax
  omega

theorem low_rank_margin (p k j : Nat)
    (hp : p >= 17) (hk : k >= 3) (hk8 : 8*k <= p+8) (hj : j <= 5) :
    6*p-3-2*k-j*(p-1) >= 2*(k-1)*(8-j) := by
  have h : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl <;> omega

theorem rank_six_margin (p k : Nat) (hp : p >= 17) (hk : k >= 3)
    (h : 6*k+(p-1)/3 <= p+6) :
    6*p-3-2*k-(5*p-5+(p-1)/3) >= 4*(k-1) := by
  omega

theorem reducible_rank_seven_margin (p k : Nat) (hp : p >= 17)
    (hk : k >= 3) (h : 4*k <= p) :
    6*p-3-2*k-(5*p-1) >= 2*(k-1) := by
  omega

theorem quadratic_margin (p k j : Nat) (hp : p >= 17) (hk : k >= 3)
    (hk14 : 14*k <= 2*p+13) (hk4 : 4*k <= p) (hj : j <= 3) :
    6*p-3-2*k-15*(k-1)-j*(p-1) >= (p+2-3*k)*(4-j) := by
  have h : j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by omega
  rcases h with rfl | rfl | rfl | rfl <;> omega

theorem degree_budget (p k : Nat) (hp : p >= 17) (hk : k >= 3)
    (hk4 : 4*k <= p) :
    let q := p+2-3*k
    let c := k-1
    q+2*c = p-k ∧ 2*q+6*c = 2*p-2 ∧ q+3*c = p-1 := by
  dsimp
  omega

theorem concentration_margins (N k R outside : Nat)
    (hk : k >= 3) (hremain : R+2*k >= N)
    (hout : outside < 4*(k-1)) :
    N-(R-outside) <= 6*k-5 := by
  omega

theorem concentration_margins_rank7 (N k R outside : Nat)
    (hk : k >= 3) (hremain : R+2*k >= N)
    (hout : outside < 2*(k-1)) :
    N-(R-outside) <= 4*k-3 := by
  omega

-- Two pinned affine extras: unless their negative first coefficients sum
-- to p-2, p-1 or p, one of the two saturated directions can be wrapped.
theorem pinned_pair_wrap (p u v : Nat) (hp : p >= 5)
    (hu : u >= 2) (hv : v >= 2) (huv : u+v = 2*p-2) (hne : u ≠ p-2 ∧ u ≠ p-1 ∧ u ≠ p) :
    (u >= p+1 ∧ u-p <= p-3 ∧ v <= p-3) ∨
    (v >= p+1 ∧ v-p <= p-3 ∧ u <= p-3) := by
  omega

-- The complement-of-neighbour graph connects every difference fiber
-- once the affine support exceeds two thirds of the field.
theorem dense_line_intersections (p m : Nat) (hp : p >= 17)
    (hm : 3*m > 2*p) : 2*m-p >= 5 ∧ 3*m-2*p >= 1 := by
  omega

#print axioms k_bounds
#print axioms three_admissible
#print axioms low_rank_margin
#print axioms rank_six_margin
#print axioms reducible_rank_seven_margin
#print axioms quadratic_margin
#print axioms degree_budget
#print axioms concentration_margins
#print axioms concentration_margins_rank7
#print axioms pinned_pair_wrap
#print axioms dense_line_intersections
end HigherCorrection100
