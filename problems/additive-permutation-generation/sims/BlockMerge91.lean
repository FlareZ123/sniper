import Std

/-! Agent 91: generic algebraic and graph-soundness lemmas for the literal
three-tag zero-sum rigidity certificate. No Mathlib is required. The finite
support census is separate executable evidence; these are kernel proofs of
the inference rules, not a claim that the C++ implementation is verified. -/
namespace BlockMerge91

universe u v

/-- The properties of an abelian-group addition needed by the checker.
Right cancellation is stated explicitly, so no division or field assumption
is hidden in the proof. -/
structure AddLaw (G : Type u) where
  add : G → G → G
  zero : G
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  cancel_right : ∀ a b c, add a c = add b c → a = b

variable {G : Type u} (L : AddLaw G)

def Triple (a b c : G) : Prop := L.add (L.add a b) c = L.zero

theorem triple_unique_first {a a' b c : G}
    (h : Triple L a b c) (h' : Triple L a' b c) : a = a' := by
  unfold Triple at h h'
  exact L.cancel_right a a' b
    (L.cancel_right (L.add a b) (L.add a' b) c (h.trans h'.symm))

theorem triple_unique_second {a b b' c : G}
    (h : Triple L a b c) (h' : Triple L a b' c) : b = b' := by
  unfold Triple at h h'
  have he := L.cancel_right (L.add a b) (L.add a b') c (h.trans h'.symm)
  exact L.cancel_right b b' a (by rw [L.comm b a, L.comm b' a]; exact he)

theorem triple_unique_third {a b c c' : G}
    (h : Triple L a b c) (h' : Triple L a b c') : c = c' := by
  unfold Triple at h h'
  exact L.cancel_right c c' (L.add a b) (by
    rw [L.comm c (L.add a b), L.comm c' (L.add a b)]
    exact h.trans h'.symm)

/-- Literal retained-label equation, with labels in the integers, not mod n. -/
def Literal (A B C : Int → Prop) (fA fB fC : Int → G) : Prop :=
  ∀ a b c, A a → B b → C c → a + b + c = 0 →
    Triple L (fA a) (fB b) (fC c)

def ConstantOn (f : Int → G) (S : Int → Prop) : Prop :=
  ∀ a b, S a → S b → f a = f b

def Represented (B C : Int → Prop) (a : Int) : Prop :=
  ∃ b c, B b ∧ C c ∧ a + b + c = 0

/-- Two represented labels in the same pair of known constant blocks have
identical values. This is the exact sumset-clique inference in the census. -/
theorem block_pair {A B C X Y : Int → Prop} {fA fB fC : Int → G}
    (h : Literal L A B C fA fB fC)
    (hX : ∀ x, X x → B x) (hY : ∀ y, Y y → C y)
    (hx : ConstantOn fB X) (hy : ConstantOn fC Y)
    {a a' : Int} (ha : A a) (ha' : A a')
    (hr : Represented X Y a) (hr' : Represented X Y a') : fA a = fA a' := by
  obtain ⟨b,c,hb,hc,hs⟩ := hr
  obtain ⟨b',c',hb',hc',hs'⟩ := hr'
  have e := h a b c ha (hX b hb) (hY c hc) hs
  have e' := h a' b' c' ha' (hX b' hb') (hY c' hc') hs'
  rw [← hx b b' hb hb', ← hy c c' hc hc'] at e'
  exact triple_unique_first L e e'

/-- Literal unit/d-shift edge transfers a known zero increment, after
subtracting the common affine slope. -/
theorem shift_transfer {A B C : Int → Prop} {fA fB fC : Int → G}
    (h : Literal L A B C fA fB fC)
    {x y d : Int} (hx : A x) (hxd : A (x+d))
    (hy : B y) (hyd : B (y+d)) (hz : C (-x-y-d))
    (hzero : fA (x+d) = fA x) : fB y = fB (y+d) := by
  have e := h (x+d) y (-x-y-d) hxd hy hz (by omega)
  have e' := h x (y+d) (-x-y-d) hx hyd hz (by omega)
  rw [hzero] at e
  exact triple_unique_second L e e'

/-- A slope is represented by an additive map on integer labels. This
normalization includes torsion groups and never cancels a scalar multiple. -/
theorem normalize {A B C : Int → Prop} {fA fB fC w : Int → G}
    (h : Literal L A B C fA fB fC)
    (wadd : ∀ x y, w (x+y) = L.add (w x) (w y))
    (wzero : w 0 = L.zero) :
    Literal L A B C (fun x => L.add (fA x) (w (-x)))
      (fun x => L.add (fB x) (w (-x))) (fun x => L.add (fC x) (w (-x))) := by
  intro a b c ha hb hc hs
  have e := h a b c ha hb hc hs
  unfold Triple at e ⊢
  have rearrange (a b c d : G) :
      L.add (L.add a b) (L.add c d) = L.add (L.add a c) (L.add b d) := by
    rw [L.assoc a b, ← L.assoc b c d, L.comm b c, L.assoc c b d, ← L.assoc a c]
  rw [rearrange (fA a) (w (-a)) (fB b) (w (-b)),
    rearrange (L.add (fA a) (fB b)) (L.add (w (-a)) (w (-b))) (fC c) (w (-c)),
    e, L.zero_add, ← wadd, ← wadd]
  have hz : -a + -b + -c = 0 := by omega
  rw [hz,wzero]

/-- Adding a newly represented label to a known constant block is valid. -/
theorem merge_blocks {A B C X Y U V : Int → Prop} {fA fB fC : Int → G}
    (h : Literal L A B C fA fB fC)
    (hX : ∀ x, X x → B x) (hY : ∀ y, Y y → C y)
    (hx : ConstantOn fB X) (hy : ConstantOn fC Y)
    (hU : ∀ x, U x → A x) (hV : ∀ x, V x → A x)
    (hu : ConstantOn fA U) (hv : ConstantOn fA V)
    {a a' : Int} (ha : U a) (ha' : V a')
    (hr : Represented X Y a) (hr' : Represented X Y a') :
    ConstantOn fA (fun x => U x ∨ V x) := by
  have bridge := block_pair L h hX hY hx hy (hU a ha) (hV a' ha') hr hr'
  intro x y hx' hy'
  rcases hx' with hxu|hxv <;> rcases hy' with hyu|hyv
  · exact hu x y hxu hyu
  · exact (hu x a hxu ha).trans (bridge.trans (hv a' y ha' hyv))
  · exact (hv x a' hxv ha').trans (bridge.symm.trans (hu a y ha hyu))
  · exact hv x y hxv hyv

/-- The graph in the implementation is induced on retained labels. -/
inductive Reach {V : Type v} (R : V → V → Prop) (keep : V → Prop) : V → V → Prop
  | refl (a : V) : keep a → Reach R keep a a
  | step {a b c : V} : Reach R keep a b → R b c → keep c → Reach R keep a c

variable {V : Type v} {R : V → V → Prop} {keep : V → Prop}

theorem reach_endpoints {a b : V} (h : Reach R keep a b) : keep a ∧ keep b := by
  induction h with
  | refl ha => exact ⟨ha,ha⟩
  | step h _ hc ih => exact ⟨ih.1,hc⟩

theorem reach_constant {f : V → G}
    (hedge : ∀ a b, keep a → keep b → R a b → f a = f b)
    {a b : V} (h : Reach R keep a b) : f a = f b := by
  induction h with
  | refl _ => rfl
  | step h e hc ih => exact ih.trans (hedge _ _ (reach_endpoints h).2 hc e)

/-- A disconnected induced graph has no direct edge between its separated
vertices, and each common neighbor is a deleted vertex. -/
theorem separator_common {a b : V} (ha : keep a) (hb : keep b)
    (h : ¬ Reach R keep a b) :
    ¬ R a b ∧ (∀ c, R a c → R c b → ¬ keep c) := by
  constructor
  · intro e
    exact h (Reach.step (Reach.refl a ha) e hb)
  · intro c e e' hc
    exact h (Reach.step (Reach.step (Reach.refl a ha) e hc) e' hb)

/-- An explicit graph walk with its vertices after the initial endpoint. -/
inductive Walk {V : Type v} (R : V → V → Prop) : V → List V → V → Prop
  | nil (a : V) : Walk R a [] a
  | cons {a b c : V} {xs : List V} : R a b → Walk R b xs c → Walk R a (b::xs) c

theorem reach_trans {a b c : V} (h : Reach R keep a b) (h' : Reach R keep b c) : Reach R keep a c := by
  induction h' with
  | refl _ => exact h
  | step _ e hc ih => exact Reach.step ih e hc

theorem walk_kept {a b : V} {xs : List V} (w : Walk R a xs b)
    (ha : keep a) (hx : ∀ x, x ∈ xs → keep x) : Reach R keep a b := by
  induction w with
  | nil a => exact Reach.refl a ha
  | @cons a b c xs e p ih =>
    have hb : keep b := hx b (by simp)
    have hp : Reach R keep b c := ih hb (by intro x h; exact hx x (by simp [h]))
    exact reach_trans (Reach.step (Reach.refl a ha) e hb) hp

/-- Completeness of branching on the vertices of any surviving path:
if the target deletion set separates the endpoints, some vertex of that
path belongs to the target deletion set. -/
theorem separator_hits_walk {a b : V} {xs : List V} (w : Walk R a xs b)
    (ha : keep a) (sep : ¬ Reach R keep a b) : ∃ x, x ∈ xs ∧ ¬ keep x := by
  classical
  by_cases hn : ∃ x, x ∈ xs ∧ ¬ keep x
  · exact hn
  · exfalso
    apply sep
    apply walk_kept w ha
    intro x hx
    by_cases h : keep x
    · exact h
    · exact False.elim (hn ⟨x,hx,h⟩)

/-- Padding a support or expanding a radius is justified once every new
label has a representation from the old two supports. -/
theorem extend_constant {A B C B0 C0 : Int → Prop}
    {fA fB fC : Int → G} {a0 b0 c0 : G}
    (h : Literal L A B C fA fB fC)
    (hB : ∀ x, B0 x → B x) (hC : ∀ x, C0 x → C x)
    (hb : ∀ x, B0 x → fB x = b0) (hc : ∀ x, C0 x → fC x = c0)
    (hzero : Triple L a0 b0 c0)
    (hrepr : ∀ a, A a → Represented B0 C0 a) : ∀ a, A a → fA a = a0 := by
  intro a ha
  obtain ⟨b,c,hb',hc',hs⟩ := hrepr a ha
  have e := h a b c ha (hB b hb') (hC c hc') hs
  rw [hb b hb',hc c hc'] at e
  exact triple_unique_first L e hzero

#print axioms triple_unique_first
#print axioms block_pair
#print axioms shift_transfer
#print axioms normalize
#print axioms merge_blocks
#print axioms reach_constant
#print axioms separator_common
#print axioms separator_hits_walk
#print axioms extend_constant

end BlockMerge91
