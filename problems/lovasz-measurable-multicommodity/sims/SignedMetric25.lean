import Std

namespace SignedMetric25

/-- Signed triangular kernels; positivity is intentionally NOT assumed. -/
def Triangle {V : Type} (d : V → V → Int) : Prop :=
  (∀ x, d x x = 0) ∧ (∀ x y z, d x z ≤ d x y + d y z)

def diff {V : Type} (f : V → Int) (x y : V) : Int := f x - f y

theorem diff_triangle {V : Type} (f : V → Int) : Triangle (diff f) := by
  refine ⟨?_, ?_⟩
  · intro x; simp [diff]
  · intro x y z; simp [diff]; omega

theorem max_triangle {V : Type} {d e : V → V → Int} (hd : Triangle d) (he : Triangle e) :
    Triangle (fun x y => max (d x y) (e x y)) := by
  refine ⟨?_, ?_⟩
  · intro x; simp [hd.1 x, he.1 x]
  · intro x y z
    have h₁ := hd.2 x y z
    have h₂ := he.2 x y z
    dsimp; omega

/-- Include an actual potential as the seed, never a zero kernel:
    the resulting maximum can have negative values. -/
def coordMax {V : Type} (f₀ : V → Int) (fs : List (V → Int)) (x y : V) : Int :=
  fs.foldr (fun f n => max (diff f x y) n) (diff f₀ x y)

theorem coord_triangle {V : Type} (f₀ : V → Int) (fs : List (V → Int)) :
    Triangle (coordMax f₀ fs) := by
  induction fs with
  | nil => exact diff_triangle f₀
  | cons f fs ih => exact max_triangle (diff_triangle f) ih

theorem coord_le {V : Type} (f₀ : V → Int) (fs : List (V → Int)) (x y : V) (b : Int)
    (h₀ : diff f₀ x y ≤ b) (h : ∀ f ∈ fs, diff f x y ≤ b) : coordMax f₀ fs x y ≤ b := by
  induction fs with
  | nil => exact h₀
  | cons f fs ih =>
    have hf := h f (by simp)
    have ht := ih (fun g hg => h g (by simp [hg]))
    simp [coordMax] at *; omega

theorem coord_ge_seed {V : Type} (f₀ : V → Int) (fs : List (V → Int)) (x y : V) :
    diff f₀ x y ≤ coordMax f₀ fs x y := by
  induction fs with
  | nil => exact Int.le_refl _
  | cons f fs ih => simp [coordMax] at *; omega

theorem coord_ge {V : Type} (f₀ : V → Int) (fs : List (V → Int)) (f : V → Int)
    (hf : f ∈ fs) (x y : V) : diff f x y ≤ coordMax f₀ fs x y := by
  induction fs with
  | nil => simp at hf
  | cons g gs ih =>
    rcases List.mem_cons.mp hf with h | h
    · subst g; simp [coordMax]; omega
    · have hp := ih h
      simp [coordMax] at *; omega

/-- The diagonal and triangle force an upper bound to also be a lower bound. -/
theorem reverse_bound {V : Type} {d : V → V → Int} (hd : Triangle d) (x y : V) :
    -d y x ≤ d x y := by
  have h := hd.2 x y x
  rw [hd.1 x] at h
  omega

theorem uniform_abs {V : Type} {d : V → V → Int} (hd : Triangle d) (M : Int)
    (hM : ∀ x y, d x y ≤ M) (x y : V) : -M ≤ d x y ∧ d x y ≤ M := by
  have h := reverse_bound hd x y
  have h' := hM y x
  exact ⟨by omega, hM x y⟩

/-- Signed distances are recovered by maximum of signed differences, not
    by positive parts (which would alter the statement). -/
theorem coord_recovers {V : Type} (b : V) (vs : List V) (cover : ∀ v, v ∈ vs)
    {d : V → V → Int} (hd : Triangle d) (x y : V) :
    coordMax (fun z => d z b) (vs.map (fun t z => d z t)) x y = d x y := by
  apply Int.le_antisymm
  · apply coord_le
    · have h := hd.2 x y b
      simp [diff]; omega
    · intro f hf
      obtain ⟨t, _, rfl⟩ := List.mem_map.mp hf
      have h := hd.2 x y t
      simp [diff]; omega
  · have hf : (fun z => d z y) ∈ vs.map (fun t z => d z t) :=
      List.mem_map.mpr ⟨y, cover y, rfl⟩
    have h := coord_ge (fun z => d z b) _ _ hf x y
    simp [diff, hd.1 y] at h
    exact h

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
  (cs.map (fun c => (c.mass : Int) * diff c.potential c.src c.dst)).sum

def demandScore {V : Type} (cs : List (Commodity V)) (d : V → V → Int) : Int :=
  (cs.map (fun c => (c.mass : Int) * d c.src c.dst)).sum

def edgeScore {V : Type} (es : List (EdgeCap V)) (d : V → V → Int) : Int :=
  (es.map (fun e => (e.mass : Int) * d e.src e.dst)).sum

theorem potScore_le {V : Type} (cs : List (Commodity V)) (d : V → V → Int)
    (h : ∀ c ∈ cs, diff c.potential c.src c.dst ≤ d c.src c.dst) :
    potScore cs ≤ demandScore cs d := by
  induction cs with
  | nil => simp [potScore, demandScore]
  | cons c cs ih =>
    have hc := h c (by simp)
    have hp := Int.mul_le_mul_of_nonneg_left hc (Int.natCast_nonneg c.mass)
    have ht := ih (fun a ha => h a (by simp [ha]))
    simp [potScore, demandScore] at *; omega

theorem edgeScore_mono {V : Type} (es : List (EdgeCap V)) (d e : V → V → Int)
    (h : ∀ x y, d x y ≤ e x y) : edgeScore es d ≤ edgeScore es e := by
  induction es with
  | nil => simp [edgeScore]
  | cons c cs ih =>
    have hp := Int.mul_le_mul_of_nonneg_left (h c.src c.dst) (Int.natCast_nonneg c.mass)
    simp [edgeScore] at *; omega

/-- Reduction of signed two-sided LP dual to a single signed triangular kernel.
    Edge penalties wplus,wminus can be different and need not be symmetric. -/
theorem two_sided_dual {V : Type} (cs : List (Commodity V)) (es : List (EdgeCap V))
    (f₀ : V → Int) (ell wplus wminus : V → V → Int)
    (hplus : ∀ x y, ell x y ≤ wplus x y)
    (hminus : ∀ x y, -wminus x y ≤ ell x y)
    (h₀ : ∀ x y, diff f₀ x y ≤ ell x y)
    (hpot : ∀ c ∈ cs, ∀ x y, diff c.potential x y ≤ ell x y) :
    ∃ d : V → V → Int, Triangle d ∧ (∀ x y, d x y ≤ wplus x y) ∧
      potScore cs - edgeScore es ell ≤ demandScore cs d -
        edgeScore es (fun x y => max (d x y) (-wminus x y)) := by
  let d := coordMax f₀ (cs.map Commodity.potential)
  have hd : Triangle d := coord_triangle _ _
  have hle : ∀ x y, d x y ≤ ell x y := by
    intro x y; apply coord_le
    · exact h₀ x y
    · intro f hf
      obtain ⟨c, hc, rfl⟩ := List.mem_map.mp hf
      exact hpot c hc x y
  have hp : potScore cs ≤ demandScore cs d := by
    apply potScore_le
    intro c hc
    exact coord_ge _ _ c.potential (List.mem_map.mpr ⟨c, hc, rfl⟩) c.src c.dst
  have hcost : edgeScore es (fun x y => max (d x y) (-wminus x y)) ≤ edgeScore es ell := by
    apply edgeScore_mono
    intro x y
    have h1 := hle x y
    have h2 := hminus x y
    omega
  exact ⟨d, hd, fun x y => Int.le_trans (hle x y) (hplus x y), by omega⟩

theorem metric_to_potential {V : Type} {d : V → V → Int} (hd : Triangle d) (s t : V) :
    ∃ f : V → Int, (∀ x y, diff f x y ≤ d x y) ∧ diff f s t = d s t := by
  refine ⟨fun x => d x t, ?_, ?_⟩
  · intro x y; have h := hd.2 x y t; simp [diff]; omega
  · simp [diff, hd.1 t]

/-- Weak duality scalar inequality for common mass, excess, and deficit.
    The nonnegative weights are arbitrary signed integer-scale costs. -/
theorem two_sided_scalar (common extra deficit : Nat) (d wp wm : Int)
    (hcap : d ≤ wp) :
    ((common + extra : Nat) : Int) * d -
        ((common + deficit : Nat) : Int) * max d (-wm)
      ≤ (extra : Int) * wp + (deficit : Int) * wm := by
  have h₁ : (common : Int) * d ≤ (common : Int) * max d (-wm) :=
    Int.mul_le_mul_of_nonneg_left (Int.le_max_left _ _) (Int.natCast_nonneg _)
  have h₂ : (extra : Int) * d ≤ (extra : Int) * wp :=
    Int.mul_le_mul_of_nonneg_left hcap (Int.natCast_nonneg _)
  have h₃ : (deficit : Int) * (-wm) ≤ (deficit : Int) * max d (-wm) :=
    Int.mul_le_mul_of_nonneg_left (Int.le_max_right _ _) (Int.natCast_nonneg _)
  simp only [Int.natCast_add, Int.add_mul, Int.mul_neg] at *
  omega

/-- One-sided additive errors in potential repair cause at most delta
    error in each difference, not 2 delta. -/
theorem repair_diff (fx fy gx gy δ : Int)
    (hx : fx-δ ≤ gx ∧ gx ≤ fx) (hy : fy-δ ≤ gy ∧ gy ≤ fy) :
    fx-fy-δ ≤ gx-gy ∧ gx-gy ≤ fx-fy+δ := by omega

theorem pospart_triangle {V : Type} {d : V → V → Int} (hd : Triangle d) :
    Triangle (fun x y => max 0 (d x y)) := by
  have hz : Triangle (fun (_ _ : V) => (0 : Int)) := by
    refine ⟨fun _ => rfl, ?_⟩
    intro x y z
    change (0 : Int) ≤ 0 + 0
    decide
  exact max_triangle hz hd

/-- Bellman envelope feasibility from a nonempty-path cost kernel plus the
    zero-length alternative; the analytic proof constructs this envelope. -/
theorem envelope_step (fy gx gy wxy : Int)
    (hxf : gx ≤ wxy + fy) (hxg : gx ≤ wxy + gy) :
    gx ≤ wxy + min fy gy := by omega

#print axioms diff_triangle
#print axioms max_triangle
#print axioms coord_triangle
#print axioms coord_le
#print axioms coord_ge_seed
#print axioms coord_ge
#print axioms reverse_bound
#print axioms uniform_abs
#print axioms coord_recovers
#print axioms potScore_le
#print axioms edgeScore_mono
#print axioms two_sided_dual
#print axioms metric_to_potential
#print axioms two_sided_scalar
#print axioms repair_diff
#print axioms pospart_triangle
#print axioms envelope_step
end SignedMetric25
