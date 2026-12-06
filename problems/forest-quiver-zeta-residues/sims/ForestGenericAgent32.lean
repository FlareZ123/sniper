import Std

namespace ForestGenericAgent32

-- The integer coefficient of a cut is recovered by the corresponding edge
-- difference.  This isolates the algebraic step from the graph-theoretic
-- proof that the cut indicators have these differences.
theorem cut_sum_not_constant (g : Int) (c : Nat → Int) (s : Nat → Int)
    (i j : Nat) (hg : g ≠ 0) (hc : c i ≠ 0)
    (hd : s i - s j = c i) : g * s i ≠ g * s j := by
  intro h
  have hz : g * (s i - s j) = 0 := by
    rw [Int.mul_sub, h, Int.sub_self]
  rw [hd] at hz
  exact (Int.mul_eq_zero.mp hz).elim hg hc

-- A proper homogeneous hyperplane intersects an integer composition slice
-- in at most one pair after the other coordinates have been fixed.
theorem composition_pair_unique (a b x y u v : Int)
    (hab : a ≠ b) (h1 : x + y = u + v)
    (h2 : a*x + b*y = a*u + b*v) : x = u ∧ y = v := by
  have hxy : y - v = -(x-u) := by omega
  have hh : a*(x-u) + b*(y-v) = 0 := by
    rw [Int.mul_sub, Int.mul_sub]
    omega
  rw [hxy, Int.mul_neg] at hh
  have hz : (a-b)*(x-u) = 0 := by
    rw [Int.sub_mul]
    omega
  have hx : x-u = 0 := (Int.mul_eq_zero.mp hz).resolve_left (by omega)
  omega

-- Exponent-zero residue isolation.
theorem constant_residue_isolation (d k : Nat) (_hd : 0 < d)
    (h : ¬ d ∣ k) : k % d ≠ 0 := by
  exact fun hz => h (Nat.dvd_of_mod_eq_zero hz)

-- Primitive-prime hull inequality without rational division.
theorem primitive_hull_arithmetic (l C B : Nat)
    (hl : 2 ≤ l) (hB : 1 ≤ B)
    (h : B*l*(l-1) ≤ (l-2)*(l-1)+C) : 2*(l-1) ≤ C := by
  have hb : l*(l-1) ≤ B*l*(l-1) := by
    calc
      l*(l-1) = 1*l*(l-1) := by simp
      _ ≤ B*l*(l-1) := Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ hB)
  have he : l*(l-1) = (l-2)*(l-1)+2*(l-1) := by
    rw [← Nat.add_mul]
    congr 1
    omega
  omega

end ForestGenericAgent32
