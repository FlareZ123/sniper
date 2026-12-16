import Std

namespace ForestChainCutsAgent4

-- The positive residue r is represented in [1,D].
theorem nonterminal_count (L D r b : Nat) (hD : 0 < D)
    (hr : r ≤ D) (hb : b * D ≤ L) :
    b ≤ (L + D - r) / D := by
  apply (Nat.le_div_iff_mul_le hD).2
  omega

theorem terminal_count (L D r b : Nat) (hD : 0 < D)
    (hr : r ≤ D) (hb : r + b * D ≤ L) :
    b + 1 ≤ (L + D - r) / D := by
  apply (Nat.le_div_iff_mul_le hD).2
  rw [Nat.add_mul, Nat.one_mul]
  omega

theorem chain_cap (J e g d : Nat) (hJ : 0 < J)
    (hg : g ≤ J + e) (hd : d + 1 ≤ g) : d ≤ e + J - 1 := by
  omega

theorem finite_hull_cap (J e g d L : Nat) (hJ : 0 < J)
    (hg : g ≤ J + e) (hd : d + 1 ≤ g) (hL : g < L) :
    d ≤ e + min (J - 1) (L - 2) := by
  have h1 : d ≤ e + J - 1 := chain_cap J e g d hJ hg hd
  have h2 : d ≤ L - 2 := by omega
  by_cases h : J - 1 ≤ L - 2
  · rw [Nat.min_eq_left h]
    omega
  · rw [Nat.min_eq_right (by omega)]
    omega

theorem primitive_threshold (l V C : Nat) (hl : 2 ≤ l)
    (hV : 1 ≤ V) (h : V * (l * (l - 1)) ≤ (l - 2) * (l - 1) + C) :
    (l - 1) * (l * (V - 1) + 2) ≤ C := by
  have h1 : l - 1 + 1 = l := by omega
  have h2 : l - 2 + 2 = l := by omega
  have h3 : V - 1 + 1 = V := by omega
  have he : (l - 1) * (l * (V - 1) + 2) + (l - 2) * (l - 1) = V * (l * (l - 1)) := by
    calc
      _ = (l - 1) * ((l * (V - 1) + 2) + (l - 2)) := by
        rw [Nat.mul_comm (l - 2) (l - 1)]
        simp only [Nat.mul_add]
      _ = (l - 1) * (l * (V - 1) + l) := by
        congr 1
        omega
      _ = (l - 1) * (l * V) := by
        congr 1
        calc
          _ = l * ((V - 1) + 1) := by rw [Nat.mul_add, Nat.mul_one]
          _ = l * V := by rw [h3]
      _ = V * (l * (l - 1)) := by
        rw [Nat.mul_comm (l - 1) (l * V)]
        rw [Nat.mul_comm l V, Nat.mul_assoc]
  omega

end ForestChainCutsAgent4

#print axioms ForestChainCutsAgent4.nonterminal_count
#print axioms ForestChainCutsAgent4.terminal_count
#print axioms ForestChainCutsAgent4.chain_cap
#print axioms ForestChainCutsAgent4.finite_hull_cap
#print axioms ForestChainCutsAgent4.primitive_threshold
