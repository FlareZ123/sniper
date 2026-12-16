import Lean

/-! Exact five-vertex cores of coherent orientation for blank rainbow faces.
The palette and linear-presentation bridges are established analytically. -/
namespace RainbowCore108

-- The vertices are a,b,c,x,y in that order. The triples are
-- abc, abx, aby, acx, acy, axy, bcx, bcy, bxy, cxy.
def mask (t : Fin 10) : Nat := [7,11,19,13,21,25,14,22,26,28][t.val]!
def overlap (e f : Fin 10) : Nat :=
  (List.range 5).countP (fun k => (mask e).testBit k && (mask f).testBit k)
def common (e f g : Fin 10) : Nat :=
  (List.range 5).countP (fun k => (mask e).testBit k && (mask f).testBit k && (mask g).testBit k)
def Adj (e f : Fin 10) : Prop := overlap e f = 2
instance (e f : Fin 10) : Decidable (Adj e f) := inferInstanceAs (Decidable (overlap e f = 2))

abbrev Colors := Fin 3 → Fin 10 → Prop
def Unique (G : Colors) : Prop := ∀ i j t, i ≠ j → G i t → G j t → False
def Palette (G : Colors) : Prop := ∀ e f g, G 0 e → G 1 f → G 2 g → common e f g < 2
def FirstStep (G : Colors) : Prop :=
  ∀ i e f, G i e → G i f → e ≠ f → ¬Adj e f → ∃ t, G i t ∧ Adj e t

def Blank (G : Colors) : Prop := ∀ i, ¬ G i 0

private theorem adj1 : ∀ t : Fin 10, Adj 1 t →
    t=0 ∨ t=2 ∨ t=3 ∨ t=5 ∨ t=6 ∨ t=8 := by decide
private theorem adj3 : ∀ t : Fin 10, Adj 3 t →
    t=0 ∨ t=1 ∨ t=4 ∨ t=5 ∨ t=6 ∨ t=9 := by decide
private theorem adj6 : ∀ t : Fin 10, Adj 6 t →
    t=0 ∨ t=1 ∨ t=3 ∨ t=7 ∨ t=8 ∨ t=9 := by decide

/-- The extension permutations cannot differ by a transposition. -/
theorem noTransposition (G : Colors) (hu : Unique G) (hp : Palette G)
    (hs : FirstStep G) (hb : Blank G)
    (ax : G 0 1) (bx : G 1 3) (cx : G 2 6)
    (ay : G 0 4) (byy : G 1 2) (cy : G 2 7) : False := by
  have ha5 : G 0 5 := by
    obtain ⟨t, ht, h⟩ := hs 0 1 4 ax ay (by decide) (by decide)
    rcases adj1 t h with e|e|e|e|e|e <;> subst t
    · exact False.elim (hb 0 ht)
    · exact False.elim (hu 0 1 2 (by decide) ht byy)
    · exact False.elim (hu 0 1 3 (by decide) ht bx)
    · exact ht
    · exact False.elim (hu 0 2 6 (by decide) ht cx)
    · have hbad := hp 8 2 7 ht byy cy
      exact False.elim ((by decide : ¬ common 8 2 7 < 2) hbad)
  have hb5 : G 1 5 := by
    obtain ⟨t, ht, h⟩ := hs 1 3 2 bx byy (by decide) (by decide)
    rcases adj3 t h with e|e|e|e|e|e <;> subst t
    · exact False.elim (hb 1 ht)
    · exact False.elim (hu 1 0 1 (by decide) ht ax)
    · exact False.elim (hu 1 0 4 (by decide) ht ay)
    · exact ht
    · exact False.elim (hu 1 2 6 (by decide) ht cx)
    · have hbad := hp 4 9 7 ay ht cy
      exact False.elim ((by decide : ¬ common 4 9 7 < 2) hbad)
  exact hu 0 1 5 (by decide) ha5 hb5

/-- The extension permutations cannot differ by a three-cycle. -/
theorem noThreeCycle (G : Colors) (hu : Unique G) (hp : Palette G)
    (hs : FirstStep G) (hb : Blank G)
    (ax : G 0 1) (bx : G 1 3) (cx : G 2 6)
    (ay : G 0 7) (byy : G 1 2) (cy : G 2 4) : False := by
  have ha8 : G 0 8 := by
    obtain ⟨t, ht, h⟩ := hs 0 1 7 ax ay (by decide) (by decide)
    rcases adj1 t h with e|e|e|e|e|e <;> subst t
    · exact False.elim (hb 0 ht)
    · exact False.elim (hu 0 1 2 (by decide) ht byy)
    · exact False.elim (hu 0 1 3 (by decide) ht bx)
    · exact False.elim ((by decide : ¬ common 5 2 4 < 2) (hp 5 2 4 ht byy cy))
    · exact False.elim (hu 0 2 6 (by decide) ht cx)
    · exact ht
  have hb5 : G 1 5 := by
    obtain ⟨t, ht, h⟩ := hs 1 3 2 bx byy (by decide) (by decide)
    rcases adj3 t h with e|e|e|e|e|e <;> subst t
    · exact False.elim (hb 1 ht)
    · exact False.elim (hu 1 0 1 (by decide) ht ax)
    · exact False.elim (hu 1 2 4 (by decide) ht cy)
    · exact ht
    · exact False.elim (hu 1 2 6 (by decide) ht cx)
    · exact False.elim ((by decide : ¬ common 7 9 4 < 2) (hp 7 9 4 ay ht cy))
  have hc9 : G 2 9 := by
    obtain ⟨t, ht, h⟩ := hs 2 6 4 cx cy (by decide) (by decide)
    rcases adj6 t h with e|e|e|e|e|e <;> subst t
    · exact False.elim (hb 2 ht)
    · exact False.elim (hu 2 0 1 (by decide) ht ax)
    · exact False.elim (hu 2 1 3 (by decide) ht bx)
    · exact False.elim (hu 2 0 7 (by decide) ht ay)
    · exact False.elim ((by decide : ¬ common 7 2 8 < 2) (hp 7 2 8 ay byy ht))
    · exact ht
  exact (by decide : ¬ common 8 5 9 < 2) (hp 8 5 9 ha8 hb5 hc9)

/-- If all pairwise coordinate maxima coincide, at least two coordinates
attain the maximum. Sum this over variables to bound a common intersection. -/
theorem tripleLCMBound (a b c d : Nat) (hab : max a b = d)
    (hac : max a c = d) (hbc : max b c = d) : 2*d ≤ a+b+c := by
  omega

/-- Exact arithmetic for the degree bound in the cubic case. -/
theorem rainbowDegree (a b c d : Nat) (ha : a ≤ 3) (hb : b ≤ 3)
    (hc : c ≤ 3) (h : 2*d ≤ a+b+c) : d ≤ 4 := by omega

#print axioms noTransposition
#print axioms noThreeCycle
#print axioms tripleLCMBound
#print axioms rainbowDegree
end RainbowCore108
