import Std
import FitSharp42
import CollarThreshold42
open Lean.Grind Std
namespace GerdesSideInterval42
variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]
open FitSharp42

def fitM (M x y : R) : Prop :=
  ns (x+1) (y+1) ≤ M+2 ∧ ns (x+1) (y-1) ≤ M+2 ∧
  ns (x-1) (y+1) ≤ M+2 ∧ ns (x-1) (y-1) ≤ M+2
def slackM (M x y : R) : R := M+2-ns x y
def cubicM (a b M x y : R) : R := lin a b x y * slackM M x y
def heightM (C a b M x y : R) : R := C*lin a b x y*(slackM M x y*slackM M x y)+slackM M x y
def levelM (C a b M x y : R) : Prop :=
  heightM C a b M (x+1) (y+1)=heightM C a b M (x+1) (y-1) ∧
  heightM C a b M (x+1) (y+1)=heightM C a b M (x-1) (y+1) ∧
  heightM C a b M (x+1) (y+1)=heightM C a b M (x-1) (y-1)
def caM (a b M x y : R) : R := (M-ns x y)*a-2*lin a b x y*x
def cbM (a b M x y : R) : R := (M-ns x y)*b-2*lin a b x y*y
private theorem sq (x : R) : 0 ≤ x*x := by
  simpa [Semiring.pow_two] using (OrderedRing.sq_nonneg (a := x))

theorem fit_radius_m (M x y : R) (hM0 : 1 ≤ M) (hM1 : M ≤ 2) (hf : fitM M x y) :
    ns x y ≤ (9/25:R)*M-1841/10000 := by
  classical
  obtain ⟨hpp,hpm,hmp,hmm⟩ := hf
  let X : R := if 0 ≤ x then x else -x
  let Y : R := if 0 ≤ y then y else -y
  have hX : 0 ≤ X := by dsimp [X]; split <;> grind
  have hY : 0 ≤ Y := by dsimp [Y]; split <;> grind
  have hXsq : X*X=x*x := by dsimp [X]; split <;> grind
  have hYsq : Y*Y=y*y := by dsimp [Y]; split <;> grind
  have hcorner : ns (X+1) (Y+1) ≤ M+2 := by
    by_cases hx : 0 ≤ x
    · by_cases hy : 0 ≤ y
      · simpa [X,Y,hx,hy] using hpp
      · have he : ns (x+1) (-y+1)=ns (x+1) (y-1) := by unfold ns; grind
        rw [show X=x by simp [X,hx], show Y=-y by simp [Y,hy], he]
        exact hpm
    · by_cases hy : 0 ≤ y
      · have he : ns (-x+1) (y+1)=ns (x-1) (y+1) := by unfold ns; grind
        rw [show X=-x by simp [X,hx], show Y=y by simp [Y,hy], he]
        exact hmp
      · have he : ns (-x+1) (-y+1)=ns (x-1) (y-1) := by unfold ns; grind
        rw [show X=-x by simp [X,hx], show Y=-y by simp [Y,hy], he]
        exact hmm
  have hfit : ns x y+2*(X+Y) ≤ M := by
    unfold ns at *
    have he : X*X+2*X+1+(Y*Y+2*Y+1) ≤ M+2 := by grind
    rw [hXsq,hYsq] at he
    grind
  have hq : ns x y ≤ (X+Y)*(X+Y) := by
    unfold ns
    rw [←hXsq,←hYsq]
    have hxy := OrderedRing.mul_nonneg hX hY
    grind
  let r : R := (9/25)*M-1841/10000
  have hr0 : 0 < r := by dsimp [r]; grind
  have hrM : 0 < M-r := by dsimp [r]; grind
  have hP : 0 < 4*r-(M-r)*(M-r) := by
    have hp1 : 0 < (2445919/100000000:R) := by grind
    have hp2 : 0 < (1119/100000000:R) := by grind
    have hid : 4*r-(M-r)*(M-r) =
        (2445919/100000000)*(2-M)+(1119/100000000)*(M-1)+
        (256/625)*(M-1)*(2-M) := by dsimp [r]; grind
    rw [hid]
    have h2M : 0 ≤ 2-M := by grind
    have hM1 : 0 ≤ M-1 := by grind
    have hA := OrderedRing.mul_nonneg (le_of_lt hp1) h2M
    have hB := OrderedRing.mul_nonneg (le_of_lt hp2) hM1
    have hC := OrderedRing.mul_nonneg (by grind : 0 ≤ (256/625:R)) (OrderedRing.mul_nonneg hM1 h2M)
    grind
  apply Classical.byContradiction
  intro hn
  have hqgt : r < ns x y := by dsimp [r]; grind
  have hs : M-r < 2*(X+Y) := by
    apply Classical.byContradiction
    intro hs
    have hle : 2*(X+Y) ≤ M-r := by grind
    have hs2 : r < (X+Y)*(X+Y) := by grind
    have hfirst := OrderedRing.mul_le_mul_of_nonneg_left hle (by grind : 0 ≤ 2*(X+Y))
    have hsecond := OrderedRing.mul_le_mul_of_nonneg_right hle (by grind : 0 ≤ M-r)
    have hsqle : 4*((X+Y)*(X+Y)) ≤ (M-r)*(M-r) := by grind
    have hsqgt : (M-r)*(M-r) < 4*((X+Y)*(X+Y)) := by
      have hm := OrderedRing.mul_lt_mul_of_pos_left hs2 (by grind : 0 < (4:R))
      grind
    grind
  have hgt : M < ns x y+2*(X+Y) := by grind
  grind

theorem coeff_lower_m (M a b x y : R) (hM0 : 1 ≤ M) (hM1 : M ≤ 2)
    (hu : a*a+b*b=1) (hf : fitM M x y) :
    3923/10000 ≤ a*caM a b M x y+b*cbM a b M x y := by
  have hlin := cauchy_unit a b x y hu
  have hrad := fit_radius_m M x y hM0 hM1 hf
  have he : a*caM a b M x y+b*cbM a b M x y =
      M-ns x y-2*(lin a b x y)*(lin a b x y) := by
    unfold caM cbM lin
    unfold ns
    grind
  rw [he]
  calc
    (3923/10000:R) ≤ M-3*((9/25:R)*M-1841/10000) := by grind
    _ ≤ M-ns x y-2*(lin a b x y)*(lin a b x y) := by grind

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
private theorem slack_bounds_m (M x y : R) (hM1 : M ≤ 2)
    (hfit : ns x y ≤ M+2) : 0 ≤ slackM M x y ∧ slackM M x y ≤ 4 := by
  have hx := sq x
  have hy := sq y
  unfold slackM ns at *
  grind
private theorem difference_bound_m (C u v : R) (hC : 0 ≤ C)
    (hu : C*u*u ≤ 8) (hv : C*v*v ≤ 8) : C*(u-v)*(u-v) ≤ 32 := by
  have hsum : C*(u*u+v*v) ≤ 16 := by grind
  have hcross := sq (u+v)
  have hdiff : (u-v)*(u-v) ≤ 2*(u*u+v*v) := by grind
  have hmul := OrderedRing.mul_le_mul_of_nonneg_left hdiff hC
  grind
private theorem corner_estimate_m (C a b M X Y : R) (hC : 0 ≤ C)
    (hM1 : M ≤ 2) (hu : a*a+b*b=1) (hfit : ns X Y ≤ M+2)
    (hlo : 0 ≤ heightM C a b M X Y) (hhi : heightM C a b M X Y ≤ 4) :
    C*(cubicM a b M X Y)*(cubicM a b M X Y) ≤ 8 := by
  have hlinsq := cauchy_unit a b X Y hu
  have hlb := square_two_bounds (lin a b X Y) (by unfold ns at hlinsq hfit; grind)
  have hgb := slack_bounds_m M X Y hM1 hfit
  unfold heightM cubicM slackM at *
  exact CollarThreshold42.corner_bound C (lin a b X Y) (M+2-ns X Y) hC hlb.1 hlb.2 hgb.1 hgb.2 hlo hhi
omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
private theorem opposite_diffs_m (a b M x y : R) :
    cubicM a b M (x+1) (y+1)-cubicM a b M (x-1) (y-1)=2*(caM a b M x y+cbM a b M x y) ∧
    cubicM a b M (x+1) (y-1)-cubicM a b M (x-1) (y+1)=2*(caM a b M x y-cbM a b M x y) := by
  simp only [cubicM, lin, slackM, ns, caM, cbM]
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
private theorem center_bounds_m (M x y : R) (hM0 : 1 ≤ M) (hM1 : M ≤ 2) (hf : fitM M x y) :
    -1 ≤ x ∧ x ≤ 1 ∧ -1 ≤ y ∧ y ≤ 1 := by
  have h := fit_radius_m M x y hM0 hM1 hf
  unfold ns at h
  have hq : x*x+y*y ≤ (5359/10000:R) := by grind
  have hx := square_one_bounds x (by have hy := sq y; grind)
  have hy := square_one_bounds y (by have hx := sq x; grind)
  exact ⟨hx.1,hx.2,hy.1,hy.2⟩
private theorem height_nonneg_m (C a b M x y : R) (hC : 0 ≤ C)
    (hM1 : M ≤ 2) (hfit : ns x y ≤ M+2) (hl : 0 ≤ lin a b x y) :
    0 ≤ heightM C a b M x y := by
  have hg := slack_bounds_m M x y hM1 hfit
  have hh := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hC hl) (sq (slackM M x y))
  unfold heightM
  grind
private theorem height_le_four_m (C a b M x y : R) (hC : 0 ≤ C)
    (hM1 : M ≤ 2) (hfit : ns x y ≤ M+2) (hl : lin a b x y ≤ 0) :
    heightM C a b M x y ≤ 4 := by
  have hg := slack_bounds_m M x y hM1 hfit
  have hh := OrderedRing.mul_nonpos_of_nonpos_of_nonneg
      (OrderedRing.mul_nonpos_of_nonneg_of_nonpos hC hl) (sq (slackM M x y))
  unfold heightM
  grind
private theorem level_value_bounds_m (C a b M x y : R) (hC : 0 ≤ C)
    (hM0 : 1 ≤ M) (hM1 : M ≤ 2) (hf : fitM M x y) (hl : levelM C a b M x y) :
    0 ≤ heightM C a b M (x+1) (y+1) ∧ heightM C a b M (x+1) (y+1) ≤ 4 := by
  obtain ⟨hx0,hx1,hy0,hy1⟩ := center_bounds_m M x y hM0 hM1 hf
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
    exact ⟨height_nonneg_m C a b M _ _ hC hM1 hpp hs, by rw [e3]; exact height_le_four_m C a b M _ _ hC hM1 hmm ht⟩
  · have hs : 0 ≤ lin a b (x+1) (y-1) := by
      have h1 := OrderedRing.mul_nonneg ha (show 0 ≤ x+1 by grind)
      have h2 := OrderedRing.mul_nonneg_of_nonpos_of_nonpos (show b ≤ 0 by grind) (show y-1 ≤ 0 by grind)
      unfold lin; grind
    have ht : lin a b (x-1) (y+1) ≤ 0 := by
      have h1 := OrderedRing.mul_nonpos_of_nonneg_of_nonpos ha (show x-1 ≤ 0 by grind)
      have h2 := OrderedRing.mul_nonpos_of_nonpos_of_nonneg (show b ≤ 0 by grind) (show 0 ≤ y+1 by grind)
      unfold lin; grind
    exact ⟨by rw [e1]; exact height_nonneg_m C a b M _ _ hC hM1 hpm hs, by rw [e2]; exact height_le_four_m C a b M _ _ hC hM1 hmp ht⟩
  · have hs : 0 ≤ lin a b (x-1) (y+1) := by
      have h1 := OrderedRing.mul_nonneg_of_nonpos_of_nonpos (show a ≤ 0 by grind) (show x-1 ≤ 0 by grind)
      have h2 := OrderedRing.mul_nonneg hb (show 0 ≤ y+1 by grind)
      unfold lin; grind
    have ht : lin a b (x+1) (y-1) ≤ 0 := by
      have h1 := OrderedRing.mul_nonpos_of_nonpos_of_nonneg (show a ≤ 0 by grind) (show 0 ≤ x+1 by grind)
      have h2 := OrderedRing.mul_nonpos_of_nonneg_of_nonpos hb (show y-1 ≤ 0 by grind)
      unfold lin; grind
    exact ⟨by rw [e2]; exact height_nonneg_m C a b M _ _ hC hM1 hmp hs, by rw [e1]; exact height_le_four_m C a b M _ _ hC hM1 hpm ht⟩
  · have hs : 0 ≤ lin a b (x-1) (y-1) := by
      have h1 := OrderedRing.mul_nonneg_of_nonpos_of_nonpos (show a ≤ 0 by grind) (show x-1 ≤ 0 by grind)
      have h2 := OrderedRing.mul_nonneg_of_nonpos_of_nonpos (show b ≤ 0 by grind) (show y-1 ≤ 0 by grind)
      unfold lin; grind
    have ht : lin a b (x+1) (y+1) ≤ 0 := by
      have h1 := OrderedRing.mul_nonpos_of_nonpos_of_nonneg (show a ≤ 0 by grind) (show 0 ≤ x+1 by grind)
      have h2 := OrderedRing.mul_nonpos_of_nonpos_of_nonneg (show b ≤ 0 by grind) (show 0 ≤ y+1 by grind)
      unfold lin; grind
    exact ⟨by rw [e3]; exact height_nonneg_m C a b M _ _ hC hM1 hmm hs, height_le_four_m C a b M _ _ hC hM1 hpp ht⟩

theorem no_level_m (C a b M x y : R) (hC : 800000000/15389929 < C)
    (hM0 : 1 ≤ M) (hM1 : M ≤ 2) (hu : a*a+b*b=1)
    (hf : fitM M x y) (hl : levelM C a b M x y) : False := by
  have hC0 : 0 ≤ C := by grind
  obtain ⟨hv0,hv1⟩ := level_value_bounds_m C a b M x y hC0 hM0 hM1 hf hl
  have hfit := hf
  obtain ⟨h0,h1,h2,h3⟩ := hf
  obtain ⟨e1,e2,e3⟩ := hl
  have p := corner_estimate_m C a b M (x+1) (y+1) hC0 hM1 hu h0 hv0 hv1
  have q := corner_estimate_m C a b M (x+1) (y-1) hC0 hM1 hu h1 (by rw [←e1]; exact hv0) (by rw [←e1]; exact hv1)
  have r := corner_estimate_m C a b M (x-1) (y+1) hC0 hM1 hu h2 (by rw [←e2]; exact hv0) (by rw [←e2]; exact hv1)
  have s := corner_estimate_m C a b M (x-1) (y-1) hC0 hM1 hu h3 (by rw [←e3]; exact hv0) (by rw [←e3]; exact hv1)
  obtain ⟨dp,dm⟩ := opposite_diffs_m a b M x y
  have hdiffp := difference_bound_m C (cubicM a b M (x+1) (y+1)) (cubicM a b M (x-1) (y-1)) hC0 p s
  have hdiffm := difference_bound_m C (cubicM a b M (x+1) (y-1)) (cubicM a b M (x-1) (y+1)) hC0 q r
  have hp : C*(caM a b M x y+cbM a b M x y)*(caM a b M x y+cbM a b M x y) ≤ 8 := by
    rw [dp] at hdiffp
    grind
  have hm : C*(caM a b M x y-cbM a b M x y)*(caM a b M x y-cbM a b M x y) ≤ 8 := by
    rw [dm] at hdiffm
    grind
  have hlow := coeff_lower_m M a b x y hM0 hM1 hu hfit
  exact CollarThreshold42.threshold_contradiction C a b (caM a b M x y) (cbM a b M x y) hC0 hC hu hp hm hlow

def physicalHeightEps (eps a b x y : R) : R :=
  (1-ns x y)*(lin a b x y*(1-ns x y)+eps)

theorem scaling_height_side (eps t a b M x y : R) (heps : eps ≠ 0) (ht : t ≠ 0)
    (hM : M=1/(t*t)-2) :
    heightM (t*t*t/eps) a b M x y = (1/(eps*(t*t)))*physicalHeightEps eps a b (t*x) (t*y) := by
  rw [hM]
  simp only [heightM, slackM, physicalHeightEps, ns, lin]
  grind

theorem physical_no_level_side_interval (eps t a b x y : R)
    (_heps : 0 < eps) (ht0 : 1/2 ≤ t) (ht1 : 3*t*t ≤ 1)
    (hthreshold : 800000000/15389929 < 1/(8*eps))
    (hu : a*a+b*b=1)
    (hpp : ns (t*(x+1)) (t*(y+1)) ≤ 1)
    (hpm : ns (t*(x+1)) (t*(y-1)) ≤ 1)
    (hmp : ns (t*(x-1)) (t*(y+1)) ≤ 1)
    (hmm : ns (t*(x-1)) (t*(y-1)) ≤ 1)
    (e1 : physicalHeightEps eps a b (t*(x+1)) (t*(y+1)) = physicalHeightEps eps a b (t*(x+1)) (t*(y-1)))
    (e2 : physicalHeightEps eps a b (t*(x+1)) (t*(y+1)) = physicalHeightEps eps a b (t*(x-1)) (t*(y+1)))
    (e3 : physicalHeightEps eps a b (t*(x+1)) (t*(y+1)) = physicalHeightEps eps a b (t*(x-1)) (t*(y-1))) : False := by
  have htpos : 0 < t := by grind
  have htne : t ≠ 0 := by grind
  have hepsne : eps ≠ 0 := by grind
  let M : R := 1/(t*t)-2
  have ht2 : 1/4 ≤ t*t := by
    have h := OrderedRing.mul_le_mul_of_nonneg_right ht0 (by grind : 0 ≤ t)
    grind
  have ht2ne : t*t ≠ 0 := by grind
  have hcancel : (t*t)*(1/(t*t))=1 := by grind
  have hInvT : 0 < 1/(t*t) := by grind
  have hM0 : 1 ≤ M := by
    dsimp [M]
    have hmul := OrderedRing.mul_le_mul_of_nonneg_right ht1 (le_of_lt hInvT)
    have hmul' : 3 ≤ 1/(t*t) := by
      rw [←mul_assoc] at hmul
      rw [hcancel] at hmul
      grind
    exact hmul'
  have hM1 : M ≤ 2 := by
    have h4 : 1 ≤ 4*(t*t) := by grind
    have hmul := OrderedRing.mul_le_mul_of_nonneg_right h4 (le_of_lt hInvT)
    have hmul' : 1/(t*t) ≤ 4 := by
      rw [mul_assoc,hcancel] at hmul
      grind
    dsimp [M]
    grind
  have hC : 800000000/15389929 < t*t*t/eps := by
    have ht3 : 1/8 ≤ t*t*t := by
      have h := OrderedRing.mul_le_mul_of_nonneg_right ht2 (by grind : 0 ≤ t)
      grind
    have hInvE : 0 < 1/eps := by grind
    have hscale := OrderedRing.mul_le_mul_of_nonneg_right ht3 (le_of_lt hInvE)
    have hle : 1/(8*eps) ≤ t*t*t/eps := by
      calc
        1/(8*eps) = (1/8)*(1/eps) := by grind
        _ ≤ (t*t*t)*(1/eps) := hscale
        _ = t*t*t/eps := by grind
    exact lt_of_lt_of_le hthreshold hle
  have hfit : fitM M x y := by
    unfold fitM
    have hs1 : ns (t*(x+1)) (t*(y+1))=(t*t)*ns (x+1) (y+1) := by unfold ns; grind
    have hs2 : ns (t*(x+1)) (t*(y-1))=(t*t)*ns (x+1) (y-1) := by unfold ns; grind
    have hs3 : ns (t*(x-1)) (t*(y+1))=(t*t)*ns (x-1) (y+1) := by unfold ns; grind
    have hs4 : ns (t*(x-1)) (t*(y-1))=(t*t)*ns (x-1) (y-1) := by unfold ns; grind
    rw [hs1] at hpp
    rw [hs2] at hpm
    rw [hs3] at hmp
    rw [hs4] at hmm
    have hp1 : ns (x+1) (y+1) ≤ 1/(t*t) := by
      have h := OrderedRing.mul_le_mul_of_nonneg_right hpp (le_of_lt hInvT)
      rw [←mul_assoc,hcancel] at h
      grind
    have hp2 : ns (x+1) (y-1) ≤ 1/(t*t) := by
      have h := OrderedRing.mul_le_mul_of_nonneg_right hpm (le_of_lt hInvT)
      rw [←mul_assoc,hcancel] at h
      grind
    have hp3 : ns (x-1) (y+1) ≤ 1/(t*t) := by
      have h := OrderedRing.mul_le_mul_of_nonneg_right hmp (le_of_lt hInvT)
      rw [←mul_assoc,hcancel] at h
      grind
    have hp4 : ns (x-1) (y-1) ≤ 1/(t*t) := by
      have h := OrderedRing.mul_le_mul_of_nonneg_right hmm (le_of_lt hInvT)
      rw [←mul_assoc,hcancel] at h
      grind
    simpa [M] using (show ns (x+1) (y+1) ≤ 1/(t*t) ∧ ns (x+1) (y-1) ≤ 1/(t*t) ∧
      ns (x-1) (y+1) ≤ 1/(t*t) ∧ ns (x-1) (y-1) ≤ 1/(t*t) from ⟨hp1,hp2,hp3,hp4⟩)
  have hl : levelM (t*t*t/eps) a b M x y := by
    unfold levelM
    have hs1 := scaling_height_side eps t a b M (x+1) (y+1) hepsne htne rfl
    have hs2 := scaling_height_side eps t a b M (x+1) (y-1) hepsne htne rfl
    have hs3 := scaling_height_side eps t a b M (x-1) (y+1) hepsne htne rfl
    have hs4 := scaling_height_side eps t a b M (x-1) (y-1) hepsne htne rfl
    have hEq1 : heightM (t*t*t/eps) a b M (x+1) (y+1) = heightM (t*t*t/eps) a b M (x+1) (y-1) := by
      calc
        _ = (1/(eps*(t*t)))*physicalHeightEps eps a b (t*(x+1)) (t*(y+1)) := hs1
        _ = (1/(eps*(t*t)))*physicalHeightEps eps a b (t*(x+1)) (t*(y-1)) := congrArg (fun z => (1/(eps*(t*t)))*z) e1
        _ = _ := hs2.symm
    have hEq2 : heightM (t*t*t/eps) a b M (x+1) (y+1) = heightM (t*t*t/eps) a b M (x-1) (y+1) := by
      calc
        _ = (1/(eps*(t*t)))*physicalHeightEps eps a b (t*(x+1)) (t*(y+1)) := hs1
        _ = (1/(eps*(t*t)))*physicalHeightEps eps a b (t*(x-1)) (t*(y+1)) := congrArg (fun z => (1/(eps*(t*t)))*z) e2
        _ = _ := hs3.symm
    have hEq3 : heightM (t*t*t/eps) a b M (x+1) (y+1) = heightM (t*t*t/eps) a b M (x-1) (y-1) := by
      calc
        _ = (1/(eps*(t*t)))*physicalHeightEps eps a b (t*(x+1)) (t*(y+1)) := hs1
        _ = (1/(eps*(t*t)))*physicalHeightEps eps a b (t*(x-1)) (t*(y-1)) := congrArg (fun z => (1/(eps*(t*t)))*z) e3
        _ = _ := hs4.symm
    exact ⟨hEq1,hEq2,hEq3⟩
  exact no_level_m (t*t*t/eps) a b M x y hC hM0 hM1 hu hfit hl

#print axioms fit_radius_m
#print axioms coeff_lower_m
#print axioms no_level_m
#print axioms physical_no_level_side_interval
end GerdesSideInterval42
