import Lean

/-! Scalar identities underlying the rank-two completion gadgets.
The full matrix-rank and complexity arguments are in the manuscript. -/
namespace RankTwoArithmetic53

theorem pairAdd (a b c d e f : Int) (h : a+c+f=b+d+e) :
    (a-b)+(c-d)=e-f := by omega

theorem pairMul (a b c d e f : Int) (h : a*c+b*d+f=a*d+b*c+e) :
    (a-b)*(c-d)=e-f := by
  grind

theorem diagonal (d2 a b : Rat) (h : 1+d2=0) (h' : a+d2*b=0) : a=b := by
  have hd : d2 = -1 := by grind
  subst d2
  grind

theorem addGate (x y z a b : Rat) (hx : a*z=1) (hy : b*z=1)
    (h : a*x+b*y=1) : x+y=z := by
  grind

theorem mulGate (x y z a b : Rat) (hx : a*x=1) (hb : -b=1)
    (h : a*z+b*y=0) : x*y=z := by
  grind

theorem borderThreshold (m n r s : Nat) (hm : r<m) (hn : r<n) :
    let N := m+n-r-1
    N ≥ m ∧ N ≥ n ∧ (s+2*N<m+n+N ↔ s≤r) := by
  dsimp
  omega

end RankTwoArithmetic53
#print axioms RankTwoArithmetic53.pairAdd
#print axioms RankTwoArithmetic53.pairMul
#print axioms RankTwoArithmetic53.diagonal
#print axioms RankTwoArithmetic53.addGate
#print axioms RankTwoArithmetic53.mulGate
#print axioms RankTwoArithmetic53.borderThreshold
