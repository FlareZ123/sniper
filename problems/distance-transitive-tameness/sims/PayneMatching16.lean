import Std

/-! Abstract finite-set and signed-function core of the Payne-derived
quadrangle matching proof. The projective-coordinate bridge, field arithmetic,
Hall's theorem, and the geometric detour lifting are proved in the manuscript. -/
namespace PayneMatching16
variable {X : Type} [DecidableEq X]

def imp (p : X) (x : X) : Int := if x = p then 1 else 0

def defect (h p bh bp : X) (d : Int) (x : X) : Int :=
  imp h x - imp bh x + d * (imp p x - imp bp x)

-- The two original scaling invariances commute. Their indicators differ
-- only at the mandatory free-block hole and the single projective patch.
theorem commutator_invariant
    (a b bi : X → X) (f g : X → Int) (h p : X) (d : Int)
    (inv : ∀ x, b (bi x) = x) (inv' : ∀ x, bi (b x) = x)
    (comm : ∀ x, bi (a x) = a (bi x))
    (sf : ∀ x, f (bi x) = f x) (sg : ∀ x, g (a x) = g x)
    (diff : ∀ x, g x - f x = imp h x + d * imp p x) :
    ∀ x, defect h p (b h) (b p) d (a x) = defect h p (b h) (b p) d x := by
  have move (t x : X) : imp t (bi x) = imp (b t) x := by
    have he : bi x = t ↔ x = b t := by
      constructor
      · intro hh; rw [← inv x, hh]
      · intro hh; rw [hh, inv']
    simp [imp, he]
  have de (x : X) : defect h p (b h) (b p) d x = g x - g (bi x) := by
    have e1 := diff x
    have e2 := diff (bi x)
    rw [move, move, sf] at e2
    simp only [defect]
    rw [Int.mul_sub]
    omega
  intro x
  rw [de, de, comm, sg, sg]

-- In either sign of d there are at most two possible positive locations.
theorem positive_support (h p bh bp : X) (d : Int) (x : X)
    (hd : -1 ≤ d ∧ d ≤ 1) (hx : 0 < defect h p bh bp d x) :
    x = h ∨ x = (if d < 0 then bp else p) := by
  by_cases hn : d < 0
  · simp only [hn, ite_true]
    by_cases hh : x = h
    · exact Or.inl hh
    by_cases hp : x = bp
    · exact Or.inr hp
    exfalso
    have deq : d = -1 := by omega
    simp only [defect, imp, hh, hp, ite_false, deq] at hx
    split at hx <;> split at hx <;> omega
  · simp only [hn, ite_false]
    by_cases hh : x = h
    · exact Or.inl hh
    by_cases hp : x = p
    · exact Or.inr hp
    exfalso
    have deq : d = 0 ∨ d = 1 := by omega
    rcases deq with deq|deq <;>
      simp only [defect, imp, hh, hp, ite_false, deq] at hx <;>
      split at hx <;> (try split at hx) <;> omega

-- The signed function has a positive location even when bp=h, because
-- then any cancellation at h leaves the positive mass at p.
theorem has_positive (h p bh bp : X) (d : Int)
    (hd : -1 ≤ d ∧ d ≤ 1) (hp : h ≠ p) (hbh : h ≠ bh)
    (pbp : p ≠ bp) (pbh : p ≠ bh) :
    ∃ x, 0 < defect h p bh bp d x := by
  by_cases e : h = bp
  · by_cases d1 : d = 1
    · refine ⟨p, ?_⟩
      simp [defect, imp, Ne.symm hp, pbp, pbh, d1]
    · refine ⟨h, ?_⟩
      simp only [defect, imp, ite_true, ite_eq_right hp, ite_eq_right hbh, ite_eq_left e]
      omega
  · refine ⟨h, ?_⟩
    simp [defect, imp, hp, hbh, e]

-- An invariant positive function with at most two positive locations and
-- no fixed points forces a two-cycle. No finiteness axiom is needed.
omit [DecidableEq X] in
theorem two_cycle (a : X → X) (v : X → Int) (s t : X)
    (free : ∀ x, a x ≠ x)
    (stable : ∀ x, v (a x) = v x)
    (support : ∀ x, 0 < v x → x = s ∨ x = t)
    (pos : ∃ x, 0 < v x) : ∃ x, a (a x) = x := by
  obtain ⟨x,hx⟩ := pos
  refine ⟨x, ?_⟩
  have h1 : 0 < v (a x) := by rwa [stable]
  have h2 : 0 < v (a (a x)) := by rwa [stable, stable]
  have ne1 := free x
  have ne2 := free (a x)
  rcases support x hx with e0|e0 <;>
    rcases support (a x) h1 with e1|e1 <;>
    rcases support (a (a x)) h2 with e2|e2 <;>
    first | exact e2.trans e0.symm | exact (ne1 (e1.trans e0.symm)).elim | exact (ne2 (e2.trans e1.symm)).elim

-- Combined kernel-checked signed commutator criterion.
theorem commutator_forces_two_cycle
    (a b bi : X → X) (f g : X → Int) (h p : X) (d : Int)
    (inv : ∀ x, b (bi x) = x) (inv' : ∀ x, bi (b x) = x)
    (comm : ∀ x, bi (a x) = a (bi x))
    (sf : ∀ x, f (bi x) = f x) (sg : ∀ x, g (a x) = g x)
    (diff : ∀ x, g x - f x = imp h x + d * imp p x)
    (free : ∀ x, a x ≠ x)
    (hd : -1 ≤ d ∧ d ≤ 1) (hp : h ≠ p) (hbh : h ≠ b h)
    (pbp : p ≠ b p) (pbh : p ≠ b h) :
    ∃ x, a (a x) = x := by
  exact two_cycle a (defect h p (b h) (b p) d) h
    (if d < 0 then b p else p) free
    (commutator_invariant a b bi f g h p d inv inv' comm sf sg diff)
    (fun x hx => positive_support h p (b h) (b p) d x hd hx)
    (has_positive h p (b h) (b p) d hd hp hbh pbp pbh)

-- The remaining field case is multiplication by -1, with h=-2, p=-1,
-- bh=-4, bp=h. The image of h is outside the three-point support;
-- after forcing d=1, the unique positive point p cannot be moved.
theorem negative_involution_impossible
    (a : X → X) (h p bh : X) (d : Int)
    (hp : h ≠ p) (hb : h ≠ bh) (pb : p ≠ bh)
    (ahh : a h ≠ h) (ahp : a h ≠ p) (ahb : a h ≠ bh)
    (app : a p ≠ p)
    (stable : ∀ x, defect h p bh h d (a x) = defect h p bh h d x) : False := by
  have sh := stable h
  simp [defect, imp, hp, hb, ahh, ahp, ahb] at sh
  have deq : d = 1 := by omega
  have sp := stable p
  simp [defect, imp, Ne.symm hp, pb, deq, app] at sp
  split at sp <;> split at sp <;> omega

-- The generic component argument is membership-only: a marked invariant
-- set is constant on a star of relative detour permutations.
omit [DecidableEq X] in
theorem star_constant (A : X → Prop) (b : X) (R : X → Prop)
    (star : ∀ x, R x → (A x ↔ A b)) :
    (A b → ∀ x, R x → A x) ∧ (¬ A b → ∀ x, R x → ¬ A x) := by
  constructor
  · intro hb x hx; exact (star x hx).mpr hb
  · intro hb x hx ha; exact hb ((star x hx).mp ha)

#print axioms commutator_invariant
#print axioms positive_support
#print axioms has_positive
#print axioms two_cycle
#print axioms commutator_forces_two_cycle
#print axioms negative_involution_impossible
#print axioms star_constant
end PayneMatching16
