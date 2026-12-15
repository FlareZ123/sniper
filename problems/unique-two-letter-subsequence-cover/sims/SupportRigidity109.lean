import Lean

namespace SupportRigidity109

-- All calculations use doubled/quadrupled pair counts, so no division issues.
def term (t k j : Int) := t*(t-1)+2*k*(k-1)+4*k*t-2*j

theorem pair_identity (t k j : Int) :
    term t k j = 2*(t+k)*(t+k-1)-t*(t-1)-2*j := by
  unfold term
  grind

theorem general_deficit (t k j T K : Int) :
    term t k j = (T-1)*t + (2*(K-1)+4*T)*k -
      (t*(T-t)+2*k*(K-k)+4*k*(T-t)+2*j) := by
  unfold term
  grind

theorem residual_dominates (d : Int) :
    d^2-3*d+3-(2*d-3)=(d-2)*(d-3) := by grind

theorem cubic_bound_coeff (d : Int) :
    2*(2*d-3)+(d-1)*(d-2)+4*(d^2-3*d+3)+
      (d-1)*(d^2-3*d+2) = d^3+d^2-6*d+6 := by grind

-- The exact local upper bounds used by the final aggregate theorem.
def lowerJ (t k : Int) : Int :=
  if k=4 then 6+3*t else if k=2 ∨ k=3 then 1+t else 0

theorem local_aggregate (t k : Int) (ht0 : 0<=t) (ht4 : t<=4)
    (hk0 : 0<=k) (hk4 : k<=4) (j : Int) (hj : lowerJ t k<=j) :
    3*term t k j <= 9*t+50*k := by
  have ht : t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 := by omega
  have hk : k=0 ∨ k=1 ∨ k=2 ∨ k=3 ∨ k=4 := by omega
  rcases ht with h|h|h|h|h <;> rcases hk with g|g|g|g|g <;>
    subst t <;> subst k <;> simp [lowerJ,term] at * <;> omega

theorem global_bound (p : Int) (hp : 0<p) (h : 6*p*(p-1)<=77*p) : p<=13 := by
  by_cases h14 : 14<=p
  · have hpos : 0 < p*(6*p-83) := Int.mul_pos hp (by omega)
    grind
  · omega

theorem exceptional_word (p t k q : Int) (hp : 14<=p) (ht : t=5)
    (hk : k<=4) (hq : q<=5) (hs : p=t+k+q) : p=14 ∧ k=4 ∧ q=5 := by omega

#print axioms pair_identity
#print axioms general_deficit
#print axioms residual_dominates
#print axioms cubic_bound_coeff
#print axioms local_aggregate
#print axioms global_bound
#print axioms exceptional_word

end SupportRigidity109
