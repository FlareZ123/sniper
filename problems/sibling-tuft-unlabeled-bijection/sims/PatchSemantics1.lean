import Std

/-! Graph-theoretic core of the two chain-cancellation bijections.
No external graph library is required. This file checks the semantic lemmas
for true/false twins, the sibling quotient, clique patches, private leaves,
and uniform clique/independent-block expansion. The finite signed-path
cancellation is separate (SiblingTuft121.lean). -/

namespace PatchSemantics1

universe u v w

structure Graph (V : Type u) where
  adj : V → V → Prop
  symm : ∀ {x y}, adj x y → adj y x
  irrefl : ∀ x, ¬ adj x x

def Closed {V : Type u} (G : Graph V) (x y : V) : Prop := x = y ∨ G.adj x y

def TrueTwin {V : Type u} (G : Graph V) (x y : V) : Prop :=
  ∀ z, Closed G x z ↔ Closed G y z

def FalseTwin {V : Type u} (G : Graph V) (x y : V) : Prop :=
  ∀ z, G.adj x z ↔ G.adj y z

def TwinFree {V : Type u} (G : Graph V) : Prop :=
  ∀ x y, TrueTwin G x y → x = y

theorem closed_refl {V : Type u} (G : Graph V) (x : V) : Closed G x x := Or.inl rfl

theorem closed_symm {V : Type u} {G : Graph V} {x y : V} :
    Closed G x y → Closed G y x := by
  rintro (h | h)
  · exact Or.inl h.symm
  · exact Or.inr (G.symm h)

theorem true_refl {V : Type u} (G : Graph V) (x : V) : TrueTwin G x x := fun _ => Iff.rfl

theorem true_symm {V : Type u} {G : Graph V} {x y : V} (h : TrueTwin G x y) :
    TrueTwin G y x := fun z => (h z).symm

theorem true_trans {V : Type u} {G : Graph V} {x y z : V}
    (h : TrueTwin G x y) (k : TrueTwin G y z) : TrueTwin G x z :=
  fun a => (h a).trans (k a)

theorem false_refl {V : Type u} (G : Graph V) (x : V) : FalseTwin G x x := fun _ => Iff.rfl

theorem false_symm {V : Type u} {G : Graph V} {x y : V} (h : FalseTwin G x y) :
    FalseTwin G y x := fun z => (h z).symm

theorem false_trans {V : Type u} {G : Graph V} {x y z : V}
    (h : FalseTwin G x y) (k : FalseTwin G y z) : FalseTwin G x z :=
  fun a => (h a).trans (k a)

theorem true_adj {V : Type u} {G : Graph V} {x y : V}
    (h : TrueTwin G x y) (ne : x ≠ y) : G.adj x y := by
  rcases (h y).mpr (closed_refl G y) with e | e
  · exact False.elim (ne e)
  · exact e

theorem false_nonadj {V : Type u} {G : Graph V} {x y : V}
    (h : FalseTwin G x y) : ¬ G.adj x y :=
  fun e => G.irrefl y ((h y).mp e)

theorem true_external {V : Type u} {G : Graph V} {x y z : V}
    (h : TrueTwin G x y) (hx : x ≠ z) (hy : y ≠ z) : G.adj x z ↔ G.adj y z := by
  constructor
  · intro e
    rcases (h z).mp (Or.inr e) with e' | e'
    · exact False.elim (hy e')
    · exact e'
  · intro e
    rcases (h z).mpr (Or.inr e) with e' | e'
    · exact False.elim (hx e')
    · exact e'

/-- A vertex cannot have both a distinct true twin and a distinct false twin. -/
theorem nontrivial_twin_types_disjoint {V : Type u} {G : Graph V} {x y z : V}
    (ht : TrueTwin G x y) (hf : FalseTwin G x z) (hy : x ≠ y) (hz : x ≠ z) : False := by
  have xy := true_adj ht hy
  have xz := false_nonadj hf
  have yz : y ≠ z := by
    intro eq
    exact xz (eq ▸ xy)
  have zy := (hf y).mp xy
  exact xz ((true_external ht hz yz).mpr (G.symm zy))

/-- Closed adjacency is constant across the true-twin classes in both arguments. -/
theorem true_closed_congr {V : Type u} {G : Graph V} {x x' y y' : V}
    (hx : TrueTwin G x x') (hy : TrueTwin G y y') :
    Closed G x y ↔ Closed G x' y' := by
  constructor
  · intro h
    exact closed_symm ((hy x').mp (closed_symm ((hx y).mp h)))
  · intro h
    exact closed_symm ((hy x).mpr (closed_symm ((hx y').mpr h)))

def trueSetoid {V : Type u} (G : Graph V) : Setoid V where
  r := TrueTwin G
  iseqv := ⟨true_refl G, true_symm, true_trans⟩

abbrev TwinQuot {V : Type u} (G : Graph V) := Quotient (trueSetoid G)

def qmk {V : Type u} (G : Graph V) (x : V) : TwinQuot G := Quotient.mk _ x

def qClosed {V : Type u} (G : Graph V) (x y : TwinQuot G) : Prop :=
  Quotient.liftOn₂ x y (Closed G) (fun _ _ _ _ hx hy => propext (true_closed_congr hx hy))

@[simp] theorem qClosed_mk {V : Type u} (G : Graph V) (x y : V) :
    qClosed G (qmk G x) (qmk G y) = Closed G x y := rfl

theorem qClosed_refl {V : Type u} (G : Graph V) (x : TwinQuot G) : qClosed G x x := by
  refine Quotient.inductionOn x ?_
  intro x
  exact closed_refl G x

theorem qClosed_symm {V : Type u} (G : Graph V) (x y : TwinQuot G) :
    qClosed G x y → qClosed G y x := by
  refine Quotient.inductionOn₂ x y ?_
  intro x y
  exact closed_symm

def quotientGraph {V : Type u} (G : Graph V) : Graph (TwinQuot G) where
  adj x y := x ≠ y ∧ qClosed G x y
  symm := fun ⟨ne, h⟩ => ⟨Ne.symm ne, qClosed_symm G _ _ h⟩
  irrefl := fun _ ⟨ne, _⟩ => ne rfl

@[simp] theorem quotient_closed {V : Type u} (G : Graph V) (x y : TwinQuot G) :
    Closed (quotientGraph G) x y ↔ qClosed G x y := by
  constructor
  · rintro (rfl | ⟨_, h⟩)
    · exact qClosed_refl G _
    · exact h
  · intro h
    by_cases eq : x = y
    · exact Or.inl eq
    · exact Or.inr ⟨eq, h⟩

/-- Projected closed adjacency is precisely the original closed adjacency. -/
theorem quotient_projection {V : Type u} (G : Graph V) (x y : V) :
    Closed (quotientGraph G) (qmk G x) (qmk G y) ↔ Closed G x y := by
  exact quotient_closed G _ _

theorem quotient_mk_eq_iff {V : Type u} (G : Graph V) (x y : V) :
    qmk G x = qmk G y ↔ TrueTwin G x y := by
  constructor
  · intro h
    exact @Quotient.exact V (trueSetoid G) x y h
  · intro h
    exact @Quotient.sound V (trueSetoid G) x y h

/-- Contracting maximal true-twin classes creates no new true twins. -/
theorem quotient_twin_free {V : Type u} (G : Graph V) : TwinFree (quotientGraph G) := by
  intro x y
  refine Quotient.inductionOn₂ x y ?_
  intro x y h
  apply Quotient.sound
  intro z
  exact (quotient_projection G x z).symm.trans ((h (qmk G z)).trans (quotient_projection G y z))

theorem quotient_cross_adj {V : Type u} (G : Graph V) (x y : V)
    (ne : qmk G x ≠ qmk G y) : (quotientGraph G).adj (qmk G x) (qmk G y) ↔ G.adj x y := by
  constructor
  · intro h
    rcases (show Closed G x y from h.2) with eq | e
    · exact False.elim (ne (congrArg (qmk G) eq))
    · exact e
  · intro e
    exact ⟨ne, Or.inr e⟩

/-- Clique blow-up of a base graph; every patch must be nonempty (surjectivity). -/
def cliqueBlowup {R : Type u} {M : Type v} (G : Graph M) (p : R → M) : Graph R where
  adj x y := x ≠ y ∧ Closed G (p x) (p y)
  symm := fun ⟨ne, h⟩ => ⟨ne.symm, closed_symm h⟩
  irrefl := fun _ ⟨ne, _⟩ => ne rfl

@[simp] theorem blowup_closed {R : Type u} {M : Type v} (G : Graph M) (p : R → M) (x y : R) :
    Closed (cliqueBlowup G p) x y ↔ Closed G (p x) (p y) := by
  constructor
  · rintro (rfl | ⟨_, h⟩)
    · exact closed_refl G _
    · exact h
  · intro h
    by_cases eq : x = y
    · exact Or.inl eq
    · exact Or.inr ⟨eq, h⟩

/-- The clique patches over a true-twin-free base are exactly the maximal
true-twin classes, even when some patches contain just one root. -/
theorem blowup_true_iff_patch {R : Type u} {M : Type v} (G : Graph M) (p : R → M)
    (surj : Function.Surjective p) (free : TwinFree G) (x y : R) :
    TrueTwin (cliqueBlowup G p) x y ↔ p x = p y := by
  constructor
  · intro h
    apply free
    intro z
    obtain ⟨w, rfl⟩ := surj z
    exact (blowup_closed G p x w).symm.trans ((h w).trans (blowup_closed G p y w))
  · intro e z
    exact (blowup_closed G p x z).trans (e ▸ (blowup_closed G p y z).symm)

/-- The canonical blow-up over the twin quotient recovers all original edges. -/
theorem quotient_blowup_adj {V : Type u} (G : Graph V) (x y : V) :
    (cliqueBlowup (quotientGraph G) (qmk G)).adj x y ↔ G.adj x y := by
  constructor
  · intro ⟨ne, h⟩
    rcases (quotient_projection G x y).mp h with eq | e
    · exact False.elim (ne eq)
    · exact e
  · intro e
    exact ⟨fun h => G.irrefl y (h ▸ e), (quotient_projection G x y).mpr (Or.inr e)⟩

/-- Nonempty walks, plus reflexivity. -/
inductive Reach {V : Type u} (G : Graph V) : V → V → Prop where
  | refl (x : V) : Reach G x x
  | step {x y z : V} : G.adj x y → Reach G y z → Reach G x z

def Connected {V : Type u} (G : Graph V) := ∀ x y, Reach G x y

theorem reach_trans {V : Type u} {G : Graph V} {x y z : V}
    (h : Reach G x y) (k : Reach G y z) : Reach G x z := by
  induction h with
  | refl _ => exact k
  | step e _ ih => exact Reach.step e (ih k)

theorem reach_symm {V : Type u} {G : Graph V} {x y : V} (h : Reach G x y) : Reach G y x := by
  induction h with
  | refl x => exact Reach.refl x
  | step e _ ih => exact reach_trans ih (Reach.step (G.symm e) (Reach.refl _))

theorem connected_nonisolated {V : Type u} {G : Graph V} (h : Connected G)
    (x y : V) (ne : x ≠ y) : ∃ z, G.adj x z := by
  cases h x y with
  | refl _ => exact False.elim (ne rfl)
  | step e _ => exact ⟨_, e⟩

/-- Quotienting connected graphs preserves connectivity. -/
theorem quotient_connected {V : Type u} (G : Graph V) (h : Connected G) :
    Connected (quotientGraph G) := by
  intro x y
  refine Quotient.inductionOn₂ x y ?_
  intro x y
  induction h x y with
  | refl x => exact Reach.refl _
  | @step x y z e _ ih =>
    by_cases eq : qmk G x = qmk G y
    · change Reach (quotientGraph G) (qmk G x) (qmk G z)
      rw [eq]
      exact ih
    · exact Reach.step ((quotient_cross_adj G x y eq).mpr e) ih

/-- Any walk in a base graph lifts to a walk in a surjective clique blow-up,
with arbitrary representatives prescribed at its two ends. -/
theorem blowup_lift_reach {R : Type u} {M : Type v} (G : Graph M) (p : R → M)
    (surj : Function.Surjective p) {a b : M} (h : Reach G a b) :
    ∀ x y : R, p x = a → p y = b → Reach (cliqueBlowup G p) x y := by
  induction h with
  | refl a =>
    intro x y hx hy
    by_cases eq : x = y
    · exact eq ▸ Reach.refl x
    · exact Reach.step ⟨eq, Or.inl (hx.trans hy.symm)⟩ (Reach.refl _)
  | @step a b c e _ ih =>
    intro x y hx hy
    obtain ⟨z, hz⟩ := surj b
    have ne : x ≠ z := by
      intro eq
      have he : a = b := hx.symm.trans ((congrArg p eq).trans hz)
      exact G.irrefl b (he ▸ e)
    have he : (cliqueBlowup G p).adj x z := ⟨ne, Or.inr (by simpa only [hx, hz] using e)⟩
    exact Reach.step he (ih z y hz hy)

theorem blowup_connected {R : Type u} {M : Type v} (G : Graph M) (p : R → M)
    (surj : Function.Surjective p) (h : Connected G) : Connected (cliqueBlowup G p) :=
  fun x y => blowup_lift_reach G p surj (h (p x) (p y)) x y rfl rfl

/-- Leafhood by unique neighbor; no finiteness hypothesis is needed. -/
def LeafAt {V : Type u} (G : Graph V) (x p : V) : Prop :=
  G.adj x p ∧ ∀ z, G.adj x z → z = p

theorem true_leaf_pair {V : Type u} {G : Graph V} {x y p : V}
    (leaf : LeafAt G x p) (twin : TrueTwin G x y) (ne : x ≠ y) :
    y = p ∧ LeafAt G y x := by
  have xy := true_adj twin ne
  have yp := leaf.2 y xy
  refine ⟨yp, G.symm xy, ?_⟩
  intro z yz
  by_cases hzx : z = x
  · exact hzx
  exfalso
  have hzy : y ≠ z := by
    intro eq
    exact G.irrefl y (eq.symm ▸ yz)
  have xz := (true_external twin (Ne.symm hzx) hzy).mpr yz
  exact hzy (yp.trans (leaf.2 z xz).symm)

/-- A leaf whose only neighbor has degree one lies in a component of two vertices. -/
theorem two_leaf_reach {V : Type u} {G : Graph V} {x y z : V}
    (hx : LeafAt G x y) (hy : LeafAt G y x) (r : Reach G x z ∨ Reach G y z) :
    z = x ∨ z = y := by
  have aux : ∀ {a b : V}, Reach G a b → (a = x ∨ a = y) → b = x ∨ b = y := by
    intro a b h
    induction h with
    | refl _ => exact id
    | @step a b c e _ ih =>
      intro ha
      apply ih
      rcases ha with rfl | rfl
      · exact Or.inr (hx.2 b e)
      · exact Or.inl (hy.2 b e)
  rcases r with r | r
  · exact aux r (Or.inl rfl)
  · exact aux r (Or.inr rfl)

theorem no_leaf_twins_connected {V : Type u} {G : Graph V} (conn : Connected G)
    {x y p z : V} (leaf : LeafAt G x p) (twin : TrueTwin G x y)
    (zx : z ≠ x) (zy : z ≠ y) : x = y := by
  by_cases ne : x = y
  · exact ne
  exfalso
  obtain ⟨yp, hy⟩ := true_leaf_pair leaf twin ne
  have hx : LeafAt G x y := yp ▸ leaf
  rcases two_leaf_reach hx hy (Or.inl (conn x z)) with e | e
  · exact zx e
  · exact zy e

/-- Attach k private leaves to every marked root; all private leaves are distinct. -/
abbrev PrivateVertex {R : Type u} (marked : R → Prop) (k : Nat) :=
  R ⊕ ({r : R // marked r} × Fin k)

def privateAdj {R : Type u} (H : Graph R) (marked : R → Prop) (k : Nat) :
    PrivateVertex marked k → PrivateVertex marked k → Prop
  | Sum.inl x, Sum.inl y => H.adj x y
  | Sum.inl x, Sum.inr l => x = l.1.1
  | Sum.inr l, Sum.inl x => l.1.1 = x
  | Sum.inr _, Sum.inr _ => False

def privateGraph {R : Type u} (H : Graph R) (marked : R → Prop) (k : Nat) :
    Graph (PrivateVertex marked k) where
  adj := privateAdj H marked k
  symm := by
    intro x y e
    cases x <;> cases y
    · exact H.symm e
    · exact Eq.symm e
    · exact Eq.symm e
    · exact e
  irrefl := by
    intro x e
    cases x
    · exact H.irrefl _ e
    · exact e

@[simp] theorem private_root_adj {R : Type u} (H : Graph R) (marked : R → Prop) (k : Nat) (x y : R) :
    (privateGraph H marked k).adj (Sum.inl x) (Sum.inl y) ↔ H.adj x y := Iff.rfl

@[simp] theorem private_root_closed {R : Type u} (H : Graph R) (marked : R → Prop) (k : Nat) (x y : R) :
    Closed (privateGraph H marked k) (Sum.inl x) (Sum.inl y) ↔ Closed H x y := by
  simp [Closed, privateGraph, privateAdj]

@[simp] theorem private_leaf_root_closed {R : Type u} (H : Graph R) (marked : R → Prop) (k : Nat)
    (x : R) (l : {r : R // marked r} × Fin k) :
    Closed (privateGraph H marked k) (Sum.inl x) (Sum.inr l) ↔ x = l.1.1 := by
  simp [Closed, privateGraph, privateAdj]

theorem private_leaf_is_leaf {R : Type u} (H : Graph R) (marked : R → Prop) (k : Nat)
    (l : {r : R // marked r} × Fin k) :
    LeafAt (privateGraph H marked k) (Sum.inr l) (Sum.inl l.1.1) := by
  refine ⟨rfl, ?_⟩
  intro z e
  cases z with
  | inl z => exact congrArg Sum.inl (Eq.symm e)
  | inr z => exact False.elim e

/-- Two distinct root vertices are true twins after attachment exactly when
    they were true twins before attachment and both are unmarked. -/
theorem private_true_roots {R : Type u} (H : Graph R) (marked : R → Prop) (k : Nat)
    (pos : 0 < k) (x y : R) (ne : x ≠ y) :
    TrueTwin (privateGraph H marked k) (Sum.inl x) (Sum.inl y) ↔
    TrueTwin H x y ∧ ¬ marked x ∧ ¬ marked y := by
  constructor
  · intro h
    refine ⟨?_, ?_, ?_⟩
    · intro z
      simpa only [private_root_closed] using h (Sum.inl z)
    · intro hx
      let l : {r : R // marked r} × Fin k := (⟨x, hx⟩, ⟨0, pos⟩)
      have h' := (h (Sum.inr l)).mp ((private_leaf_root_closed H marked k x l).mpr rfl)
      exact ne ((private_leaf_root_closed H marked k y l).mp h').symm
    · intro hy
      let l : {r : R // marked r} × Fin k := (⟨y, hy⟩, ⟨0, pos⟩)
      have h' := (h (Sum.inr l)).mpr ((private_leaf_root_closed H marked k y l).mpr rfl)
      exact ne ((private_leaf_root_closed H marked k x l).mp h')
  · rintro ⟨h, hx, hy⟩ z
    cases z with
    | inl z => simpa only [private_root_closed] using h z
    | inr l =>
      simp only [private_leaf_root_closed]
      constructor
      · intro e
        exact False.elim (hx (e ▸ l.1.2))
      · intro e
        exact False.elim (hy (e ▸ l.1.2))

theorem private_connected {R : Type u} (H : Graph R) (marked : R → Prop) (k : Nat)
    (conn : Connected H) : Connected (privateGraph H marked k) := by
  have lift : ∀ {x y : R}, Reach H x y →
      Reach (privateGraph H marked k) (Sum.inl x) (Sum.inl y) := by
    intro x y h
    induction h with
    | refl _ => exact Reach.refl _
    | @step a b c e _ ih => exact Reach.step ((private_root_adj H marked k a b).mpr e) ih
  have root : ∀ z : PrivateVertex marked k, ∃ r : R,
      Reach (privateGraph H marked k) z (Sum.inl r) := by
    intro z
    cases z with
    | inl x => exact ⟨x, Reach.refl _⟩
    | inr l => exact ⟨l.1.1, Reach.step (private_leaf_is_leaf H marked k l).1 (Reach.refl _)⟩
  intro x y
  obtain ⟨r, hr⟩ := root x
  obtain ⟨s, hs⟩ := root y
  exact reach_trans hr (reach_trans (lift (conn r s)) (reach_symm hs))

/-- The nontrivial true-twin relation among roots is exactly bare co-membership
    in a patch of the true-twin-free base. -/
theorem marked_patch_true {R : Type u} {M : Type v} (G : Graph M) (p : R → M)
    (surj : Function.Surjective p) (free : TwinFree G)
    (marked : R → Prop) (k : Nat) (pos : 0 < k) (x y : R) (ne : x ≠ y) :
    TrueTwin (privateGraph (cliqueBlowup G p) marked k) (Sum.inl x) (Sum.inl y) ↔
    p x = p y ∧ ¬ marked x ∧ ¬ marked y := by
  rw [private_true_roots _ _ _ pos x y ne, blowup_true_iff_patch G p surj free]

/-- A graph with one clique or independent set at each root. The flag is
    true for a clique, false for an independent block. -/
def uniformBlock {V : Type u} {R : Type v} (H : Graph R) (p : V → R)
    (clique : R → Prop) : Graph V where
  adj x y := (p x = p y ∧ x ≠ y ∧ clique (p x)) ∨
    (p x ≠ p y ∧ H.adj (p x) (p y))
  symm := by
    rintro x y (⟨e, ne, h⟩ | ⟨ne, h⟩)
    · exact Or.inl ⟨e.symm, ne.symm, e ▸ h⟩
    · exact Or.inr ⟨ne.symm, H.symm h⟩
  irrefl := by
    rintro x (⟨_, ne, _⟩ | ⟨ne, _⟩) <;> exact ne rfl

theorem block_cross {V : Type u} {R : Type v} (H : Graph R) (p : V → R) (c : R → Prop)
    (x y : V) (ne : p x ≠ p y) :
    (uniformBlock H p c).adj x y ↔ H.adj (p x) (p y) := by
  constructor
  · rintro (⟨e, _, _⟩ | ⟨_, h⟩)
    · exact False.elim (ne e)
    · exact h
  · exact fun h => Or.inr ⟨ne, h⟩

theorem block_internal {V : Type u} {R : Type v} (H : Graph R) (p : V → R) (c : R → Prop)
    (x y : V) (eq : p x = p y) :
    (uniformBlock H p c).adj x y ↔ x ≠ y ∧ c (p x) := by
  constructor
  · rintro (⟨_, ne, h⟩ | ⟨ne, _⟩)
    · exact ⟨ne, h⟩
    · exact False.elim (ne eq)
  · exact fun ⟨ne, h⟩ => Or.inl ⟨eq, ne, h⟩

theorem block_true_twins {V : Type u} {R : Type v} (H : Graph R) (p : V → R) (c : R → Prop)
    (x y : V) (eq : p x = p y) (hc : c (p x)) : TrueTwin (uniformBlock H p c) x y := by
  intro z
  by_cases e : p x = p z
  · have all : ∀ a : V, p a = p x → Closed (uniformBlock H p c) a z := by
      intro a ha
      by_cases ez : a = z
      · exact Or.inl ez
      · exact Or.inr (Or.inl ⟨ha.trans e, ez, ha.symm ▸ hc⟩)
    exact ⟨fun _ => all y eq.symm, fun _ => all x rfl⟩
  · have ey : p y ≠ p z := fun hy => e (eq.trans hy)
    have hxz : x ≠ z := fun h => e (congrArg p h)
    have hyz : y ≠ z := fun h => ey (congrArg p h)
    simp only [Closed, hxz, hyz, false_or, block_cross H p c x z e, block_cross H p c y z ey, eq]

theorem block_false_twins {V : Type u} {R : Type v} (H : Graph R) (p : V → R) (c : R → Prop)
    (x y : V) (eq : p x = p y) (hc : ¬ c (p x)) : FalseTwin (uniformBlock H p c) x y := by
  intro z
  by_cases e : p x = p z
  · rw [block_internal H p c x z e, block_internal H p c y z (eq.symm.trans e)]
    simp [hc, ← eq]
  · have ey : p y ≠ p z := fun hy => e (eq.trans hy)
    rw [block_cross H p c x z e, block_cross H p c y z ey, eq]

/-- A connected nontrivial root graph has connected block expansions, even
    when some or all blocks are independent. -/
theorem uniform_connected {V : Type u} {R : Type v} (H : Graph R) (p : V → R) (c : R → Prop)
    (surj : Function.Surjective p) (conn : Connected H) (nontrivial : ∀ x : R, ∃ y, x ≠ y) :
    Connected (uniformBlock H p c) := by
  have fiber : ∀ x y : V, p x = p y → Reach (uniformBlock H p c) x y := by
    intro x y e
    obtain ⟨b, nb⟩ := nontrivial (p x)
    obtain ⟨a, edge⟩ := connected_nonisolated conn (p x) b nb
    obtain ⟨z, hz⟩ := surj a
    have ex : H.adj (p x) (p z) := hz.symm ▸ edge
    have nxz : p x ≠ p z := fun e => H.irrefl _ (e ▸ ex)
    have ey : H.adj (p z) (p y) := e ▸ H.symm ex
    have nzy : p z ≠ p y := fun h => H.irrefl _ (h ▸ ey)
    exact Reach.step ((block_cross H p c x z nxz).mpr ex)
      (Reach.step ((block_cross H p c z y nzy).mpr ey) (Reach.refl _))
  have lift : ∀ {a b : R}, Reach H a b → ∀ x y : V, p x = a → p y = b →
      Reach (uniformBlock H p c) x y := by
    intro a b h
    induction h with
    | refl a =>
      intro x y hx hy
      exact fiber x y (hx.trans hy.symm)
    | @step a b d edge _ ih =>
      intro x y hx hy
      obtain ⟨z, hz⟩ := surj b
      have e : H.adj (p x) (p z) := by simpa only [hx, hz] using edge
      have ne : p x ≠ p z := fun h => H.irrefl _ (h ▸ e)
      exact Reach.step ((block_cross H p c x z ne).mpr e) (ih z y hz hy)
  intro x y
  exact lift (conn (p x) (p y)) x y rfl rfl

/-- If every root represents the same independent block, two distinct
    vertices cannot be connected. This is the unique disconnected expansion
    scenario for a connected nonempty root graph. -/
theorem singleton_independent_disconnected {V : Type u} {R : Type v} (H : Graph R)
    (p : V → R) (c : R → Prop) (same : ∀ x y : V, p x = p y)
    (indep : ∀ x, ¬ c (p x)) (x y : V) (ne : x ≠ y) :
    ¬ Connected (uniformBlock H p c) := by
  intro conn
  cases conn x y with
  | refl _ => exact ne rfl
  | @step a b d e _ =>
    exact indep x ((block_internal H p c x b (same x b)).mp e).2

/-- The complementary singleton clique case is connected. -/
theorem singleton_clique_connected {V : Type u} {R : Type v} (H : Graph R)
    (p : V → R) (c : R → Prop) (same : ∀ x y : V, p x = p y)
    (cl : ∀ x, c (p x)) : Connected (uniformBlock H p c) := by
  intro x y
  by_cases eq : x = y
  · exact eq ▸ Reach.refl x
  · exact Reach.step ((block_internal H p c x y (same x y)).mpr ⟨eq, cl x⟩) (Reach.refl _)

/-- A partition of vertices into marked blocks of the specified types and
    singleton bare roots. Here a singleton may have either flag. -/
def ValidBlocks {V : Type u} {R : Type v} (G : Graph V) (p : V → R) (c : R → Prop) : Prop :=
  ∀ x y, p x = p y → (c (p x) → TrueTwin G x y) ∧ (¬ c (p x) → FalseTwin G x y)

theorem valid_blocks_internal {V : Type u} {R : Type v} (G : Graph V) (p : V → R) (c : R → Prop)
    (valid : ValidBlocks G p c) (x y : V) (e : p x = p y) :
    G.adj x y ↔ x ≠ y ∧ c (p x) := by
  constructor
  · intro h
    refine ⟨fun eq => G.irrefl y (eq ▸ h), ?_⟩
    by_cases hc : c (p x)
    · exact hc
    · exact False.elim (false_nonadj ((valid x y e).2 hc) h)
  · rintro ⟨ne, hc⟩
    exact true_adj ((valid x y e).1 hc) ne

/-- Distinct blocks have uniform cross-adjacency, directly from the twin
    hypothesis on each block. This justifies contraction without arbitrary
    choices of representatives. -/
theorem valid_blocks_cross {V : Type u} {R : Type v} (G : Graph V) (p : V → R) (c : R → Prop)
    (valid : ValidBlocks G p c) (x x' y y' : V) (hx : p x = p x') (hy : p y = p y')
    (ne : p x ≠ p y) : G.adj x y ↔ G.adj x' y' := by
  have ext : ∀ a a' b : V, p a = p a' → p a ≠ p b → (G.adj a b ↔ G.adj a' b) := by
    intro a a' b e n
    by_cases hc : c (p a)
    · exact true_external ((valid a a' e).1 hc)
        (fun h => n (congrArg p h)) (fun h => n (e.trans (congrArg p h)))
    · exact (valid a a' e).2 hc b
  have first := ext x x' y hx ne
  have n : p y ≠ p x' := fun h => ne (hx.trans h.symm)
  have second := ext y y' x' hy n
  constructor
  · intro h
    exact G.symm (second.mp (G.symm (first.mp h)))
  · intro h
    exact first.mpr (G.symm (second.mpr (G.symm h)))

/-- Graph contraction along an arbitrary partition, with loops removed. -/
def contracted {V : Type u} {R : Type v} (G : Graph V) (p : V → R) : Graph R where
  adj a b := a ≠ b ∧ ∃ x y, p x = a ∧ p y = b ∧ G.adj x y
  symm := by
    rintro a b ⟨ne, x, y, hx, hy, e⟩
    exact ⟨ne.symm, y, x, hy, hx, G.symm e⟩
  irrefl := fun _ h => h.1 rfl

theorem contracted_cross {V : Type u} {R : Type v} (G : Graph V) (p : V → R) (c : R → Prop)
    (valid : ValidBlocks G p c) (x y : V) (ne : p x ≠ p y) :
    (contracted G p).adj (p x) (p y) ↔ G.adj x y := by
  constructor
  · rintro ⟨_, x', y', hx, hy, e⟩
    exact (valid_blocks_cross G p c valid x x' y y' hx.symm hy.symm ne).mpr e
  · exact fun e => ⟨ne, x, y, rfl, rfl, e⟩

/-- Contracting then expanding recovers every edge, including the edges
    inside marked true-twin blocks and the nonedges inside false-twin blocks. -/
theorem contract_expand_inverse {V : Type u} {R : Type v} (G : Graph V) (p : V → R) (c : R → Prop)
    (valid : ValidBlocks G p c) (x y : V) :
    (uniformBlock (contracted G p) p c).adj x y ↔ G.adj x y := by
  by_cases e : p x = p y
  · exact (block_internal _ _ _ _ _ e).trans (valid_blocks_internal G p c valid x y e).symm
  · exact (block_cross _ _ _ _ _ e).trans (contracted_cross G p c valid x y e)

theorem expand_contract_inverse {V : Type u} {R : Type v} (H : Graph R) (p : V → R) (c : R → Prop)
    (surj : Function.Surjective p) (a b : R) :
    (contracted (uniformBlock H p c) p).adj a b ↔ H.adj a b := by
  constructor
  · rintro ⟨ne, x, y, hx, hy, edge⟩
    have n : p x ≠ p y := fun e => ne (hx.symm.trans (e.trans hy))
    have h := (block_cross H p c x y n).mp edge
    simpa only [hx, hy] using h
  · intro edge
    have ne : a ≠ b := fun e => H.irrefl b (e ▸ edge)
    obtain ⟨x, hx⟩ := surj a
    obtain ⟨y, hy⟩ := surj b
    have n : p x ≠ p y := fun e => ne (hx.symm.trans (e.trans hy))
    exact ⟨ne, x, y, hx, hy, (block_cross H p c x y n).mpr (by simpa only [hx, hy] using edge)⟩

theorem contraction_connected {V : Type u} {R : Type v} (G : Graph V) (p : V → R)
    (surj : Function.Surjective p) (conn : Connected G) : Connected (contracted G p) := by
  have map : ∀ {x y : V}, Reach G x y → Reach (contracted G p) (p x) (p y) := by
    intro x y h
    induction h with
    | refl _ => exact Reach.refl _
    | @step x y z e _ ih =>
      by_cases eq : p x = p y
      · rw [eq]; exact ih
      · exact Reach.step ⟨eq, x, y, rfl, rfl, e⟩ ih
  intro a b
  obtain ⟨x, rfl⟩ := surj a
  obtain ⟨y, rfl⟩ := surj b
  exact map (conn x y)

/-- Induced graph on surviving vertices. -/
def induced {V : Type u} (G : Graph V) (keep : V → Prop) : Graph {x : V // keep x} where
  adj x y := G.adj x.1 y.1
  symm := G.symm
  irrefl := fun x => G.irrefl x.1

/-- A set of removed pendant vertices whose parents all survive. -/
def LeavesRemoved {V : Type u} (G : Graph V) (keep : V → Prop) : Prop :=
  ∀ x, ¬ keep x → ∃ p, keep p ∧ LeafAt G x p

noncomputable def retractLeaves {V : Type u} (G : Graph V) (keep : V → Prop)
    (ok : LeavesRemoved G keep) (x : V) : {x : V // keep x} := by
  classical
  exact if h : keep x then ⟨x, h⟩ else
    ⟨Classical.choose (ok x h), (Classical.choose_spec (ok x h)).1⟩

@[simp] theorem retract_kept {V : Type u} (G : Graph V) (keep : V → Prop)
    (ok : LeavesRemoved G keep) (x : {x : V // keep x}) : retractLeaves G keep ok x.1 = x := by
  classical
  unfold retractLeaves
  simp [x.2]

theorem retract_dropped {V : Type u} (G : Graph V) (keep : V → Prop)
    (ok : LeavesRemoved G keep) (x : V) (h : ¬ keep x) :
    LeafAt G x (retractLeaves G keep ok x).1 := by
  classical
  unfold retractLeaves
  simp only [dite_eq_right h]
  exact (Classical.choose_spec (ok x h)).2

theorem retract_edge {V : Type u} (G : Graph V) (keep : V → Prop)
    (ok : LeavesRemoved G keep) (x y : V) (e : G.adj x y) :
    Closed (induced G keep) (retractLeaves G keep ok x) (retractLeaves G keep ok y) := by
  classical
  by_cases hx : keep x <;> by_cases hy : keep y
  · unfold retractLeaves
    simp only [dite_eq_left hx, dite_eq_left hy]
    exact Or.inr e
  · apply Or.inl
    apply Subtype.ext
    have h := (retract_dropped G keep ok y hy).2 x (G.symm e)
    simpa only [retractLeaves, dite_eq_left hx, dite_eq_right hy] using h
  · apply Or.inl
    apply Subtype.ext
    have h := (retract_dropped G keep ok x hx).2 y e
    simpa only [retractLeaves, dite_eq_right hx, dite_eq_left hy] using h.symm
  · exact False.elim (hy ((retract_dropped G keep ok x hx).2 y e ▸
      (retractLeaves G keep ok x).2))

/-- Simultaneously removing any set of leaves with surviving parents does not
    disconnect the surviving graph. -/
theorem leaf_deletion_connected {V : Type u} (G : Graph V) (keep : V → Prop)
    (ok : LeavesRemoved G keep) (conn : Connected G) : Connected (induced G keep) := by
  have map : ∀ {x y : V}, Reach G x y →
      Reach (induced G keep) (retractLeaves G keep ok x) (retractLeaves G keep ok y) := by
    intro x y h
    induction h with
    | refl _ => exact Reach.refl _
    | @step a b d e _ ih =>
      rcases retract_edge G keep ok a b e with eq | edge
      · rw [eq]; exact ih
      · exact Reach.step edge ih
  intro x y
  have h := map (conn x.1 y.1)
  simpa only [retract_kept] using h

/-- Deleting leaves cannot create a new true-twin pair among unmarked roots
    (roots not incident to any of the deleted leaves). -/
theorem bare_twins_lift {V : Type u} (G : Graph V) (keep : V → Prop)
    (x y : {x : V // keep x})
    (hx : ∀ z, ¬ keep z → ¬ G.adj x.1 z)
    (hy : ∀ z, ¬ keep z → ¬ G.adj y.1 z)
    (tw : TrueTwin (induced G keep) x y) : TrueTwin G x.1 y.1 := by
  intro z
  by_cases hz : keep z
  · have h := tw ⟨z, hz⟩
    have lift : ∀ a : {x : V // keep x},
        Closed (induced G keep) a ⟨z, hz⟩ ↔ Closed G a.1 z := by
      intro a
      constructor
      · rintro (eq | edge)
        · exact Or.inl (congrArg Subtype.val eq)
        · exact Or.inr edge
      · rintro (eq | edge)
        · exact Or.inl (Subtype.ext eq)
        · exact Or.inr edge
    exact (lift x).symm.trans (h.trans (lift y))
  · have ex : x.1 ≠ z := fun e => hz (e ▸ x.2)
    have ey : y.1 ≠ z := fun e => hz (e ▸ y.2)
    simp [Closed, ex, ey, hx z hz, hy z hz]

/-- An adjacency-preserving bijection. No graph-isomorphism oracle is used. -/
structure Iso {V : Type u} {W : Type v} (G : Graph V) (H : Graph W) where
  toFun : V → W
  injective : Function.Injective toFun
  surjective : Function.Surjective toFun
  adj_iff : ∀ x y, G.adj x y ↔ H.adj (toFun x) (toFun y)

theorem iso_closed {V : Type u} {W : Type v} {G : Graph V} {H : Graph W}
    (f : Iso G H) (x y : V) : Closed G x y ↔ Closed H (f.toFun x) (f.toFun y) := by
  constructor
  · rintro (e | e)
    · exact Or.inl (congrArg f.toFun e)
    · exact Or.inr ((f.adj_iff x y).mp e)
  · rintro (e | e)
    · exact Or.inl (f.injective e)
    · exact Or.inr ((f.adj_iff x y).mpr e)

theorem iso_true {V : Type u} {W : Type v} {G : Graph V} {H : Graph W}
    (f : Iso G H) (x y : V) : TrueTwin G x y ↔ TrueTwin H (f.toFun x) (f.toFun y) := by
  constructor
  · intro h z
    obtain ⟨a, rfl⟩ := f.surjective z
    exact (iso_closed f x a).symm.trans ((h a).trans (iso_closed f y a))
  · intro h z
    exact (iso_closed f x z).trans ((h (f.toFun z)).trans (iso_closed f y z).symm)

theorem iso_false {V : Type u} {W : Type v} {G : Graph V} {H : Graph W}
    (f : Iso G H) (x y : V) : FalseTwin G x y ↔ FalseTwin H (f.toFun x) (f.toFun y) := by
  constructor
  · intro h z
    obtain ⟨a, rfl⟩ := f.surjective z
    exact (f.adj_iff x a).symm.trans ((h a).trans (f.adj_iff y a))
  · intro h z
    exact (f.adj_iff x z).trans ((h (f.toFun z)).trans (f.adj_iff y z).symm)

theorem iso_leaf {V : Type u} {W : Type v} {G : Graph V} {H : Graph W}
    (f : Iso G H) (x y : V) : LeafAt G x y ↔ LeafAt H (f.toFun x) (f.toFun y) := by
  constructor
  · intro h
    refine ⟨(f.adj_iff x y).mp h.1, ?_⟩
    intro z edge
    obtain ⟨a, rfl⟩ := f.surjective z
    exact congrArg f.toFun (h.2 a ((f.adj_iff x a).mpr edge))
  · intro h
    exact ⟨(f.adj_iff x y).mpr h.1,
      fun z edge => f.injective (h.2 (f.toFun z) ((f.adj_iff x z).mp edge))⟩

/-- If the removed pendant vertices are enumerated by the marked roots and
    k leaves per root, the private-leaf expansion is isomorphic to the
    original graph. The assumptions on the maps state the chosen enumeration
    of vertices; the conclusion checks every edge and nonedge. -/
def reconstructLeaves {V : Type u} (G : Graph V) (keep : V → Prop)
    (marked : {x : V // keep x} → Prop) (k : Nat)
    (f : PrivateVertex marked k → V) (inj : Function.Injective f)
    (surj : Function.Surjective f) (root : ∀ x, f (Sum.inl x) = x.1)
    (leaf : ∀ l : {r : {x : V // keep x} // marked r} × Fin k,
      LeafAt G (f (Sum.inr l)) l.1.1.1) :
    Iso (privateGraph (induced G keep) marked k) G where
  toFun := f
  injective := inj
  surjective := surj
  adj_iff := by
    intro x y
    cases x with
    | inl x =>
      cases y with
      | inl y =>
        change G.adj x.1 y.1 ↔ G.adj (f (Sum.inl x)) (f (Sum.inl y))
        rw [root, root]
      | inr l =>
        change x = l.1.1 ↔ G.adj (f (Sum.inl x)) (f (Sum.inr l))
        rw [root]
        constructor
        · intro e
          exact G.symm (e.symm ▸ (leaf l).1)
        · intro e
          exact Subtype.ext ((leaf l).2 _ (G.symm e))
    | inr l =>
      cases y with
      | inl y =>
        change l.1.1 = y ↔ G.adj (f (Sum.inr l)) (f (Sum.inl y))
        rw [root]
        constructor
        · intro e
          exact e ▸ (leaf l).1
        · intro e
          exact Subtype.ext ((leaf l).2 _ e).symm
      | inr m =>
        change False ↔ G.adj (f (Sum.inr l)) (f (Sum.inr m))
        constructor
        · exact False.elim
        · intro e
          have eq := (leaf l).2 _ e
          have eq' : f (Sum.inr m) = f (Sum.inl l.1.1) := eq.trans (root _).symm
          cases inj eq'

/-- Any permutation which preserves each block of a valid twin partition is
    an automorphism. This proves independence of arbitrary grouping choices
    of unused vertices within maximal twin classes. -/
def withinBlockIso {V : Type u} {R : Type v} (G : Graph V) (p : V → R) (c : R → Prop)
    (valid : ValidBlocks G p c) (f : V → V) (inj : Function.Injective f)
    (surj : Function.Surjective f) (pres : ∀ x, p (f x) = p x) : Iso G G where
  toFun := f
  injective := inj
  surjective := surj
  adj_iff := by
    intro x y
    by_cases e : p x = p y
    · have h : p (f x) = p (f y) := (pres x).trans (e.trans (pres y).symm)
      rw [valid_blocks_internal G p c valid x y e, valid_blocks_internal G p c valid _ _ h, pres]
      exact and_congr ⟨fun ne h => ne (inj h), fun ne h => ne (congrArg f h)⟩ Iff.rfl
    · exact valid_blocks_cross G p c valid x (f x) y (f y) (pres x).symm (pres y).symm e

end PatchSemantics1
