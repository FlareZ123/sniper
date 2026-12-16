import Std

namespace AdjointCantorval25

-- The real proof uses the same finite predicate identity and a contraction.
-- This file checks the complete finite arithmetic over exact rationals.
def subsums : List Nat → List Nat
  | [] => [0]
  | a :: as => let s := subsums as; s ++ s.map (fun x => a+x)

def digits : List Nat := [0,39,64,72,89,103,111,128,136,153,161,175,192,200,225,264]

def central : List Nat := [64,72,89,103,111,128,136,153,161,175,192,200]

theorem digit_check : subsums [39,64,72,89] =
    [0,89,72,161,64,153,136,225,39,128,111,200,103,192,175,264] := by decide

theorem digit_membership (d : Nat) : d ∈ subsums [39,64,72,89] ↔ d ∈ digits := by
  rw [digit_check]
  simp [digits]
  omega

theorem central_subset (d : Nat) (hd : d ∈ central) : d ∈ digits := by
  simp [central] at hd
  simp [digits]
  grind (splits := 20)

theorem constants : (225:Rat) > 39+33 ∧ (39:Rat)>33 ∧
    (225:Rat)/9=25 ∧ (39+33:Rat)/9=8 ∧
    (264:Rat)+33=297 ∧ (297:Rat)/9=33 ∧
    (39+64+72+89:Rat)=264 := by grind

-- Each central translated copy of [8,25] meets the next.
theorem central_cover (x : Rat) (hx : 72 ≤ x ∧ x ≤ 225) :
    ∃ d ∈ central, 8 ≤ x-(d:Rat) ∧ x-(d:Rat) ≤ 25 := by
  by_cases h : x ≤ 89
  · exact ⟨64, by decide, by grind⟩
  by_cases h1 : x ≤ 97
  · exact ⟨72, by decide, by grind⟩
  by_cases h2 : x ≤ 114
  · exact ⟨89, by decide, by grind⟩
  by_cases h3 : x ≤ 128
  · exact ⟨103, by decide, by grind⟩
  by_cases h4 : x ≤ 136
  · exact ⟨111, by decide, by grind⟩
  by_cases h5 : x ≤ 153
  · exact ⟨128, by decide, by grind⟩
  by_cases h6 : x ≤ 161
  · exact ⟨136, by decide, by grind⟩
  by_cases h7 : x ≤ 178
  · exact ⟨153, by decide, by grind⟩
  by_cases h8 : x ≤ 186
  · exact ⟨161, by decide, by grind⟩
  by_cases h9 : x ≤ 200
  · exact ⟨175, by decide, by grind⟩
  by_cases h10 : x ≤ 217
  · exact ⟨192, by decide, by grind⟩
  exact ⟨200, by decide, by grind⟩

def adjointShape (P : Rat → Prop) (x : Rat) : Prop :=
  P x ∨ P (x-39) ∨ (72 ≤ x ∧ x ≤ 225) ∨ P (x-225) ∨ P (x-264)

def bounded (P : Rat → Prop) := ∀ x, P x → 0 ≤ x ∧ x ≤ 33

def middle (P : Rat → Prop) := ∀ x, 8 ≤ x → x ≤ 25 → P x

def sides (P : Rat → Prop) := ∀ x, 0 ≤ x → x ≤ 8 → (P x ↔ P (x+25))

-- The only nontrivial overlap on the left; the rest of the copy lies in
-- the large filled middle interval.
theorem left_overlap (P : Rat → Prop) (hb : bounded P) (hs : sides P)
    (x : Rat) (hp : P (x-64)) : adjointShape P x := by
  have h := hb _ hp
  by_cases hx : x ≤ 72
  · have h0 : 0 ≤ x-64 := h.1
    have h1 : x-64 ≤ 8 := by grind
    have h2 := (hs (x-64) h0 h1).mp hp
    have he : x-64+25 = x-39 := by grind
    rw [he] at h2
    exact Or.inr (Or.inl h2)
  · exact Or.inr (Or.inr (Or.inl (by grind)))

-- Symmetric exceptional overlap on the right, using the same side shift.
theorem right_overlap (P : Rat → Prop) (hb : bounded P) (hs : sides P)
    (x : Rat) (hp : P (x-200)) : adjointShape P x := by
  have h := hb _ hp
  by_cases hx : x ≥ 225
  · have h0 : 0 ≤ x-225 := by grind
    have h1 : x-225 ≤ 8 := by grind
    have he : x-225+25 = x-200 := by grind
    have h2 := (hs (x-225) h0 h1).mpr (by rwa [he])
    exact Or.inr (Or.inr (Or.inr (Or.inl h2)))
  · exact Or.inr (Or.inr (Or.inl (by grind)))

theorem digits_class (d : Nat) (hd : d ∈ digits) :
    d=0 ∨ d=39 ∨ d=64 ∨ (72 ≤ d ∧ d ≤ 192) ∨ d=200 ∨ d=225 ∨ d=264 := by
  simp [digits] at hd
  omega

-- Full two-sided finite identity: no translate fills an even-order gap,
-- and the twelve central translated intervals cover the entire filled gap.
theorem finite_identity (P : Rat → Prop) (hb : bounded P) (hm : middle P)
    (hs : sides P) (x : Rat) :
    (∃ d ∈ subsums [39,64,72,89], P (x-(d:Rat))) ↔ adjointShape P x := by
  constructor
  · rintro ⟨d,hd,hp⟩
    have hd' := (digit_membership d).mp hd
    rcases digits_class d hd' with h|h|h|h|h|h|h
    · subst d; have he : x-(0:Nat) = x := by grind
      exact Or.inl (he ▸ hp)
    · subst d; exact Or.inr (Or.inl hp)
    · subst d; exact left_overlap P hb hs x hp
    · have h' := hb _ hp
      have hlow : (72:Rat) ≤ (d:Rat) := by exact_mod_cast h.1
      have hhigh : (d:Rat) ≤ 192 := by exact_mod_cast h.2
      exact Or.inr (Or.inr (Or.inl (by grind)))
    · subst d; exact right_overlap P hb hs x hp
    · subst d; exact Or.inr (Or.inr (Or.inr (Or.inl hp)))
    · subst d; exact Or.inr (Or.inr (Or.inr (Or.inr hp)))
  · intro hx
    rcases hx with h|h|h|h|h
    · refine ⟨0, by decide, ?_⟩
      have he : x-(0:Nat) = x := by grind
      rwa [he]
    · exact ⟨39, by decide, h⟩
    · obtain ⟨d,hd,hlo,hhi⟩ := central_cover x h
      exact ⟨d, (digit_membership d).mpr (central_subset d hd), hm _ hlo hhi⟩
    · exact ⟨225, by decide, h⟩
    · exact ⟨264, by decide, h⟩

end AdjointCantorval25

#print axioms AdjointCantorval25.digit_check
#print axioms AdjointCantorval25.digit_membership
#print axioms AdjointCantorval25.central_subset
#print axioms AdjointCantorval25.constants
#print axioms AdjointCantorval25.central_cover
#print axioms AdjointCantorval25.left_overlap
#print axioms AdjointCantorval25.right_overlap
#print axioms AdjointCantorval25.digits_class
#print axioms AdjointCantorval25.finite_identity
