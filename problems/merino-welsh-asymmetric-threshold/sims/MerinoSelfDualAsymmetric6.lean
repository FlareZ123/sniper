import Std

set_option maxHeartbeats 0
set_option linter.unusedSimpArgs false
set_option maxRecDepth 100000

namespace MerinoSelfDualAsymmetric6

-- Exceptional rank-one and thickened circuit bound.
theorem exceptionalPower (j : Nat) (hj : 1 <= j) : j*j+3 <= 2^(j+1) := by
  induction j with
  | zero => omega
  | succ j ih =>
    by_cases h : j=0
    · subst j; decide
    · have h1 := ih (by omega)
      rw [show j+1+1=j+1+1 by rfl, Nat.pow_succ]
      have h2 : (j+1)*(j+1)+3 <= 2*(j*j+3) := by
        simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
        have h3 : 2*j <= j*j+1 := by
          cases j with
          | zero => decide
          | succ k => simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]; omega
        omega
      omega

-- Cross multiplication of the exceptional Cauchy bound.
theorem exceptionalProduct (t h : Nat) : (t*t+1)*(h*h+1) >= (1+t*h)*(1+t*h) := by
  rcases Nat.le_total t h with hh | hh
  · obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le hh
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    omega
  · obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le hh
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    omega

-- All class sizes h >= 3 pass the diagonal scalar test.
theorem diagonalPower (h : Nat) (hh : 3 <= h) : (h+1)*(h+1) <= 2^(h+1) := by
  induction h with
  | zero => omega
  | succ h ih =>
    by_cases hs : h < 3
    · have : h=2 := by omega
      subst h; decide
    · have H := ih (by omega)
      rw [Nat.pow_succ]
      have H2 : (h+1+1)*(h+1+1) <= 2*((h+1)*(h+1)) := by
        obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le (show 3<=h by omega)
        subst h
        simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
        omega
      omega

-- Exact polynomial rearrangement in the two-sum axis identity, cleared denominators.
theorem twoSumNumerator (u d1 d2 k1 k2 : Int) :
    (u+1)*d1*d2-(d1-u*k1)*(d2-u*k2) =
      u*((d1+k1)*(d2+k2)-(u+1)*k1*k2) := by
  simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.one_mul, Int.mul_one]
  simp only [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
  omega

-- The exact example lies strictly inside the naive cubic region.
-- Direct integer form: (21/5)^3 > 81*(1/2)*(9/5).
theorem exactCubicPass : 2*21^3 > 81*9*25 := by decide +kernel

-- The product lower bound for gluing a matroid to its dual.
theorem baseGlue (p q : Nat) : (p+q)*(p+q) <= 2*(p*p+q*q) := by
  rw [Nat.two_mul]
  rcases Nat.le_total p q with h | h
  · obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    omega
  · obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    omega

-- Independent integer computation of the two-axis upper bounds at (3/2,14/5).
-- For a the product denominator is 4^m; for b it is 9^r*25^m.
def chooseRow (m : Nat) : Array Nat := Id.run do
  let mut row := #[1]
  for j in [:m] do
    row := row.push (row[j]! * (m-j) / (j+1))
  return row

def finiteFieldCheck : Bool := Id.run do
  let m := 1000
  let r := 701
  let binom := chooseRow m
  let mut A := 0
  let mut B := 0
  let mut C := 0
  let mut D := 0
  for j in [:r+1] do
    A := A + binom[j]! * 2^j
    C := C + binom[j]! * 9^(r-j) * 5^j
  for j in [r:m+1] do
    B := B + binom[j]! * 5^j * 4^(m-j)
    D := D + binom[j]! * 171^j * 25^(m-j)
  return 20*250*256*A*B*C*D < 151*21*9^r*100^m*(2^r*binom[r]!)^4

#eval finiteFieldCheck

#print axioms exceptionalPower
#print axioms exceptionalProduct
#print axioms diagonalPower
#print axioms twoSumNumerator
#print axioms exactCubicPass
#print axioms baseGlue

end MerinoSelfDualAsymmetric6
