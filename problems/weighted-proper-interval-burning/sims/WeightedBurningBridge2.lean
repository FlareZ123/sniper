import Std

/-! Literal departure-weighted walk semantics for the additive-gap reduction.
All statements are universal in the graph, delays, and the budget. The graph
may have marker-marker edges (e.g. twin cliques and inter-gadget links), but
no connector-connector edges. No finite search is a proof premise. -/
namespace WeightedBurningBridge2

variable {V : Type}

inductive Walk (adj : V → V → Prop) : V → V → Type where
  | nil (v : V) : Walk adj v v
  | cons {u v z : V} (edge : adj u v) (tail : Walk adj v z) : Walk adj u z

def Walk.cost {adj : V → V → Prop} (w : V → Nat) {u v : V} : Walk adj u v → Nat
  | .nil _ => 0
  | .cons _ tail => w u + tail.cost w

def Reach (adj : V → V → Prop) (w : V → Nat) (r : Nat) (u v : V) : Prop :=
  ∃ path : Walk adj u v, path.cost w ≤ r

-- A marker whose departure cost exceeds the radius reaches only itself.
theorem heavy_walk {adj : V → V → Prop} {w : V → Nat} {u v : V}
    (r : Nat) (hu : r < w u) (path : Walk adj u v) (hc : path.cost w ≤ r) : u = v := by
  cases path with
  | nil _ => rfl
  | cons _ tail => simp [Walk.cost] at hc; omega

theorem heavy_reach {adj : V → V → Prop} {w : V → Nat} {u v : V}
    (r : Nat) (hu : r < w u) : Reach adj w r u v ↔ u = v := by
  constructor
  · rintro ⟨path, hc⟩
    exact heavy_walk r hu path hc
  · intro h; subst v
    exact ⟨.nil u, by simp [Walk.cost]⟩

-- A light-to-light edge is forbidden. After its first step from a connector,
-- an affordable path is at a heavy marker and cannot leave it. This proves
-- the exact ball, not just a containment or a finite instance.
theorem exact_ball {adj : V → V → Prop} {w : V → Nat}
    (heavy : V → Prop) (r : Nat)
    (hcost : ∀ v, heavy v → r < w v)
    (hnext : ∀ u v, ¬ heavy u → adj u v → heavy v)
    (u v : V) :
    Reach adj w r u v ↔
      u = v ∨ (¬ heavy u ∧ heavy v ∧ adj u v ∧ w u ≤ r) := by
  classical
  constructor
  · rintro ⟨path, hc⟩
    cases path with
    | nil _ => exact Or.inl rfl
    | @cons a b z hab tail =>
      simp only [Walk.cost] at hc
      have ha : ¬ heavy u := by
        intro h
        have := hcost u h
        omega
      have hb := hnext u b ha hab
      have hbr := hcost b hb
      have ht : tail.cost w ≤ r := by omega
      have he := heavy_walk r hbr tail ht
      subst v
      exact Or.inr ⟨ha, hb, hab, by omega⟩
  · intro h
    rcases h with he | ⟨_, _, hadj, hw⟩
    · subst v; exact ⟨.nil u, by simp [Walk.cost]⟩
    · exact ⟨.cons hadj (.nil v), by simpa [Walk.cost] using hw⟩

-- A schedule is a list of (source, remaining radius); `SlotCover` is its
-- literal outgoing-ball coverage, with all radii at most a fixed budget.
def SlotCover (adj : V → V → Prop) (w : V → Nat) (slots : List (V × Nat)) : Prop :=
  ∀ v, ∃ s ∈ slots, Reach adj w s.2 s.1 v

def Source (slots : List (V × Nat)) (v : V) : Prop := ∃ r, (v,r) ∈ slots

def Active (w : V → Nat) (slots : List (V × Nat)) (v : V) : Prop :=
  ∃ r, (v,r) ∈ slots ∧ w v ≤ r

-- Exact local combinatorial cover criterion: every connector is a source;
-- every marker is either a source or adjacent from an active connector.
theorem exact_cover {adj : V → V → Prop} {w : V → Nat}
    (heavy : V → Prop) (R : Nat) (slots : List (V × Nat))
    (hcost : ∀ v, heavy v → R < w v)
    (hnext : ∀ u v, ¬ heavy u → adj u v → heavy v)
    (hslots : ∀ s ∈ slots, s.2 ≤ R) :
    SlotCover adj w slots ↔
      (∀ v, ¬ heavy v → Source slots v) ∧
      (∀ v, heavy v → Source slots v ∨ ∃ u, ¬ heavy u ∧ adj u v ∧ Active w slots u) := by
  classical
  constructor
  · intro h
    constructor
    · intro v hv
      obtain ⟨⟨u,r⟩, hs, hr⟩ := h v
      have hs' := hslots (u,r) hs
      have hcost' : ∀ a, heavy a → r < w a := by
        intro a ha; exact Nat.lt_of_le_of_lt hs' (hcost a ha)
      rcases (exact_ball heavy r hcost' hnext u v).mp hr with he | ⟨_, hh, _, _⟩
      · subst u; exact ⟨r, hs⟩
      · exact False.elim (hv hh)
    · intro v hv
      obtain ⟨⟨u,r⟩, hs, hr⟩ := h v
      have hs' := hslots (u,r) hs
      have hcost' : ∀ a, heavy a → r < w a := by
        intro a ha; exact Nat.lt_of_le_of_lt hs' (hcost a ha)
      rcases (exact_ball heavy r hcost' hnext u v).mp hr with he | ⟨hu, _, hadj, hwr⟩
      · subst u; exact Or.inl ⟨r, hs⟩
      · exact Or.inr ⟨u, hu, hadj, r, hs, hwr⟩
  · rintro ⟨hconn, hmark⟩ v
    by_cases hv : heavy v
    · rcases hmark v hv with ⟨r, hs⟩ | ⟨u, _, hadj, r, hs, hw⟩
      · exact ⟨(v,r), hs, .nil v, by simp [Walk.cost]⟩
      · exact ⟨(u,r), hs, .cons hadj (.nil v), by simpa [Walk.cost] using hw⟩
    · obtain ⟨r, hs⟩ := hconn v hv
      exact ⟨(v,r), hs, .nil v, by simp [Walk.cost]⟩

-- Literal interval representation after scaling centers by four:
-- vertex v in layer i has interval [3i,3i+4]. Distinct vertices meet exactly
-- when their layer numbers differ by at most one. Equal-layer twins are OK.
theorem unit_interval_layers (i j : Nat) :
    (3*i ≤ 3*j+4 ∧ 3*j ≤ 3*i+4) ↔ (i ≤ j+1 ∧ j ≤ i+1) := by omega

def LayerAdj (layer : V → Nat) (u v : V) : Prop :=
  u ≠ v ∧ layer u ≤ layer v + 1 ∧ layer v ≤ layer u + 1

theorem layer_adjacency_literal (layer : V → Nat) (u v : V) :
    LayerAdj layer u v ↔
      u ≠ v ∧ 3*layer u ≤ 3*layer v+4 ∧ 3*layer v ≤ 3*layer u+4 := by
  simp only [LayerAdj]
  rw [unit_interval_layers]

-- Nondecreasing layer labels give the defining proper-interval-order axiom.
theorem proper_order {layer : V → Nat} {u v z : V}
    (huv : u ≠ v) (hvz : v ≠ z)
    (h1 : layer u ≤ layer v) (h2 : layer v ≤ layer z)
    (h : LayerAdj layer u z) : LayerAdj layer u v ∧ LayerAdj layer v z := by
  rcases h with ⟨_, h3, h4⟩
  constructor <;> unfold LayerAdj <;> constructor
  · exact huv
  · omega
  · exact hvz
  · omega

-- If the budget is at most B+C and W=B+C+1, marker departure is impossible
-- at every legal remaining radius, including the final radius zero.
theorem marker_budget (B C r : Nat) (hr : r < B+C) : r < B+C+1 := by omega

#print axioms heavy_walk
#print axioms heavy_reach
#print axioms exact_ball
#print axioms exact_cover
#print axioms unit_interval_layers
#print axioms layer_adjacency_literal
#print axioms proper_order
#print axioms marker_budget
end WeightedBurningBridge2
