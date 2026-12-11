import Std

set_option linter.unusedVariables false
namespace PivotExact18

-- Cost of short edges inside a gap of length g. Its increment is the
-- number of possible short edges to the newly appended vertex.
def cost (k : Nat) : Nat → Nat
  | 0 => 0
  | g+1 => cost k g + min g (k-1)

theorem lower_increment (k a d : Nat) :
    cost k a + d * min a (k-1) ≤ cost k (a+d) := by
  induction d with
  | zero => simp
  | succ d ih =>
    change cost k a + (d+1)*min a (k-1) ≤ cost k (a+(d+1))
    rw [show a+(d+1) = (a+d)+1 by omega, show cost k ((a+d)+1) = cost k (a+d)+min (a+d) (k-1) by rfl, Nat.add_mul, Nat.one_mul]
    have hm : min a (k-1) ≤ min (a+d) (k-1) := by omega
    omega

theorem upper_increment (k a d : Nat) :
    cost k (a+d) ≤ cost k a + d * min (a+d) (k-1) := by
  induction d with
  | zero => simp
  | succ d ih =>
    change cost k (a+(d+1)) ≤ cost k a+(d+1)*min (a+(d+1)) (k-1)
    rw [show a+(d+1) = (a+d)+1 by omega, show cost k ((a+d)+1) = cost k (a+d)+min (a+d) (k-1) by rfl, Nat.add_mul, Nat.one_mul]
    have hm : min (a+d) (k-1) ≤ min (a+d+1) (k-1) := by omega
    have hprod := Nat.mul_le_mul_left d hm
    omega

-- Supporting-line inequality, without signed arithmetic.
theorem support (k q g : Nat) :
    cost k q + g * min q (k-1) ≤ cost k g + q * min q (k-1) := by
  by_cases h : q ≤ g
  · have hg : q+(g-q)=g := by omega
    have H := lower_increment k q (g-q)
    rw [hg] at H
    have hp : q * min q (k-1) + (g-q)*min q (k-1) = g*min q (k-1) := by
      rw [← Nat.add_mul, hg]
    omega
  · have hg : g+(q-g)=q := by omega
    have H := upper_increment k g (q-g)
    rw [hg] at H
    have hp : g * min q (k-1) + (q-g)*min q (k-1) = q*min q (k-1) := by
      rw [← Nat.add_mul, hg]
    omega

theorem sum_support (k q : Nat) (xs : List Nat) :
    xs.length * cost k q + xs.sum * min q (k-1) ≤
      (xs.map (cost k)).sum + xs.length * (q * min q (k-1)) := by
  induction xs with
  | nil => simp
  | cons g xs ih =>
    have H := support k q g
    simp only [List.length_cons, List.sum_cons, List.map_cons, Nat.succ_mul, Nat.add_mul]
    omega

-- Exact balanced-gap lower bound (equals (k-s) cost(q)+s cost(q+1)).
theorem balanced_optimal (k q s : Nat) (xs : List Nat)
    (len : xs.length = k) (tot : xs.sum = k*q+s) :
    k*cost k q + s*min q (k-1) ≤ (xs.map (cost k)).sum := by
  have H := sum_support k q xs
  rw [len, tot, Nat.add_mul, Nat.mul_assoc] at H
  omega

-- Even-k nesting reduction: the middle inner edge lies in the interior
-- and is short, so all selected inner vertices are consecutive, in
-- particular the innermost edge has length one.
theorem even_inner_adjacent (r n : Nat) (u : Nat → Nat)
    (hr : 2 ≤ r) (hn : 4*r ≤ n)
    (lo : ∀ i, i ≤ u i)
    (hi : ∀ i, i ≤ 4*r → u i + (4*r-i) ≤ n)
    (gap : ∀ i j, i ≤ j → u i + (j-i) ≤ u j)
    (shortOrBoundary : u (r+1) < r ∨ n-r < u (3*r) ∨ u (3*r)-u (r+1) < 2*r) :
    u (2*r+1) = u (2*r)+1 := by
  have h1 := lo (r+1)
  have h2 := hi (3*r) (by omega)
  have h3 := gap (r+1) (2*r) (by omega)
  have h4 := gap (2*r) (2*r+1) (by omega)
  have h5 := gap (2*r+1) (3*r) (by omega)
  omega

#print axioms balanced_optimal
#print axioms even_inner_adjacent
end PivotExact18
