import Std

namespace DavenportB

-- The four sign patterns are precisely the characters of the two-bit row index.
theorem tetrahedron_bounds (a b c k : Int)
    (h1 : -k <= a+b+c) (h2 : -k <= a-b-c)
    (h3 : -k <= -a+b-c) (h4 : -k <= -a-b+c) :
    -k <= a ∧ a <= k ∧ -k <= b ∧ b <= k ∧ -k <= c ∧ c <= k := by
  omega

-- Integral inverse Walsh transform with even row sum and all contrasts zero.
theorem even_row_multiple_four (r x0 x1 x2 x3 : Int)
    (hs : r=x0+x1+x2+x3)
    (ha : x0+x1-x2-x3=0) (hb : x0-x1+x2-x3=0)
    (hc : x0-x1-x2+x3=0) : ∃ t : Int, r=4*t := by
  exact ⟨x0, by omega⟩

-- If the sum of an even row is 0 and all three Walsh contrasts are bounded
-- by 1, all four coordinates are zero. Parity is automatic from the formulas.
theorem zero_row (x0 x1 x2 x3 : Int)
    (hs : x0+x1+x2+x3=0)
    (ha : -1 <= x0+x1-x2-x3 ∧ x0+x1-x2-x3 <= 1)
    (hb : -1 <= x0-x1+x2-x3 ∧ x0-x1+x2-x3 <= 1)
    (hc : -1 <= x0-x1-x2+x3 ∧ x0-x1-x2+x3 <= 1) :
    x0=0 ∧ x1=0 ∧ x2=0 ∧ x3=0 := by omega
theorem bounded_row_sum (x0 x1 x2 x3 : Int)
    (hs : 0 <= x0+x1+x2+x3 ∧ x0+x1+x2+x3 <= 3)
    (ha : -1 <= x0+x1-x2-x3 ∧ x0+x1-x2-x3 <= 1)
    (hb : -1 <= x0-x1+x2-x3 ∧ x0-x1+x2-x3 <= 1)
    (hc : -1 <= x0-x1-x2+x3 ∧ x0-x1-x2+x3 <= 1) :
    x0+x1+x2+x3 ≠ 2 ∧
    (0 <= x0 ∧ x0 <= 1) ∧ (0 <= x1 ∧ x1 <= 1) ∧
    (0 <= x2 ∧ x2 <= 1) ∧ (0 <= x3 ∧ x3 <= 1) := by omega

theorem row_sum_patterns (r s t : Int) (hr : 0 <= r) (hs : 0 <= s)
    (ht : 0 <= t) (h : r+s+t=3) (nr : r≠2) (ns : s≠2) (nt : t≠2) :
    (r=3 ∧ s=0 ∧ t=0) ∨ (r=0 ∧ s=3 ∧ t=0) ∨
    (r=0 ∧ s=0 ∧ t=3) ∨ (r=1 ∧ s=1 ∧ t=1) := by omega

-- For singleton rows, the four strict dual inequalities exclude an odd
-- number of negative contrasts.
theorem singleton_sign_product (a b c : Int)
    (ha : a=1 ∨ a= -1) (hb : b=1 ∨ b= -1) (hc : c=1 ∨ c= -1)
    (h1 : -1 <= a+b+c) (h2 : -1 <= a-b-c)
    (h3 : -1 <= -a+b-c) (h4 : -1 <= -a-b+c) : a*b*c=1 := by
  rcases ha with ha|ha <;> rcases hb with hb|hb <;> rcases hc with hc|hc <;>
    subst a <;> subst b <;> subst c <;> first | decide | omega

-- If a nonsaturating collinear block has t terms and r disjoint unequal
-- pairs, the subset-sum lower bound 1+t+r < p implies the line budget.
theorem line_budget (p t r : Nat) (h : 1+t+r < p) : t+r <= p-2 := by omega

theorem near_saturated_line (p t r : Nat) (hp : 5 <= p)
    (ht : p-2 <= t) (hr : 1 <= r) : p <= 1+t+r := by omega

#print axioms tetrahedron_bounds
#print axioms even_row_multiple_four
#print axioms zero_row
#print axioms bounded_row_sum
#print axioms row_sum_patterns
#print axioms singleton_sign_product
#print axioms line_budget
#print axioms near_saturated_line

end DavenportB
