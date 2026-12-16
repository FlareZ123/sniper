import Std

namespace SharpWidth99

-- Reachability inside an arbitrary induced vertex predicate. The proof of
-- exact component isolation does not assume any monotonicity of BFS rank.
inductive ReachWithin {V : Type} (adj : V -> V -> Prop) (W : V -> Prop) : V -> V -> Prop where
  | refl {x : V} (hx : W x) : ReachWithin adj W x x
  | step {x y z : V} (hx : W x) (hxy : adj x y) (hyz : ReachWithin adj W y z) :
      ReachWithin adj W x z

namespace ReachWithin

theorem startInside {V : Type} {adj : V -> V -> Prop} {W : V -> Prop}
    {x y : V} (h : ReachWithin adj W x y) : W x := by
  cases h with
  | refl hx => exact hx
  | step hx _ _ => exact hx

theorem lift {V : Type} {adj : V -> V -> Prop} {C W : V -> Prop}
    {x y : V} (incl : forall v, C v -> W v) (p : ReachWithin adj C x y) :
    ReachWithin adj W x y := by
  induction p with
  | refl hx => exact ReachWithin.refl (incl _ hx)
  | step hx hxy _ ih => exact ReachWithin.step (incl _ hx) hxy ih

theorem stay {V : Type} {adj : V -> V -> Prop} {C W : V -> Prop}
    {x y : V} (p : ReachWithin adj W x y) (hx : C x)
    (boundary : forall u v, C u -> adj u v -> W v -> C v) : C y := by
  induction p with
  | refl _ => exact hx
  | step _ hxy pyz ih =>
    exact ih (boundary _ _ hx hxy (startInside pyz))

end ReachWithin

def window {V : Type} (dist : V -> Nat) (D w : Nat) (v : V) : Prop :=
  D <= dist v /\ dist v < D+w

-- Every core vertex lies in the window, while every external neighbor is
-- exactly one layer earlier. Connectedness is encoded as actual core walks.
-- The window component is *exactly* the core, not merely a supergraph.
theorem exactComponent {V : Type} (adj : V -> V -> Prop) (C : V -> Prop)
    (dist : V -> Nat) (D w : Nat) (root x : V)
    (hroot : dist root = 0) (hD : 0 < D) (hx : C x)
    (span : forall v, C v -> D <= dist v /\ dist v < D+w)
    (pred : forall u v, C u -> adj u v -> Not (C v) -> dist v+1=D)
    (conn : forall v, C v -> ReachWithin adj C x v) :
    (Not (window dist D w root)) /\
      (forall v, ReachWithin adj (window dist D w) x v <-> C v) := by
  constructor
  · intro h
    unfold window at h
    omega
  · intro v
    constructor
    · intro p
      apply ReachWithin.stay p hx
      intro u z hu huz hz
      by_cases h : C z
      · exact h
      · have hb := pred u z hu huz h
        unfold window at hz
        omega
    · intro hv
      exact ReachWithin.lift span (conn v hv)

-- A fresh block may use three distinct reserved slots at birth; a base
-- block uses two. Exactly R-2 rounds of amplification are feasible.
theorem basePort (R j : Nat) (hR : 3 <= R) (hj : 1 <= j) (ht : j <= R-2) :
    0 < R-2-(j-1) := by omega

theorem newbornPort (R tau j : Nat) (hR : 3 <= R) (htau : 1 <= tau)
    (hjt : tau < j) (hj : j <= R-2) :
    0 < R-3-(j-tau-1) := by omega

-- The integer radius bound for unported connector interiors: their two
-- endpoint distances add to K, so one is within floor(K/2).
theorem nearestEndpoint (K x y : Nat) (h : x+y=K) : x <= K/2 \/ y <= K/2 := by
  omega

-- With a single mark per damaged cell and N=r+1, the rank induction always
-- has two intact modules until the last allowed deletion state.
theorem intactModules (r damaged intact : Nat) (h : r+1 <= damaged+intact)
    (hd : damaged < r) : 2 <= intact := by omega

theorem survivingModule (r damaged intact : Nat) (h : r+1 <= damaged+intact)
    (hd : damaged <= r) : 1 <= intact := by omega

#print axioms ReachWithin.startInside
#print axioms ReachWithin.lift
#print axioms ReachWithin.stay
#print axioms exactComponent
#print axioms basePort
#print axioms newbornPort
#print axioms nearestEndpoint
#print axioms intactModules
#print axioms survivingModule

end SharpWidth99
