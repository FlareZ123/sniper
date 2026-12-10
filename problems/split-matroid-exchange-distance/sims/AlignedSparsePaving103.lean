import Std

namespace Aligned103

-- In a high-discrepancy instance the number of repeated memberships is
-- strictly smaller than rank. Therefore two rows cannot each have <=2
-- unique memberships (rank at least four).
theorem one_low_unique (r a b total : Nat) (hr : 4 ≤ r)
    (ha : r ≤ a+2) (hb : r ≤ b+2)
    (hs : a+b ≤ total) (ht : total < r) : False := by omega

theorem high_discrepancy (r k W agreements repeated : Nat)
    (hk : k ≥ 1) (hpart : W+agreements = r*k)
    (hW : r*(k-1) < W) (hR : repeated ≤ agreements) : repeated < r := by
  have h : k = (k-1)+1 := by omega
  have hmul : r*k = r*(k-1)+r := by
    calc
      r*k = r*((k-1)+1) := congrArg (r*·) h
      _ = r*(k-1)+r := by rw [Nat.mul_add, Nat.mul_one]
  omega

-- Costs of splitting a cycle by an adjacent or a distance-two cut.
theorem adjacent_budget (s c : Nat) (hs : s ≥ 2) (hc : c ≤ s-1) : 1+c ≤ s := by omega

theorem distance_two_budget (s c : Nat) (hs : s ≥ 4) (hc : c ≤ s-2) : 1+1+c ≤ s := by omega

theorem cross_split_budget (s t u c d : Nat) (h : t+u=s)
    (hc : c ≤ t) (hd : d ≤ u) : c+d ≤ s := by omega

-- If a two-slot row has both crossed replacements forbidden and no
-- adjacent safe cut, each slot is exactly two ahead of the other modulo s.
-- At s>=5 this is impossible; the arithmetic is stated in residue form.
theorem double_cycle_exclusion (s p q : Nat) (hs : s ≥ 5)
    (hp : p < s) (hq : q < s)
    (h1 : q = p+2 ∨ q+s=p+2)
    (h2 : p = q+2 ∨ p+s=q+2) : False := by
  rcases h1 with h1|h1 <;> rcases h2 with h2|h2 <;> omega

end Aligned103
#print axioms Aligned103.one_low_unique
#print axioms Aligned103.high_discrepancy
#print axioms Aligned103.adjacent_budget
#print axioms Aligned103.distance_two_budget
#print axioms Aligned103.cross_split_budget
#print axioms Aligned103.double_cycle_exclusion
