import Std

namespace Dense2Arithmetic

-- Componentwise maximum cuts lose exactly q odd-cycle edges. These
-- integer lemmas justify all order exclusions and the large-order pruning.
theorem evenMargin (M q : Nat) (hm : 3*q ≤ M) :
    10*((q+1)/2) ≤ 4*(M-q)+2 := by omega

theorem oddMargin (M q p : Nat) (hm : 3*q ≤ M) :
    10*((q-(p+1))/2) ≤ 4*(M-q) := by omega

theorem oddPositiveMargin (M q p : Nat) (hm : 3*q ≤ M) (hq : 0 < q) :
    8+10*((q-(p+1))/2) ≤ 4*(M-q) := by omega

theorem evenCutoff (k M q : Nat) (hk : 6 ≤ k) (hm : 3*q ≤ M) :
    5*k+10*((q+1)/2) ≤ 4*(M-q)+k*k := by
  have h := evenMargin M q hm
  have h2 : 6*k ≤ k*k := Nat.mul_le_mul_right k hk
  omega

theorem oddCutoff (k M q p : Nat) (hk : 9 ≤ k) (hm : 3*q ≤ M) :
    9*k+10*((q-(p+1))/2) ≤ 4*(M-q)+k*k := by
  have h := oddMargin M q p hm
  have h2 : 9*k ≤ k*k := Nat.mul_le_mul_right k hk
  omega

theorem orderTen (M q : Nat) (hm : 3*q ≤ M)
    (h : 4*(M-q)+25 < 25+10*((q+1)/2)) : q=1 ∧ M=3 := by omega

theorem orderSeventeen (M q p : Nat) (hm : 3*q ≤ M)
    (h : 4*(M-q)+64 < 72+10*((q-(p+1))/2)) : M≤1 := by
  by_cases hq : q=0
  · omega
  · have h2 := oddPositiveMargin M q p hm (by omega)
    omega

theorem orderFifteen (M q p : Nat) (hm : 3*q ≤ M)
    (hp : (q+p)%2=1)
    (h : 4*(M-q)+49 < 63+10*((q-(p+1))/2)) : M≤4 := by omega

-- Cut score identity for a side of size k. For even order, take a to
-- be the larger number of complement edges internal to a side.
theorem evenIdentity (k a b r : Int) :
    5*(k*(2*k-1)-(a+b+r)-(a-b)) - 9*(k*k-r) =
    k*k-5*k+4*r-10*a := by
  have h : k*(2*k) = 2*(k*k) := by
    calc
      k*(2*k) = (k*2)*k := (Int.mul_assoc _ _ _).symm
      _ = (2*k)*k := by rw [Int.mul_comm k 2]
      _ = 2*(k*k) := Int.mul_assoc _ _ _
  simp only [Int.mul_sub, Int.mul_add, Int.mul_one, h]
  omega

theorem oddIdentity (k a r : Int) :
    5*(2*k*k-(2*a+r)) - 9*(k*(k+1)-r) =
    k*k-9*k+4*r-10*a := by
  simp only [Int.mul_sub, Int.mul_add, Int.mul_assoc, Int.mul_one]
  omega

#print axioms evenMargin
#print axioms oddMargin
#print axioms oddPositiveMargin
#print axioms evenCutoff
#print axioms oddCutoff
#print axioms orderTen
#print axioms orderSeventeen
#print axioms orderFifteen
#print axioms evenIdentity
#print axioms oddIdentity
end Dense2Arithmetic
