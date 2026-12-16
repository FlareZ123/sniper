import Std
namespace TwoHubFullEndpoint64

def U (s t j Q D H : Int) : Int :=
  (t-1)*Q+s*(s-1)*(t-1)*D-(s-1)*j*H

def W (s t j Q D H P : Int) : Int :=
  (t-1)*Q+(s-1)*(s-2)*(t-1)*D-(s-2)*(j-1)*H+
  (s-1)*(t-1)*P-(j-1)*(P-1)

-- Four times the fine-scale quadratic, after multiplication by A.
theorem square (A s b : Int) :
  4*A*b-4*A*s+4*s*s+A*A = 4*A*b+(2*s-A)^2 := by grind

theorem square_lower (A s b : Int) (hA : 0 <= A) (hb : 0 <= b) :
    0 <= 4*A*b-4*A*s+4*s*s+A*A := by
  have h1 : 0 <= 4*A*b := Int.mul_nonneg (by omega) hb
  have h2 : 0 <= (2*s-A)^2 := by
    rw [Int.pow_succ, Int.pow_one]
    by_cases h : 0 <= 2*s-A
    · exact Int.mul_nonneg h h
    · have hneg : 0 <= -(2*s-A) := by omega
      have hn := Int.mul_nonneg hneg hneg
      grind
  rw [square]
  omega

-- Constant-budget degree possibilities under the leading coefficient bound.
theorem even_budget (d s t b : Int) (hst : s <= t)
    (ht : t <= d) (hb : 0 <= b) (h : s+t=2*d+b) :
    s=d ∧ t=d ∧ b=0 := by omega

theorem odd_budget (d s t b : Int) (hst : s <= t)
    (ht : t <= d) (hb : 0 <= b) (h : s+t=2*d-1+b) :
    (s=d-1 ∧ t=d ∧ b=0) ∨ (s=d ∧ t=d ∧ b=1) := by omega

theorem adjacent_high_excluded (K d s t b : Int) (hK : 4 <= K)
    (hd : 2*d-3 <= K ∧ K <= 2*d-2) (hb : 0 <= b)
    (hbudget : s+t=K+1+b) (hlead : s+t-2 <= d-1) : False := by omega

theorem adjacent_three (s t b j : Int) (hs : 0 <= s) (hst : s <= t)
    (hj : j <= s) (hb : 0 <= b) (hbudget : s+t=4+b)
    (hlead : s+t-2 <= 2) (hsafe : j<t → s+t-1 <= 2) :
    s=2 ∧ t=2 ∧ j=2 ∧ b=0 := by omega

theorem adjacent_two_excluded (s t b j : Int) (hst : s <= t)
    (hj : j <= s) (hb : 0 <= b) (hbudget : s+t=3+b)
    (hlead : s+t-2 <= 1) (hsafe : j<t → s+t-1 <= 1) : False := by omega

theorem adjacent_low (s t j : Int) (hst : s <= t) (hj : j <= s)
    (hlead : s+t-2 <= 1) (hsafe : j<t → s+t-1 <= 1) : s+t<=2 := by omega

def vcount (s : Int) : Int := if s=2 then 1 else 0

theorem low_nonadjacent_deficit (K s t b : Int)
    (hs : 0 <= s) (hst : s <= t) (ht : t <= 2)
    (hbudget : s+t=K+2+b) : b-vcount s-vcount t <= -K := by
  unfold vcount
  split <;> split <;> omega

theorem low_adjacent_deficit (K s t b p : Int)
    (hs : 0 <= s) (hst : s <= t) (hsum : s+t<=2)
    (hbudget : s+t+1=K+2+b) (hp : 0 <= p)
    (htwo : s+t=2 → 1 <= p) : b-p <= -K := by omega

-- Exact pure equal-vs-unequal comparison in the single-deletion case.
theorem equal_unequal (d Q P R : Int) :
    W d d d Q (P-R) (P-2*R) P -
      U (d-1) d (d-1) Q (P-R) (P-2*R) =
      (d-1)*(d-2)*P+(d-1) := by
  unfold U W
  grind

-- Safe nonnested equal degrees have a leading margin over pure unequal.
theorem nonnested_margin (d : Int) (hd : 3 <= d) :
    2*(d-1) < (d-1)*(d-1)^2 - (d-1)*(d-2)^2 := by
  have h1 : 0 < (d-1)*(2*d-5) := Int.mul_pos (by omega) (by omega)
  grind

theorem nested_large_margin (d : Int) (hd : 5 <= d) :
    2*(d-1) < (d-1)*(d-2) := by
  have h1 : 0 < (d-1)*(d-4) := Int.mul_pos (by omega) (by omega)
  grind

-- Detached ordinary deletion removes 2(d-1)D plus the indicated two-edge
-- path-forest counts. At d=3,4 the resulting exact differences are negative.
theorem detached_three (Q P R V : Int) :
    W 3 3 3 Q (P-R) (P-2*R) P - (4*(P-R)+8*(R-V)) - (2*Q+2)
    = -4*R+8*V := by unfold W; grind

theorem detached_four (Q P R V Z : Int) :
    W 4 4 4 Q (P-R) (P-2*R) P -
      (6*(P-R)+12*(R-2*V+Z)+24*(R-V)) -
      U 3 4 3 Q (P-R) (P-2*R) =
      -30*R+48*V-12*Z+3 := by unfold U W; grind

theorem detached_three_strict (R V : Int) (h : 2*V<R) : -4*R+8*V<0 := by omega

theorem detached_four_strict (R V Z : Int) (h : 2*V<=R) (hR : 1<=R)
    (hZ : 0<=Z) : -30*R+48*V-12*Z+3<0 := by omega

-- The exact max on a deleted wedge beats the matching; for three missing
-- edges the missing triangle beats the matching (Q_j decrease factorially).
theorem wedge_gap (Q P R : Int) (hR : 1<R) :
    Q-2*P < Q-1-2*P+R := by omega

theorem triangle_gap (Q P R V Z : Int) (h : 2*V<R) (hZ : 0<=Z) :
    Q-1-4*P+4*R < Q-1-4*P+7*R-6*V+2*Z := by omega

#print axioms square
#print axioms square_lower
#print axioms even_budget
#print axioms odd_budget
#print axioms adjacent_high_excluded
#print axioms adjacent_three
#print axioms adjacent_two_excluded
#print axioms adjacent_low
#print axioms low_nonadjacent_deficit
#print axioms low_adjacent_deficit
#print axioms equal_unequal
#print axioms nonnested_margin
#print axioms nested_large_margin
#print axioms detached_three
#print axioms detached_four
#print axioms detached_three_strict
#print axioms detached_four_strict
#print axioms wedge_gap
#print axioms triangle_gap
end TwoHubFullEndpoint64
