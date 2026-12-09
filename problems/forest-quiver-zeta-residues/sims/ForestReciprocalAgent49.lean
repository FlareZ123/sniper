import Std
namespace ForestReciprocalAgent49

-- The reciprocal factor has the same root only if Q^2=1.
theorem distinctReciprocal (Q z : Int) (hQ : 2 <= Q)
    (hf : Q*z = 1) (hg : z = Q) : False := by
  subst z
  have h := Int.mul_le_mul_of_nonneg_left hQ (by omega : 0 <= Q)
  omega

-- Clearing the denominator in the cyclotomic valuation bound makes
-- the strict integral step completely explicit. L = ell^v, B = V.
theorem doubledOrder (ell L B u : Int)
    (he : 2 <= ell) (_hL : 0 < L) (_hB : 0 <= B)
    (hv : (ell-1)*(2*L*B) <= (ell-1)*u-1) : 2*L*B+1 <= u := by
  by_cases h : 2*L*B+1 <= u
  · exact h
  · have hu : u <= 2*L*B := by omega
    have hm := Int.mul_le_mul_of_nonneg_left hu (by omega : 0 <= ell-1)
    omega

-- Hull bound after requiring both reciprocal factors.
theorem doubledHull (ell L B C : Int)
    (h : 2*B*L*ell*(ell-1) <= (ell-2)*(ell-1)+C) :
    (ell-1)*(2*B*L*ell-(ell-2)) <= C := by grind

-- Rank two, gcd(m,f)=1, prime 2. A=v_2(q-1), B=v_2(q+1).
-- For odd q one of A,B is 1, the other at least 2.
theorem twoAdicProduct (A B u : Nat)
    (_hA : 1 <= A) (_hB : 1 <= B) (hmin : A=1 ∨ B=1)
    (h1 : 2*A+1 <= u) (h2 : 4*B+1 <= u) :
    2*(A+B)+1 <= u+2 := by omega

theorem primitiveCore (ell V C : Nat) (_he : 2 <= ell) (hV : 1 <= V)
    (h : (ell-1)*(ell*(2*V-1)+2) <= C) :
    (ell-1)*(ell+2) <= C := by
  have h1 : 1 <= 2*V-1 := by omega
  have hm := Nat.mul_le_mul_left ell h1
  have ha : ell+2 <= ell*(2*V-1)+2 := by omega
  exact Nat.le_trans (Nat.mul_le_mul_left (ell-1) ha) h

end ForestReciprocalAgent49
#print axioms ForestReciprocalAgent49.distinctReciprocal
#print axioms ForestReciprocalAgent49.doubledOrder
#print axioms ForestReciprocalAgent49.doubledHull
#print axioms ForestReciprocalAgent49.twoAdicProduct
#print axioms ForestReciprocalAgent49.primitiveCore
