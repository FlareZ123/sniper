import Lean

namespace SupportBoundary109

def term (t k j : Int) := t*(t-1)+2*k*(k-1)+4*k*t-2*j

def lowerJ (t k : Int) : Int :=
  if k=4 then 6+3*t else if k=2 ∨ k=3 then 1+t else 0

theorem local_boundary (t k j : Int) (ht0 : 0<=t) (ht4 : t<=4)
    (hk0 : 0<=k) (hk4 : k<=4) (hban : t=4 → k<=1)
    (hj : lowerJ t k<=j) : 9*term t k j<=38*t+100*k := by
  have ht : t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 := by omega
  have hk : k=0 ∨ k=1 ∨ k=2 ∨ k=3 ∨ k=4 := by omega
  rcases ht with h|h|h|h|h <;> rcases hk with g|g|g|g|g <;>
    subst t <;> subst k <;> simp [lowerJ,term] at * <;> omega

theorem global_boundary (p : Int) (hp : 0<p) (h : 18*p*(p-1)<=214*p) : p<=12 := by
  by_cases h13 : 13<=p
  · have hpos : 0<p*(18*p-232) := Int.mul_pos hp (by omega)
    grind
  · omega

theorem five_cases (k q : Int) (_hk : k<=4) (hq : q<=5) (hl : k<=q)
    (hs : 13=5+k+q) : (k=3 ∧ q=5) ∨ (k=4 ∧ q=4) := by omega

#print axioms local_boundary
#print axioms global_boundary
#print axioms five_cases

end SupportBoundary109
