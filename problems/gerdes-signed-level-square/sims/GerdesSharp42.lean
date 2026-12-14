import Std
import FitSharp42
import CollarThreshold42
open Lean.Grind Std
namespace GerdesSharp42
variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]
open FitSharp42

def slack (x y : R) : R := 4-ns x y
def cubic (a b x y : R) : R := lin a b x y * slack x y
def height (C a b x y : R) : R := C*lin a b x y*(slack x y*slack x y)+slack x y
def level (C a b x y : R) : Prop :=
  height C a b (x+1) (y+1)=height C a b (x+1) (y-1) ∧
  height C a b (x+1) (y+1)=height C a b (x-1) (y+1) ∧
  height C a b (x+1) (y+1)=height C a b (x-1) (y-1)

def ca (a b x y : R) : R := (2-ns x y)*a-2*lin a b x y*x
def cb (a b x y : R) : R := (2-ns x y)*b-2*lin a b x y*y

private theorem sq (x : R) : 0 ≤ x*x := by
  simpa [Semiring.pow_two] using (OrderedRing.sq_nonneg (a := x))

private theorem square_two_bounds (z : R) (h : z*z ≤ 4) : -2 ≤ z ∧ z ≤ 2 := by
  constructor
  · apply Classical.byContradiction
    intro hn
    have hh := OrderedRing.mul_pos (a := 2-z) (b := -2-z) (by grind) (by grind)
    grind
  · apply Classical.byContradiction
    intro hn
    have hh := OrderedRing.mul_pos (a := z-2) (b := z+2) (by grind) (by grind)
    grind

private theorem slack_bounds (x y : R) (h : ns x y ≤ 4) : 0 ≤ slack x y ∧ slack x y ≤ 4 := by
  have hx := sq x
  have hy := sq y
  unfold slack ns at *
  grind

private theorem difference_bound (C u v : R) (hC : 0 ≤ C)
    (hu : C*u*u ≤ 8) (hv : C*v*v ≤ 8) : C*(u-v)*(u-v) ≤ 32 := by
  have hsum : C*(u*u+v*v) ≤ 16 := by grind
  have hcross := sq (u+v)
  have hdiff : (u-v)*(u-v) ≤ 2*(u*u+v*v) := by grind
  have hmul := OrderedRing.mul_le_mul_of_nonneg_left hdiff hC
  grind

private theorem corner_estimate (C a b X Y : R) (hC : 0 ≤ C)
    (hu : a*a+b*b=1) (hfit : ns X Y ≤ 4)
    (hlo : 0 ≤ height C a b X Y) (hhi : height C a b X Y ≤ 4) :
    C*(cubic a b X Y)*(cubic a b X Y) ≤ 8 := by
  have hlinsq := cauchy_unit a b X Y hu
  have hlb := square_two_bounds (lin a b X Y) (by unfold ns at hlinsq hfit; grind)
  have hgb := slack_bounds X Y hfit
  unfold height cubic slack at *
  exact CollarThreshold42.corner_bound C (lin a b X Y) (4-ns X Y) hC hlb.1 hlb.2 hgb.1 hgb.2 hlo hhi

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
private theorem opposite_diffs (a b x y : R) :
    cubic a b (x+1) (y+1)-cubic a b (x-1) (y-1)=2*(ca a b x y+cb a b x y) ∧
    cubic a b (x+1) (y-1)-cubic a b (x-1) (y+1)=2*(ca a b x y-cb a b x y) := by
  simp only [cubic, lin, slack, ns, ca, cb]
  constructor <;> grind


private theorem square_one_bounds (z : R) (h : z*z ≤ 1) : -1 ≤ z ∧ z ≤ 1 := by
  constructor
  · apply Classical.byContradiction
    intro hn
    have hh := OrderedRing.mul_pos (a := 1-z) (b := -1-z) (by grind) (by grind)
    grind
  · apply Classical.byContradiction
    intro hn
    have hh := OrderedRing.mul_pos (a := z-1) (b := z+1) (by grind) (by grind)
    grind

private theorem center_bounds (x y : R) (hf : fit x y) :
    -1 ≤ x ∧ x ≤ 1 ∧ -1 ≤ y ∧ y ≤ 1 := by
  have h := fit_radius_sharp x y hf
  unfold ns at h
  have hx := square_one_bounds x (by have hy := sq y; grind)
  have hy := square_one_bounds y (by have hx := sq x; grind)
  grind

private theorem height_nonneg (C a b x y : R) (hC : 0 ≤ C)
    (hfit : ns x y ≤ 4) (hl : 0 ≤ lin a b x y) : 0 ≤ height C a b x y := by
  have hg := slack_bounds x y hfit
  have hh := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hC hl) (sq (slack x y))
  unfold height
  grind

private theorem height_le_four (C a b x y : R) (hC : 0 ≤ C)
    (hfit : ns x y ≤ 4) (hl : lin a b x y ≤ 0) : height C a b x y ≤ 4 := by
  have hg := slack_bounds x y hfit
  have hh := OrderedRing.mul_nonpos_of_nonpos_of_nonneg
      (OrderedRing.mul_nonpos_of_nonneg_of_nonpos hC hl) (sq (slack x y))
  unfold height
  grind

private theorem level_value_bounds (C a b x y : R) (hC : 0 ≤ C)
    (hf : fit x y) (hl : level C a b x y) :
    0 ≤ height C a b (x+1) (y+1) ∧ height C a b (x+1) (y+1) ≤ 4 := by
  obtain ⟨hx0,hx1,hy0,hy1⟩ := center_bounds x y hf
  obtain ⟨hpp,hpm,hmp,hmm⟩ := hf
  obtain ⟨e1,e2,e3⟩ := hl
  by_cases ha : 0 ≤ a <;> by_cases hb : 0 ≤ b
  · have hs : 0 ≤ lin a b (x+1) (y+1) := by
      have h1 := OrderedRing.mul_nonneg ha (show 0 ≤ x+1 by grind)
      have h2 := OrderedRing.mul_nonneg hb (show 0 ≤ y+1 by grind)
      unfold lin; grind
    have ht : lin a b (x-1) (y-1) ≤ 0 := by
      have h1 := OrderedRing.mul_nonpos_of_nonneg_of_nonpos ha (show x-1 ≤ 0 by grind)
      have h2 := OrderedRing.mul_nonpos_of_nonneg_of_nonpos hb (show y-1 ≤ 0 by grind)
      unfold lin; grind
    exact ⟨height_nonneg C a b _ _ hC hpp hs, by rw [e3]; exact height_le_four C a b _ _ hC hmm ht⟩
  · have hs : 0 ≤ lin a b (x+1) (y-1) := by
      have h1 := OrderedRing.mul_nonneg ha (show 0 ≤ x+1 by grind)
      have h2 := OrderedRing.mul_nonneg_of_nonpos_of_nonpos (show b ≤ 0 by grind) (show y-1 ≤ 0 by grind)
      unfold lin; grind
    have ht : lin a b (x-1) (y+1) ≤ 0 := by
      have h1 := OrderedRing.mul_nonpos_of_nonneg_of_nonpos ha (show x-1 ≤ 0 by grind)
      have h2 := OrderedRing.mul_nonpos_of_nonpos_of_nonneg (show b ≤ 0 by grind) (show 0 ≤ y+1 by grind)
      unfold lin; grind
    exact ⟨by rw [e1]; exact height_nonneg C a b _ _ hC hpm hs, by rw [e2]; exact height_le_four C a b _ _ hC hmp ht⟩
  · have hs : 0 ≤ lin a b (x-1) (y+1) := by
      have h1 := OrderedRing.mul_nonneg_of_nonpos_of_nonpos (show a ≤ 0 by grind) (show x-1 ≤ 0 by grind)
      have h2 := OrderedRing.mul_nonneg hb (show 0 ≤ y+1 by grind)
      unfold lin; grind
    have ht : lin a b (x+1) (y-1) ≤ 0 := by
      have h1 := OrderedRing.mul_nonpos_of_nonpos_of_nonneg (show a ≤ 0 by grind) (show 0 ≤ x+1 by grind)
      have h2 := OrderedRing.mul_nonpos_of_nonneg_of_nonpos hb (show y-1 ≤ 0 by grind)
      unfold lin; grind
    exact ⟨by rw [e2]; exact height_nonneg C a b _ _ hC hmp hs, by rw [e1]; exact height_le_four C a b _ _ hC hpm ht⟩
  · have hs : 0 ≤ lin a b (x-1) (y-1) := by
      have h1 := OrderedRing.mul_nonneg_of_nonpos_of_nonpos (show a ≤ 0 by grind) (show x-1 ≤ 0 by grind)
      have h2 := OrderedRing.mul_nonneg_of_nonpos_of_nonpos (show b ≤ 0 by grind) (show y-1 ≤ 0 by grind)
      unfold lin; grind
    have ht : lin a b (x+1) (y+1) ≤ 0 := by
      have h1 := OrderedRing.mul_nonpos_of_nonpos_of_nonneg (show a ≤ 0 by grind) (show 0 ≤ x+1 by grind)
      have h2 := OrderedRing.mul_nonpos_of_nonpos_of_nonneg (show b ≤ 0 by grind) (show 0 ≤ y+1 by grind)
      unfold lin; grind
    exact ⟨by rw [e3]; exact height_nonneg C a b _ _ hC hmm hs, height_le_four C a b _ _ hC hpp ht⟩

theorem no_level_unit (C a b x y : R) (hC : 800000000/15389929 < C)
    (hu : a*a+b*b=1) (hf : fit x y) (hl : level C a b x y)
    (hv0 : 0 ≤ height C a b (x+1) (y+1))
    (hv1 : height C a b (x+1) (y+1) ≤ 4) : False := by
  have hC0 : 0 ≤ C := by grind
  have hfit := hf
  obtain ⟨h0,h1,h2,h3⟩ := hf
  obtain ⟨e1,e2,e3⟩ := hl
  have p := corner_estimate C a b (x+1) (y+1) hC0 hu h0 hv0 hv1
  have q := corner_estimate C a b (x+1) (y-1) hC0 hu h1 (by rw [←e1]; exact hv0) (by rw [←e1]; exact hv1)
  have r := corner_estimate C a b (x-1) (y+1) hC0 hu h2 (by rw [←e2]; exact hv0) (by rw [←e2]; exact hv1)
  have s := corner_estimate C a b (x-1) (y-1) hC0 hu h3 (by rw [←e3]; exact hv0) (by rw [←e3]; exact hv1)
  obtain ⟨dp,dm⟩ := opposite_diffs a b x y
  have hdiffp := difference_bound C (cubic a b (x+1) (y+1)) (cubic a b (x-1) (y-1)) hC0 p s
  have hdiffm := difference_bound C (cubic a b (x+1) (y-1)) (cubic a b (x-1) (y+1)) hC0 q r
  have hp : C*(ca a b x y+cb a b x y)*(ca a b x y+cb a b x y) ≤ 8 := by
    rw [dp] at hdiffp
    grind
  have hm : C*(ca a b x y-cb a b x y)*(ca a b x y-cb a b x y) ≤ 8 := by
    rw [dm] at hdiffm
    grind
  have hlow := coeff_lower_sharp a b x y hu hfit
  exact CollarThreshold42.threshold_contradiction C a b (ca a b x y) (cb a b x y) hC0 hC hu hp hm hlow


theorem no_level_unit_auto (C a b x y : R) (hC : 800000000/15389929 < C)
    (hu : a*a+b*b=1) (hf : fit x y) (hl : level C a b x y) : False := by
  have hC0 : 0 ≤ C := by grind
  obtain ⟨hv0,hv1⟩ := level_value_bounds C a b x y hC0 hf hl
  exact no_level_unit C a b x y hC hu hf hl hv0 hv1

def physicalHeight (a b x y : R) : R :=
  (1-ns x y)*(lin a b x y*(1-ns x y)+1/416)

theorem scaling_height (a b x y : R) :
    height 52 a b (2*x) (2*y) = 1664*physicalHeight a b x y := by
  simp only [height, slack, physicalHeight, ns, lin]
  grind


theorem collar_nonneg (a b x y : R) (hu : a*a+b*b=1)
    (hfit : ns x y ≤ 1) (hcollar : 415/416 ≤ ns x y) :
    0 ≤ physicalHeight a b x y := by
  have hlin := cauchy_unit a b x y hu
  have hlb := square_one_bounds (lin a b x y) (by unfold ns at hlin hfit; grind)
  have hg0 : 0 ≤ 1-ns x y := by grind
  have hg1 : 1-ns x y ≤ (1/416:R) := by grind
  have hprod := OrderedRing.mul_le_mul_of_nonneg_right hlb.1 hg0
  have hbracket : 0 ≤ lin a b x y*(1-ns x y)+1/416 := by grind
  have hnonneg := OrderedRing.mul_nonneg hg0 hbracket
  unfold physicalHeight
  exact hnonneg

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem boundary_zero (a b x y : R) (h : ns x y=1) :
    physicalHeight a b x y=0 := by
  unfold physicalHeight
  rw [h]
  grind

theorem literal_no_level_unit (a b x y : R) (hu : a*a+b*b=1)
    (hpp : ns (x+1/2) (y+1/2) ≤ 1) (hpm : ns (x+1/2) (y-1/2) ≤ 1)
    (hmp : ns (x-1/2) (y+1/2) ≤ 1) (hmm : ns (x-1/2) (y-1/2) ≤ 1)
    (e1 : physicalHeight a b (x+1/2) (y+1/2) = physicalHeight a b (x+1/2) (y-1/2))
    (e2 : physicalHeight a b (x+1/2) (y+1/2) = physicalHeight a b (x-1/2) (y+1/2))
    (e3 : physicalHeight a b (x+1/2) (y+1/2) = physicalHeight a b (x-1/2) (y-1/2)) : False := by
  have hsc : ∀ t : R, 2*(t+1/2)=2*t+1 ∧ 2*(t-1/2)=2*t-1 := by
    intro t; constructor <;> grind
  obtain ⟨hx0,hx1⟩ := hsc x
  obtain ⟨hy0,hy1⟩ := hsc y
  have hf : fit (2*x) (2*y) := by
    unfold fit
    rw [←hx0,←hx1,←hy0,←hy1]
    unfold ns at *
    constructor
    · grind
    constructor
    · grind
    constructor <;> grind
  have hl : level 52 a b (2*x) (2*y) := by
    unfold level
    rw [←hx0,←hx1,←hy0,←hy1]
    simp only [scaling_height,e1]
    grind
  exact no_level_unit_auto 52 a b _ _ (by grind) hu hf hl


def physicalHeightEps (eps a b x y : R) : R :=
  (1-ns x y)*(lin a b x y*(1-ns x y)+eps)

theorem scaling_height_eps (eps a b x y : R) (_heps : eps ≠ 0) :
    height (1/(8*eps)) a b (2*x) (2*y) = (4/eps)*physicalHeightEps eps a b x y := by
  simp only [height, slack, physicalHeightEps, ns, lin]
  grind

theorem collar_nonneg_eps (eps a b x y : R) (_heps : 0 < eps)
    (hu : a*a+b*b=1) (hfit : ns x y ≤ 1) (hcollar : 1-eps ≤ ns x y) :
    0 ≤ physicalHeightEps eps a b x y := by
  have hlin := cauchy_unit a b x y hu
  have hlb := square_one_bounds (lin a b x y) (by unfold ns at hlin hfit; grind)
  have hg0 : 0 ≤ 1-ns x y := by grind
  have hg1 : 1-ns x y ≤ eps := by grind
  have hprod := OrderedRing.mul_le_mul_of_nonneg_right hlb.1 hg0
  have hbracket : 0 ≤ lin a b x y*(1-ns x y)+eps := by grind
  have hnonneg := OrderedRing.mul_nonneg hg0 hbracket
  unfold physicalHeightEps
  exact hnonneg

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem boundary_zero_eps (eps a b x y : R) (h : ns x y=1) :
    physicalHeightEps eps a b x y=0 := by
  unfold physicalHeightEps
  rw [h]
  grind

theorem literal_no_level_unit_eps (eps a b x y : R) (heps : 0 < eps)
    (hthreshold : 800000000/15389929 < 1/(8*eps))
    (hu : a*a+b*b=1)
    (hpp : ns (x+1/2) (y+1/2) ≤ 1) (hpm : ns (x+1/2) (y-1/2) ≤ 1)
    (hmp : ns (x-1/2) (y+1/2) ≤ 1) (hmm : ns (x-1/2) (y-1/2) ≤ 1)
    (e1 : physicalHeightEps eps a b (x+1/2) (y+1/2) = physicalHeightEps eps a b (x+1/2) (y-1/2))
    (e2 : physicalHeightEps eps a b (x+1/2) (y+1/2) = physicalHeightEps eps a b (x-1/2) (y+1/2))
    (e3 : physicalHeightEps eps a b (x+1/2) (y+1/2) = physicalHeightEps eps a b (x-1/2) (y-1/2)) : False := by
  have hsc : ∀ t : R, 2*(t+1/2)=2*t+1 ∧ 2*(t-1/2)=2*t-1 := by
    intro t; constructor <;> grind
  obtain ⟨hx0,hx1⟩ := hsc x
  obtain ⟨hy0,hy1⟩ := hsc y
  have hf : fit (2*x) (2*y) := by
    unfold fit
    rw [←hx0,←hx1,←hy0,←hy1]
    unfold ns at *
    constructor
    · grind
    constructor
    · grind
    constructor <;> grind
  have hl : level (1/(8*eps)) a b (2*x) (2*y) := by
    unfold level
    have hs1 := scaling_height_eps eps a b (x+1/2) (y+1/2) (by grind)
    have hs2 := scaling_height_eps eps a b (x+1/2) (y-1/2) (by grind)
    have hs3 := scaling_height_eps eps a b (x-1/2) (y+1/2) (by grind)
    have hs4 := scaling_height_eps eps a b (x-1/2) (y-1/2) (by grind)
    rw [hx0,hy0] at hs1
    rw [hx0,hy1] at hs2
    rw [hx1,hy0] at hs3
    rw [hx1,hy1] at hs4
    have hEq1 : height (1/(8*eps)) a b (2*x+1) (2*y+1) = height (1/(8*eps)) a b (2*x+1) (2*y-1) := by
      calc
        _ = (4/eps)*physicalHeightEps eps a b (x+1/2) (y+1/2) := hs1
        _ = (4/eps)*physicalHeightEps eps a b (x+1/2) (y-1/2) := congrArg (fun z => (4/eps)*z) e1
        _ = _ := hs2.symm
    have hEq2 : height (1/(8*eps)) a b (2*x+1) (2*y+1) = height (1/(8*eps)) a b (2*x-1) (2*y+1) := by
      calc
        _ = (4/eps)*physicalHeightEps eps a b (x+1/2) (y+1/2) := hs1
        _ = (4/eps)*physicalHeightEps eps a b (x-1/2) (y+1/2) := congrArg (fun z => (4/eps)*z) e2
        _ = _ := hs3.symm
    have hEq3 : height (1/(8*eps)) a b (2*x+1) (2*y+1) = height (1/(8*eps)) a b (2*x-1) (2*y-1) := by
      calc
        _ = (4/eps)*physicalHeightEps eps a b (x+1/2) (y+1/2) := hs1
        _ = (4/eps)*physicalHeightEps eps a b (x-1/2) (y-1/2) := congrArg (fun z => (4/eps)*z) e3
        _ = _ := hs4.symm
    exact ⟨hEq1,hEq2,hEq3⟩
  exact no_level_unit_auto (1/(8*eps)) a b _ _ hthreshold hu hf hl

#print axioms no_level_unit
#print axioms no_level_unit_auto
#print axioms collar_nonneg
#print axioms boundary_zero
#print axioms literal_no_level_unit
#print axioms scaling_height_eps
#print axioms collar_nonneg_eps
#print axioms literal_no_level_unit_eps
end GerdesSharp42
