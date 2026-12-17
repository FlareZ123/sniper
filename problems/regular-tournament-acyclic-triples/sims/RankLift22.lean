import Std

/-! Abstract rank-access transport, with no extension-to-maximum assumption.
    `mark` is a finite list of coordinates already aligned to a reference chain.
    The edge-lifting assumption is discharged in the manuscript by local rank
    access and ordinary deletion, or by reference-chain addition/deletion at a
    marked coordinate. The proof never assumes a common chain through an
    arbitrary unmarked local state. -/
namespace RankLift22
universe u v w z
variable {V : Type u} {P : Type v} {I : Type w} {A : Type z}

inductive Walk (E : V → V → Prop) : V → V → Prop where
  | refl (a : V) : Walk E a a
  | tail {a b c : V} : Walk E a b → E b c → Walk E a c

theorem Walk.trans {E : V → V → Prop} {a b c : V}
    (h : Walk E a b) (g : Walk E b c) : Walk E a c := by
  induction g with
  | refl => exact h
  | tail _ e ih => exact Walk.tail ih e

theorem Walk.reverse {E : V → V → Prop} {a b : V}
    (h : Walk (fun x y => E y x) a b) : Walk E b a := by
  induction h with
  | refl => exact Walk.refl _
  | tail _ e ih => exact (Walk.tail (Walk.refl _) e).trans ih

structure Model (V : Type u) (P : Type v) (I : Type w) (A : Type z) where
  step : V → V → Prop
  pstep : P → P → Prop
  pattern : V → P
  rank : P → I → Nat
  value : V → I → A
  chain : I → Nat → A
  canonical : P → V
  canon_pattern : ∀ p, pattern (canonical p) = p
  canon_value : ∀ p i, value (canonical p) i = chain i (rank p i)
  ext : ∀ x y, (∀ i, value x i = value y i) → x = y
  zero_align : ∀ x i, rank (pattern x) i = 0 → value x i = chain i 0

namespace Model
variable (M : Model V P I A)

def aligned (x : V) (marked : List I) : Prop :=
  ∀ i, i ∈ marked → M.value x i = M.chain i (M.rank (M.pattern x) i)

def liftEdge : Prop := ∀ (marked : List I) (x : V) (q : P),
  M.aligned x marked → M.pstep (M.pattern x) q →
  ∃ y, M.pattern y = q ∧ Walk M.step x y ∧ M.aligned y marked

def liftBack : Prop := ∀ (marked : List I) (x : V) (q : P),
  M.aligned x marked → M.pstep q (M.pattern x) →
  ∃ y, M.pattern y = q ∧ Walk M.step y x ∧ M.aligned y marked

theorem lift_walk (H : M.liftEdge) (marked : List I) (x : V) (q : P)
    (hx : M.aligned x marked) (h : Walk M.pstep (M.pattern x) q) :
    ∃ y, M.pattern y = q ∧ Walk M.step x y ∧ M.aligned y marked := by
  induction h with
  | refl => exact ⟨x, rfl, Walk.refl x, hx⟩
  | tail _ e ih =>
    obtain ⟨y, hy, hxy, ha⟩ := ih
    rw [← hy] at e
    obtain ⟨z, hz, hyz, hb⟩ := H marked y _ ha e
    exact ⟨z, hz, hxy.trans hyz, hb⟩

theorem lift_walk_back (H : M.liftBack) (marked : List I) (x : V) (q : P)
    (hx : M.aligned x marked)
    (h : Walk (fun p q => M.pstep q p) (M.pattern x) q) :
    ∃ y, M.pattern y = q ∧ Walk M.step y x ∧ M.aligned y marked := by
  induction h with
  | refl => exact ⟨x, rfl, Walk.refl x, hx⟩
  | tail _ e ih =>
    obtain ⟨y, hy, hyx, ha⟩ := ih
    rw [← hy] at e
    obtain ⟨z, hz, hzy, hb⟩ := H marked y _ ha e
    exact ⟨z, hz, hzy.trans hyx, hb⟩

theorem mark_zero {x : V} {marked : List I} {i : I}
    (h : M.aligned x marked) (hz : M.rank (M.pattern x) i = 0) :
    M.aligned x (i :: marked) := by
  intro j hj
  rcases List.mem_cons.mp hj with hji | hj
  · subst j
    rw [hz]
    exact M.zero_align x i hz
  · exact h j hj

theorem collect_marks (H : M.liftEdge)
    (strong : ∀ p q, Walk M.pstep p q)
    (empty : ∀ i, ∃ p, M.rank p i = 0)
    (todo marked : List I) (x : V) (hx : M.aligned x marked) :
    ∃ y, Walk M.step x y ∧ M.aligned y (todo ++ marked) := by
  induction todo generalizing marked x with
  | nil => exact ⟨x, Walk.refl _, hx⟩
  | cons i rest ih =>
    obtain ⟨p, hp⟩ := empty i
    obtain ⟨y, hy, hxy, ha⟩ := M.lift_walk H marked x p hx (strong _ _)
    have hb := M.mark_zero ha (hy ▸ hp : M.rank (M.pattern y) i = 0)
    obtain ⟨z, hyz, hc⟩ := ih (i :: marked) y hb
    refine ⟨z, hxy.trans hyz, ?_⟩
    intro j hj
    simp only [List.cons_append, List.mem_cons, List.mem_append] at hj
    apply hc
    simp only [List.mem_append, List.mem_cons]
    rcases hj with hji | hr | hm
    · exact Or.inr (Or.inl hji)
    · exact Or.inl hr
    · exact Or.inr (Or.inr hm)

theorem collect_marks_back (H : M.liftBack)
    (strong : ∀ p q, Walk (fun p q => M.pstep q p) p q)
    (empty : ∀ i, ∃ p, M.rank p i = 0)
    (todo marked : List I) (x : V) (hx : M.aligned x marked) :
    ∃ y, Walk M.step y x ∧ M.aligned y (todo ++ marked) := by
  induction todo generalizing marked x with
  | nil => exact ⟨x, Walk.refl _, hx⟩
  | cons i rest ih =>
    obtain ⟨p, hp⟩ := empty i
    obtain ⟨y, hy, hyx, ha⟩ := M.lift_walk_back H marked x p hx (strong _ _)
    have hb := M.mark_zero ha (hy ▸ hp : M.rank (M.pattern y) i = 0)
    obtain ⟨z, hzy, hc⟩ := ih (i :: marked) y hb
    refine ⟨z, hzy.trans hyx, ?_⟩
    intro j hj
    simp only [List.cons_append, List.mem_cons, List.mem_append] at hj
    apply hc
    simp only [List.mem_append, List.mem_cons]
    rcases hj with hji | hr | hm
    · exact Or.inr (Or.inl hji)
    · exact Or.inl hr
    · exact Or.inr (Or.inr hm)

theorem aligned_canonical {x : V} {p : P} {coords : List I}
    (all : ∀ i, i ∈ coords) (hp : M.pattern x = p)
    (ha : M.aligned x coords) : x = M.canonical p := by
  apply M.ext
  intro i
  rw [M.canon_value, ← hp]
  exact ha i (all i)

/-- A finite strongly connected occupancy graph, a zero for every coordinate,
    and forward/backward lifts preserving marked chains imply global strong
    connectivity.  No local same-rank strong connectivity is assumed. -/
theorem strong_of_rank_access (forward : M.liftEdge) (backward : M.liftBack)
    (strong : ∀ p q, Walk M.pstep p q)
    (backStrong : ∀ p q, Walk (fun p q => M.pstep q p) p q)
    (empty : ∀ i, ∃ p, M.rank p i = 0)
    (coords : List I) (all : ∀ i, i ∈ coords) (anchor : P) :
    ∀ x y, Walk M.step x y := by
  intro x y
  have hn (z : V) : M.aligned z [] := by simp [aligned]
  obtain ⟨u, hxu, hu⟩ := M.collect_marks forward strong empty coords [] x (hn x)
  simp only [List.append_nil] at hu
  obtain ⟨v, hv, huv, hva⟩ := M.lift_walk forward coords u anchor hu (strong _ _)
  have he := M.aligned_canonical all hv hva
  obtain ⟨s, hsy, hs⟩ := M.collect_marks_back backward backStrong empty coords [] y (hn y)
  simp only [List.append_nil] at hs
  obtain ⟨t, ht, hts, hta⟩ := M.lift_walk_back backward coords s anchor hs (backStrong _ _)
  have hf := M.aligned_canonical all ht hta
  rw [he] at huv
  rw [hf] at hts
  exact ((hxu.trans huv).trans hts).trans hsy

end Model

/-- A proper nonempty forward-closed family refutes strong connectivity. -/
theorem not_strong_closed {E : V → V → Prop} (S : V → Prop)
    (closed : ∀ a b, S a → E a b → S b) {x y : V}
    (hx : S x) (hy : ¬ S y) : ¬ Walk E x y := by
  intro h
  have keep : ∀ {a b}, Walk E a b → S a → S b := by
    intro a b hab
    induction hab with
    | refl => exact id
    | tail _ e ih => intro ha; exact closed _ _ (ih ha) e
  exact hy (keep h hx)

#print axioms Model.strong_of_rank_access
#print axioms not_strong_closed
end RankLift22
