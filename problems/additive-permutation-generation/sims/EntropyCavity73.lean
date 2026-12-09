import Std

namespace EntropyCavity73

-- The auxiliary matching has m real blocks and b dummy blocks.
theorem completion_size (k m b : Nat) (hk : 0 < k) :
    k * m + b + (k - 1) * b = k * (m + b) := by
  cases k with
  | zero => omega
  | succ k => simp only [Nat.succ_sub_one, Nat.mul_add, Nat.succ_mul]; omega

-- Fractional normalization (clearing denominators): p = b/N.
theorem dummy_degree (N b : Nat) : N * b = b * N := Nat.mul_comm _ _

-- Ordered completion count: a bijection from the b unused real vertices
-- into each of k-1 dummy pools; product of identical factorials.
theorem completion_count_step (f q : Nat) : f ^ (q + 1) = f ^ q * f := by
  rw [Nat.pow_succ]

-- Each bad pair is charged to at most k roots of each hyperedge.
theorem root_pair_budget (k m b C : Nat) :
    k * (m * C + b * C) = k * (m + b) * C := by
  simp [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]

-- A surviving v loses an incident edge f iff a selected edge meets
-- f at one other vertex (linearity and not containing v).
-- For three other vertices, summing their disjoint contributions gives
-- the sum of their degrees less three copies of the forbidden f.
theorem drift_three (a b c w : Nat) (ha : w <= a) (hb : w <= b) (hc : w <= c) :
    (a - w) + (b - w) + (c - w) = a + b + c - 3 * w := by omega

-- Exact normalization of p and t in the cleared-denominator cavity identity.
-- Here t=a/(a+b), p=b/(a+b); s=t/p^k.
theorem cavity_cleared (a b k : Nat) (hk : 0 < k) :
    b ^ k * (a + b) = b * (b ^ k + a * b ^ (k - 1)) := by
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k-1, by omega⟩
  simp only [Nat.add_sub_cancel, Nat.pow_succ]
  calc
    b ^ j * b * (a + b) = b * (b ^ j * b + a * b ^ j) := by
      rw [Nat.mul_add, Nat.mul_add]
      ac_rfl

-- In a disjoint group collection, total number of charged vertices is q*g.
theorem group_charges (q g N : Nat) (h : q * g <= N) : g * q <= N := by
  simpa [Nat.mul_comm] using h

#print axioms completion_size
#print axioms dummy_degree
#print axioms completion_count_step
#print axioms root_pair_budget
#print axioms drift_three
#print axioms cavity_cleared
#print axioms group_charges
end EntropyCavity73
