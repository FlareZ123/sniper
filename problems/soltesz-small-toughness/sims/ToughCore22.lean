import Std

namespace ToughCore22

-- Scalar parts of the graph proof. The component identities and the
-- combinatorial reductions are proved in the accompanying manuscript.
theorem nestedWitness (p q n a b c₁ c₂ cS cT : Int)
    (h₁ : p*c₁ <= q*(n+a)) (h₂ : p*c₂ <= q*(n+b))
    (hS : p*cS = q*(n+a+b)) (hT : q*n < p*(cT+1))
    (hcount : c₁+c₂=cS+cT+1) : False := by
  have h : p*(c₁+c₂)=p*(cS+cT+1) := congrArg (p * ·) hcount
  simp only [Int.mul_add, Int.mul_one] at *
  omega

theorem peel (k n merged c c' : Int)
    (h : c=k*n) (h' : c'<=k*(n-1))
    (hr : c'=c-merged+1) (hm : merged<=k+1) :
    merged=k+1 ∧ c'=k*(n-1) := by
  simp only [Int.mul_sub, Int.mul_one] at *
  omega

theorem complementDegree (k m M r d : Int)
    (hM : M<=k*m-1) (ht : M-r+1=k*(m-1))
    (hd : r+d>=k+2) : r<=k ∧ d>=2 := by
  simp only [Int.mul_sub, Int.mul_one] at *
  omega

theorem coreFour (k r M : Int) (hk : k>=2)
    (hM : M<=4*k-1) (hS : M-r+1=3*k) (hT : r+1=2*k) : False := by omega

theorem triangleResidual (k z a b c : Int)
    (ha : z+a=3*k-1) (hb : z+b=3*k-1) (hc : z+c=3*k-1)
    (hab : z+a+b=4*k-1) (hac : z+a+c=4*k-1) (hbc : z+b+c=4*k-1) :
    a=k ∧ b=k ∧ c=k ∧ z=2*k-1 := by omega

theorem exactlyOneIsolate (k a h p : Int) (hk : k>=2)
    (hh : h<=k*a) (hp : p<=2) (ht : h+p=k*(a+1)) :
    k=2 ∧ p=2 ∧ h=k*a := by
  simp only [Int.mul_add, Int.mul_one] at *
  omega

theorem tightTriple (k x pPair pTriple : Int) (hk : k>=2)
    (hp : pPair>=1) (ht : pTriple<=2)
    (h₁ : x+pPair<=2*k) (h₂ : x+pTriple=3*k) : False := by omega

end ToughCore22
#print axioms ToughCore22.nestedWitness
#print axioms ToughCore22.peel
#print axioms ToughCore22.complementDegree
#print axioms ToughCore22.coreFour
#print axioms ToughCore22.triangleResidual
#print axioms ToughCore22.exactlyOneIsolate
#print axioms ToughCore22.tightTriple
