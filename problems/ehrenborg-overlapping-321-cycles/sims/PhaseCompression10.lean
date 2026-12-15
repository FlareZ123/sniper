import Std

namespace PhaseCompression10

-- The possible unnormalizing offsets are exactly a consecutive interval of m integers.
theorem shift_range (s m a : Nat) (hm : m ≤ s) :
    (a < s ∧ s ≤ a + m) ↔ ∃ b : Nat, b < m ∧ a = s - m + b := by
  constructor
  · intro h
    exact ⟨a - (s-m), by omega, by omega⟩
  · rintro ⟨b,hb,rfl⟩
    omega

theorem shift_interval_bijection (s m : Nat) (hm : m ≤ s) :
    ∀ b : Fin m, ∃ a : Fin s, (s ≤ a.val + m ∧ a.val = s-m+b.val) ∧
      ∀ a' : Fin s, (s ≤ a'.val + m ∧ a'.val = s-m+b.val) → a' = a := by
  intro b
  refine ⟨⟨s-m+b.val, by have := b.isLt; omega⟩, ?_, ?_⟩
  · change s ≤ s-m+b.val+m ∧ s-m+b.val = s-m+b.val
    constructor <;> omega
  · intro a ha
    apply Fin.ext
    exact ha.2

theorem minimum_threshold {n : Nat} (f : Fin n → Nat) (i : Fin n)
    (m s h : Nat) (hi : f i = m) (hm : ∀ j, m ≤ f j) :
    (∀ j, s ≤ h + f j) ↔ s ≤ h + m := by
  constructor
  · intro H
    simpa [hi] using H i
  · intro H j
    have := hm j
    omega

theorem minimum_bound {n : Nat} (u c : Fin n → Nat) (i : Fin n)
    (m s : Nat) (hz : u i = 0) (hc : c i ≤ s)
    (hm : ∀ j, m ≤ u j + c j) : m ≤ s := by
  have := hm i
  omega

-- Source exit threshold is the register-popcount lower bound.
theorem source_invariant (s q h : Nat) (hq : q ≤ s) :
    s ≤ h + (s-q) ↔ q ≤ h := by omega

-- A sink step removes a zero and appends x, preserving that lower bound.
theorem sink_invariant (q q' h h' x : Nat) (hx : x ≤ 1)
    (hq : q ≤ h) (heq : q' = q + x) (hh : h' = h+1) : q' ≤ h' := by omega

-- A source descent across the high/low interface is uniquely determined.
theorem unique_crossing (s high low : Nat) (hh : s ≤ high) (hl : low < s) :
    ∃ t : Nat, t + low = high ∧ ∀ t' : Nat, t' + low = high → t' = t := by
  refine ⟨high-low, by omega, ?_⟩
  intro t ht
  omega

theorem height_prefix_bound (h h' k : Nat) (hh : h ≤ k) (hs : h' ≤ h+1) :
    h' ≤ k+1 := by omega

theorem polynomial_exponent (s h : Nat) (hh : h ≤ s) :
    (s+2)-(h+2) = s-h ∧ (s+2)+(s-h) ≤ 2*s+2 := by omega

#print axioms shift_range
#print axioms shift_interval_bijection
#print axioms minimum_threshold
#print axioms minimum_bound
#print axioms source_invariant
#print axioms sink_invariant
#print axioms unique_crossing
#print axioms height_prefix_bound
#print axioms polynomial_exponent
end PhaseCompression10
