import Std

namespace MedialThreeLevel63

-- Exact dual certificate for the 96-bin degree-adapted energy bound.
-- Heights and all nonnegative multipliers are scaled by 10^6.
def scale : Int := 1000000
def grid : Int := 192
def rhsScale : Int := 1536
def nu : Int := 5283892

def heights : List Int := [
  2683092,2683091,2683091,2683091,2683091,2683091,2683091,2683091,2683091,2683091,2683091,2683091,
  2683091,2683091,2683091,2683091,2683091,2683091,2683089,2683089,2683089,2683089,2683089,2683089,
  2683089,2683089,2683088,2650939,2619188,2589638,2562048,2536239,2512044,2359733,2359733,2192602,
  2192602,2192568,2192565,2088641,2088641,2088641,2088641,2088641,2088641,2088641,2085984,2002342,
  1997251,1654888,1654851,1654845,1598625,1598625,1598625,1598603,1598603,1598603,1598594,1598590,
  1596566,1532138,1532129,1532127,1532118,1532118,1532118,1532118,1532118,1532118,1532118,1532118,
  1422920,1422920,1419611,1419611,1419611,1419610,1419610,1419610,1419610,1419610,1419610,1419610,
  1419610,1419610,1419610,1419610,1419610,1419610,1354607,1354607,1354607,1354607,1354607,1354607]

-- kind 0: negative CDF; kind 1: truncated linear tail;
-- kind 2: two-level step; kind 3: three-level step with increments 1/3.
-- For kind 3, cap stores the third threshold (t,s,cap)/192.
structure Row where
  kind : Nat
  t : Int
  s : Int
  w : Int
  cap : Int
  multiplier : Int
  deriving Repr, DecidableEq

def rows : List Row := [
  ⟨0,64,0,0,0,82269⟩, ⟨0,48,0,0,0,0⟩,
  ⟨1,27,0,0,0,16331⟩, ⟨1,28,0,0,0,29093⟩,
  ⟨1,29,0,0,0,38219⟩, ⟨1,30,0,0,0,44582⟩,
  ⟨1,31,0,0,0,48831⟩, ⟨1,32,0,0,0,51467⟩, ⟨1,34,0,0,0,0⟩,
  ⟨2,33,93,3,15,26584⟩, ⟨2,33,94,3,15,9824⟩,
  ⟨2,34,90,3,15,28387⟩, ⟨2,35,87,3,15,24408⟩,
  ⟨2,36,84,3,15,24408⟩, ⟨2,37,81,3,15,24461⟩,
  ⟨2,38,78,3,15,24461⟩, ⟨2,39,77,4,16,40967⟩,
  ⟨2,40,76,4,16,46351⟩, ⟨2,40,79,4,16,40967⟩,
  ⟨2,42,75,4,16,46351⟩, ⟨2,44,74,4,16,46351⟩,
  ⟨2,46,73,4,16,26061⟩, ⟨2,49,94,4,12,28997⟩,
  ⟨2,49,95,4,12,28997⟩, ⟨2,50,92,4,12,40170⟩,
  ⟨2,51,90,4,12,41372⟩, ⟨2,52,88,4,12,51428⟩,
  ⟨2,53,86,4,12,51428⟩, ⟨2,54,84,4,12,51428⟩,
  ⟨2,55,82,4,12,51463⟩, ⟨2,56,80,4,12,51463⟩,
  ⟨2,58,77,4,12,34328⟩, ⟨2,59,74,4,12,32225⟩,
  ⟨2,60,72,4,12,34336⟩, ⟨2,61,71,4,12,48358⟩,
  ⟨2,62,68,4,12,48358⟩, ⟨2,63,68,4,12,48358⟩,
  -- New three-level tests: g(u)=(1/3)(1_{u>t/192}+1_{u>s/192}+1_{u>r/192}).
  ⟨3,38,48,0,72,19425⟩, ⟨3,37,48,0,72,19425⟩,
  ⟨3,36,48,0,72,19425⟩, ⟨3,35,47,0,85,7505⟩,
  ⟨3,35,47,0,84,7505⟩, ⟨3,35,47,0,83,7541⟩,
  ⟨3,35,47,0,82,7541⟩, ⟨3,35,47,0,81,7541⟩,
  ⟨3,35,47,0,80,7541⟩, ⟨3,35,47,0,79,7541⟩,
  ⟨3,35,47,0,78,7541⟩]

-- Coefficients a_{ji} are 192 times the test function's value
-- on the lower endpoint of bin i.
def coeff (r : Row) (i : Nat) : Int :=
  let l : Int := (i : Int)-1
  if r.kind=0 then (if (i:Int)<=r.t then -grid else 0)
  else if r.kind=1 then (if r.t<=l then l else 0)
  else if r.kind=2 then
    (if r.t<=l then 32*r.w else 0)+(if r.s<=l then 32*(6-r.w) else 0)
  else
    (if r.t<=l then 64 else 0)+(if r.s<=l then 64 else 0)+(if r.cap<=l then 64 else 0)

def bound (r : Row) : Int :=
  if r.kind=0 then (if r.t=64 then -384 else -192)
  else if r.kind=1 then 672-r.t
  else if r.kind=2 then 768+32*r.cap
  else 1280

def rowValid (r : Row) : Bool :=
  decide (0<=r.multiplier) &&
  (if r.kind=0 then decide (r.t=64 ∨ r.t=48)
  else if r.kind=1 then decide (0<r.t ∧ r.t<48)
  else if r.kind=2 then decide (32<r.t ∧ r.t<r.s ∧ r.s<96 ∧
               (r.w=3 ∨ r.w=4) ∧ 0<r.cap)
  else decide (32<r.t ∧ r.t<r.s ∧ r.s<r.cap ∧ r.cap<96))

-- Existing exact two-level ratio check from the 37-row certificate.
def stepCheck2 (r : Row) (h l : Nat) : Bool :=
  if r.kind != 2 || (h:Int)*r.s+(l:Int)*r.t>=192 || h+l<=1 then true
  else if h=0 then decide ((l:Int)*r.w<=r.cap)
  else
    let S : Int := 6*((h:Int)-1)+r.w*(l:Int)
    let Q : Int := 36*((h:Int)-1)+r.w^2*(l:Int)
    decide (12*S+S^2-Q<=r.cap*S)

-- Three-level exact ratio: (S^2-Q)/(6(S-M)) <= 8/3,
-- equivalently S^2-Q <= 16(S-M), for S=sum of values in units 1/6.
def stepCheck3 (r : Row) (a b c : Nat) : Bool :=
  if r.kind != 3 || (a:Int)*r.t+(b:Int)*r.s+(c:Int)*r.cap>=192 || a+b+c<2 then true
  else
    let S : Int := 2*(a:Int)+4*(b:Int)+6*(c:Int)
    let Q : Int := 4*(a:Int)+16*(b:Int)+36*(c:Int)
    let M : Int := if c>0 then 6 else if b>0 then 4 else 2
    decide (S^2-Q<=16*(S-M))

def rowStepValid (r : Row) : Bool :=
  if r.kind=2 then
    (List.range 6).all (fun h => (List.range 6).all (fun l => stepCheck2 r h l))
  else if r.kind=3 then
    (List.range 6).all (fun a =>
      (List.range (6-a)).all (fun b =>
        (List.range (6-a-b)).all (fun c => stepCheck3 r a b c)))
  else true

def dualCheck (i : Nat) : Bool :=
  let W := (heights.take i).sum
  let A := (rows.map (fun r => r.multiplier*coeff r i)).sum
  decide (2*grid*W+(i:Int)*A >= (i:Int)*grid*nu)

def bsum : Int := (rows.map (fun r => r.multiplier*bound r)).sum
def wsq : Int := (heights.map (fun w=>w*w)).sum
def objectiveNum : Int := nu*scale*rhsScale-bsum*scale-8*wsq
def objectiveDen : Int := rhsScale*scale^2

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem certificate_data :
    heights.length=96 ∧ rows.length=48 ∧
    (heights.all (fun w=>decide (0<=w)))=true ∧
    ((heights.zip heights.tail).all (fun (u,v)=>decide (v<=u)))=true ∧
    rows.all rowValid=true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem all_step_counts : rows.all rowStepValid=true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem all_dual_bins :
    ((List.range 96).all (fun i=>dualCheck (i+1)))=true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem objective_values : bsum=1526297175 ∧ wsq=411860478548173 := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem exact_objective :
    objectiveNum*192000000000000 = 411859638576827*objectiveDen := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem strict_improvement_over_A15 :
    objectiveNum*64000000000000 > 137237906028759*objectiveDen := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem strict_over_15_7 :
    7*objectiveNum > 15*objectiveDen := by decide +kernel

#print axioms certificate_data
#print axioms all_step_counts
#print axioms all_dual_bins
#print axioms objective_values
#print axioms exact_objective
#print axioms strict_improvement_over_A15
#print axioms strict_over_15_7

end MedialThreeLevel63
