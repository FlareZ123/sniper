import Std

namespace UnitBridge42

-- The exact scalar bilinear energy expansion over one unordered parity edge.
theorem edge_energy (a b c d : Int) :
    a * (c-d) + b * (d-c) = (a-b) * (c-d) := by
  simp [Int.mul_sub, Int.mul_comm]
  omega

theorem ordered_energy (a b c d : Int)
    (h : (a <= b ∧ c <= d) ∨ (b <= a ∧ d <= c)) :
    0 <= (a-b) * (c-d) := by
  rcases h with h | h
  · have h1 : a-b <= 0 := by omega
    have h2 : c-d <= 0 := by omega
    exact Int.mul_nonneg_of_nonpos_of_nonpos h1 h2
  · exact Int.mul_nonneg (by omega) (by omega)

theorem energy_growth (a b c d : Nat) (hab : a <= b) (hcd : c <= d) :
    a*c <= b*d := Nat.mul_le_mul hab hcd

-- The two-step target-path matrix has diagonal degree and one edge at
-- distance two. The row correction on the boundary parity is exact.
theorem boundary_parity_row (diagonal neighbours : Int)
    (h : diagonal = neighbours) :
    2*diagonal - (diagonal+neighbours) = 0 := by omega

theorem full_width_row (boundary depthOne : Int) :
    4 - (4 - 2*boundary - depthOne) = 2*boundary + depthOne := by omega

-- The adjacent-gradient recurrence on the two half-intervals.
theorem even_to_odd_last (oldPrev oldLast newPrev : Int)
    (hp : oldPrev <= newPrev) (hn : 0 <= oldLast) :
    oldPrev-oldLast <= newPrev := by omega

theorem odd_to_even_last (oldPrev newPrev newLast : Int)
    (hp : oldPrev <= newPrev) (hn : 0 <= newLast) :
    oldPrev <= newPrev+newLast := by omega

theorem adjacent_gradient_induction (m : Nat) (hm : 1 <= m)
    (a b a' b' : Nat → Int)
    (oldNonneg : 0 <= a m)
    (order : ∀ i, i <= m → a i <= b i)
    (leftA : a' 0 = a 0 + a 1) (leftB : b' 0 = b 0 + b 1)
    (midA : ∀ i, 0 < i → i < m → a' i = a (i-1) + a (i+1))
    (midB : ∀ i, 0 < i → i < m → b' i = b (i-1) + b (i+1))
    (lastA : a' m = a (m-1) - a m) (lastB : b' m = b (m-1)) :
    ∀ i, i <= m → a' i <= b' i := by
  intro i hi
  by_cases h0 : i = 0
  · subst i
    rw [leftA,leftB]
    exact Int.add_le_add (order 0 (by omega)) (order 1 hm)
  by_cases hlast : i = m
  · subst i
    rw [lastA,lastB]
    exact even_to_odd_last _ _ _ (order (m-1) (by omega)) oldNonneg
  · rw [midA i (by omega) (by omega),midB i (by omega) (by omega)]
    exact Int.add_le_add (order (i-1) (by omega)) (order (i+1) (by omega))

theorem adjacent_gradient_induction_other (m : Nat) (hm : 1 <= m)
    (a b a' b' : Nat → Int)
    (newNonneg : 0 <= b (m+1))
    (order : ∀ i, i <= m → a i <= b i)
    (leftA : a' 0 = a 0 + a 1) (leftB : b' 0 = b 0 + b 1)
    (midA : ∀ i, 0 < i → i < m → a' i = a (i-1) + a (i+1))
    (midB : ∀ i, 0 < i → i < m → b' i = b (i-1) + b (i+1))
    (lastA : a' m = a (m-1)) (lastB : b' m = b (m-1) + b (m+1)) :
    ∀ i, i <= m → a' i <= b' i := by
  intro i hi
  by_cases h0 : i = 0
  · subst i
    rw [leftA,leftB]
    exact Int.add_le_add (order 0 (by omega)) (order 1 hm)
  by_cases hlast : i = m
  · subst i
    rw [lastA,lastB]
    exact odd_to_even_last _ _ _ (order (m-1) (by omega)) newNonneg
  · rw [midA i (by omega) (by omega),midB i (by omega) (by omega)]
    exact Int.add_le_add (order (i-1) (by omega)) (order (i+1) (by omega))

-- Bilinear cone expansion: once the three cross terms are nonnegative,
-- expansion of both vectors cannot decrease the form.
theorem cone_expansion (base x y z : Int) (hx : 0 <= x) (hy : 0 <= y)
    (hz : 0 <= z) : base <= base+x+y+z := by omega

theorem adjacent_width (old mid new : Int) (h1 : old <= mid) (h2 : mid <= new) :
    0 <= new-old := by omega

#print axioms edge_energy
#print axioms ordered_energy
#print axioms energy_growth
#print axioms boundary_parity_row
#print axioms full_width_row
#print axioms even_to_odd_last
#print axioms odd_to_even_last
#print axioms adjacent_gradient_induction
#print axioms adjacent_gradient_induction_other
#print axioms cone_expansion
#print axioms adjacent_width
end UnitBridge42
