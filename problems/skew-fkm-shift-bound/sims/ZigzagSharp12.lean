import Std
namespace ZigzagSharp12

-- Coefficient recurrence from (1+D z)(1-z)P'=(Dk-s-DNz)P.
theorem diagonal (D k s i : Int) :
    D*k-s-(D-1)*i = D*(k-i)-s+i := by grind

theorem recurrenceOffdiag (D N i : Int) :
    -D*N + D*(i-1) = -D*(N-i+1) := by grind

-- The deficit in the row-sum estimate does not depend on k.
theorem gapIdentity (N k i : Int) :
    (N-k)+(k-i+1)+1=N-i+2 := by omega

theorem reciprocalDegree (N s i : Int) :
    N-s-(N-i)=i-s := by omega

-- A rearrangement of the fixed-index scaling exponents (doubled).
theorem fixedScaling (i j : Int) :
    2*(i-j)+j+(j-1)=2*i-1 := by omega

-- Algebra for the binomial upper/lower weight comparison.
theorem shiftGap (k J i : Int) :
    (k+2*J-i+1)-k=2*J-i+1 := by omega

#print axioms diagonal
#print axioms recurrenceOffdiag
#print axioms gapIdentity
#print axioms reciprocalDegree
#print axioms fixedScaling
#print axioms shiftGap
end ZigzagSharp12
