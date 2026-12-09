import Std

namespace CubeDelay67

-- Literal greedy rule on a loopless finite graph, written without enumeration assumptions.
def step {V : Type} (adj : V → V → Prop) (b : V → Prop) (v : V) : Prop :=
  b v ∨ ∃ u, b u ∧ adj u v ∧ ∀ w, adj u w → w ≠ v → b w

def run {V : Type} (adj : V → V → Prop) (b : V → Prop) : Nat → V → Prop
  | 0 => b
  | t+1 => step adj (run adj b t)

def prodAdj {V W : Type} (a : V → V → Prop) (h : W → W → Prop)
    (x y : V × W) : Prop :=
  (x.2 = y.2 ∧ a x.1 y.1) ∨ (x.1 = y.1 ∧ h x.2 y.2)

def project {V W : Type} (b : V × W → Prop) (v : V) : Prop := ∃ w, b (v,w)

theorem step_mono {V : Type} (a : V → V → Prop) {b c : V → Prop}
    (h : ∀ v, b v → c v) : ∀ v, step a b v → step a c v := by
  intro v hv
  rcases hv with hv | ⟨u, hu, huv, hw⟩
  · exact Or.inl (h v hv)
  · exact Or.inr ⟨u, h u hu, huv, fun w huw hne => h w (hw w huw hne)⟩

theorem projection_step {V W : Type} (a : V → V → Prop) (h : W → W → Prop)
    (b : V × W → Prop) (v : V) :
    project (step (prodAdj a h) b) v → step a (project b) v := by
  rintro ⟨y, hv | ⟨⟨u,z⟩, hu, hedge, hothers⟩⟩
  · exact Or.inl ⟨y,hv⟩
  rcases hedge with ⟨hz,huv⟩ | ⟨huv,_⟩
  · change z = y at hz
    subst z
    refine Or.inr ⟨u, ⟨y,hu⟩, huv, ?_⟩
    intro w huw hne
    refine ⟨y,hothers (w,y) (Or.inl ⟨rfl,huw⟩) ?_⟩
    intro he
    exact hne (congrArg Prod.fst he)
  · change u = v at huv
    subst u
    exact Or.inl ⟨z,hu⟩

theorem projection_run {V W : Type} (a : V → V → Prop) (h : W → W → Prop)
    (b : V × W → Prop) (c : V → Prop) (h0 : ∀ v, project b v → c v) :
    ∀ t v, project (run (prodAdj a h) b t) v → run a c t v := by
  intro t
  induction t with
  | zero => exact h0
  | succ t ih =>
    intro v hv
    exact step_mono a ih v (projection_step a h (run (prodAdj a h) b t) v hv)

-- A cluster propagation front: every new activation has an old cluster
-- at most two indices earlier. No assumption about how many activate in a round.
theorem front_bound (active : Nat → Nat → Prop)
    (h0 : ∀ i, active 0 i → i = 0)
    (hstep : ∀ t i, active (t+1) i → active t i ∨ ∃ j, active t j ∧ i ≤ j+2) :
    ∀ t i, active t i → i ≤ 2*t := by
  intro t
  induction t with
  | zero => intro i hi; have := h0 i hi; omega
  | succ t ih =>
    intro i hi
    rcases hstep t i hi with hi | ⟨j,hj,hij⟩
    · have := ih i hi; omega
    · have := ih j hj; omega

theorem front_delay (active : Nat → Nat → Prop)
    (h0 : ∀ i, active 0 i → i = 0)
    (hstep : ∀ t i, active (t+1) i → active t i ∨ ∃ j, active t j ∧ i ≤ j+2)
    (t L : Nat) (hL : active t L) : (L+1)/2 ≤ t := by
  have := front_bound active h0 hstep t L hL
  omega

-- Boundary of a 2-face: indexed cyclically 0--1--2--3--0.
def present (m : Fin 16) (i : Fin 4) : Bool := m.val.testBit i.val

def adj4 (i j : Fin 4) : Bool := (i.val+1)%4 == j.val || (j.val+1)%4 == i.val

def faceBoundary (m : Fin 16) (i : Fin 4) : Nat :=
  ((List.finRange 4).filter (fun j => adj4 i j && !present m j)).length

def distTwoInFace (m : Fin 16) (i j : Fin 4) : Bool :=
  adj4 i j || (List.finRange 4).any (fun k => present m k && adj4 i k && adj4 k j)

-- A center owning exactly one boundary edge has a distinct center with
-- exactly one boundary edge at internal face distance at most two.
theorem face_transfer : ∀ (m : Fin 16) (i : Fin 4),
    present m i = true → faceBoundary m i = 1 →
    ∃ j : Fin 4, j ≠ i ∧ present m j = true ∧ faceBoundary m j = 1 ∧
      distTwoInFace m i j = true := by decide

-- With one external coordinate, a center in an induced path in dimension >=3
-- has at least three fort neighbors (one external and two per boundary edge).
theorem center_no_singleton (m deg : Nat) (hm : 3 ≤ m) (hd : deg ≤ 2) :
    3 ≤ 1 + 2*(m-deg) := by omega

#print axioms step_mono
#print axioms projection_step
#print axioms projection_run
#print axioms front_bound
#print axioms front_delay
#print axioms face_transfer
#print axioms center_no_singleton

end CubeDelay67
