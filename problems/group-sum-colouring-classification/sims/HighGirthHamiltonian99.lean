import Std

namespace HighGirthHamiltonian99

-- A fibre bond is a matching: the symmetric-difference size of the
-- two selected endpoint fibres is a+b-2i.
theorem crossing_lower (a b i c : Nat) (ha : i ≤ a) (hb : i ≤ b)
    (hc : c + 2*i = a+b) : a ≤ b+c ∧ b ≤ a+c := by omega

theorem equal_fibres_even (a i c : Nat) (hc : c + 2*i = a+a)
    (hsmall : c ≤ 3) : c = 0 ∨ c = 2 := by omega

theorem nonconstant_coarea_one (k c : Nat) (hk : 0 < k)
    (hlo : 3*k ≤ c) (hhi : c ≤ 3) : k = 1 ∧ c = 3 := by omega

theorem singleton_from_extreme (p a b : Nat) (hp : 3 ≤ p)
    (ha : a ≤ p) (hb : b ≤ p) (he : b = 0 ∨ b = p)
    (hstep : a+1 = b ∨ b+1 = a) : a = 1 ∨ a+1 = p := by omega

theorem double_nonbacktracking (g a b : Nat) (ha : g ≤ a)
    (hb : g ≤ b) : 2*g ≤ a+b := by omega

theorem minimum_slot_cycle (g l : Nat) (hl : g ≤ l) :
    g ≤ 8*l ∧ g ≤ 8*l+1 := by omega

theorem filter_cutoff (w : Nat) (hw : 3 ≤ w) :
    8*(w+2) < 16*w+1 := by omega

-- Two equally coloured vertices have the same parity on a bipartite
-- Hamiltonian cycle, and reversing the second marked edge flips it.
theorem reverse_second_port (c : Nat) (_hc : c ≤ 1) :
    (c+1)%2 ≠ c := by omega

#print axioms crossing_lower
#print axioms equal_fibres_even
#print axioms nonconstant_coarea_one
#print axioms singleton_from_extreme
#print axioms double_nonbacktracking
#print axioms minimum_slot_cycle
#print axioms filter_cutoff
#print axioms reverse_second_port

end HighGirthHamiltonian99
