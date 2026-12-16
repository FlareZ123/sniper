import Std
namespace DeficitTwo42

-- The depth-one product charging argument: at most one bad prefix for each good prefix.
theorem chargeDepthOne (bad good v : Nat) (h : bad ≤ good) :
    (bad+good)*v ≤ 2*(good*v) := by
  have h' := Nat.mul_le_mul_right v h
  rw [Nat.add_mul, Nat.two_mul]
  omega

-- P,Q >= 1: the adjacent-terminal complete-bipartite core.
theorem adjacentProduct (P Q : Int) (hp : 1 ≤ P) (hq : 1 ≤ Q) :
    P+Q-1 ≤ P*Q := by
  have h := Int.mul_nonneg (show 0 ≤ P-1 by omega) (show 0 ≤ Q-1 by omega)
  simp only [Int.sub_mul, Int.mul_sub, Int.one_mul, Int.mul_one] at h
  omega

-- P,Q >= 2: the missing-terminal-edge core.
theorem missingProduct (P Q : Int) (hp : 2 ≤ P) (hq : 2 ≤ Q) :
    P+Q ≤ P*Q := by
  have h := Int.mul_le_mul_of_nonneg_left (show 1 ≤ Q-1 by omega) (show 0 ≤ P-1 by omega)
  simp only [Int.sub_mul, Int.mul_sub, Int.one_mul, Int.mul_one] at h
  omega

-- S=4P+Q-2, and the geometric/Fibonacci tail coefficient alpha >= 3/2.
theorem sameSideLarge (P Q x y : Int) (hq : 2 ≤ Q) (hx : 0 ≤ x) (hxy : x ≤ y) :
    2*((4*P+2*Q-4)*x+(6*P-4)*y) ≤
      2*(4*P+Q-2)*x+3*(4*P+Q-2)*y := by
  have h := Int.mul_le_mul_of_nonneg_left hxy (show 0 ≤ Q-2 by omega)
  have hq' := Int.mul_nonneg (show 0 ≤ Q+6 by omega) (show 0 ≤ y by omega)
  simp only [Int.sub_mul, Int.add_mul, Int.mul_sub, Int.mul_add, Int.mul_assoc] at h hq' ⊢
  omega

-- The finite list is exactly m>=3,q>=2,m+q-1<=7.
-- Each row supplies numerator a,b and common denominator d for alpha,beta.
def checkRow (m q a b d : Nat) : Bool :=
  let P := 2^(m-2); let Q := 2^q; let S := 4*P+Q-2
  decide (S*a ≥ d*(6*P-4) ∧ S*(a+b) ≥ d*(6*P+Q-6))

theorem sameSideFinite :
    ([(3,2,8,3,8),
      (3,3,19,8,16),(4,2,19,8,16),
      (3,4,43,19,32),(4,3,43,19,32),(5,2,43,19,32),
      (3,5,94,43,64),(4,4,94,43,64),(5,3,94,43,64),(6,2,94,43,64)] :
      List (Nat × Nat × Nat × Nat × Nat)).all
      (fun (m,q,a,b,d) => checkRow m q a b d) = true := by decide

-- alpha_8 = 201/128 > 3/2.
theorem fibonacciAlpha8 : 2*(64+32+32+24+20+16+13) ≥ 3*128 := by decide

-- Endpoint check of the affine function in x/y, avoiding any division.
theorem endpointInterpolation (a b c d x y : Int)
    (h0 : 0 ≤ a-c) (h1 : 0 ≤ a+b-c-d)
    (hx : 0 ≤ x) (hxy : x ≤ y) :
    c*y+d*x ≤ a*y+b*x := by
  have h := Int.mul_nonneg h0 (show 0 ≤ y-x by omega)
  have h' := Int.mul_nonneg h1 hx
  simp only [Int.sub_mul, Int.mul_sub, Int.add_mul] at h h'
  omega

-- Finitary induction step for the boundary-count recurrence.
theorem fibLowerStep (a b c x y F G H : Int)
    (ha : F*y+G*x ≤ a) (hb : G*y+H*x ≤ b) (hc : a+b ≤ c) :
    (F+G)*y+(G+H)*x ≤ c := by
  simp only [Int.add_mul]
  omega

#print axioms chargeDepthOne
#print axioms adjacentProduct
#print axioms missingProduct
#print axioms sameSideLarge
#print axioms sameSideFinite
#print axioms fibonacciAlpha8
#print axioms endpointInterpolation
#print axioms fibLowerStep
end DeficitTwo42
