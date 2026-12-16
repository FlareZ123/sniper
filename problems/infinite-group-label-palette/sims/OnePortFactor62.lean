import Std

namespace OnePortFactor62

def bit (c i : Nat) : Nat := if c = i then 1 else 0

def unit (x y : Nat) : Prop := x + 1 = y ∨ y + 1 = x

def separated (p q : Nat → Nat) : Prop := ∃ i, i ≠ 0 ∧ unit (p i) (q i)

def normal (c : Nat) (i : Nat) : Nat := bit 1 i + bit c i

def oddSingle (g : Nat) (i : Nat) : Nat := bit g i

 theorem normal_separated {a b : Nat} (h : a ≠ b) : separated (normal a) (normal b) := by
  by_cases ha : a = 0
  · subst a
    refine ⟨b, Ne.symm h, ?_⟩
    unfold normal bit unit
    simp [h, Nat.add_comm]
  · refine ⟨a, ha, ?_⟩
    unfold normal bit unit
    simp [Ne.symm h, Nat.add_comm]

 theorem odd_single_normal {g c : Nat} (h0 : g ≠ 0) (h1 : g ≠ 1) :
    separated (oddSingle g) (normal c) := by
  by_cases hc : c = 1
  · subst c
    refine ⟨g, h0, ?_⟩
    simp [oddSingle, normal, bit, unit, Ne.symm h1]
  · refine ⟨1, by decide, ?_⟩
    simp [oddSingle, normal, bit, unit, h1, hc]

 theorem special_arm {base port second i : Nat} (hb : base = 1) (hs : second ≠ i) :
    unit (base + bit port i) (bit port i + bit second i) := by
  subst base
  simp [bit, unit, hs]
  omega

 theorem direct_arm {base port i : Nat} (hb : base = 1) :
    unit (base + bit port i) (bit port i) := by
  subst base
  unfold unit
  omega

 theorem uncovered_leaf_choice {p : Nat → Nat} {i : Nat} (hi : i ≠ 0)
    (hp : p i = 1 ∨ p i = 2) : ∃ c, separated p (fun j => bit 0 j + bit c j) := by
  rcases hp with h | h
  · refine ⟨0, i, hi, ?_⟩
    simp [unit, bit, Ne.symm hi, h]
  · refine ⟨i, i, hi, ?_⟩
    simp [unit, bit, Ne.symm hi, h]

-- Color 0 is background, 1 red, 2 green. A obtains one red core incidence
-- and a green marker iff matched. B and C each obtain one green core incidence.
def A (matched : Bool) : Nat × Nat := (1, if matched then 2 else 0)
def B (red : Nat) : Nat × Nat := (red, 1)
def C : Nat × Nat := (0, 2)
def pairSep (x y : Nat × Nat) : Prop := unit x.1 y.1 ∨ unit x.2 y.2

 theorem star_A_B (m : Bool) (r : Nat) : pairSep (A m) (B r) := by
  cases m <;> simp [A, B, pairSep, unit]
 theorem star_A_C (m : Bool) : pairSep (A m) C := by
  cases m <;> simp [A, C, pairSep, unit]
 theorem star_B_C (r : Nat) : pairSep (B r) C := by
  simp [B, C, pairSep, unit]

-- An odd cycle can be converted to one unpaired root plus disjoint edges:
-- after removing the root, a path of even length has a perfect matching.
def pairs : Nat → List (Nat × Nat)
  | 0 => []
  | n+1 => (2*n+1, 2*n+2) :: pairs n

theorem pair_cover (n v : Nat) (hv : 1 ≤ v ∧ v ≤ 2*n) :
    ∃ e ∈ pairs n, v = e.1 ∨ v = e.2 := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : v ≤ 2*n
    · obtain ⟨e, he, hv'⟩ := ih ⟨hv.1, h⟩
      exact ⟨e, by simp [pairs, he], hv'⟩
    · refine ⟨(2*n+1, 2*n+2), by simp [pairs], ?_⟩
      simp
      omega

theorem pair_adjacent (n : Nat) : ∀ e ∈ pairs n, e.2 = e.1+1 := by
  induction n with
  | zero => simp [pairs]
  | succ n ih =>
    intro e he
    simp [pairs] at he
    rcases he with h | h
    · subst e; simp
    · exact ih e h

#print axioms normal_separated
#print axioms odd_single_normal
#print axioms special_arm
#print axioms direct_arm
#print axioms uncovered_leaf_choice
#print axioms star_A_B
#print axioms star_A_C
#print axioms star_B_C
#print axioms pair_cover
#print axioms pair_adjacent
end OnePortFactor62
