import Std

/-!
Literal degree-15 graph on 5*8*3 + 8 = 128 vertices.
The core consists of five copies of K_8 × K_3.  A core vertex (c,r,j)
is joined to hub r.  Six finite path packs cover all nonadjacent pair
orbits.  A generic disjoint-route lemma converts their eight disjoint
interiors into paths after every deletion list of length at most seven.
No graph-connectivity theorem is assumed.

Agent91, 14 December 2026. Generic surviving-path representation follows
Agent43's ShapeL48Witness43.lean; the eight-route argument and the literal
128-vertex certificate are independently constructed for this witness.
-/

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

namespace ShapeL128Witness91
universe u

inductive SurvivingPath {V : Type u} (adj : V → V → Prop) (cut : List V) : V → V → Prop where
  | refl (x : V) (hx : x ∉ cut) : SurvivingPath adj cut x x
  | edge {x y : V} (hx : x ∉ cut) (hy : y ∉ cut) (hxy : adj x y) :
      SurvivingPath adj cut x y
  | append {x y z : V} (p : SurvivingPath adj cut x y) (q : SurvivingPath adj cut y z) :
      SurvivingPath adj cut x z

theorem path_reverse {V : Type u} {adj : V → V → Prop} {cut : List V}
    (hs : ∀ x y, adj x y → adj y x) {x y : V}
    (p : SurvivingPath adj cut x y) : SurvivingPath adj cut y x := by
  induction p with
  | refl x hx => exact .refl x hx
  | edge hx hy hxy => exact .edge hy hx (hs _ _ hxy)
  | append p q ihp ihq => exact .append ihq ihp

theorem path_preserves {V : Type u} {adj : V → V → Prop} {cut : List V}
    (f : V → Nat)
    (hstep : ∀ x y, x ∉ cut → y ∉ cut → adj x y → f x = f y)
    {x y : V} (p : SurvivingPath adj cut x y) : f x = f y := by
  induction p with
  | refl x hx => rfl
  | edge hx hy hxy => exact hstep _ _ hx hy hxy
  | append p q ihp ihq => exact ihp.trans ihq

def routeOk {V : Type u} (adj : V → V → Prop) [DecidableRel adj]
    (x y : V) : List V → Bool
  | [] => decide (adj x y)
  | z :: zs => decide (adj x z) && routeOk adj z y zs

def Pack {V : Type u} (adj : V → V → Prop) [DecidableRel adj]
    (x y : V) (routes : Fin 8 → List V) : Prop :=
  (∀ i, routeOk adj x y (routes i) = true) ∧
  (∀ i j, i ≠ j → ∀ v, v ∈ routes i → v ∉ routes j)

theorem route_survives {V : Type u} {adj : V → V → Prop} [DecidableRel adj]
    {cut : List V} {x y : V} (p : List V)
    (hroute : routeOk adj x y p = true)
    (hx : x ∉ cut) (hy : y ∉ cut)
    (havoid : ∀ z, z ∈ p → z ∉ cut) : SurvivingPath adj cut x y := by
  induction p generalizing x with
  | nil =>
    exact .edge hx hy (by simpa only [routeOk, decide_eq_true_eq] using hroute)
  | cons z zs ih =>
    have hp : adj x z ∧ routeOk adj z y zs = true := by
      simpa only [routeOk, Bool.and_eq_true, decide_eq_true_eq] using hroute
    have hz : z ∉ cut := havoid z (by simp)
    have ht : ∀ v, v ∈ zs → v ∉ cut := fun v hv => havoid v (by simp [hv])
    exact .append (.edge hx hz hp.1) (ih hp.2 hz ht)

/-- Eight disjoint route interiors survive every list of at most seven deletions. -/
theorem disjoint_routes_survive {V : Type u} {adj : V → V → Prop} [DecidableRel adj]
    {x y : V} (routes : Fin 8 → List V) (hp : Pack adj x y routes)
    (cut : List V) (hcut : cut.length ≤ 7) (hx : x ∉ cut) (hy : y ∉ cut) :
    SurvivingPath adj cut x y := by
  classical
  have hex : ∃ i : Fin 8, ∀ v, v ∈ routes i → v ∉ cut := by
    apply Classical.byContradiction
    intro hnone
    have hit : ∀ i : Fin 8, ∃ v, v ∈ routes i ∧ v ∈ cut := by
      intro i
      apply Classical.byContradiction
      intro hno
      apply hnone
      refine ⟨i, ?_⟩
      intro v hv hvc
      exact hno ⟨v, hv, hvc⟩
    let f : Fin 8 → V := fun i => Classical.choose (hit i)
    have hf : ∀ i, f i ∈ routes i ∧ f i ∈ cut := fun i => Classical.choose_spec (hit i)
    have hinj : Function.Injective f := by
      intro i j heq
      apply Classical.byContradiction
      intro hij
      exact hp.2 i j hij (f i) (hf i).1 (heq.symm ▸ (hf j).1)
    have hnd : ((List.finRange 8).map f).Nodup :=
      (show (List.finRange 8).Pairwise (fun i j => i ≠ j) from by decide).map f
        (fun i j hij heq => hij (hinj heq))
    have hsub : (List.finRange 8).map f ⊆ cut := by
      intro v hv
      obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hv
      exact (hf i).2
    have hle := hnd.length_le_of_subset hsub
    have hlen : ((List.finRange 8).map f).length = 8 := by simp
    omega
  obtain ⟨i, hi⟩ := hex
  exact route_survives (routes i) (hp.1 i) hx hy hi

theorem route_map {V : Type u} {adj : V → V → Prop} [DecidableRel adj]
    (f : V → V) (hf : ∀ x y, adj x y → adj (f x) (f y))
    {x y : V} (p : List V) (h : routeOk adj x y p = true) :
    routeOk adj (f x) (f y) (p.map f) = true := by
  induction p generalizing x with
  | nil =>
    have ha : adj x y := by simpa only [routeOk, decide_eq_true_eq] using h
    simpa only [List.map_nil, routeOk, decide_eq_true_eq] using hf x y ha
  | cons z zs ih =>
    have hh : adj x z ∧ routeOk adj z y zs = true := by
      simpa only [routeOk, Bool.and_eq_true, decide_eq_true_eq] using h
    simpa only [List.map_cons, routeOk, Bool.and_eq_true, decide_eq_true_eq] using
      And.intro (hf x z hh.1) (ih hh.2)

theorem pack_map {V : Type u} {adj : V → V → Prop} [DecidableRel adj]
    (f : V → V) (hinj : Function.Injective f)
    (hf : ∀ x y, adj x y → adj (f x) (f y))
    {x y : V} {routes : Fin 8 → List V} (hp : Pack adj x y routes) :
    Pack adj (f x) (f y) (fun i => (routes i).map f) := by
  constructor
  · intro i
    exact route_map f hf (routes i) (hp.1 i)
  · intro i j hij v hv hvj
    obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hv
    obtain ⟨b, hb, hba⟩ := List.mem_map.mp hvj
    have heq : b = a := hinj hba
    subst b
    exact hp.2 i j hij a ha hb

def swap {V : Type u} [DecidableEq V] (a b x : V) : V :=
  if x = a then b else if x = b then a else x

theorem swap_left {V : Type u} [DecidableEq V] (a b : V) : swap a b a = b := by
  simp [swap]

theorem swap_right {V : Type u} [DecidableEq V] (a b : V) : swap a b b = a := by
  by_cases h : a = b
  · subst b
    simp [swap]
  · simp [swap, Ne.symm h]

theorem swap_involutive {V : Type u} [DecidableEq V] (a b : V) :
    ∀ x, swap a b (swap a b x) = x := by
  intro x
  by_cases ha : x = a
  · subst x
    rw [swap_left, swap_right]
  · by_cases hb : x = b
    · subst x
      rw [swap_right, swap_left]
    · simp [swap, ha, hb]

theorem swap_injective {V : Type u} [DecidableEq V] (a b : V) :
    Function.Injective (swap a b) := by
  intro x y h
  have h' := congrArg (swap a b) h
  simpa only [swap_involutive] using h'

theorem one_point {V : Type u} [DecidableEq V] (p a : V) :
    ∃ f : V → V, Function.Injective f ∧ f p = a :=
  ⟨swap p a, swap_injective p a, swap_left p a⟩

theorem two_points {V : Type u} [DecidableEq V] (p q a b : V)
    (hpq : p ≠ q) (hab : a ≠ b) :
    ∃ f : V → V, Function.Injective f ∧ f p = a ∧ f q = b := by
  let g := swap p a
  have hg : Function.Injective g := swap_injective p a
  have hgp : g p = a := swap_left p a
  have hqa : g q ≠ a := by
    intro heq
    have hqp : q = p := hg (heq.trans hgp.symm)
    exact hpq hqp.symm
  let f := fun x => swap (g q) b (g x)
  refine ⟨f, ?_, ?_, ?_⟩
  · intro x y h
    exact hg (swap_injective (g q) b h)
  · dsimp [f]
    rw [hgp]
    simp [swap, Ne.symm hqa, hab]
  · exact swap_left (g q) b

inductive Vertex where
  | core (copy : Fin 5) (row : Fin 8) (column : Fin 3)
  | hub (row : Fin 8)
  deriving DecidableEq, Repr

def Adj : Vertex → Vertex → Prop
  | .core c i j, .core d k l => c = d ∧ i ≠ k ∧ j ≠ l
  | .core _ i _, .hub k => i = k
  | .hub i, .core _ k _ => i = k
  | .hub _, .hub _ => False

instance adjDecidable : DecidableRel Adj := by
  intro x y
  cases x <;> cases y <;> simp only [Adj] <;> infer_instance

def all : List Vertex :=
  (List.finRange 5).flatMap (fun c =>
    (List.finRange 8).flatMap (fun i => (List.finRange 3).map (fun j => Vertex.core c i j))) ++
  (List.finRange 8).map Vertex.hub

def hubs : List Vertex := (List.finRange 8).map Vertex.hub

def lift (σ : Fin 5 → Fin 5) (τ : Fin 8 → Fin 8) (ρ : Fin 5 → Fin 3 → Fin 3) :
    Vertex → Vertex
  | .core c i j => .core (σ c) (τ i) (ρ c j)
  | .hub i => .hub (τ i)

theorem lift_injective (σ : Fin 5 → Fin 5) (τ : Fin 8 → Fin 8)
    (ρ : Fin 5 → Fin 3 → Fin 3)
    (hσ : Function.Injective σ) (hτ : Function.Injective τ)
    (hρ : ∀ c, Function.Injective (ρ c)) : Function.Injective (lift σ τ ρ) := by
  intro x y h
  cases x with
  | core c i j =>
    cases y with
    | core d k l =>
      have hh : σ c = σ d ∧ τ i = τ k ∧ ρ c j = ρ d l := by simpa [lift] using h
      have hc : c = d := hσ hh.1
      subst d
      have hi : i = k := hτ hh.2.1
      subst k
      have hj : j = l := hρ c hh.2.2
      subst l
      rfl
    | hub k => simp [lift] at h
  | hub i =>
    cases y with
    | core d k l => simp [lift] at h
    | hub k =>
      have hh : τ i = τ k := by simpa [lift] using h
      have hi : i = k := hτ hh
      subst k
      rfl

theorem lift_adj (σ : Fin 5 → Fin 5) (τ : Fin 8 → Fin 8)
    (ρ : Fin 5 → Fin 3 → Fin 3)
    (hσ : Function.Injective σ) (hτ : Function.Injective τ)
    (hρ : ∀ c, Function.Injective (ρ c)) :
    ∀ x y, Adj x y → Adj (lift σ τ ρ x) (lift σ τ ρ y) := by
  intro x y h
  cases x with
  | core c i j =>
    cases y with
    | core d k l =>
      obtain ⟨hcd, hik, hjl⟩ := h
      subst d
      exact ⟨rfl, fun he => hik (hτ he), fun he => hjl (hρ c he)⟩
    | hub k =>
      change i = k at h
      subst k
      rfl
  | hub i =>
    cases y with
    | core d k l =>
      change i = k at h
      subst k
      rfl
    | hub k => exact False.elim h

theorem literal_simple : (∀ x, ¬ Adj x x) ∧ (∀ x y, Adj x y ↔ Adj y x) := by
  constructor
  · intro x
    cases x <;> simp [Adj]
  · intro x y
    cases x <;> cases y <;> simp [Adj, eq_comm, ne_comm, and_comm, and_left_comm]

theorem all_vertices : all.length = 128 ∧ all.Nodup ∧ ∀ x : Vertex, x ∈ all := by
  refine ⟨by decide +kernel, by decide +kernel, ?_⟩
  intro x
  cases x <;> simp [all]

theorem literal_degree : ∀ x : Vertex,
    (all.filter (fun y => decide (Adj x y))).length = 15 := by
  have hc : ∀ c : Fin 5, ∀ i : Fin 8, ∀ j : Fin 3,
      (all.filter (fun y => decide (Adj (Vertex.core c i j) y))).length = 15 := by
    decide +kernel
  have hh : ∀ i : Fin 8,
      (all.filter (fun y => decide (Adj (Vertex.hub i) y))).length = 15 := by
    decide +kernel
  intro x
  cases x with
  | core c i j => exact hc c i j
  | hub i => exact hh i

def base0 : Fin 8 → List Vertex
  | ⟨0, _⟩ => [(Vertex.core 0 1 2)]
  | ⟨1, _⟩ => [(Vertex.core 0 2 2)]
  | ⟨2, _⟩ => [(Vertex.core 0 3 2)]
  | ⟨3, _⟩ => [(Vertex.core 0 4 2)]
  | ⟨4, _⟩ => [(Vertex.core 0 5 2)]
  | ⟨5, _⟩ => [(Vertex.core 0 6 2)]
  | ⟨6, _⟩ => [(Vertex.core 0 7 2)]
  | ⟨7, _⟩ => [(Vertex.hub 0)]
  | ⟨n+8, h⟩ => False.elim (by omega)

theorem base0_certificate : Pack Adj (Vertex.core 0 0 0) (Vertex.core 0 0 1) base0 := by
  unfold Pack
  decide +kernel

def base1 : Fin 8 → List Vertex
  | ⟨0, _⟩ => [(Vertex.core 0 2 1)]
  | ⟨1, _⟩ => [(Vertex.core 0 2 2)]
  | ⟨2, _⟩ => [(Vertex.core 0 3 1)]
  | ⟨3, _⟩ => [(Vertex.core 0 3 2)]
  | ⟨4, _⟩ => [(Vertex.core 0 4 1)]
  | ⟨5, _⟩ => [(Vertex.core 0 4 2)]
  | ⟨6, _⟩ => [(Vertex.core 0 5 1)]
  | ⟨7, _⟩ => [(Vertex.core 0 5 2)]
  | ⟨n+8, h⟩ => False.elim (by omega)

theorem base1_certificate : Pack Adj (Vertex.core 0 0 0) (Vertex.core 0 1 0) base1 := by
  unfold Pack
  decide +kernel

def base2 : Fin 8 → List Vertex
  | ⟨0, _⟩ => [(Vertex.hub 0)]
  | ⟨1, _⟩ => [(Vertex.core 0 1 1), (Vertex.hub 1), (Vertex.core 1 1 1)]
  | ⟨2, _⟩ => [(Vertex.core 0 2 1), (Vertex.hub 2), (Vertex.core 1 2 1)]
  | ⟨3, _⟩ => [(Vertex.core 0 3 1), (Vertex.hub 3), (Vertex.core 1 3 1)]
  | ⟨4, _⟩ => [(Vertex.core 0 4 1), (Vertex.hub 4), (Vertex.core 1 4 1)]
  | ⟨5, _⟩ => [(Vertex.core 0 5 1), (Vertex.hub 5), (Vertex.core 1 5 1)]
  | ⟨6, _⟩ => [(Vertex.core 0 6 1), (Vertex.hub 6), (Vertex.core 1 6 1)]
  | ⟨7, _⟩ => [(Vertex.core 0 7 1), (Vertex.hub 7), (Vertex.core 1 7 1)]
  | ⟨n+8, h⟩ => False.elim (by omega)

theorem base2_certificate : Pack Adj (Vertex.core 0 0 0) (Vertex.core 1 0 0) base2 := by
  unfold Pack
  decide +kernel

def base3 : Fin 8 → List Vertex
  | ⟨0, _⟩ => [(Vertex.core 0 1 1), (Vertex.hub 1)]
  | ⟨1, _⟩ => [(Vertex.hub 0), (Vertex.core 1 0 1)]
  | ⟨2, _⟩ => [(Vertex.core 0 2 1), (Vertex.hub 2), (Vertex.core 1 2 1)]
  | ⟨3, _⟩ => [(Vertex.core 0 3 1), (Vertex.hub 3), (Vertex.core 1 3 1)]
  | ⟨4, _⟩ => [(Vertex.core 0 4 1), (Vertex.hub 4), (Vertex.core 1 4 1)]
  | ⟨5, _⟩ => [(Vertex.core 0 5 1), (Vertex.hub 5), (Vertex.core 1 5 1)]
  | ⟨6, _⟩ => [(Vertex.core 0 6 1), (Vertex.hub 6), (Vertex.core 1 6 1)]
  | ⟨7, _⟩ => [(Vertex.core 0 7 1), (Vertex.hub 7), (Vertex.core 1 7 1)]
  | ⟨n+8, h⟩ => False.elim (by omega)

theorem base3_certificate : Pack Adj (Vertex.core 0 0 0) (Vertex.core 1 1 0) base3 := by
  unfold Pack
  decide +kernel

def base4 : Fin 8 → List Vertex
  | ⟨0, _⟩ => [(Vertex.core 0 1 1)]
  | ⟨1, _⟩ => [(Vertex.core 0 1 2)]
  | ⟨2, _⟩ => [(Vertex.core 0 2 1), (Vertex.core 0 1 0)]
  | ⟨3, _⟩ => [(Vertex.hub 0), (Vertex.core 1 0 0), (Vertex.core 1 1 1)]
  | ⟨4, _⟩ => [(Vertex.core 0 2 2), (Vertex.hub 2), (Vertex.core 1 2 0), (Vertex.core 1 1 2)]
  | ⟨5, _⟩ => [(Vertex.core 0 3 1), (Vertex.hub 3), (Vertex.core 1 3 1), (Vertex.core 1 1 0)]
  | ⟨6, _⟩ => [(Vertex.core 0 4 1), (Vertex.hub 4), (Vertex.core 2 4 0), (Vertex.core 2 1 1)]
  | ⟨7, _⟩ => [(Vertex.core 0 5 1), (Vertex.hub 5), (Vertex.core 2 5 0), (Vertex.core 2 1 2)]
  | ⟨n+8, h⟩ => False.elim (by omega)

theorem base4_certificate : Pack Adj (Vertex.core 0 0 0) (Vertex.hub 1) base4 := by
  unfold Pack
  decide +kernel

def base5 : Fin 8 → List Vertex
  | ⟨0, _⟩ => [(Vertex.core 0 0 0), (Vertex.core 0 1 1)]
  | ⟨1, _⟩ => [(Vertex.core 0 0 1), (Vertex.core 0 1 0)]
  | ⟨2, _⟩ => [(Vertex.core 1 0 0), (Vertex.core 1 1 1)]
  | ⟨3, _⟩ => [(Vertex.core 1 0 1), (Vertex.core 1 1 0)]
  | ⟨4, _⟩ => [(Vertex.core 2 0 0), (Vertex.core 2 1 1)]
  | ⟨5, _⟩ => [(Vertex.core 2 0 1), (Vertex.core 2 1 0)]
  | ⟨6, _⟩ => [(Vertex.core 3 0 0), (Vertex.core 3 1 1)]
  | ⟨7, _⟩ => [(Vertex.core 3 0 1), (Vertex.core 3 1 0)]
  | ⟨n+8, h⟩ => False.elim (by omega)

theorem base5_certificate : Pack Adj (Vertex.hub 0) (Vertex.hub 1) base5 := by
  unfold Pack
  decide +kernel

theorem transfer_to (σ : Fin 5 → Fin 5) (τ : Fin 8 → Fin 8)
    (ρ : Fin 5 → Fin 3 → Fin 3)
    (hσ : Function.Injective σ) (hτ : Function.Injective τ)
    (hρ : ∀ c, Function.Injective (ρ c))
    {a b x y : Vertex} {routes : Fin 8 → List Vertex} (hp : Pack Adj a b routes)
    (hxa : lift σ τ ρ a = x) (hyb : lift σ τ ρ b = y)
    (cut : List Vertex) (hcut : cut.length ≤ 7) (hx : x ∉ cut) (hy : y ∉ cut) :
    SurvivingPath Adj cut x y := by
  have hm := pack_map (lift σ τ ρ) (lift_injective σ τ ρ hσ hτ hρ)
    (lift_adj σ τ ρ hσ hτ hρ) hp
  rw [hxa, hyb] at hm
  exact disjoint_routes_survive _ hm cut hcut hx hy

theorem core_hub_survives (cut : List Vertex) (hcut : cut.length ≤ 7)
    (c : Fin 5) (i : Fin 8) (j : Fin 3) (k : Fin 8)
    (hx : Vertex.core c i j ∉ cut) (hy : Vertex.hub k ∉ cut) :
    SurvivingPath Adj cut (Vertex.core c i j) (Vertex.hub k) := by
  by_cases hik : i = k
  · exact .edge hx hy hik
  · obtain ⟨σ, hσ, hσ0⟩ := one_point (0 : Fin 5) c
    obtain ⟨τ, hτ, hτ0, hτ1⟩ := two_points (0 : Fin 8) 1 i k (by decide) hik
    obtain ⟨ρ, hρ, hρ0⟩ := one_point (0 : Fin 3) j
    exact transfer_to σ τ (fun _ => ρ) hσ hτ (fun _ => hρ) base4_certificate
      (by simp [lift, hσ0, hτ0, hρ0]) (by simp [lift, hτ1]) cut hcut hx hy

theorem core_core_survives (cut : List Vertex) (hcut : cut.length ≤ 7)
    (c d : Fin 5) (i k : Fin 8) (j l : Fin 3)
    (hx : Vertex.core c i j ∉ cut) (hy : Vertex.core d k l ∉ cut) :
    SurvivingPath Adj cut (Vertex.core c i j) (Vertex.core d k l) := by
  by_cases hcd : c = d
  · subst d
    by_cases hik : i = k
    · subst k
      by_cases hjl : j = l
      · subst l
        exact .refl _ hx
      · obtain ⟨σ, hσ, hσ0⟩ := one_point (0 : Fin 5) c
        obtain ⟨τ, hτ, hτ0⟩ := one_point (0 : Fin 8) i
        obtain ⟨ρ, hρ, hρ0, hρ1⟩ := two_points (0 : Fin 3) 1 j l (by decide) hjl
        exact transfer_to σ τ (fun _ => ρ) hσ hτ (fun _ => hρ) base0_certificate
          (by simp [lift, hσ0, hτ0, hρ0]) (by simp [lift, hσ0, hτ0, hρ1]) cut hcut hx hy
    · by_cases hjl : j = l
      · subst l
        obtain ⟨σ, hσ, hσ0⟩ := one_point (0 : Fin 5) c
        obtain ⟨τ, hτ, hτ0, hτ1⟩ := two_points (0 : Fin 8) 1 i k (by decide) hik
        obtain ⟨ρ, hρ, hρ0⟩ := one_point (0 : Fin 3) j
        exact transfer_to σ τ (fun _ => ρ) hσ hτ (fun _ => hρ) base1_certificate
          (by simp [lift, hσ0, hτ0, hρ0]) (by simp [lift, hσ0, hτ1, hρ0]) cut hcut hx hy
      · exact .edge hx hy ⟨rfl, hik, hjl⟩
  · obtain ⟨σ, hσ, hσ0, hσ1⟩ := two_points (0 : Fin 5) 1 c d (by decide) hcd
    obtain ⟨ρ₀, hρ₀, hρ₀0⟩ := one_point (0 : Fin 3) j
    obtain ⟨ρ₁, hρ₁, hρ₁0⟩ := one_point (0 : Fin 3) l
    let ρ : Fin 5 → Fin 3 → Fin 3 := fun e => if e = 0 then ρ₀ else ρ₁
    have hρ : ∀ e, Function.Injective (ρ e) := by
      intro e
      dsimp [ρ]
      split <;> assumption
    by_cases hik : i = k
    · subst k
      obtain ⟨τ, hτ, hτ0⟩ := one_point (0 : Fin 8) i
      exact transfer_to σ τ ρ hσ hτ hρ base2_certificate
        (by simp [lift, ρ, hσ0, hτ0, hρ₀0])
        (by simp [lift, ρ, hσ1, hτ0, hρ₁0]) cut hcut hx hy
    · obtain ⟨τ, hτ, hτ0, hτ1⟩ := two_points (0 : Fin 8) 1 i k (by decide) hik
      exact transfer_to σ τ ρ hσ hτ hρ base3_certificate
        (by simp [lift, ρ, hσ0, hτ0, hρ₀0])
        (by simp [lift, ρ, hσ1, hτ1, hρ₁0]) cut hcut hx hy

theorem hub_hub_survives (cut : List Vertex) (hcut : cut.length ≤ 7)
    (i k : Fin 8) (hx : Vertex.hub i ∉ cut) (hy : Vertex.hub k ∉ cut) :
    SurvivingPath Adj cut (Vertex.hub i) (Vertex.hub k) := by
  by_cases hik : i = k
  · subst k
    exact .refl _ hx
  · obtain ⟨τ, hτ, hτ0, hτ1⟩ := two_points (0 : Fin 8) 1 i k (by decide) hik
    exact transfer_to (fun c => c) τ (fun _ j => j) (fun _ _ h => h) hτ
      (fun _ _ _ h => h) base5_certificate
      (by simp [lift, hτ0]) (by simp [lift, hτ1]) cut hcut hx hy

/-- Actual paths after all deletion lists of at most seven literal vertices. -/
theorem survives_seven_deletions (cut : List Vertex) (hcut : cut.length ≤ 7) :
    ∀ x y, x ∉ cut → y ∉ cut → SurvivingPath Adj cut x y := by
  intro x y hx hy
  cases x with
  | core c i j =>
    cases y with
    | core d k l => exact core_core_survives cut hcut c d i k j l hx hy
    | hub k => exact core_hub_survives cut hcut c i j k hx hy
  | hub i =>
    cases y with
    | core d k l =>
      exact path_reverse (fun a b h => (literal_simple.2 a b).mp h)
        (core_hub_survives cut hcut d k l i hy hx)
    | hub k => exact hub_hub_survives cut hcut i k hx hy

def copyLabel : Vertex → Nat
  | .core c _ _ => c.val
  | .hub _ => 0

theorem no_cross_after_hubs : ∀ x y : Vertex,
    x ∉ hubs → y ∉ hubs → Adj x y → copyLabel x = copyLabel y := by
  intro x y hx hy hxy
  cases x with
  | hub i => exact False.elim (hx (by simp [hubs]))
  | core c i j =>
    cases y with
    | hub k => exact False.elim (hy (by simp [hubs]))
    | core d k l => exact congrArg Fin.val hxy.1

theorem eight_hub_cut : hubs.length = 8 ∧ Vertex.core 0 0 0 ∉ hubs ∧
    Vertex.core 1 0 0 ∉ hubs ∧
    ¬ SurvivingPath Adj hubs (Vertex.core 0 0 0) (Vertex.core 1 0 0) := by
  refine ⟨by simp [hubs], by simp [hubs], by simp [hubs], ?_⟩
  intro hp
  have heq := path_preserves copyLabel no_cross_after_hubs hp
  have hne : copyLabel (Vertex.core 0 0 0) ≠ copyLabel (Vertex.core 1 0 0) := by decide
  exact hne heq

def rowShift (i : Fin 8) (s : Nat) : Fin 8 := ⟨(i.val + s) % 8, by omega⟩
def columnShift (j : Fin 3) (s : Nat) : Fin 3 := ⟨(j.val + s) % 3, by omega⟩

theorem triangle_coordinate_check : ∀ i : Fin 8, ∀ j : Fin 3,
    i ≠ rowShift i 1 ∧ i ≠ rowShift i 2 ∧ rowShift i 1 ≠ rowShift i 2 ∧
    j ≠ columnShift j 1 ∧ j ≠ columnShift j 2 ∧ columnShift j 1 ≠ columnShift j 2 := by
  decide +kernel

theorem core_triangle (c : Fin 5) (i : Fin 8) (j : Fin 3) :
    ∃ y z : Vertex, Adj (Vertex.core c i j) y ∧ Adj (Vertex.core c i j) z ∧ Adj y z := by
  have h := triangle_coordinate_check i j
  refine ⟨Vertex.core c (rowShift i 1) (columnShift j 1),
    Vertex.core c (rowShift i 2) (columnShift j 2), ?_, ?_, ?_⟩
  · exact ⟨rfl, h.1, h.2.2.2.1⟩
  · exact ⟨rfl, h.2.1, h.2.2.2.2.1⟩
  · exact ⟨rfl, h.2.2.1, h.2.2.2.2.2⟩

theorem hub_no_triangle (i : Fin 8) :
    ¬ ∃ y z : Vertex, Adj (Vertex.hub i) y ∧ Adj (Vertex.hub i) z ∧ Adj y z := by
  rintro ⟨y, z, hy, hz, hyz⟩
  cases y with
  | hub k => exact hy
  | core c k j =>
    cases z with
    | hub l => exact hz
    | core d l m =>
      exact hyz.2.1 (hy.symm.trans hz)

theorem literal_triangle_separation : ∀ x : Vertex,
    (∃ y z : Vertex, Adj x y ∧ Adj x z ∧ Adj y z) ↔
    (∃ c i j, x = Vertex.core c i j) := by
  intro x
  cases x with
  | core c i j => exact ⟨fun _ => ⟨c, i, j, rfl⟩, fun _ => core_triangle c i j⟩
  | hub i =>
    constructor
    · intro h
      exact False.elim (hub_no_triangle i h)
    · rintro ⟨c, j, k, h⟩
      cases h

/-- Exact vertex-connectivity eight in the literal path/cut semantics. -/
theorem connectivity_eight_certificate :
    (∀ cut : List Vertex, cut.length ≤ 7 → ∀ x y, x ∉ cut → y ∉ cut → SurvivingPath Adj cut x y) ∧
      hubs.length = 8 ∧ Vertex.core 0 0 0 ∉ hubs ∧ Vertex.core 1 0 0 ∉ hubs ∧
        ¬ SurvivingPath Adj hubs (Vertex.core 0 0 0) (Vertex.core 1 0 0) := by
  exact ⟨survives_seven_deletions, eight_hub_cut⟩

#print axioms disjoint_routes_survive
#print axioms all_vertices
#print axioms literal_simple
#print axioms literal_degree
#print axioms literal_triangle_separation
#print axioms base0_certificate
#print axioms base1_certificate
#print axioms base2_certificate
#print axioms base3_certificate
#print axioms base4_certificate
#print axioms base5_certificate
#print axioms connectivity_eight_certificate
end ShapeL128Witness91
