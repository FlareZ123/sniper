import Std

namespace DoubleCover103

set_option linter.unusedSectionVars false

/-! A self-contained, axiomatic interface for an additive abelian group.
    No group axioms are added to Lean: all are structure fields. -/
structure AddGroup (G : Type) where
  add : G → G → G
  zero : G
  neg : G → G
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  neg_add : ∀ a, add (neg a) a = zero

variable {G : Type} [DecidableEq G] (A : AddGroup G)

local infixl:65 " +ᵍ " => A.add
local notation "𝟎" => A.zero
local prefix:75 "⊖" => A.neg

theorem add_zero (a : G) : a +ᵍ 𝟎 = a := by rw [A.comm, A.zero_add]
theorem add_neg (a : G) : a +ᵍ (⊖ a) = 𝟎 := by rw [A.comm, A.neg_add]
theorem cancel_right {a b c : G} (e : a +ᵍ c = b +ᵍ c) : a = b := by
  have E := congrArg (fun x => x +ᵍ (⊖ c)) e
  simpa only [A.assoc, add_neg, add_zero] using E

theorem solve_add {a b c : G} (e : a +ᵍ b = c) : b = c +ᵍ (⊖ a) := by
  have E := congrArg (fun x => x +ᵍ (⊖ a)) e
  rw [A.comm a b, A.assoc, add_neg, add_zero] at E
  exact E

abbrev Period (g : G) (f : G → Bool) := ∀ x, f (x +ᵍ g) = f x

def fibre (h x : G) : Bool := decide (x = 𝟎 ∨ x = h)
def flip (h : G) (f : G → Bool) (x : G) : Bool := xor (f x) (fibre A h x)

theorem neg_period {l : G} {f : G → Bool} (p : Period A l f) : Period A (⊖ l) f := by
  intro x
  have e := p (x +ᵍ (⊖ l))
  rw [A.assoc, A.neg_add, add_zero] at e
  exact e.symm

theorem xor_four (a b c d : Bool) (e : xor a b = xor c d) : xor a c = xor b d := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all

/-! Arbitrary nontrivial fibres: only the two exchanged points are flipped. -/
abbrev Separated (h : G) (f : G → Bool) := ∀ x, f x = true → f (x +ᵍ h) = false

theorem third_selected (h : G) (f : G → Bool) (fh : f h = false)
    (sep : Separated A h f) (xs : List G) (nodup : xs.Nodup)
    (card : 3 ≤ xs.length) (chosen : ∀ x ∈ xs, f x = true) :
    ∀ g : G, ∃ z, f z = true ∧ fibre A h z = false ∧ fibre A h (z +ᵍ g) = false := by
  intro g
  apply Classical.byContradiction
  intro hn
  let other := if f (⊖ g) then ⊖ g else h +ᵍ (⊖ g)
  have incl : ∀ x ∈ xs, x ∈ [𝟎, other] := by
    intro x hx
    have fx := chosen x hx
    have cases : (x = 𝟎 ∨ x = h) ∨ (x +ᵍ g = 𝟎 ∨ x +ᵍ g = h) := by
      apply Classical.byContradiction
      intro hc
      have a : fibre A h x = false := by
        simp [fibre]; exact ⟨fun h => hc (Or.inl (Or.inl h)), fun h => hc (Or.inl (Or.inr h))⟩
      have b : fibre A h (x +ᵍ g) = false := by
        simp [fibre]; exact ⟨fun h => hc (Or.inr (Or.inl h)), fun h => hc (Or.inr (Or.inr h))⟩
      exact hn ⟨x, fx, a, b⟩
    rcases cases with (e | e) | (e | e)
    · simp [e]
    · rw [e, fh] at fx; contradiction
    · have E := solve_add A ((A.comm g x).trans e)
      simp only [A.zero_add] at E
      rw [E] at fx
      simp [E, other, fx]
    · have E := solve_add A ((A.comm g x).trans e)
      have bad : f (⊖ g) = false := by
        cases b : f (⊖ g)
        · rfl
        · have c := sep (⊖ g) b
          rw [A.comm, ← E, fx] at c
          contradiction
      simp [E, other, bad]
  have bound := List.Nodup.length_le_of_subset nodup incl
  simp at bound
  omega

theorem arbitrary_cover_flip_primitive {h : G} {f : G → Bool}
    (_h0 : h ≠ 𝟎) (f0 : f 𝟎 = true) (fh : f h = false) (sep : Separated A h f)
    {l : G} (hl : l ≠ 𝟎) (pl : Period A l f)
    (xs : List G) (nodup : xs.Nodup) (card : 3 ≤ xs.length)
    (chosen : ∀ x ∈ xs, f x = true) :
    ∀ g : G, Period A g (flip A h f) → g = 𝟎 := by
  intro g pg
  by_cases ng : g = 𝟎
  · exact ng
  exfalso
  have nhg : g ≠ h := by
    intro eq
    subst g
    have e := pg 𝟎
    rw [A.zero_add] at e
    simp [flip, fibre, f0, fh] at e
  have nhl : l ≠ h := by
    intro eq
    subst l
    have e := pl 𝟎
    rw [A.zero_add, f0, fh] at e
    contradiction
  have diff (x : G) : xor (f x) (f (x +ᵍ g)) = xor (fibre A h x) (fibre A h (x +ᵍ g)) := by
    have e := (pg x).symm
    unfold flip at e
    exact xor_four _ _ _ _ e
  have fx0 : fibre A h 𝟎 = true := by simp [fibre]
  have fxg : fibre A h g = false := by simp [fibre, ng, nhg]
  have fxl : fibre A h l = false := by simp [fibre, hl, nhl]
  have d0 := diff 𝟎
  rw [A.zero_add, fx0, fxg] at d0
  have dl := diff l
  have e1 : f l = f 𝟎 := by simpa only [A.zero_add] using pl 𝟎
  have e2 : f (l +ᵍ g) = f g := by rw [A.comm]; exact pl g
  rw [e1, e2, d0, fxl] at dl
  have E : fibre A h (l +ᵍ g) = true := by
    cases hh' : fibre A h (l +ᵍ g) <;> simp [hh'] at dl ⊢
  have e : l +ᵍ g = 𝟎 ∨ l +ᵍ g = h := by simpa [fibre] using E
  rcases e with e | e
  · have eg : g = ⊖ l := by simpa only [A.zero_add] using solve_add A e
    have efg : f g = f 𝟎 := by
      rw [eg]
      simpa only [A.zero_add] using neg_period A pl 𝟎
    rw [efg, f0] at d0
    contradiction
  · have eg := solve_add A e
    obtain ⟨z, fz, hz, hzg⟩ := third_selected A h f fh sep xs nodup card chosen g
    have efz : f (z +ᵍ g) = false := by
      rw [eg, ← A.assoc, neg_period A pl, sep z fz]
    have dz := diff z
    rw [efz, hz, hzg, fz] at dz
    contradiction

#print axioms third_selected
#print axioms arbitrary_cover_flip_primitive

end DoubleCover103
