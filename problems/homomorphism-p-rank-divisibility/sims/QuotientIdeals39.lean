import Std

namespace QuotientIdeals39

-- The two types of local fibers, divided by the common inactive factor.
def good (_p X : Nat) (zero : Bool) : Nat :=
  1 + (if zero then 0 else X)

def cut (p X : Nat) (zero : Bool) : Nat :=
  1 + (if zero then (p-1)*X else 0)

-- Their additive Fourier transforms, using sum of a nontrivial character = 0.
theorem good_trivial (p X : Nat) (hp : 1 <= p) :
    good p X true + (p-1)*good p X false = p+(p-1)*X := by
  simp [good, Nat.mul_add]
  omega

theorem cut_trivial (p X : Nat) (hp : 1 <= p) :
    cut p X true + (p-1)*cut p X false = p+(p-1)*X := by
  simp [cut]
  omega

theorem good_nontrivial (X : Int) : 1-(1+X) = -X := by omega

theorem cut_nontrivial (p X : Int) : 1+(p-1)*X-1 = (p-1)*X := by omega

theorem good_fourier_unit (p W : Int) :
    p+(p-1)*(p*W) = p*(1+(p-1)*W) := by
  calc
    _ = p + p*((p-1)*W) := by congr 1 <;> ac_rfl
    _ = _ := by rw [Int.mul_add]; simp

theorem cut_unrestricted_sum (p W : Int) :
    (1+(p-1)*W)+(p-1)*((p-1)*W) = 1+p*((p-1)*W) := by
  calc
    _ = 1 + ((1+(p-1))*((p-1)*W)) := by rw [Int.add_mul, Int.one_mul, Int.add_assoc]
    _ = _ := by congr 2 <;> omega

-- The mixed-sign code dimension costs at most one lost rank per cut long gate.
theorem mixed_rank (p g h t cg r : Nat)
    (_hc : cg <= g) (ht : t + cg <= g+h)
    (hr : (p-1)*(g+h)+g <= r+cg) :
    (p-1)*(g+h)+t <= r+h := by omega

theorem split_rank (p g t cg r : Nat)
    (_hc : cg <= g) (ht : t+cg <= g)
    (hr : (p-1)*g+g <= r+cg) :
    (p-1)*g+t <= r := by omega

-- Quotient normalization: the fiber exponent after division and Fourier
-- normalization is bounded by the abelian torsion exponent and quotient rank.
theorem prefactor_bound (base s d eps t ellA ellQ e r q : Int)
    (hbase : base-ellA <= e*r)
    (hquot : s+d+1-ellQ = q)
    (heps : eps <= 1) (ht : 0 <= t) :
    base+s+d+eps-t-ellA-ellQ <= e*r+q := by omega

-- Since a support jump costs (p-1)*s+1 in the exponent budget,
-- this is the finite sum form used in the proof (no real logarithms).
theorem budget_cons (p s d j : Nat) :
    (p-1)*(s+d)+(j+1) = ((p-1)*s+1)+((p-1)*d+j) := by
  rw [Nat.mul_add]
  omega

#print axioms good_trivial
#print axioms cut_trivial
#print axioms good_nontrivial
#print axioms cut_nontrivial
#print axioms good_fourier_unit
#print axioms cut_unrestricted_sum
#print axioms mixed_rank
#print axioms split_rank
#print axioms prefactor_bound
#print axioms budget_cons

end QuotientIdeals39
