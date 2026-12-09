import Std

namespace StepC010

private theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases (Rat.le_total (a := 0) (b := x)) with h | h
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by simpa using (Rat.neg_le_neg h)
    have hp := Rat.mul_nonneg hn hn
    simpa [Rat.neg_mul, Rat.mul_neg] using hp

-- The exact absolute-deviation potentials for constant 1/4, half-clique,
-- and the uniform reference law on [0,1/2], restricted to x in [0,1].
def refPot (x : Rat) : Rat := if x ≤ 1/2 then 2*x*x-x+1/4 else x-1/4
def constPot (x : Rat) : Rat := if x ≤ 1/4 then 1/4-x else x-1/4
def cliquePot (x : Rat) : Rat := if x ≤ 1/2 then 1/4 else x-1/4

theorem const_bound (x : Rat) : constPot x - refPot x ≤ 0 := by
  unfold constPot refPot
  split <;> split
  · have h := sq_nonneg x
    grind
  · grind
  · have h := sq_nonneg (x-1/2)
    grind
  · grind

theorem const_attains : constPot 0 - refPot 0 = 0 := by grind [refPot, constPot, cliquePot]

theorem clique_bound (x : Rat) : cliquePot x - refPot x ≤ 1/8 := by
  unfold cliquePot refPot
  split
  · have h := sq_nonneg (x-1/4)
    grind
  · grind

theorem clique_attains : cliquePot (1/4) - refPot (1/4) = 1/8 := by grind [refPot, constPot, cliquePot]

theorem c4_strict_failure : -(1/8 : Rat) + (1/2)^4 - (1/4)^4 = -17/256 := by grind [refPot, constPot, cliquePot]

theorem c4_gap_negative : -(1/8 : Rat) + (1/2)^4 - (1/4)^4 < 0 := by grind [refPot, constPot, cliquePot]

-- Interior atoms have an upward derivative jump. A differentiable
-- comparison function cannot turn this into a local maximum.
theorem atom_no_maximum (left right m : Rat)
    (hm : 0 < m) (hj : right-left=2*m) : ¬ (0 ≤ left ∧ right ≤ 0) := by grind

-- At a same-mean split on one side of x, the absolute-deviation
-- contribution stays exactly affine.
theorem split_affine_left (p a b x : Rat) :
    p*(x-a)+(1-p)*(x-b)=x-(p*a+(1-p)*b) := by grind

theorem split_affine_right (p a b x : Rat) :
    p*(a-x)+(1-p)*(b-x)=(p*a+(1-p)*b)-x := by grind

-- Algebra of the pullback of a smooth upper test along a constant-density
-- curve; the analytic comparison argument is given separately.
theorem pullback_scalar (ds dy yprime dtest grad : Rat)
    (hconst : ds+dy*yprime=0) (hchain : dtest=grad*dy) :
    -dtest*yprime=grad*ds := by grind

#print axioms const_bound
#print axioms const_attains
#print axioms clique_bound
#print axioms clique_attains
#print axioms c4_strict_failure
#print axioms c4_gap_negative
#print axioms atom_no_maximum
#print axioms split_affine_left
#print axioms split_affine_right
#print axioms pullback_scalar

end StepC010
