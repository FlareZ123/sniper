import Std

/-! Exact finite-moment implications used by the shifted forest proof.
The measure and all functions are rational here. The proof of the continuous
interval inequalities and forest-specific real-activity inputs is separate. -/
namespace ShiftForestMoments23

abbrev Measure (X : Type) := List (X × Rat)

def expect {X : Type} (m : Measure X) (f : X → Rat) : Rat :=
  match m with
  | [] => 0
  | (x,w)::xs => w*f x + expect xs f

def nonneg {X : Type} (m : Measure X) : Prop :=
  ∀ p ∈ m, 0 ≤ p.2

theorem expect_add {X : Type} (m : Measure X) (f g : X → Rat) :
    expect m (fun x => f x + g x) = expect m f + expect m g := by
  induction m with
  | nil => simp [expect, Rat.add_zero]
  | cons p ps ih =>
    rcases p with ⟨x,w⟩
    simp only [expect, ih, Rat.mul_add]
    grind

theorem expect_scale {X : Type} (m : Measure X) (a : Rat) (f : X → Rat) :
    expect m (fun x => a*f x) = a*expect m f := by
  induction m with
  | nil => simp [expect]
  | cons p ps ih =>
    rcases p with ⟨x,w⟩
    simp only [expect, ih]
    grind

theorem expect_const {X : Type} (m : Measure X) (a : Rat) :
    expect m (fun _ => a) = a * expect m (fun _ => 1) := by
  have h := expect_scale m a (fun _ => 1)
  simpa only [Rat.mul_one] using h

theorem expect_sub {X : Type} (m : Measure X) (f g : X → Rat) :
    expect m (fun x => f x - g x) = expect m f - expect m g := by
  have h := expect_add m f (fun x => (-1:Rat)*g x)
  have hs := expect_scale m (-1) g
  simp only [Rat.neg_mul, Rat.one_mul] at h hs
  simp only [Rat.sub_eq_add_neg]
  rw [h, hs]

theorem expect_mono {X : Type} (m : Measure X) (hm : nonneg m)
    (f g : X → Rat) (hfg : ∀ p ∈ m, f p.1 ≤ g p.1) :
    expect m f ≤ expect m g := by
  induction m with
  | nil => exact Rat.le_refl
  | cons p ps ih =>
    rcases p with ⟨x,w⟩
    have hw := hm (x,w) (by simp)
    have h := hfg (x,w) (by simp)
    have ht := ih (fun q hq => hm q (by simp [hq])) (fun q hq => hfg q (by simp [hq]))
    have hmul := Rat.mul_le_mul_of_nonneg_left h hw
    simp only [expect]
    grind

theorem mix_nonpos (w a b : Rat) (hw : 0 ≤ w) (h1 : w ≤ 1) (ha : a ≤ 0) (hb : b ≤ 0) :
    w*a+(1-w)*b ≤ 0 := by
  have h0 : 0 ≤ 1-w := by grind
  have hl := Rat.mul_le_mul_of_nonneg_left ha hw
  have hr := Rat.mul_le_mul_of_nonneg_left hb h0
  simp only [Rat.mul_zero] at hl hr
  grind

-- The exact dual certificate excludes a weak valley for any finite measure.
theorem dual_no_valley {X : Type} (m : Measure X) (hm : nonneg m)
    (x fL fR : X → Rat) (w A B C V : Rat)
    (hMass : expect m (fun _ => 1) = 1)
    (hMean : expect m x = 0)
    (hVar : expect m (fun z => x z*x z) ≤ V)
    (hw : 0 ≤ w) (hw1 : w ≤ 1) (hc : 0 ≤ C) (hBudget : C*V < A)
    (hFiber : ∀ p ∈ m, A+B*x p.1-C*x p.1*x p.1 ≤ w*fL p.1+(1-w)*fR p.1) :
    ¬ (expect m fL ≤ 0 ∧ expect m fR ≤ 0) := by
  intro h
  have hq : expect m (fun z => A+B*x z-C*(x z*x z)) ≤
      expect m (fun z => w*fL z+(1-w)*fR z) := by
    apply expect_mono m hm
    intro p hp
    have := hFiber p hp
    simpa only [Rat.mul_assoc] using this
  rw [expect_sub, expect_add, expect_const, expect_scale, hMass, hMean,
      Rat.mul_one, Rat.mul_zero, Rat.add_zero, expect_scale] at hq
  rw [expect_add, expect_scale, expect_scale] at hq
  have hC := Rat.mul_le_mul_of_nonneg_left hVar hc
  have hmixed := mix_nonpos w (expect m fL) (expect m fR) hw hw1 h.1 h.2
  grind

-- A two-root comparison: sign matching suffices, without assumptions on tails.
theorem sign_product_compare (H Q h : Rat)
    (hpos : 0 ≤ Q → h ≤ H) (hneg : Q ≤ 0 → H ≤ h) : h*Q ≤ H*Q := by
  rcases Rat.le_total (a:=0) (b:=Q) with hq | hq
  · exact Rat.mul_le_mul_of_nonneg_right (hpos hq) hq
  · have hq' : 0 ≤ -Q := by grind
    have := Rat.mul_le_mul_of_nonneg_right (hneg hq) hq'
    simp only [Rat.mul_neg] at this
    grind

theorem sign_weighted_positive {X : Type} (m : Measure X) (hm : nonneg m)
    (H Q : X → Rat) (h : Rat) (hh : 0 < h)
    (hQ : 0 < expect m Q)
    (hpos : ∀ p ∈ m, 0 ≤ Q p.1 → h ≤ H p.1)
    (hneg : ∀ p ∈ m, Q p.1 ≤ 0 → H p.1 ≤ h) :
    0 < expect m (fun z => H z*Q z) := by
  have hc : expect m (fun z => h*Q z) ≤ expect m (fun z => H z*Q z) := by
    apply expect_mono m hm
    intro p hp
    exact sign_product_compare (H p.1) (Q p.1) h (hpos p hp) (hneg p hp)
  rw [expect_scale] at hc
  have hp := Rat.mul_pos hh hQ
  grind

-- Exact second moment algebra for arbitrary normalized finite measures.
theorem centered_second {X : Type} (m : Measure X) (x : X → Rat) (u : Rat)
    (hMass : expect m (fun _ => 1) = 1) (hMean : expect m x = u) :
    expect m (fun z => (x z-u)*(x z-u)) = expect m (fun z => x z*x z)-u*u := by
  have heq : (fun z => (x z-u)*(x z-u)) =
      (fun z => x z*x z - (2*u)*x z + u*u) := by
    funext z; grind
  rw [heq, expect_add, expect_sub, expect_scale, expect_const, hMass, hMean]
  grind

theorem upper_quadratic {X : Type} (m : Measure X) (x : X → Rat) (u T L : Rat)
    (hMass : expect m (fun _ => 1) = 1) (hMean : expect m x = u) :
    expect m (fun z => (T-x z)*(x z-L)) =
      (T-u)*(u-L)-expect m (fun z => (x z-u)*(x z-u)) := by
  have heq : (fun z => (T-x z)*(x z-L)) =
      (fun z => (T+L)*x z - x z*x z - T*L) := by
    funext z; grind
  rw [heq, expect_sub, expect_sub, expect_scale, expect_const, hMass, hMean,
      centered_second m x u hMass hMean]
  grind

theorem two_root_quadratic {X : Type} (m : Measure X) (x : X → Rat) (u C R2 : Rat)
    (hMass : expect m (fun _ => 1) = 1) (hMean : expect m x = u) :
    expect m (fun z => R2-(x z-C)*(x z-C)) =
      R2-(C-u)*(C-u)-expect m (fun z => (x z-u)*(x z-u)) := by
  have heq : (fun z => R2-(x z-C)*(x z-C)) =
      (fun z => R2-C*C+(2*C)*x z-x z*x z) := by
    funext z; grind
  rw [heq, expect_sub, expect_add, expect_const, expect_scale, hMass, hMean,
      centered_second m x u hMass hMean]
  grind

#print axioms expect_add
#print axioms expect_scale
#print axioms expect_mono
#print axioms dual_no_valley
#print axioms sign_weighted_positive
#print axioms centered_second
#print axioms upper_quadratic
#print axioms two_root_quadratic
end ShiftForestMoments23
