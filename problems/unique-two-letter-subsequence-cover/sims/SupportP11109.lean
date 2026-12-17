import Lean

namespace SupportP11109

def term (t k j : Int) := t*(t-1)+2*k*(k-1)+4*k*t-2*j

def lowerJ (t k : Int) : Int :=
  if k=4 then 5+2*t else if k=3 then 1+t else 0

theorem local_boundary (t k j : Int) (ht0 : 0<=t) (ht3 : t<=3)
    (hk0 : 0<=k) (hk4 : k<=4) (hban : t=3 → k<=3)
    (hj : lowerJ t k<=j) : term t k j<=2*t+14*k := by
  have ht : t=0 ∨ t=1 ∨ t=2 ∨ t=3 := by omega
  have hk : k=0 ∨ k=1 ∨ k=2 ∨ k=3 ∨ k=4 := by omega
  rcases ht with h|h|h|h <;> rcases hk with g|g|g|g|g <;>
    subst t <;> subst k <;> simp [lowerJ,term] at * <;> omega

theorem local_equality (t k j : Int) (ht0 : 0<=t) (ht3 : t<=3)
    (hk0 : 0<=k) (hk4 : k<=4) (hban : t=3 → k<=3)
    (hj : lowerJ t k<=j) (he : term t k j=2*t+14*k) : k=0 ∨ k=2 := by
  have ht : t=0 ∨ t=1 ∨ t=2 ∨ t=3 := by omega
  have hk : k=0 ∨ k=1 ∨ k=2 ∨ k=3 ∨ k=4 := by omega
  rcases ht with h|h|h|h <;> rcases hk with g|g|g|g|g <;>
    subst t <;> subst k <;> simp [lowerJ,term] at * <;> omega

theorem five_cases (k q : Int) (_hk : k<=4) (hq : q<=5) (hl : k<=q)
    (hs : 11=5+k+q) : (k=1 ∧ q=5) ∨ (k=2 ∧ q=4) ∨ (k=3 ∧ q=3) := by omega

theorem six_case (k q : Int) (hq : q<=3) (hl : k<=q)
    (hs : 11=6+k+q) : k=2 ∧ q=3 := by omega

#print axioms local_boundary
#print axioms local_equality
#print axioms five_cases
#print axioms six_case

end SupportP11109
