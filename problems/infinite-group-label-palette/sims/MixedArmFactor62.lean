import Std

namespace MixedArmFactor62

-- Actual nonbackground incidence counts (palette indices are naturals).
def digit (c i : Nat) : Nat := if c = i then 1 else 0

def swap01 (c : Nat) : Nat := if c = 0 then 1 else if c = 1 then 0 else c

def ord (c i : Nat) : Nat := digit 1 i + digit c i

def free (c i : Nat) : Nat := digit (swap01 c) i

def exc (g i : Nat) : Nat := digit g i

def UnitSep (p q : Nat → Nat) : Prop :=
  ∃ i : Nat, 0 < i ∧ (p i + 1 = q i ∨ q i + 1 = p i)

theorem swap_involution (c : Nat) : swap01 (swap01 c) = c  := by
  by_cases h0 : c = 0
  · simp [swap01, h0]
  by_cases h1 : c = 1
  · simp [swap01, h1]
  simp [swap01, h0, h1]

theorem ordinary_ordinary {a b : Nat} (h : a ≠ b) : UnitSep (ord a) (ord b)  := by
  by_cases ha : a = 0
  · have hb : b ≠ 0 := by omega
    refine ⟨b, by omega, Or.inl ?_⟩
    simp [ord, digit, ha, Ne.symm hb]
  · refine ⟨a, by omega, Or.inr ?_⟩
    simp [ord, digit, Ne.symm h]

theorem free_free {a b : Nat} (h : a ≠ b) : UnitSep (free a) (free b)  := by
  have hs : swap01 a ≠ swap01 b  := by
    intro eq
    have := congrArg swap01 eq
    simp only [swap_involution] at this
    exact h this
  by_cases ha : swap01 a = 0
  · have hb : swap01 b ≠ 0 := by omega
    refine ⟨swap01 b, by omega, Or.inl ?_⟩
    simp [free, digit, hs]
  · refine ⟨swap01 a, by omega, Or.inr ?_⟩
    simp [free, digit, Ne.symm hs]

theorem ordinary_free {a b : Nat} (h : a ≠ b) : UnitSep (ord a) (free b)  := by
  by_cases ha0 : a = 0
  · by_cases hb1 : b = 1
    · refine ⟨1, by decide, Or.inr ?_⟩
      simp [ord, free, digit, swap01, ha0, hb1]
    · have hb0 : b ≠ 0 := by omega
      refine ⟨1, by decide, Or.inr ?_⟩
      simp [ord, free, digit, swap01, ha0, hb0, hb1]
  · by_cases ha1 : a = 1
    · by_cases hb0 : b = 0
      · refine ⟨1, by decide, Or.inr ?_⟩
        simp [ord, free, digit, swap01, ha1, hb0]
      · have hb1 : b ≠ 1 := by omega
        refine ⟨b, by omega, Or.inl ?_⟩
        simp [ord, free, digit, swap01, ha1, hb0, hb1, Ne.symm hb1]
    · by_cases hb0 : b = 0
      · refine ⟨a, by omega, Or.inr ?_⟩
        simp [ord, free, digit, swap01, hb0, Ne.symm ha1]
      · by_cases hb1 : b = 1
        · refine ⟨1, by decide, Or.inr ?_⟩
          simp [ord, free, digit, swap01, hb1, ha1]
        · refine ⟨1, by decide, Or.inr ?_⟩
          simp [ord, free, digit, swap01, hb0, hb1, ha1]

theorem exceptional_ordinary {g c : Nat} (hg : 2 ≤ g) : UnitSep (exc g) (ord c)  := by
  by_cases hc : c = 1
  · refine ⟨g, by omega, Or.inr ?_⟩
    have h : 1 ≠ g := by omega
    simp [exc, ord, digit, hc, h]
  · refine ⟨1, by decide, Or.inl ?_⟩
    have h : g ≠ 1 := by omega
    simp [exc, ord, digit, h, hc]

-- Cancel the shared first edge of the arm; these statements are about
-- literal counts before cancellation, with arbitrary first-edge color.
theorem direct_unit {p c i : Nat} (hp : p = 1) :
    digit c i + 1 = p + digit c i := by omega

theorem long_unit {p c j i : Nat} (hp : p = 1) (hj : j ≠ i) :
    digit c i + digit j i + 1 = p + digit c i  := by
  simp [digit, hj, hp, Nat.add_comm]

theorem long_unmarked {c j : Nat} (_hj : 0 < j) :
    (0 + digit c j) + 1 = digit c j + digit j j := by simp [digit]

theorem internal_arm {a b c : Nat} (h : a ≠ c) :
    digit b a + digit c a + 1 = digit a a + digit b a  := by
  simp [digit, Ne.symm h, Nat.add_comm]

theorem terminal_arm (a b : Nat) : digit b a + 1 = digit a a + digit b a  := by
  simp [digit, Nat.add_comm]

#print axioms swap_involution
#print axioms ordinary_ordinary
#print axioms free_free
#print axioms ordinary_free
#print axioms exceptional_ordinary
#print axioms direct_unit
#print axioms long_unit
#print axioms long_unmarked
#print axioms internal_arm
#print axioms terminal_arm

end MixedArmFactor62
