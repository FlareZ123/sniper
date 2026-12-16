import Std

namespace MatchingBlock58

-- A literal perfect matching has no repeated complementary pair-sums.
theorem pairSumUnique (A B C : Nat → Int) (hA : ∀ i j, A i = A j → i=j)
    (hzero : ∀ i, A i+B i+C i=0) (i j : Nat)
    (h : B i+C i=B j+C j) : i=j := by
  apply hA
  have hi := hzero i
  have hj := hzero j
  omega

theorem rawLoopUnique (A B C : Nat → Int) (hA : ∀ i j, A i = A j → i=j)
    (hzero : ∀ i, A i+B i+C i=0) (a : Int) (i j : Nat)
    (hi : a+B i+C i=0) (hj : a+B j+C j=0) : i=j := by
  apply hA
  have hzi := hzero i
  have hzj := hzero j
  omega

theorem blockThirdUnique (C : Nat → Int) (hC : ∀ i j, C i=C j → i=j)
    (a b : Int) (i j : Nat) (hi : a+b+C i=0) (hj : a+b+C j=0) : i=j := by
  apply hC
  omega

theorem blockSecondUnique (B : Nat → Int) (hB : ∀ i j, B i=B j → i=j)
    (a c : Int) (i j : Nat) (hi : a+B i+c=0) (hj : a+B j+c=0) : i=j := by
  apply hB
  omega

theorem rawLabelMatching (A B C : Nat → Int) (hzero : ∀ i, A i+B i+C i=0)
    (a : Int) (i : Nat) (h : a+B i+C i=0) : a=A i := by
  have hi := hzero i
  omega

theorem blockDegreeBound (L q n : Nat) (h : L+2 <= q) (h' : 3*q<=n) :
    L+2+3*q<=2*n := by omega

#print axioms pairSumUnique
#print axioms rawLoopUnique
#print axioms blockThirdUnique
#print axioms blockSecondUnique
#print axioms rawLabelMatching
#print axioms blockDegreeBound

end MatchingBlock58
