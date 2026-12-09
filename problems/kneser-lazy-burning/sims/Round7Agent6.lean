import Std

/- Arithmetic reduction for a fifth manual source and the actual last-two-source shadow.
   No axioms beyond those of Lean's standard library. -/
namespace Round7Agent6

-- Literal counts of four sets H,J,Z,T in a finite list of ground points.
def cnt {α : Type} (p : α → Bool) (xs : List α) : Int := (xs.filter p).length

theorem mixed_count_identity {α : Type} (xs : List α)
    (H J Z T : α → Bool) :
    cnt (fun x => Z x || !H x) xs -
      cnt (fun x => !T x && (Z x || !H x) && J x) xs =
    cnt (fun x => Z x && H x && !J x) xs +
      cnt (fun x => Z x && T x && H x && J x) xs +
      cnt (fun x => !H x && !J x) xs +
      cnt (fun x => T x && !H x && J x) xs := by
  induction xs with
  | nil => simp [cnt]
  | cons x xs ih =>
    cases hh : H x <;> cases hj : J x <;> cases hz : Z x <;> cases ht : T x <;>
      simp [cnt, hh, hj, hz, ht] at * <;> omega

-- If V has clause (H,c) and U has clause (J,e), the raw clause
-- of force(V,Z) has set L=Z∪Hᶜ, offset c+|L|-2k.
-- The following is exactly the raw final witness-pair test on E\T.
theorem mixed_clause_iff {α : Type} (xs : List α)
    (H J Z T : α → Bool) (k d c e : Int) :
    cnt (fun x => !T x && (Z x || !H x) && J x) xs ≤
      d + c + cnt (fun x => Z x || !H x) xs - 2*k + e ↔
    cnt (fun x => Z x && H x && !J x) xs +
      cnt (fun x => Z x && T x && H x && J x) xs ≥
      2*k-d-c-e-cnt (fun x => !H x && !J x) xs-
      cnt (fun x => T x && !H x && J x) xs := by
  have h := mixed_count_identity xs H J Z T
  omega

-- Full-rank guard: assuming n=3k+d, raw clause nonnegativity
-- is equivalent to the lower bound on |Z∩H| in the C++ scan.
theorem guard_count_identity {α : Type} (xs : List α)
    (H Z : α → Bool) :
    cnt (fun x => Z x || !H x) xs = (xs.length : Int) - cnt H xs +
      cnt (fun x => Z x && H x) xs := by
  induction xs with
  | nil => simp [cnt]
  | cons x xs ih =>
    cases hh : H x <;> cases hz : Z x <;>
      simp [cnt, hh, hz] at * <;> omega

theorem mixed_guard_iff {α : Type} (xs : List α) (H Z : α → Bool)
    (k d c : Int) (hn : (xs.length : Int) = 3*k+d) :
    0 ≤ c + cnt (fun x => Z x || !H x) xs - 2*k ↔
    cnt (fun x => Z x && H x) xs ≥ cnt H xs-k-d-c := by
  have h := guard_count_identity xs H Z
  omega

-- Synchronous abstract burning; force uses ONLY the preceding family.
def Force {V : Type} (edge : V → V → V → Prop) (F : V → Prop) (t : V) : Prop :=
  ∃ u v, F u ∧ F v ∧ edge t u v

def Step {V : Type} (edge : V → V → V → Prop) (F : V → Prop)
    (s : Option V) (t : V) : Prop := F t ∨ s = some t ∨ Force edge F t

theorem step_none_subset_some {V : Type} (edge : V → V → V → Prop)
    (F : V → Prop) (s t : V) (h : Step edge F none t) : Step edge F (some s) t := by
  rcases h with h | h | h
  · exact Or.inl h
  · contradiction
  · exact Or.inr (Or.inr h)

theorem new_step_manual_only {V : Type} (edge : V → V → V → Prop)
    (F : V → Prop) (s t : V) (h : Step edge F (some s) t) :
    Step edge F none t ∨ t = s := by
  rcases h with h | h | h
  · exact Or.inl (Or.inl h)
  · exact Or.inr (Option.some.inj h).symm
  · exact Or.inl (Or.inr (Or.inr h))

-- If t was missing from the source-omitted baseline, adding the last two
-- manual sources can burn it only manually or via an edge containing z.
theorem last_two_shadow {V : Type} (edge : V → V → V → Prop)
    (F : V → Prop) (z c t : V)
    (hm : ¬ Step edge (Step edge F none) none t)
    (hb : Step edge (Step edge F (some z)) (some c) t) :
    t = z ∨ t = c ∨ (∃ v, edge t z v) ∨ (∃ u, edge t u z) := by
  rcases hb with old | manual | forced
  · rcases new_step_manual_only edge F z t old with h | h
    · exact False.elim (hm (Or.inl h))
    · exact Or.inl h
  · exact Or.inr (Or.inl (Option.some.inj manual).symm)
  · obtain ⟨u,v,hu,hv,he⟩ := forced
    rcases new_step_manual_only edge F z u hu with hu | hu
    · rcases new_step_manual_only edge F z v hv with hv | hv
      · exact False.elim (hm (Or.inr (Or.inr ⟨u,v,hu,hv,he⟩)))
      · subst v; exact Or.inr (Or.inr (Or.inr ⟨u,he⟩))
    · subst u; exact Or.inr (Or.inr (Or.inl ⟨v,he⟩))

-- In a Kneser edge, the target cannot share a point with either witness.
theorem missing_meeting_penultimate {V P : Type} (edge : V → V → V → Prop)
    (has : V → P → Prop)
    (hleft : ∀ t u v p, edge t u v → has t p → ¬ has u p)
    (hright : ∀ t u v p, edge t u v → has t p → ¬ has v p)
    (F : V → Prop) (z c t : V) (p : P)
    (hm : ¬ Step edge (Step edge F none) none t)
    (hb : Step edge (Step edge F (some z)) (some c) t)
    (ht : has t p) (hz : has z p) : t = z ∨ t = c := by
  rcases last_two_shadow edge F z c t hm hb with h | h | ⟨v,hv⟩ | ⟨u,hu⟩
  · exact Or.inl h
  · exact Or.inr h
  · exact False.elim (hleft t z v p hv ht hz)
  · exact False.elim (hright t u z p hu ht hz)

-- Every point with three pairwise distinct missing targets is unavailable
-- to the penultimate source, under successful completion.
theorem three_missing_unsafe {V P : Type} (edge : V → V → V → Prop)
    (has : V → P → Prop)
    (hl : ∀ t u v p, edge t u v → has t p → ¬ has u p)
    (hr : ∀ t u v p, edge t u v → has t p → ¬ has v p)
    (F : V → Prop) (z c t1 t2 t3 : V) (p : P)
    (complete : ∀ t, Step edge (Step edge F (some z)) (some c) t)
    (h1 : ¬ Step edge (Step edge F none) none t1)
    (h2 : ¬ Step edge (Step edge F none) none t2)
    (h3 : ¬ Step edge (Step edge F none) none t3)
    (p1 : has t1 p) (p2 : has t2 p) (p3 : has t3 p)
    (d12 : t1 ≠ t2) (d13 : t1 ≠ t3) (d23 : t2 ≠ t3) : ¬ has z p := by
  intro hz
  have a := missing_meeting_penultimate edge has hl hr F z c t1 p h1 (complete t1) p1 hz
  have b := missing_meeting_penultimate edge has hl hr F z c t2 p h2 (complete t2) p2 hz
  have f := missing_meeting_penultimate edge has hl hr F z c t3 p h3 (complete t3) p3 hz
  rcases a with a | a <;> rcases b with b | b <;> rcases f with f | f <;> grind

#print axioms mixed_clause_iff
#print axioms mixed_guard_iff
#print axioms three_missing_unsafe
end Round7Agent6
