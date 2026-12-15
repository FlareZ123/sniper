import Lean

/- Supporting arithmetic and exceptional-mask shape checks. The C++ certificate
   enumerates the 27-stratum covers; the Fourier and parity argument is analytic. -/
namespace ThreePrimeSquares130

def coord (i : Nat) : Nat × Nat × Nat := (i/9,i/3%3,i%3)
def support (m : Nat) : List (Nat × Nat × Nat) :=
  ((List.range 27).filter fun i => m.testBit i).map coord

def pureWithoutMean (v : Nat × Nat × Nat) : Bool :=
  (v.2.2 == 0 || (v.1 == 0 && v.2.1 == 0)) && v != (0,0,0)

def oddShape (m : Nat) : Bool :=
  (List.range 27).all fun i => m.testBit i == pureWithoutMean (coord i)

theorem odd_exception : oddShape 19173966 = true := by decide

-- All nontrivial third-axis levels appear at precisely one parity, and one
-- of the two x-only mean parities is missing. No other mixing is permitted.
def evenShape (m : Nat) : Bool :=
  ((List.range 27).all fun i =>
    let (a,b,c) := coord i
    if m.testBit i && c != 0 then b == 0 && a <= 1 else true) &&
  (m.testBit 1 != m.testBit 10) &&
  (m.testBit 2 != m.testBit 11) &&
  (m.testBit 0 != m.testBit 9)

theorem even_exception_1 : evenShape 19176010 = true := by decide
theorem even_exception_2 : evenShape 19173966 = true := by decide
theorem even_exception_3 : evenShape 19176521 = true := by decide
theorem even_exception_4 : evenShape 19174477 = true := by decide

theorem gap_positive (p r : Nat) (hp : 3 <= p) (hr : 7 <= r) :
    2 < (p-2)*(r-2) := by
  have h := Nat.mul_le_mul (by omega : 1 <= p-2) (by omega : 5 <= r-2)
  omega

theorem extra_mixed_gap (p r : Nat) (hp : 3 <= p) (hr : 7 <= r) :
    (p-2)*(r-2)-2 <= (p-1)*(r-1)-1 := by
  have h := Nat.mul_le_mul (by omega : p-2 <= p-1) (by omega : r-2 <= r-1)
  have hpos := gap_positive p r hp hr
  omega

-- A nonzero fixed endpoint of a product-zero pair at z=0 forces the
-- opposite mean uniquely if the product of means is fixed.
theorem fixed_pair_sum (a b h d : Int)
    (hprod : a*b = d) (hzero : (a+h)*(b+h) = 0) :
    (a = -h ∧ (-h)*b = d) ∨ (b = -h ∧ a*(-h) = d) := by
  rcases Int.mul_eq_zero.mp hzero with ha | hb
  · have he : a = -h := by omega
    exact Or.inl ⟨he, by rw [← he]; exact hprod⟩
  · have he : b = -h := by omega
    exact Or.inr ⟨he, by rw [← he]; exact hprod⟩

theorem no_mean_cancel (m n c : Int)
    (hm : -c < m ∧ m < c) (hn : c <= n ∨ n <= -c) :
    m+n ≠ 0 ∧ m-n ≠ 0 := by omega

#print axioms odd_exception
#print axioms even_exception_1
#print axioms even_exception_2
#print axioms even_exception_3
#print axioms even_exception_4
#print axioms gap_positive
#print axioms extra_mixed_gap
#print axioms fixed_pair_sum
#print axioms no_mean_cancel
end ThreePrimeSquares130
