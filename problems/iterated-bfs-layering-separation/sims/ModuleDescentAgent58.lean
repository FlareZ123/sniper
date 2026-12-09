import Std

namespace ModuleDescent

universe u v
variable {V : Type u} {Q : Type v}

-- Walk length, including length zero. Distances use the least such length.
inductive Walk {X : Type u} (R : X -> X -> Prop) : Nat -> X -> X -> Prop
  | nil (x : X) : Walk R 0 x x
  | cons {n : Nat} {x y z : X} : R x y -> Walk R n y z -> Walk R (n+1) x z

def Within {X : Type u} (R : X -> X -> Prop) (n : Nat) (x y : X) : Prop :=
  Exists fun k => k <= n /\ Walk R k x y

def AtDist {X : Type u} (R : X -> X -> Prop) (n : Nat) (x y : X) : Prop :=
  Within R n x y /\ forall k, k < n -> Not (Within R k x y)

-- Collapse within-module steps. No shortest-path choices are required.
theorem projectWalk (H : V -> V -> Prop) (B : Q -> Q -> Prop) (p : V -> Q)
    (project : forall x y, H x y -> p x = p y \/ B (p x) (p y))
    {n : Nat} {x y : V} (w : Walk H n x y) : Within B n (p x) (p y) := by
  induction w with
  | nil x => exact ⟨0, Nat.le_refl _, Walk.nil _⟩
  | @cons n x y z edge tail ih =>
    obtain ⟨k, hk, walk⟩ := ih
    rcases project x y edge with same | different
    · exact ⟨k, by omega, by simpa [same] using walk⟩
    · exact ⟨k+1, by omega, Walk.cons different walk⟩

-- Every positive-length quotient walk lifts with freely specified endpoints.
theorem liftWalk (H : V -> V -> Prop) (B : Q -> Q -> Prop) (p : V -> Q)
    (surj : Function.Surjective p)
    (lift : forall x y, B (p x) (p y) -> H x y)
    {n : Nat} {c d : Q} (w : Walk B n c d) :
    forall x y, p x = c -> p y = d -> (0 < n \/ x = y) -> Walk H n x y := by
  induction w with
  | nil c =>
    intro x y hx hy h
    rcases h with bad | same
    · omega
    · subst y
      exact Walk.nil _
  | @cons n c e d edge tail ih =>
    intro x y hx hy _
    by_cases hz : n = 0
    · subst n
      cases tail
      exact Walk.cons (lift x y (by simpa [hx, hy] using edge)) (Walk.nil _)
    · obtain ⟨z, hze⟩ := surj e
      exact Walk.cons (lift x z (by simpa [hx, hze] using edge))
        (ih z y hze hy (Or.inl (by omega)))

theorem walkZeroEq {X : Type u} {R : X -> X -> Prop} {x y : X}
    (w : Walk R 0 x y) : x = y := by
  cases w
  rfl

-- Between different modules, all finite metric distances agree with the quotient.
theorem withinEquivalent (H : V -> V -> Prop) (B : Q -> Q -> Prop) (p : V -> Q)
    (surj : Function.Surjective p)
    (project : forall x y, H x y -> p x = p y \/ B (p x) (p y))
    (lift : forall x y, B (p x) (p y) -> H x y)
    {n : Nat} {x y : V} (different : Not (p x = p y)) :
    Within H n x y <-> Within B n (p x) (p y) := by
  constructor
  · intro ⟨k, hk, w⟩
    obtain ⟨l, hl, w'⟩ := projectWalk H B p project w
    exact ⟨l, by omega, w'⟩
  · intro ⟨k, hk, w⟩
    have hp : 0 < k := by
      by_cases hz : k = 0
      · subst k
        exact False.elim (different (walkZeroEq w))
      · omega
    exact ⟨k, hk, liftWalk H B p surj lift w x y rfl rfl (Or.inl hp)⟩

theorem distanceEquivalent (H : V -> V -> Prop) (B : Q -> Q -> Prop) (p : V -> Q)
    (surj : Function.Surjective p)
    (project : forall x y, H x y -> p x = p y \/ B (p x) (p y))
    (lift : forall x y, B (p x) (p y) -> H x y)
    {n : Nat} {x y : V} (different : Not (p x = p y)) :
    AtDist H n x y <-> AtDist B n (p x) (p y) := by
  unfold AtDist
  constructor
  · intro ⟨h, minimal⟩
    refine ⟨(withinEquivalent H B p surj project lift different).mp h, ?_⟩
    intro k hk hq
    exact minimal k hk ((withinEquivalent H B p surj project lift different).mpr hq)
  · intro ⟨h, minimal⟩
    refine ⟨(withinEquivalent H B p surj project lift different).mpr h, ?_⟩
    intro k hk hh
    exact minimal k hk ((withinEquivalent H B p surj project lift different).mp hh)

-- A proper root module has diameter at most two via any external neighbor.
theorem rootModuleWithinTwo (H : V -> V -> Prop) (B : Q -> Q -> Prop) (p : V -> Q)
    (sym : forall x y, H x y -> H y x)
    (lift : forall x y, B (p x) (p y) -> H x y)
    {x y z : V} (same : p x = p y) (external : B (p x) (p z)) :
    Within H 2 x y := by
  have h1 := lift x z external
  have h2 := sym y z (lift y z (by simpa [same] using external))
  exact ⟨2, Nat.le_refl _, Walk.cons h1 (Walk.cons h2 (Walk.nil _))⟩

-- A path whose endpoints disagree on a predicate contains a crossing edge.
theorem crossingAlongWalk {X : Type u} {R : X -> X -> Prop} {C : X -> Prop}
    {n : Nat} {x y : X} (w : Walk R n x y) (hx : C x) (hy : Not (C y)) :
    Exists fun u => Exists fun v => C u /\ Not (C v) /\ R u v := by
  induction w with
  | nil x => exact False.elim (hy hx)
  | @cons n x z y edge tail ih =>
    classical
    by_cases hz : C z
    · exact ih hz hy
    · exact ⟨x, z, hx, hz, edge⟩

-- A sphere component that crosses a module boundary must contain the entire
-- module, provided sphere membership is constant on that (non-root) module.
theorem wholeModuleInComponent (H : V -> V -> Prop) (B : Q -> Q -> Prop) (p : V -> Q)
    (project : forall x y, H x y -> p x = p y \/ B (p x) (p y))
    (lift : forall x y, B (p x) (p y) -> H x y)
    (S C : V -> Prop) (inside : forall x, C x -> S x)
    (closed : forall x y, C x -> S y -> H x y -> C y)
    (c : Q) (uniform : forall x y, p x = c -> p y = c -> S x -> S y)
    (sym : forall x y, H x y -> H y x)
    {n : Nat} {x y : V}
    (walk : Walk (fun u v => C u /\ C v /\ H u v) n x y)
    (hx : p x = c) (hy : Not (p y = c)) : forall z, p z = c -> C z := by
  intro z hz
  obtain ⟨u, v, hu, hv, hcu, hcv, edge⟩ := crossingAlongWalk
    (C := fun u => p u = c) walk hx hy
  have different : Not (p u = p v) := by
    intro eq
    exact hv (eq.symm.trans hu)
  have qedge : B (p u) (p v) := (project u v edge).resolve_left different
  have h_zv : H z v := lift z v (by simpa [hz, hu] using qedge)
  exact closed v z hcv (uniform u z hu hz (inside u hcu)) (sym z v h_zv)

-- No outside neighbor of a root-module vertex can belong to a sphere of
-- distance at least two around that root; all such neighbors touch the root.
theorem farRootModuleNoExit (H : V -> V -> Prop) (B : Q -> Q -> Prop) (p : V -> Q)
    (project : forall x y, H x y -> p x = p y \/ B (p x) (p y))
    (lift : forall x y, B (p x) (p y) -> H x y)
    {r x y : V} {n : Nat} (same : p r = p x) (outside : Not (p y = p r))
    (edge : H x y) (far : 2 <= n) (dist : AtDist H n r y) : False := by
  have different : Not (p x = p y) := by
    intro eq
    exact outside (eq.symm.trans same.symm)
  have qedge := (project x y edge).resolve_left different
  have h : H r y := lift r y (by simpa [same] using qedge)
  exact dist.2 1 (by omega) ⟨1, Nat.le_refl _, Walk.cons h (Walk.nil _)⟩

-- Distances from an adjacent endpoint pair are the minimum of the two
-- singleton distances. For a third module, both distances lift exactly.
def WithinPair {X : Type u} (R : X -> X -> Prop) (n : Nat) (r s y : X) : Prop :=
  Within R n r y \/ Within R n s y

def AtDistPair {X : Type u} (R : X -> X -> Prop) (n : Nat) (r s y : X) : Prop :=
  WithinPair R n r s y /\ forall k, k < n -> Not (WithinPair R k r s y)

theorem pairDistanceEquivalent (H : V -> V -> Prop) (B : Q -> Q -> Prop) (p : V -> Q)
    (surj : Function.Surjective p)
    (project : forall x y, H x y -> p x = p y \/ B (p x) (p y))
    (lift : forall x y, B (p x) (p y) -> H x y)
    {n : Nat} {r s y : V} (hr : Not (p r = p y)) (hs : Not (p s = p y)) :
    AtDistPair H n r s y <-> AtDistPair B n (p r) (p s) (p y) := by
  have equivalence (k : Nat) : WithinPair H k r s y <->
      WithinPair B k (p r) (p s) (p y) := by
    unfold WithinPair
    rw [withinEquivalent H B p surj project lift hr,
        withinEquivalent H B p surj project lift hs]
  unfold AtDistPair
  constructor
  · intro h
    exact ⟨(equivalence n).mp h.1, fun k hk hq => h.2 k hk ((equivalence k).mpr hq)⟩
  · intro h
    exact ⟨(equivalence n).mpr h.1, fun k hk hh => h.2 k hk ((equivalence k).mp hh)⟩

-- The quotient of an induced connected component is connected in its image.
def PartImage (p : V -> Q) (C : V -> Prop) (c : Q) : Prop :=
  Exists fun x => C x /\ p x = c

theorem quotientComponentWalk (H : V -> V -> Prop) (B : Q -> Q -> Prop) (p : V -> Q)
    (project : forall x y, H x y -> p x = p y \/ B (p x) (p y))
    (C : V -> Prop) {n : Nat} {x y : V}
    (walk : Walk (fun u v => C u /\ C v /\ H u v) n x y) :
    Within (fun c d => PartImage p C c /\ PartImage p C d /\ B c d) n (p x) (p y) := by
  apply projectWalk _ _ p _ walk
  intro u v edge
  rcases project u v edge.2.2 with same | qedge
  · exact Or.inl same
  · exact Or.inr ⟨⟨u, edge.1, rfl⟩, ⟨v, edge.2.1, rfl⟩, qedge⟩

-- A quotient neighbor in the same sphere cannot lie outside the image of
-- the component. This supplies component maximality, not just connectivity.
theorem quotientComponentClosed (H : V -> V -> Prop) (B : Q -> Q -> Prop) (p : V -> Q)
    (surj : Function.Surjective p)
    (lift : forall x y, B (p x) (p y) -> H x y)
    (S C : V -> Prop) (T : Q -> Prop)
    (closed : forall x y, C x -> S y -> H x y -> C y)
    (sphereLift : forall x, T (p x) -> S x)
    {c d : Q} (hc : PartImage p C c) (edge : B c d) (hd : T d) :
    PartImage p C d := by
  obtain ⟨x, hx, hxc⟩ := hc
  obtain ⟨y, hyd⟩ := surj d
  exact ⟨y, closed x y hx (sphereLift y (by simpa [hyd] using hd))
    (lift x y (by simpa [hxc, hyd] using edge)), hyd⟩

#print axioms projectWalk
#print axioms liftWalk
#print axioms walkZeroEq
#print axioms withinEquivalent
#print axioms distanceEquivalent
#print axioms rootModuleWithinTwo
#print axioms crossingAlongWalk
#print axioms wholeModuleInComponent
#print axioms farRootModuleNoExit
#print axioms pairDistanceEquivalent
#print axioms quotientComponentWalk
#print axioms quotientComponentClosed

end ModuleDescent
