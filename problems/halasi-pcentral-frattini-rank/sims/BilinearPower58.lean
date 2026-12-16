import Std

namespace BilinearPower58

def countTrue : List Bool → Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + countTrue bs

-- The truncated elementary-symmetric sum over F_2, evaluated on difference bits.
def truncSum : Nat → List Bool → Bool
  | _, [] => true
  | 0, _ :: bs => truncSum 0 bs
  | k+1, b :: bs => Bool.xor (truncSum (k+1) bs) (b && truncSum k bs)

theorem trunc_zero (bs : List Bool) : truncSum 0 bs = true := by
  induction bs with
  | nil => rfl
  | cons b bs ih => simpa [truncSum] using ih

-- If the budget covers the support, the sum is the parity of all subsets.
theorem trunc_full (bs : List Bool) (k : Nat) (h : countTrue bs ≤ k) :
    truncSum k bs = (countTrue bs == 0) := by
  induction bs generalizing k with
  | nil => rfl
  | cons b bs ih =>
    cases b with
    | false =>
      simp [countTrue] at h ⊢
      cases k with
      | zero => simpa [truncSum] using ih 0 h
      | succ k => simpa [truncSum] using ih (k+1) h
    | true =>
      simp [countTrue] at h ⊢
      cases k with
      | zero => omega
      | succ k =>
        have h1 : countTrue bs ≤ k := by omega
        have h2 : countTrue bs ≤ k+1 := by omega
        rw [truncSum, ih (k+1) h2, ih k h1]
        simp

-- For any monomial with total degree at most k, one side has degree at most k/2.
theorem degree_split (a b k : Nat) (h : a+b ≤ k) :
    a ≤ k/2 ∨ b ≤ k/2 := by omega

theorem degree_split_other (a b k : Nat) (h : a+b ≤ k) (ha : ¬ a ≤ k/2) :
    b ≤ k/2 := by omega

-- Each coordinate of a shared unordered binary pattern is either a fixed bit
-- or an unequal pair. On the unequal positions the right bit is !left.
def leftBit (fixed : Option Bool) (x : Bool) : Bool := fixed.getD x
def rightBit (fixed : Option Bool) (y : Bool) : Bool := fixed.getD (!y)

theorem local_cross (fixed : Option Bool) (x y : Bool) :
    (leftBit fixed x == rightBit fixed y) =
      (match fixed with | some _ => true | none => Bool.xor x y) := by
  cases fixed with
  | none => cases x <;> cases y <;> rfl
  | some b => cases b <;> cases x <;> cases y <;> rfl

-- The coefficient of the group operator product is the scalar pairing.
-- Over F_2 the factorization uses xor-sums and AND-products.
theorem distrib (a b c : Bool) :
    (a && Bool.xor b c) = Bool.xor (a && b) (a && c) := by
  cases a <;> cases b <;> cases c <;> rfl

set_option exponentiation.threshold 512 in
theorem middle_bound_integer : 17^272 < 2^255 * 6^96 * 11^176 := by decide

theorem hole_bound_integer : 17^136 < 2^119 * 5^40 * 12^96 := by decide

theorem dimension_budget (n m h N B : Nat)
    (hn : n = 2*N+m+3*h) (hm : m ≤ 2*B) (hh : h ≤ B) (hN : N ≤ B) :
    n ≤ 7*B := by omega

#print axioms trunc_zero
#print axioms trunc_full
#print axioms degree_split
#print axioms degree_split_other
#print axioms local_cross
#print axioms distrib
#print axioms middle_bound_integer
#print axioms hole_bound_integer
#print axioms dimension_budget

end BilinearPower58
