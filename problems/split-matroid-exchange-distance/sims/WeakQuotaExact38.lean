import Std

namespace WeakQuotaExact38

-- At a double-tight row, there is no third colour.
theorem double_tight_exhausts (r u v a b : Nat)
    (huv : r ≤ u + v) (ha : a = u) (hb : b = v)
    (hs : a + b ≤ r) : a + b = r ∧ u + v = r := by omega

-- Two distinct colour capacities suffice for every donor vacancy set.
theorem two_colour_cut (r q u v a b : Nat)
    (h : r ≤ u + v) (hab : a + b + q ≤ r)
    (ha : a ≤ u) (hb : b ≤ v) : q ≤ (u-a) + (v-b) := by omega

theorem truncated_two_colour_cut (q a b : Nat) (h : q ≤ a+b) :
    q ≤ min q a + min q b := by omega

-- The offending colour is unique.
theorem unique_deficiency (d p q C D : Nat) (h : p+q ≤ d)
    (hc : d ≤ C+D) : ¬ (C < p ∧ D < q) := by omega

-- A projected overfull colour implies strictly spare capacity in EVERY other colour.
theorem overflow_spare (r u v a b : Nat)
    (h : r ≤ u+v) (hs : a+b ≤ r) (ho : u < a) : b+1 ≤ v := by omega

-- A helper with slack in c has a token outside a complementary tight pair.
theorem helper_outside (r u v a b : Nat) (he : u+v=r)
    (ha : a<u) (hb : b≤v) : a+b<r := by omega

-- Moving a unit from an overfull projected donor to a slack helper costs one overflow.
theorem overflow_transfer (u a b : Nat) (ha : u<a) (hb : b<u) :
    (a-1-u) + (b+1-u) + 1 = (a-u)+(b-u) := by omega

-- If all other rows are saturated in c, global slack forces pivot slack.
theorem global_slack_pivot (u n p total : Nat)
    (hs : total = n*u+p) (ht : total < (n+1)*u) : p<u := by
  rw [Nat.add_mul, Nat.one_mul] at ht
  omega

-- Cost accounting: each helper is accompanied by a normal corrective swap.
theorem cost_budget (d delta normal helpers freeRepairs : Nat)
    (hn : normal=d) (ho : helpers+freeRepairs≤delta) : normal+helpers≤d+delta := by omega

-- Sharp global bound when the total agreement is at least one row.
theorem agreement_budget (r k W T : Nat) (hk : 1≤k)
    (h : W+T=r*k) (ht : r≤T) : W≤r*(k-1) := by
  have hmul : r*k = r*(k-1)+r := by
    have he : k=(k-1)+1 := by omega
    calc
      r*k = r*((k-1)+1) := congrArg (r*·) he
      _ = r*(k-1)+r := by rw [Nat.mul_add, Nat.mul_one]
  omega

-- Cost of the weak disjoint first-/last-exit rotations.
theorem two_stars_budget (s h : Nat) (h1 : 1≤h) (hs : h+2≤s) :
    (s-h-1)+h+1=s := by omega

theorem suffix_recursion_budget (s h cost : Nat) (h1 : 1≤h)
    (hs : h+2≤s) (hc : cost≤h+1) : (s-h-1)+cost≤s := by omega

#print axioms double_tight_exhausts
#print axioms two_colour_cut
#print axioms truncated_two_colour_cut
#print axioms unique_deficiency
#print axioms overflow_spare
#print axioms helper_outside
#print axioms overflow_transfer
#print axioms global_slack_pivot
#print axioms cost_budget
#print axioms agreement_budget
#print axioms two_stars_budget
#print axioms suffix_recursion_budget
end WeakQuotaExact38
