import Std.Tactic

set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- All prime-to-13 old odd parts are divisors of 5*7*73.
theorem oldOddPart_not12 :
    ∀ d : Fin 2556, 0 < d.val → 2555 % d.val = 0 → d.val % 13 ≠ 12 := by decide

theorem oldEvenPart_not9 :
    ∀ d : Fin 2556, 0 < d.val → 2555 % d.val = 0 → (8 * d.val) % 13 ≠ 9 := by decide

-- Modular constraints on the signed k for positive A = 3^(13^e).
theorem positive_k_residue :
    ∀ k : Fin 13, (1 + 6 * k.val) % 13 = 1 → k.val = 0 := by decide

theorem negative_k_residue :
    ∀ u : Fin 13, (1 + 6 * (13 - u.val)) % 13 = 12 → u.val = 9 := by decide

-- Positive signed k forces the positive adjacent divisor to be -1 mod 13.
theorem adjacent_positive_residue :
    ∀ k d : Fin 13, k.val = 0 → (d.val + 1) % 13 = (3*k.val) % 13 → d.val = 12 := by decide

#print axioms oldOddPart_not12
#print axioms oldEvenPart_not9
#print axioms positive_k_residue
#print axioms negative_k_residue
#print axioms adjacent_positive_residue
