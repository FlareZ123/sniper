import Std
namespace PerimeterCount40

def countPair (m d : Int) : Int := 2*(m+d)^2+2*(m-d)^2

theorem pairIncrease (m d : Int) : countPair m d = 4*m^2 + 4*d^2 := by
  unfold countPair
  grind [Int.pow_succ]

theorem singletonDecrease (m : Int) : 2*m^2-2*(m-1)^2=4*m-2 := by
  grind [Int.pow_succ]

theorem singletonResidue (m : Int) : (2*m^2-2*(m-1)^2)%4=2 := by
  rw [singletonDecrease]
  omega

theorem correctedDivisible (r m : Int) (h : r%4=2) :
  (r+2*m^2-2*(m-1)^2)%4=0 := by
  have h' := singletonDecrease m
  omega

theorem pairPositive (m d : Int) (hm : 0 < m) (hd : 0 <= d) (hlt : d < m) :
  0 < m+d ∧ 0 < m-d := by omega

theorem fourPairs (m a b c d r : Int) (h : r=4*(a^2+b^2+c^2+d^2)) :
  countPair m a+countPair m b+countPair m c+countPair m d = 16*m^2+r := by
  rw [pairIncrease,pairIncrease,pairIncrease,pairIncrease,h]
  omega

theorem exactTotal (n base m a b c d : Int)
  (h : n-base=4*(a^2+b^2+c^2+d^2)) :
  base-16*m^2+countPair m a+countPair m b+countPair m c+countPair m d=n := by
  have hp := fourPairs m a b c d (n-base) h
  omega

#print axioms pairIncrease
#print axioms singletonDecrease
#print axioms singletonResidue
#print axioms correctedDivisible
#print axioms pairPositive
#print axioms fourPairs
#print axioms exactTotal
end PerimeterCount40
