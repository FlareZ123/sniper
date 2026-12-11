import Init
import Std.Tactic

namespace QuotientSpike83

-- The two ballot factors are exactly the same once their indices are doubled.
theorem doubled_ballot (g j : Nat) (_hj : 2*j <= g-1) :
    2*g-2-4*j = 2*(g-1-2*j) ∧
    2*g-2-2*j = 2*(g-1-j) := by omega

-- The weak-profile spike identity cannot hold if the two ballot differences
-- have A < B, because the active-minus-even correction has size <= p*A.
theorem spike_gap (p h A B : Nat) (hp : 0 < p) (hh : 1 <= h)
    (hAB : A < B) : p*A < p*h*B := by
  have h1 : p*A < p*B := Nat.mul_lt_mul_of_pos_left hAB hp
  have h2 : p*B <= (p*h)*B := Nat.mul_le_mul_right B (by simpa using Nat.mul_le_mul_left p hh)
  exact Nat.lt_of_lt_of_le h1 h2

-- In the first two active quotient bands the outside-target equality is
-- 2D(2g-1) = s(b+1), but its positive RHS is strictly too small.
theorem outside_low (g b s D : Nat) (hg : 2 <= g)
    (hb : b+1 < g) (hs : 1 <= s ∧ s <= 2) :
    2*D*(2*g-1) ≠ s*(b+1) := by
  intro h
  have hr : 0 < s*(b+1) := Nat.mul_pos (by omega) (by omega)
  have hs' : s*(b+1) <= 2*(b+1) := Nat.mul_le_mul_right _ hs.2
  have hD : 1 <= D := by
    cases D with
    | zero => simp at h; omega
    | succ D => omega
  have hl : 2*(2*g-1) <= 2*D*(2*g-1) := by
    apply Nat.mul_le_mul_right
    omega
  omega

#print axioms doubled_ballot
#print axioms spike_gap
#print axioms outside_low
end QuotientSpike83
