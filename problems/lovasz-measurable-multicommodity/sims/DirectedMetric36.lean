import Std

namespace DirectedMetric36

/-- Rational scalar counterpart of the real quasi-pseudometric in the proof.
No symmetry is assumed; the ambient set need not be finite. -/
def Quasi {V : Type} (d : V → V → Rat) : Prop :=
  (∀ x y, 0 ≤ d x y) ∧ (∀ x, d x x = 0) ∧
  (∀ x y z, d x z ≤ d x y + d y z)

def potential {V : Type} (g : V → Rat) (x y : V) : Rat := max 0 (g x - g y)

theorem potential_quasi {V : Type} (g : V → Rat) : Quasi (potential g) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x y; unfold potential; grind
  · intro x; unfold potential; grind
  · intro x y z; unfold potential; grind

theorem max_quasi {V : Type} {a b : V → V → Rat}
    (ha : Quasi a) (hb : Quasi b) : Quasi (fun x y => max (a x y) (b x y)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x y; have h := ha.1 x y; grind
  · intro x; dsimp; rw [ha.2.1 x, hb.2.1 x]; grind
  · intro x y z; have h1 := ha.2.2 x y z; have h2 := hb.2.2 x y z; grind

def finitePotential {V : Type} (gs : List (V → Rat)) (x y : V) : Rat :=
  gs.foldr (fun g acc => max (potential g x y) acc) 0

theorem finitePotential_quasi {V : Type} (gs : List (V → Rat)) :
    Quasi (finitePotential gs) := by
  induction gs with
  | nil =>
    refine ⟨?_, ?_, ?_⟩ <;> intros <;> simp [finitePotential] <;> grind
  | cons g gs ih => exact max_quasi (potential_quasi g) ih

theorem truncate_quasi {V : Type} {d : V → V → Rat} (hd : Quasi d)
    (M : Rat) (hM : 0 ≤ M) : Quasi (fun x y => min M (d x y)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x y; have h := hd.1 x y; grind
  · intro x; dsimp; rw [hd.2.1 x]; grind
  · intro x y z
    have h1 := hd.1 x y
    have h2 := hd.1 y z
    have h3 := hd.2.2 x y z
    grind

theorem scale_quasi {V : Type} {d : V → V → Rat} (hd : Quasi d)
    (r : Rat) (hr : 0 ≤ r) : Quasi (fun x y => r * d x y) := by
  refine ⟨fun x y => Rat.mul_nonneg hr (hd.1 x y), ?_, ?_⟩
  · intro x; dsimp; rw [hd.2.1 x]; grind
  · intro x y z
    have h := Rat.mul_le_mul_of_nonneg_left (hd.2.2 x y z) hr
    rw [Rat.mul_add] at h
    exact h

theorem add_quasi {V : Type} {a b : V → V → Rat} (ha : Quasi a) (hb : Quasi b) :
    Quasi (fun x y => a x y + b x y) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x y; have h1 := ha.1 x y; have h2 := hb.1 x y; grind
  · intro x; dsimp; rw [ha.2.1 x, hb.2.1 x]; grind
  · intro x y z; have h1 := ha.2.2 x y z; have h2 := hb.2.2 x y z; grind

theorem convex_quasi {V : Type} {a b : V → V → Rat} (ha : Quasi a) (hb : Quasi b)
    (t : Rat) (h0 : 0 ≤ t) (h1 : t ≤ 1) :
    Quasi (fun x y => t * a x y + (1-t) * b x y) := by
  exact add_quasi (scale_quasi ha t h0) (scale_quasi hb (1-t) (by grind))

theorem convex_cap (a b w t : Rat) (ha : a ≤ w) (hb : b ≤ w)
    (h0 : 0 ≤ t) (h1 : t ≤ 1) : t*a + (1-t)*b ≤ w := by
  have h2 : 0 ≤ 1-t := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_left ha h0
  have h4 := Rat.mul_le_mul_of_nonneg_left hb h2
  have h5 : t*w+(1-t)*w = w := by
    rw [← Rat.add_mul]; grind
  grind

/-- Symmetrization has the same triangle bound and needs no symmetry of d. -/
theorem symmetrize_quasi {V : Type} {d : V → V → Rat} (h : Quasi d) :
    Quasi (fun x y => (d x y+d y x)/2) ∧
      (∀ x y, (d x y+d y x)/2 = (d y x+d x y)/2) := by
  refine ⟨⟨?_, ?_, ?_⟩, ?_⟩
  · intro x y; have h1 := h.1 x y; have h2 := h.1 y x; grind
  · intro x; dsimp; rw [h.2.1 x]; grind
  · intro x y z; have h1 := h.2.2 x y z; have h2 := h.2.2 z y x; grind
  · intro x y; grind

/-- The support-function normalization: a is bounded by r*w, r>0. -/
theorem weighted_normalize (a r w : Rat) (hr : 0 < r) (ha : a ≤ r*w) :
    a/r ≤ w := by
  apply Rat.le_of_mul_le_mul_right (c := r) _ hr
  have hne : r ≠ 0 := by grind
  rw [Rat.div_mul_cancel hne, Rat.mul_comm w r]
  exact ha

/-- Ordered rational limsup specification (when the limsup is rational).
The analytic real limsup existence is not asserted here. -/
def LimSupSpec (f : Nat → Rat) (a : Rat) : Prop :=
  (∀ e : Rat, 0 < e → ∃ N, ∀ n, N ≤ n → f n ≤ a+e) ∧
  (∀ e : Rat, 0 < e → ∀ N, ∃ n, N ≤ n ∧ a-e ≤ f n)

theorem limsup_le_const {f : Nat → Rat} {a c : Rat} (ha : LimSupSpec f a)
    (hc : ∀ n, f n ≤ c) : a ≤ c := by
  apply Classical.byContradiction
  intro h
  have he : 0 < (a-c)/2 := by grind
  obtain ⟨n, _, hn⟩ := ha.2 ((a-c)/2) he 0
  have hm := hc n
  grind

theorem const_le_limsup {f : Nat → Rat} {a c : Rat} (ha : LimSupSpec f a)
    (hc : ∀ n, c ≤ f n) : c ≤ a := by
  apply Classical.byContradiction
  intro h
  have he : 0 < (c-a)/2 := by grind
  obtain ⟨N,hN⟩ := ha.1 ((c-a)/2) he
  have hn := hN N (Nat.le_refl N)
  have hm := hc N
  grind

theorem limsup_add_bound {f g h : Nat → Rat} {a b c : Rat}
    (ha : LimSupSpec f a) (hb : LimSupSpec g b) (hc : LimSupSpec h c)
    (ht : ∀ n, h n ≤ f n+g n) : c ≤ a+b := by
  apply Classical.byContradiction
  intro hne
  have he : 0 < (c-a-b)/4 := by grind
  obtain ⟨N,hN⟩ := ha.1 ((c-a-b)/4) he
  obtain ⟨K,hK⟩ := hb.1 ((c-a-b)/4) he
  obtain ⟨n,hn,hl⟩ := hc.2 ((c-a-b)/4) he (max N K)
  have h1 := hN n (by omega)
  have h2 := hK n (by omega)
  have h3 := ht n
  grind

theorem limsup_cap {f e : Nat → Rat} {a w : Rat}
    (ha : LimSupSpec f a) (he : ∀ r : Rat, 0 < r → ∃ N, ∀ n, N ≤ n → e n ≤ r)
    (hc : ∀ n, f n ≤ w+e n) : a ≤ w := by
  apply Classical.byContradiction
  intro h
  have hp : 0 < (a-w)/3 := by grind
  obtain ⟨N,hN⟩ := he ((a-w)/3) hp
  obtain ⟨n,hn,hlo⟩ := ha.2 ((a-w)/3) hp N
  have h1 := hN n hn
  have h2 := hc n
  grind

theorem limsup_quasi {V : Type} (ds : Nat → V → V → Rat) (d : V → V → Rat)
    (hq : ∀ n, Quasi (ds n)) (hl : ∀ x y, LimSupSpec (fun n => ds n x y) (d x y)) :
    Quasi d := by
  refine ⟨?_, ?_, ?_⟩
  · intro x y; exact const_le_limsup (hl x y) (fun n => (hq n).1 x y)
  · intro x
    have h1 := const_le_limsup (hl x x) (fun n => (hq n).1 x x)
    have h2 : d x x ≤ 0 := limsup_le_const (hl x x) (fun n => by rw [(hq n).2.1 x]; grind)
    exact Rat.le_antisymm h2 h1
  · intro x y z
    exact limsup_add_bound (hl x y) (hl y z) (hl x z) (fun n => (hq n).2.2 x y z)

/-- Finite path telescoping with a quasi-metric, not requiring symmetry. -/
def pathCost {V : Type} (d : V → V → Rat) (x : V) : List V → Rat
  | [] => 0
  | y :: ys => d x y + pathCost d y ys

def endpoint {V : Type} (x : V) : List V → V
  | [] => x
  | y :: ys => endpoint y ys

theorem path_bound {V : Type} {d : V → V → Rat} (hd : Quasi d)
    (x : V) (ys : List V) : d x (endpoint x ys) ≤ pathCost d x ys := by
  induction ys generalizing x with
  | nil => simp [endpoint, pathCost, hd.2.1 x]
  | cons y ys ih =>
    have ht := hd.2.2 x y (endpoint y ys)
    have hp := ih y
    simp only [endpoint, pathCost]; grind

/-- For q = alpha + qP, total killing equals injected mass. -/
theorem killed_mass (q alpha qP killed : Rat) (hbal : q = alpha+qP)
    (hkill : killed = q-qP) : killed = alpha := by grind

/-- Midpoint approximation applies to every positive bounded off-diagonal
functional, not merely the pure diffuse example. -/
theorem midpoint_radius (M m v : Rat) (_hm : 0 ≤ m) (_hM : 0 ≤ M)
    (hv0 : 0 ≤ v) (hv1 : v ≤ M*m) :
    -(M*m/2) ≤ v-M*m/2 ∧ v-M*m/2 ≤ M*m/2 := by grind

/-- Rational scalar exact sharpness of the half-radius. -/
theorem half_gap (M pointBound error : Rat)
    (ha : pointBound ≤ error) (hb : M ≤ pointBound+error) : M/2 ≤ error := by grind

#print axioms potential_quasi
#print axioms max_quasi
#print axioms finitePotential_quasi
#print axioms truncate_quasi
#print axioms scale_quasi
#print axioms add_quasi
#print axioms convex_quasi
#print axioms convex_cap
#print axioms symmetrize_quasi
#print axioms weighted_normalize
#print axioms limsup_le_const
#print axioms const_le_limsup
#print axioms limsup_add_bound
#print axioms limsup_cap
#print axioms limsup_quasi
#print axioms path_bound
#print axioms killed_mass
#print axioms midpoint_radius
#print axioms half_gap
end DirectedMetric36
