import Std

/-! Exact scalar certificate for the d=30 rooted-cap dual on simple
4-edge-connected blocks of maximum degree at most 28. The graph-theoretic
spanning-tree, quotient-tree, and current identities are proved in the
accompanying manuscript; this file checks the rational hypotheses and all
finite degree/root/cut cases. -/
namespace NBEvenCap30Baseline28

def ell : Rat := 29/28
def A (k : Rat) : Rat :=
  let m := 31-k
  m*(m-1)/(30*k*31*(1+30*ell)) + m/((m+1)*(1+(k-1)*ell)) +
    k*(k-2)/(30*(m+1)*32*(1+31*ell))
def c : Rat := (2/3-1/30+A 28)/32
def M (r : Nat) : Rat := if r=0 then 0 else max (A (2*(r:Rat))-31*c) ((r:Rat)*(A 2-31*c))
def h (b : Nat) : Rat := 1/30+c-M (15-b/2)
def w0 : Rat := 2/31
def B0 : Rat := 28

def E (K : Nat) : Rat := match K with
  | 4 => 9802/49879
  | 6 => 1392/12059
  | 8 => 7018/93031
  | 10 => 580/11191
  | 12 => 1566/42997
  | 14 => 1856/72137
  | 16 => 406/22537
  | 18 => 348/28241
  | 20 => 290/35867
  | 22 => 464/93713
  | 24 => 174/64573
  | 26 => 116/99107
  | _ => 0

def Ecap (K : Nat) : Rat := if K≤26 then E K else 0
def W (K : Nat) : Rat := 2/(K:Rat)-2/((K:Rat)+2)
def d (K : Nat) : Rat := Ecap K-Ecap (K+2)
def a (K : Nat) : Rat := W K-d K
def lowKs : List Nat := [4,6,8,10,12,14,16,18,20,22,24,26]
def degrees : List Nat := [4,6,8,10,12,14,16,18,20,22,24,26,28]
def rho (K : Nat) : Rat := a K/31
def chi (K j : Nat) : Rat := a K*(j:Rat)/26
def totalRho : Rat := (lowKs.map rho).foldl (·+·) 0
def totalA : Rat := (lowKs.map a).foldl (·+·) 0
def totalChi (j : Nat) : Rat := (lowKs.map (fun K => chi K j)).foldl (·+·) 0

def mu (b : Nat) : Rat := (b:Rat)*((b:Rat)+28)/(30*(b:Rat)-1)
def leaf (b : Nat) : Rat := (2/(b:Rat)-2/28)*(((b:Rat)-mu b)/((b:Rat)-1))^(b-1)
def C (b : Nat) : Rat := 1+w0+2/28-w0*(b:Rat)/2
def gap (b : Nat) : Rat := 3*h b-C b-leaf b-totalRho-totalChi (30-b)
def gstar : Rat := (degrees.map gap).foldl min 1
def rootMax : Rat := 612162615483193939/502324780031781120
def rootOffsetMax : Rat := (([1,2,3,4,5,6,7,8,9,10,11,12,13,14] : List Nat).map
  (fun r => h (2*r)-M r)).foldl max 0

def cutDen (z x y : Nat) : Rat :=
  let ap : Rat := 29-(x:Rat)
  let bp : Rat := y
  let hp : Rat := 28+(z:Rat)-2*(x:Rat)
  899*hp-30*(ap^2+bp^2)-2*ap*bp
def cutNum (z x y : Nat) : Rat :=
  let ap : Rat := 29-(x:Rat)
  let bp : Rat := y
  let hp : Rat := 28+(z:Rat)-2*(x:Rat)
  58*hp-(ap+bp)^2
def cutcheck (z : Nat) : Bool := (List.range z).all fun x =>
  (List.range (z-x)).all fun y => decide (0<cutDen z x y ∧
    (w0+E z)*cutDen z x y≤cutNum z x y)
def sharpcheck (z : Nat) : Bool := decide (0<cutDen z (z/2-1) (z/2) ∧
  (w0+E z)*cutDen z (z/2-1) (z/2)=cutNum z (z/2-1) (z/2))

def nodeChargeCheck (K j : Nat) : Bool :=
  let deficit : Nat := 26-j
  decide (0≤a K ∧ a K-d K/2*(deficit:Rat) ≤ a K*(j:Rat)/26)
def nodeChargeKCheck (K : Nat) : Bool :=
  (List.range 27).all fun j => nodeChargeCheck K j

theorem electrical_floor : lowKs.all cutcheck = true := by decide +kernel
theorem sharp_cut_witnesses : lowKs.all sharpcheck = true := by decide +kernel
theorem low_charges : lowKs.all (fun K => decide (0≤a K ∧ a K≤13*d K ∧ 0≤d K)) = true := by decide +kernel
theorem low_node_charges : lowKs.all nodeChargeKCheck = true := by decide +kernel

theorem candidate_density : c=166999792165/8036553556224 := by decide +kernel
theorem coefficient_density : 30*c=834998960825/1339425592704 := by decide +kernel
theorem total_reserve_exact : totalA=81023/349153 ∧ totalRho=81023/10823743 := by decide +kernel
theorem total_reserve_positive : 0<totalRho := by decide +kernel

theorem gap_uniform : degrees.all (fun b => decide (gstar≤gap b)) = true := by decide +kernel
theorem gap_exact : gstar=93379998676184638417555687/267868160746850845010979240 := by decide +kernel
theorem gap_gt_third : 1/3<gstar := by decide +kernel

theorem root_offset_exact : rootOffsetMax=rootMax := by decide +kernel
theorem root_offset_at7 : h 14-M 7=rootMax := by decide +kernel
theorem root_offset_at8 : h 16-M 8=rootMax := by decide +kernel
theorem root_tail_n8 : 3*rootMax≤1+w0+2/28+8*(1/3) := by decide +kernel

theorem small6_root : 3*(h 4-M 2)≤1+w0+2/28+6*gap 4 := by decide +kernel
theorem small7_root : 3*max (h 4-M 2) (h 6-M 3)≤
  1+w0+2/28+7*min (gap 4) (gap 6) := by decide +kernel
theorem small5_cap_dual : 59/60-4*c+4*M 13≤M 2 := by decide +kernel

theorem cycle_density : h 2=2/3 := by decide +kernel
theorem M1_upper : M 1≤c := by decide +kernel
theorem M1_lower : -1/6≤M 1 := by decide +kernel
theorem M_superadditive : ([1,2,3,4,5,6,7,8,9,10,11,12,13] : List Nat).all (fun i =>
  ([1,2,3,4,5,6,7,8,9,10,11,12,13] : List Nat).all (fun j =>
    decide (if i+j≤14 then M i+M j≤M (i+j) else True)))=true := by decide +kernel

#print axioms electrical_floor
#print axioms sharp_cut_witnesses
#print axioms low_charges
#print axioms low_node_charges
#print axioms candidate_density
#print axioms coefficient_density
#print axioms total_reserve_exact
#print axioms total_reserve_positive
#print axioms gap_uniform
#print axioms gap_exact
#print axioms gap_gt_third
#print axioms root_offset_exact
#print axioms root_offset_at7
#print axioms root_offset_at8
#print axioms root_tail_n8
#print axioms small6_root
#print axioms small7_root
#print axioms small5_cap_dual
#print axioms cycle_density
#print axioms M1_upper
#print axioms M1_lower
#print axioms M_superadditive
end NBEvenCap30Baseline28
