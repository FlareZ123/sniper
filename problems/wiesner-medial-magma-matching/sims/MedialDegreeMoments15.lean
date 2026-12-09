import Std

namespace MedialDegreeMoments15

-- All certificates use integer arithmetic. Grid endpoint i/192,
-- layer heights and nonnegative dual multipliers scaled by 10^6.
def scale : Int := 1000000
def grid : Int := 192
def rhsScale : Int := 1536
def nu : Int := 5207711

def heights : List Int := [2676699, 2676697, 2676697, 2676697, 2676697, 2676697, 2676697, 2676697, 2676697, 2676697, 2676697, 2676697, 2676697, 2676697, 2676697, 2676697, 2676697, 2676697, 2676697, 2676697, 2676697, 2676697, 2676697, 2676697, 2676697, 2676697, 2676697, 2643023, 2611277, 2581721, 2554135, 2528328, 2504135, 2353300, 2353300, 2236182, 2236182, 2220827, 2220827, 2101619, 2101619, 2101619, 2101619, 2101619, 2101619, 2101619, 2052946, 2052946, 2002735, 1655444, 1655444, 1655444, 1616029, 1616029, 1616029, 1610864, 1610864, 1610864, 1610864, 1610864, 1533379, 1533379, 1533379, 1533379, 1533379, 1533379, 1533379, 1533379, 1533379, 1533379, 1533379, 1533379, 1533379, 1467349, 1406836, 1406836, 1406836, 1406836, 1406836, 1406836, 1406836, 1406836, 1406836, 1406836, 1400072, 1400072, 1400072, 1400072, 1400072, 1400072, 1354526, 1354526, 1354526, 1354526, 1354526, 1354526]

-- kind 0: negative CDF; kind 1: truncated linear tail; kind 2: two-level step.
-- t,s are thresholds with denominator 192; w,C have denominator 6;
-- multiplier is nonnegative, scaled by 10^6.
structure Row where
  kind : Nat
  t : Int
  s : Int
  w : Int
  cap : Int
  multiplier : Int
  deriving Repr, DecidableEq

def rows : List Row := [
  ⟨0,64,0,0,0,126480⟩, ⟨0,48,0,0,0,19201⟩,
  ⟨1,27,0,0,0,17104⟩, ⟨1,28,0,0,0,29758⟩,
  ⟨1,29,0,0,0,38797⟩, ⟨1,30,0,0,0,45080⟩,
  ⟨1,31,0,0,0,49262⟩, ⟨1,32,0,0,0,51841⟩, ⟨1,34,0,0,0,5⟩,
  ⟨2,33,93,3,15,21529⟩, ⟨2,33,94,3,15,17828⟩,
  ⟨2,34,90,3,15,25314⟩, ⟨2,35,87,3,15,51026⟩,
  ⟨2,36,84,3,15,31456⟩, ⟨2,37,81,3,15,39411⟩,
  ⟨2,38,78,3,15,37266⟩, ⟨2,39,77,4,16,35402⟩,
  ⟨2,40,76,4,16,55125⟩, ⟨2,40,79,4,16,43228⟩,
  ⟨2,42,75,4,16,56691⟩, ⟨2,44,74,4,16,23390⟩,
  ⟨2,46,73,4,16,55046⟩, ⟨2,49,94,4,12,11270⟩,
  ⟨2,49,95,4,12,37144⟩, ⟨2,50,92,4,12,46444⟩,
  ⟨2,51,90,4,12,44588⟩, ⟨2,52,88,4,12,45068⟩,
  ⟨2,53,86,4,12,43332⟩, ⟨2,54,84,4,12,41691⟩,
  ⟨2,55,82,4,12,81602⟩, ⟨2,56,80,4,12,35270⟩,
  ⟨2,58,77,4,12,36194⟩, ⟨2,59,74,4,12,34930⟩,
  ⟨2,60,72,4,12,51172⟩, ⟨2,61,71,4,12,22621⟩,
  ⟨2,62,68,4,12,35055⟩, ⟨2,63,68,4,12,33903⟩]

-- a_i scaled by 192 and b scaled by 1536.
def coeff (r : Row) (i : Nat) : Int :=
  let l : Int := (i : Int)-1
  if r.kind=0 then (if (i:Int)<=r.t then -grid else 0)
  else if r.kind=1 then (if r.t<=l then l else 0)
  else (if r.t<=l then 32*r.w else 0)+(if r.s<=l then 32*(6-r.w) else 0)

def bound (r : Row) : Int :=
  if r.kind=0 then (if r.t=64 then -384 else -192)
  else if r.kind=1 then 672-r.t
  else 768+32*r.cap

def rowValid (r : Row) : Bool :=
  decide (0<=r.multiplier) &&
  (if r.kind=0 then decide (r.t=64 ∨ r.t=48)
  else if r.kind=1 then decide (0<r.t ∧ r.t<48)
  else decide (r.kind=2 ∧ 32<r.t ∧ r.t<r.s ∧ r.s<96 ∧
               (r.w=3 ∨ r.w=4) ∧ 0<r.cap))

-- If h*s+l*t<192, then there can be at most five positive entries
-- because t>32. Check the exact ratio inequality for every allowed pair.
def stepCheck (r : Row) (h l : Nat) : Bool :=
  if r.kind != 2 || (h:Int)*r.s+(l:Int)*r.t>=192 || h+l<=1 then true
  else if h=0 then decide ((l:Int)*r.w<=r.cap)
  else
    let S : Int := 6*((h:Int)-1)+r.w*(l:Int)
    let Q : Int := 36*((h:Int)-1)+r.w^2*(l:Int)
    decide (12*S+S^2-Q<=r.cap*S)

def dualCheck (i : Nat) : Bool :=
  let W := (heights.take i).sum
  let A := (rows.map (fun r => r.multiplier*coeff r i)).sum
  decide (2*grid*W+(i:Int)*A >= (i:Int)*grid*nu)

def bsum : Int := (rows.map (fun r => r.multiplier*bound r)).sum
def wsq : Int := (heights.map (fun w=>w*w)).sum

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem certificate_data :
    heights.length=96 ∧ rows.length=37 ∧
    (heights.all (fun w=>decide (0<=w)))=true ∧
    ((heights.zip heights.tail).all (fun (u,v)=>decide (v<=u)))=true ∧
    rows.all rowValid=true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem all_step_counts :
    (rows.all (fun r => (List.range 6).all (fun h =>
      (List.range 6).all (fun l => stepCheck r h l))))=true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem all_dual_bins :
    ((List.range 96).all (fun i=>dualCheck (i+1)))=true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem objective_values : bsum=1411623491 ∧ wsq=411713857538723 := by decide +kernel

-- 7*(nu/scale - bsum/(scale*1536) - wsq/(192*scale^2)) > 15.
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem strict_objective :
    7*(nu*scale*rhsScale-bsum*scale-8*wsq) > 15*rhsScale*scale^2 := by decide +kernel

-- Scalar cores of the analytic incidence/coverage argument.
theorem quadratic_cover (mu C : Rat) (_hC : 0<C) :
    4*C*mu-4*mu^2<=C^2 := by
  have h : 0<=(2*mu-C)^2 := by
    by_cases h : 0<=2*mu-C
    · have H := Rat.mul_nonneg h h
      grind
    · have H := Rat.mul_nonneg (show 0<=C-2*mu by grind) (show 0<=C-2*mu by grind)
      grind
  grind

theorem endpoint_min (u v cap : Rat) (hu : u<=cap) (hv : v<=cap) :
    u+v-cap<=min u v := by
  rw [Rat.min_def]
  split <;> grind

theorem truncated_linear_core (S M Q t : Rat)
    (hS : S<=1) (hM : M<=1/2) (hsm : M<=S)
    (hQ : t*(S-M)<=Q) :
    2*M*(S-M)+(S-M)^2-Q<=(3/2-t)*(S-M) := by
  have h := Rat.mul_nonneg (show 0<=3/2-S-M by grind) (show 0<=S-M by grind)
  grind

theorem energy_tangent (u w ell : Rat) (h : 0<=ell) :
    ell*(2*w*u-w^2)<=ell*u^2 := by
  have hs : 0<=(u-w)^2 := by
    by_cases hc : 0<=u-w
    · have H := Rat.mul_nonneg hc hc
      grind
    · have H := Rat.mul_nonneg (show 0<=w-u by grind) (show 0<=w-u by grind)
      grind
  have hm := Rat.mul_nonneg h hs
  grind

#print axioms certificate_data
#print axioms all_step_counts
#print axioms all_dual_bins
#print axioms objective_values
#print axioms strict_objective
#print axioms quadratic_cover
#print axioms endpoint_min
#print axioms truncated_linear_core
#print axioms energy_tangent

end MedialDegreeMoments15
