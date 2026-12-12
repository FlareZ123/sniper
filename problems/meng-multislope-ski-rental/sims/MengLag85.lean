import Std
namespace MengLag85

-- All-length legal constant-lag table, with a special right sentinel.
def pred (m k j : Nat) : Nat := if j=m then m else j-k

def firstAfter (m k i : Nat) : Nat := min m (i+k+1)

theorem legal (m k j : Nat) (hk : 0<k) (hj : 0<j) (hjm : j<m) :
    pred m k j < j := by
  simp [pred, Nat.ne_of_lt hjm]
  omega

theorem monotone_before_sentinel (m k i j : Nat) (h : i≤j) (hj : j≤m) :
    pred m k i ≤ pred m k j := by
  unfold pred
  split <;> split <;> omega

theorem threshold_before_sentinel (m k i j : Nat) (hj : j<m) :
    i < pred m k j ↔ i+k<j := by
  simp [pred, Nat.ne_of_lt hj]
  omega

theorem q_positive_and_eligible (m k i : Nat) (hi : i<m) :
    0 < firstAfter m k i ∧ firstAfter m k i ≤ m ∧
      i < pred m k (firstAfter m k i) := by
  unfold firstAfter pred
  split <;> omega

theorem q_minimal (m k i j : Nat)
    (h : i < pred m k j) : firstAfter m k i≤j := by
  unfold pred at h
  unfold firstAfter
  split at h <;> omega

theorem inverse_shift (m k i : Nat) (hi : i<m) :
    firstAfter m k i-1 = min (m-1) (i+k) := by
  unfold firstAfter
  omega

-- Infinite geometric moment identities at the critical ratio. These
-- equalities are the linear recurrence equations satisfied by the
-- convergent geometric moment sums, not an assertion of convergence.
theorem critical_moments (s0 s1 s2 : Rat)
    (h0 : s0 = 1+(2/3:Rat)*s0)
    (h1 : s1 = (2/3:Rat)*(s0+s1))
    (h2 : s2 = (2/3:Rat)*(s0+2*s1+s2)) :
    s0=3 ∧ s1=6 ∧ s2=30 := by grind

-- The asymptotic lag cost is optimized by a=12*pi^2*c^3.
-- Here b stands for 6*pi^2. The exact algebraic stationary-value identity.
theorem lag_optimum_identity (a b c L : Rat)
    (hc : 0<c) (h : a=2*b*c*c*c) (hL : L*c=a+b*c*c*c) :
    L*L*L = 27*a*a*b/4 := by
  have hn : c ≠ 0 := by grind
  have h' : (L-3*b*c*c)*c=0 := by grind
  have hh : L-3*b*c*c=0 := by
    rcases Rat.mul_eq_zero.mp h' with hz|hz
    · exact hz
    · exact False.elim (hn hz)
  grind

#print axioms legal
#print axioms monotone_before_sentinel
#print axioms threshold_before_sentinel
#print axioms q_positive_and_eligible
#print axioms q_minimal
#print axioms inverse_shift
#print axioms critical_moments
#print axioms lag_optimum_identity
end MengLag85
