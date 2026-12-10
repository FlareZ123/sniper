import Std

namespace DirectedFlow25

/-- Integer-scale finite core. No symmetry assumption; Nat makes positivity explicit. -/
def Directed {V : Type} (d : V → V → Nat) : Prop :=
  (∀ x, d x x = 0) ∧ (∀ x y z, d x z ≤ d x y + d y z)

def Pseudo {V : Type} (d : V → V → Nat) : Prop :=
  Directed d ∧ (∀ x y, d x y = d y x)

def posDiff {V : Type} (f : V → Int) (x y : V) : Nat :=
  (f x - f y).toNat

theorem posDiff_directed {V : Type} (f : V → Int) : Directed (posDiff f) := by
  refine ⟨?_, ?_⟩
  · intro x; simp [posDiff]
  · intro x y z; simp [posDiff]; omega

theorem posDiff_le_iff {V : Type} (f : V → Int) (x y : V) (n : Nat) :
    posDiff f x y ≤ n ↔ f x - f y ≤ (n : Int) := by
  simp [posDiff]

theorem max_directed {V : Type} {d e : V → V → Nat} (hd : Directed d) (he : Directed e) :
    Directed (fun x y => max (d x y) (e x y)) := by
  refine ⟨?_, ?_⟩
  · intro x; simp [hd.1 x, he.1 x]
  · intro x y z
    have h₁ := hd.2 x y z
    have h₂ := he.2 x y z
    dsimp; omega

def coordMax {V : Type} (fs : List (V → Int)) (x y : V) : Nat :=
  fs.foldr (fun f n => max (posDiff f x y) n) 0

theorem coord_directed {V : Type} (fs : List (V → Int)) : Directed (coordMax fs) := by
  induction fs with
  | nil => exact ⟨fun _ => rfl, fun _ _ _ => Nat.zero_le _⟩
  | cons f fs ih => exact max_directed (posDiff_directed f) ih

theorem coord_le {V : Type} (fs : List (V → Int)) (x y : V) (b : Nat)
    (h : ∀ f ∈ fs, f x - f y ≤ (b : Int)) : coordMax fs x y ≤ b := by
  induction fs with
  | nil => simp [coordMax]
  | cons f fs ih =>
    have hf := (posDiff_le_iff f x y b).2 (h f (by simp))
    have ht := ih (fun g hg => h g (by simp [hg]))
    simp [coordMax] at *
    omega

theorem coord_ge {V : Type} (fs : List (V → Int)) (f : V → Int) (hf : f ∈ fs) (x y : V) :
    f x - f y ≤ (coordMax fs x y : Int) := by
  induction fs with
  | nil => simp at hf
  | cons g gs ih =>
    rcases List.mem_cons.mp hf with h | h
    · subst g
      have hp := (posDiff_le_iff f x y (posDiff f x y)).1 (Nat.le_refl _)
      simp [coordMax]; omega
    · have hp := ih h
      simp [coordMax] at *; omega

/-- A directed distance is exactly the maximum positive difference of its
    distance-to-target coordinates on a list covering the vertices. -/
theorem coord_recovers {V : Type} (vs : List V) (cover : ∀ v, v ∈ vs)
    {d : V → V → Nat} (hd : Directed d) (x y : V) :
    coordMax (vs.map (fun t z => (d z t : Int))) x y = d x y := by
  apply Nat.le_antisymm
  · apply coord_le
    intro f hf
    obtain ⟨t, _, rfl⟩ := List.mem_map.mp hf
    have h := hd.2 x y t
    dsimp; omega
  · have hmem : (fun z => (d z y : Int)) ∈ vs.map (fun t z => (d z t : Int)) :=
      List.mem_map.mpr ⟨y, cover y, rfl⟩
    have h := coord_ge _ _ hmem x y
    simp [hd.1 y] at h
    omega

/-- Symmetrization is written with twice the symmetric distance to avoid division. -/
def symDouble {V : Type} (d : V → V → Nat) (x y : V) : Nat := d x y + d y x

theorem symDouble_pseudo {V : Type} {d : V → V → Nat} (hd : Directed d) :
    Pseudo (symDouble d) := by
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · intro x; simp [symDouble, hd.1 x]
  · intro x y z
    have h₁ := hd.2 x y z
    have h₂ := hd.2 z y x
    simp [symDouble]; omega
  · intro x y; simp [symDouble, Nat.add_comm]

theorem symDouble_cap {V : Type} {d w : V → V → Nat}
    (h : ∀ x y, d x y ≤ w x y) (hs : ∀ x y, w x y = w y x) (x y : V) :
    symDouble d x y ≤ 2 * w x y := by
  have h₁ := h x y
  have h₂ := h y x
  rw [← hs x y] at h₂
  simp [symDouble]; omega

structure Commodity (V : Type) where
  src : V
  dst : V
  mass : Nat
  potential : V → Int

structure EdgeCap (V : Type) where
  src : V
  dst : V
  mass : Nat

def potScore {V : Type} (cs : List (Commodity V)) : Int :=
  (cs.map (fun c => (c.mass : Int) * (c.potential c.src - c.potential c.dst))).sum

def demandScore {V : Type} (cs : List (Commodity V)) (d : V → V → Nat) : Int :=
  (cs.map (fun c => (c.mass : Int) * (d c.src c.dst : Int))).sum

def capacityScore {V : Type} (es : List (EdgeCap V)) (d : V → V → Nat) : Int :=
  (es.map (fun e => (e.mass : Int) * (d e.src e.dst : Int))).sum

theorem potScore_le {V : Type} (cs : List (Commodity V)) (d : V → V → Nat)
    (h : ∀ c ∈ cs, c.potential c.src - c.potential c.dst ≤ (d c.src c.dst : Int)) :
    potScore cs ≤ demandScore cs d := by
  induction cs with
  | nil => simp [potScore, demandScore]
  | cons c cs ih =>
    have hc := h c (by simp)
    have hm : 0 ≤ (c.mass : Int) := Int.natCast_nonneg _
    have hp := Int.mul_le_mul_of_nonneg_left hc hm
    have ht := ih (fun a ha => h a (by simp [ha]))
    simp [potScore, demandScore] at *
    omega

theorem capacityScore_mono {V : Type} (es : List (EdgeCap V)) (d ell : V → V → Nat)
    (h : ∀ x y, d x y ≤ ell x y) : capacityScore es d ≤ capacityScore es ell := by
  induction es with
  | nil => simp [capacityScore]
  | cons e es ih =>
    have he : (d e.src e.dst : Int) ≤ (ell e.src e.dst : Int) := by exact_mod_cast h e.src e.dst
    have hm : 0 ≤ (e.mass : Int) := Int.natCast_nonneg _
    have hp := Int.mul_le_mul_of_nonneg_left he hm
    simp [capacityScore] at *
    omega

/-- Exact algebraic reduction of any finite weighted LP dual certificate
    to one directed pseudometric, without assuming metric symmetry. -/
theorem dual_to_directed {V : Type} (cs : List (Commodity V)) (es : List (EdgeCap V))
    (ell w : V → V → Nat)
    (hCap : ∀ x y, ell x y ≤ w x y)
    (hPot : ∀ c ∈ cs, ∀ x y, c.potential x - c.potential y ≤ (ell x y : Int)) :
    ∃ d : V → V → Nat, Directed d ∧ (∀ x y, d x y ≤ w x y) ∧
      potScore cs - capacityScore es ell ≤ demandScore cs d - capacityScore es d := by
  let d := coordMax (cs.map Commodity.potential)
  have hd : Directed d := coord_directed _
  have hle : ∀ x y, d x y ≤ ell x y := by
    intro x y
    apply coord_le
    intro f hf
    obtain ⟨c, hc, rfl⟩ := List.mem_map.mp hf
    exact hPot c hc x y
  have hpot : potScore cs ≤ demandScore cs d := by
    apply potScore_le
    intro c hc
    exact coord_ge _ c.potential (List.mem_map.mpr ⟨c, hc, rfl⟩) c.src c.dst
  have hcost := capacityScore_mono es d ell hle
  exact ⟨d, hd, fun x y => Nat.le_trans (hle x y) (hCap x y), by omega⟩

/-- Conversely a bounded directed metric supplies feasible distance-to-sink
    potentials with equality at the commodity endpoints. -/
theorem metric_to_potential {V : Type} {d : V → V → Nat} (hd : Directed d) (s t : V) :
    ∃ f : V → Int, (∀ x y, f x - f y ≤ (d x y : Int)) ∧
      f s - f t = (d s t : Int) := by
  refine ⟨fun x => (d x t : Int), ?_, ?_⟩
  · intro x y
    have h := hd.2 x y t
    change (d x t : Int) - (d y t : Int) ≤ (d x y : Int)
    omega
  · simp [hd.1 t]

/-- A signed triangular kernel becomes nonnegative after subtracting the
    anchor potential difference. The uniform bound is twice its old bound. -/
def SignedTriangle {V : Type} (d : V → V → Int) : Prop :=
  (∀ x, d x x = 0) ∧ (∀ x y z, d x z ≤ d x y + d y z)

def anchorGauge {V : Type} (d : V → V → Int) (b x y : V) : Int :=
  d x y - d x b + d y b

theorem anchor_gauge {V : Type} {d : V → V → Int} (hd : SignedTriangle d)
    (M : Int) (hM : ∀ x y, d x y ≤ M) (b : V) :
    SignedTriangle (anchorGauge d b) ∧ (∀ x y, 0 ≤ anchorGauge d b x y) ∧
      (∀ x y, anchorGauge d b x y ≤ 2 * M) := by
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
  · intro x; simp [anchorGauge, hd.1 x] <;> omega
  · intro x y z
    have h := hd.2 x y z
    simp [anchorGauge]; omega
  · intro x y
    have h := hd.2 x y b
    simp [anchorGauge]; omega
  · intro x y
    have h := hd.2 x b y
    have h₁ := hM b y
    have h₂ := hM y b
    simp [anchorGauge]; omega

#print axioms posDiff_directed
#print axioms posDiff_le_iff
#print axioms max_directed
#print axioms coord_directed
#print axioms coord_le
#print axioms coord_ge
#print axioms coord_recovers
#print axioms symDouble_pseudo
#print axioms symDouble_cap
#print axioms potScore_le
#print axioms capacityScore_mono
#print axioms dual_to_directed
#print axioms metric_to_potential
#print axioms anchor_gauge
end DirectedFlow25
