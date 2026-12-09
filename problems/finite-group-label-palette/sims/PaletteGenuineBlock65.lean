import Std

namespace PaletteGenuineBlock65

-- A spin s of the flipped shore has middle bit one and high bit a
-- iff s = 1 + 4a modulo eight. Three aligned ports instead of one
-- change the spin by four while preserving the middle bit.
theorem one_or_three (b a : Int) (ha : a = 0 ∨ a = 1)
    (hm : (b + 2) % 4 = 1) :
    ∃ t : Int, (t = 1 ∨ t = 3) ∧ (b + 2*t) % 4 = 1 ∧
      (b + 2*t) % 8 ≠ 1 + 4*a := by
  by_cases h : (b + 2) % 8 = 1 + 4*a
  · refine ⟨3, Or.inr rfl, ?_, ?_⟩ <;> omega
  · exact ⟨1, Or.inl rfl, by simpa using hm, by simpa using h⟩

-- If the two forbidden first bits differ, a single aligned edge
-- can be chosen to avoid the realized high bit.
theorem diverse_port (s a b : Int) (ha : a = 0 ∨ a = 1)
    (hb : b = 0 ∨ b = 1) (hab : a ≠ b) :
    s % 8 ≠ 1 + 4*a ∨ s % 8 ≠ 1 + 4*b := by omega

-- An independent internal red-count change of two flips the high bit
-- without changing the middle bit, on either shore.
theorem toggle_high (s f a : Int) (hf : f = 0 ∨ f = 1)
    (ha : a = 0 ∨ a = 1) (hs : s % 8 = (2*f - 1 + 4*a) % 8) :
    (s + 4) % 8 = (2*f - 1 + 4*(1-a)) % 8 ∧
    (s + 4) % 4 = s % 4 := by omega

-- For a group of at least three incidence edges, either prescribed
-- parity permits red counts differing by two.
theorem flexible_group (d p : Nat) (hd : 3 ≤ d) (hp : p ≤ 1) :
    p ≤ d ∧ p + 2 ≤ d ∧ (p + 2) % 2 = p % 2 := by omega

-- All-negative pair model: the parity of the baseline total of
-- root demands plus auxiliary demands is n/2, by handshaking.
theorem pure_negative_baseline (n m b : Nat) (hn : n % 2 = 0)
    (h : 2*b + n = 2*m) : (b + m) % 2 = (n / 2) % 2 := by omega

-- On the flipped shore of a pure negative pair graph, the parity
-- remaining after all crossing virtual ports are anti-aligned is
-- (boundary + shore order)/2 mod 2.
theorem anti_shore_parity (n m q b : Nat) (h : 2*b = 2*m + q + n) :
    (b + m) % 2 = ((q+n)/2) % 2 := by omega

-- Every even-order total with an odd shore has an odd complement.
theorem odd_complement (n k : Nat) (h : k ≤ n) (hn : n % 2 = 0)
    (hk : k % 2 = 1) : (n-k) % 2 = 1 := by omega

#print axioms one_or_three
#print axioms diverse_port
#print axioms toggle_high
#print axioms flexible_group
#print axioms pure_negative_baseline
#print axioms anti_shore_parity
#print axioms odd_complement

end PaletteGenuineBlock65
