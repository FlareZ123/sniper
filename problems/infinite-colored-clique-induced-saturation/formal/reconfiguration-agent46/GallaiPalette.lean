import Std
import Lean.Elab.Tactic.Omega

/-!
# Colour projection and exclusion of extra colours from every shortest path

Edges form an arbitrary type and triangles are an arbitrary ternary relation
on edges.  Thus an ordinary complete graph is an immediate instance.  A state
stores its colouring and a proof that no designated triangle is rainbow.
Walks live in `Type`, not `Prop`: their individual intermediate states remain
data, and `Walk.All` refers to every state of the particular supplied walk.
-/

namespace GallaiPalette

universe u v w

inductive Walk {S : Type u} (R : S → S → Prop) : S → S → Nat → Type u where
  | nil (s) : Walk R s s 0
  | cons {s t z n} : R s t → Walk R t z n → Walk R s z (n + 1)

def Walk.All {S : Type u} {R : S → S → Prop} (A : S → Prop)
    {s t n} (p : Walk R s t n) : Prop :=
  match p with
  | .nil x => A x
  | @Walk.cons _ _ x _ _ _ _ tail => A x ∧ Walk.All A tail

def Minimal {S : Type u} (R : S → S → Prop) (s t : S) (n : Nat) : Prop :=
  ∀ {m}, Walk R s t m → n ≤ m

theorem shortest_tail {S : Type u} {R : S → S → Prop} {s t z : S} {n : Nat}
    (head : R s t) (short : Minimal R s z (n + 1)) : Minimal R t z n := by
  intro m tail
  have h := short (Walk.cons head tail)
  omega

/-- Project every edge to an edge or a no-operation, dropping no-operations. -/
theorem project_walk {S : Type u} {T : Type v}
    {R : S → S → Prop} {R' : T → T → Prop} (F : S → T)
    (project_step : ∀ {a b}, R a b → F a = F b ∨ R' (F a) (F b))
    {s t n} (p : Walk R s t n) :
    ∃ m, m ≤ n ∧ Nonempty (Walk R' (F s) (F t) m) := by
  induction p with
  | nil s => exact ⟨0, Nat.le_refl 0, ⟨Walk.nil (F s)⟩⟩
  | cons head tail ih =>
      rcases ih with ⟨m, hm, ⟨projected⟩⟩
      rcases project_step head with heq | hedge
      · exact ⟨m, by omega, ⟨by simpa only [heq] using projected⟩⟩
      · exact ⟨m + 1, by omega, ⟨Walk.cons hedge projected⟩⟩

def NoRainbow {Edge : Type u} {Color : Type v}
    (triangles : Edge → Edge → Edge → Prop) (C : Edge → Color) : Prop :=
  ∀ {e₁ e₂ e₃}, triangles e₁ e₂ e₃ →
    C e₁ = C e₂ ∨ C e₁ = C e₃ ∨ C e₂ = C e₃

theorem noRainbow_map {Edge : Type u} {Color : Type v} {Other : Type w}
    {triangles : Edge → Edge → Edge → Prop} {C : Edge → Color}
    (h : NoRainbow triangles C) (f : Color → Other) :
    NoRainbow triangles (fun e => f (C e)) := by
  intro e₁ e₂ e₃ triangle
  rcases h triangle with h₁ | h₂ | h₃
  · exact Or.inl (congrArg f h₁)
  · exact Or.inr (Or.inl (congrArg f h₂))
  · exact Or.inr (Or.inr (congrArg f h₃))

def State {Edge : Type u} (triangles : Edge → Edge → Edge → Prop)
    (Color : Type v) := { C : Edge → Color // NoRainbow triangles C }

def mapState {Edge : Type u} {Color : Type v} {Other : Type w}
    {triangles : Edge → Edge → Edge → Prop}
    (f : Color → Other) (C : State triangles Color) : State triangles Other :=
  ⟨fun e => f (C.val e), noRainbow_map (C := C.val) C.property f⟩

def ChangeAt {Edge : Type u} {Color : Type v} (C D : Edge → Color) (e : Edge) :
    Prop := C e ≠ D e ∧ ∀ x, x ≠ e → C x = D x

def Move {Edge : Type u} {Color : Type v} {triangles : Edge → Edge → Edge → Prop}
    (C D : State triangles Color) : Prop := ∃ e, ChangeAt C.val D.val e

theorem move_projects {Edge : Type u} {Color : Type v} {Other : Type w}
    {triangles : Edge → Edge → Edge → Prop} (f : Color → Other)
    {C D : State triangles Color} (h : Move C D) :
    mapState f C = mapState f D ∨ Move (mapState f C) (mapState f D) := by
  classical
  rcases h with ⟨e, changed, unchanged⟩
  by_cases same : f (C.val e) = f (D.val e)
  · left
    apply Subtype.ext
    funext x
    by_cases hx : x = e
    · simpa only [mapState, hx] using same
    · exact congrArg f (unchanged x hx)
  · right
    exact ⟨e, same, fun x hx => congrArg f (unchanged x hx)⟩

/-- Colour merging gives a no-longer walk between the merged endpoints. -/
theorem project_gallai_walk {Edge : Type u} {Color : Type v} {Other : Type w}
    {triangles : Edge → Edge → Edge → Prop} (f : Color → Other)
    {C D : State triangles Color} {n} (p : Walk Move C D n) :
    ∃ m, m ≤ n ∧ Nonempty (Walk Move (mapState f C) (mapState f D) m) :=
  project_walk (mapState f) (move_projects f) p

def Allowed {Edge : Type u} {Color : Type v} {triangles : Edge → Edge → Edge → Prop}
    (palette : Color → Prop) (C : State triangles Color) : Prop :=
  ∀ e, palette (C.val e)

def merge {Color : Type v} [DecidableEq Color] (extra source : Color) : Color → Color :=
  fun color => if color = extra then source else color

theorem merge_fixes_allowed {Color : Type v} [DecidableEq Color]
    {palette : Color → Prop} {extra source color : Color}
    (outside : ¬ palette extra) (inside : palette color) :
    merge extra source color = color := by
  have different : color ≠ extra := by
    intro same
    apply outside
    simpa only [same] using inside
  simp [merge, different]

theorem mapState_fixed {Edge : Type u} {Color : Type v}
    {triangles : Edge → Edge → Edge → Prop} {palette : Color → Prop}
    {f : Color → Color} {C : State triangles Color}
    (fixes : ∀ color, palette color → f color = color) (inside : Allowed palette C) :
    mapState f C = C := by
  apply Subtype.ext
  funext e
  exact fixes (C.val e) (inside e)

theorem merge_collapses_change {Edge : Type u} {Color : Type v} [DecidableEq Color]
    {triangles : Edge → Edge → Edge → Prop} {C D : State triangles Color} {e : Edge}
    (change : ChangeAt C.val D.val e) :
    mapState (merge (D.val e) (C.val e)) C =
      mapState (merge (D.val e) (C.val e)) D := by
  apply Subtype.ext
  funext x
  by_cases hx : x = e
  · subst x
    simp [mapState, merge, change.1]
  · exact congrArg (merge (D.val e) (C.val e)) (change.2 x hx)

/-- On a shortest path whose first state and final state use only `palette`,
its first move cannot introduce an outside colour. -/
theorem shortest_head_allowed {Edge : Type u} {Color : Type v}
    {triangles : Edge → Edge → Edge → Prop} {palette : Color → Prop}
    {C D Z : State triangles Color} {n}
    (head : Move C D) (tail : Walk Move D Z n)
    (short : Minimal Move C Z (n + 1))
    (start : Allowed palette C) (finish : Allowed palette Z) : Allowed palette D := by
  classical
  rcases head with ⟨e, change⟩
  by_cases inside : palette (D.val e)
  · intro x
    by_cases hx : x = e
    · simpa only [hx] using inside
    · rw [← change.2 x hx]
      exact start x
  · let f : Color → Color := merge (D.val e) (C.val e)
    have fixes : ∀ color, palette color → f color = color := by
      intro color allowed
      exact merge_fixes_allowed inside allowed
    have fixed_start : mapState f C = C := mapState_fixed fixes start
    have fixed_finish : mapState f Z = Z := mapState_fixed fixes finish
    have collapsed : mapState f C = mapState f D := merge_collapses_change change
    have mapped_head : mapState f D = C := by
      rw [← collapsed, fixed_start]
    rcases project_gallai_walk f tail with ⟨m, hm, ⟨projected⟩⟩
    have shorter : Walk Move C Z m := by
      simpa only [mapped_head, fixed_finish] using projected
    have impossible := short shorter
    omega

/-- Every state of the particular shortest walk stays in the endpoint palette.
There is no finiteness assumption on the edge type or on the ambient palette.
For an empty edge type, allowedness is vacuous and the proof still applies. -/
theorem every_shortest_walk_stays_allowed {Edge : Type u} {Color : Type v}
    {triangles : Edge → Edge → Edge → Prop} {palette : Color → Prop}
    {C Z : State triangles Color} {n}
    (p : Walk Move C Z n) (short : Minimal Move C Z n)
    (start : Allowed palette C) (finish : Allowed palette Z) :
    Walk.All (Allowed palette) p := by
  revert short start finish
  induction p with
  | nil C =>
      intro short start finish
      exact start
  | cons head tail ih =>
      intro short start finish
      have next := shortest_head_allowed head tail short start finish
      exact ⟨start, ih (shortest_tail head short) next finish⟩

#print axioms shortest_tail
#print axioms project_walk
#print axioms noRainbow_map
#print axioms move_projects
#print axioms project_gallai_walk
#print axioms merge_fixes_allowed
#print axioms mapState_fixed
#print axioms merge_collapses_change
#print axioms shortest_head_allowed
#print axioms every_shortest_walk_stays_allowed

end GallaiPalette
