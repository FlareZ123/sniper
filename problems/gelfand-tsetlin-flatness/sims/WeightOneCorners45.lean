import Std.Tactic

namespace WeightOneCorners45

-- Multiplication in the two-coordinate congruence order.  The second
-- coordinate and the divided difference are integral coordinates.
theorem pair_mul (p b d u v : Int) :
    (b+p*u)*(d+p*v)-b*d = p*(b*v+d*u+p*u*v) := by grind

-- Two pairs with both coordinates divisible by p multiply into p times
-- the congruence order: the divided difference is itself divisible by p.
theorem nil_product (p b d u v : Int) :
    (p*b+p*u)*(p*d+p*v)-(p*b)*(p*d) =
      p*(p*(b*v+d*u+u*v)) := by grind

-- A difference of elementary symmetric monomials of degree >=2, each
-- involving p-multiples, is zero in the divided-difference coordinate mod p.
theorem high_weight (p a b : Int) (k : Nat) (hk : 2 <= k) :
    p^k*a - p^k*b = p*(p*(p^(k-2)*(a-b))) := by
  have h : k = (k-2)+2 := by omega
  conv => lhs; rw [h]
  rw [Int.pow_add]
  grind

-- Explicit right inverse to the path incidence map.  No division or
-- characteristic assumption: every edge vector is a consecutive difference.
def potential (v : Nat → Int) : Nat → Int
  | 0 => 0
  | i+1 => potential v i - v i

theorem potential_diff (v : Nat → Int) (i : Nat) :
    potential v i - potential v (i+1) = v i := by
  rw [potential]
  omega

-- If ordinary multiplicities are at most one, the Brauer-path relation
-- excludes adjacent active edges and all positive edge multiplicities are one.
theorem isolated (a b : Nat) (h : a+b <= 1) :
    a <= 1 ∧ b <= 1 ∧ (a>0 → b=0) ∧ (b>0 → a=0) := by omega

-- The actual compressed counts c_j = m_(j-1)+m_j, with zero boundary.
def adjacentCounts (prev : Nat) : List Nat → List Nat
  | [] => [prev]
  | a::as => (prev+a)::adjacentCounts a as

theorem count_double (prev : Nat) (ms : List Nat) :
    (adjacentCounts prev ms).sum = prev+2*ms.sum := by
  induction ms generalizing prev with
  | nil => simp [adjacentCounts]
  | cons a as ih =>
    simp [adjacentCounts, ih]
    omega

theorem component_loss (m c r : Nat) (h : c>0) (hc : c<=m) (hr : r<=2*m-c+1) :
    c-1 <= 2*m-r := by omega

theorem matching_rank (m r : Nat) (hm : m>0) (hl : m+1<=r) (hu : r<=2*m-m+1) :
    r=m+1 ∧ 2*m-r=m-1 := by omega

#print axioms pair_mul
#print axioms nil_product
#print axioms high_weight
#print axioms potential_diff
#print axioms isolated
#print axioms count_double
#print axioms component_loss
#print axioms matching_rank
end WeightOneCorners45
