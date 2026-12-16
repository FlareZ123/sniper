import Std

/-! Exact scalar certificate for the d=34 rooted-cap dual on simple
4-edge-connected Eulerian blocks of maximum degree at most 32. The
spanning-tree quotient, cut-resistance, and transfer-current arguments are
proved in the accompanying manuscript; this file checks the rational
hypotheses and all finite degree/root/cut cases. -/
namespace NBEvenCap34Baseline32

def ell : Rat := 33/32
def A (k : Rat) : Rat :=
  let m := 35-k
  m*(m-1)/(34*k*35*(1+34*ell)) + m/((m+1)*(1+(k-1)*ell)) +
    k*(k-2)/(34*(m+1)*36*(1+35*ell))
def c : Rat := (2/3-1/34+A 32)/36
def M (r : Nat) : Rat := if r=0 then 0 else max (A (2*(r:Rat))-35*c) ((r:Rat)*(A 2-35*c))
def h (b : Nat) : Rat := 1/34+c-M (17-b/2)
def w0 : Rat := 2/35
def B0 : Rat := 32

def E (K : Nat) : Rat :=
  if K≤30 then
    (34*32 : Rat)/(2*33*(K/2:Nat)*(34-K/2)-34)-w0
  else 0
def Ecap (K : Nat) : Rat := if K≤30 then E K else 0
def W (K : Nat) : Rat := 2/(K:Rat)-2/((K:Rat)+2)
def d (K : Nat) : Rat := Ecap K-Ecap (K+2)
def a (K : Nat) : Rat := W K-d K

def lowKs : List Nat := [4,6,8,10,12,14,16,18,20,22,24,26,28,30]
def degrees : List Nat := [4,6,8,10,12,14,16,18,20,22,24,26,28,30,32]
def rho (K : Nat) : Rat := a K/35
def chi (K j : Nat) : Rat := a K*(j:Rat)/30
def totalRho : Rat := (lowKs.map rho).foldl (·+·) 0
def totalA : Rat := (lowKs.map a).foldl (·+·) 0
def totalChi (j : Nat) : Rat := (lowKs.map (fun K => chi K j)).foldl (·+·) 0

def mu (b : Nat) : Rat := (b:Rat)*((b:Rat)+32)/(34*(b:Rat)-1)
def leaf (b : Nat) : Rat := (2/(b:Rat)-2/32)*(((b:Rat)-mu b)/((b:Rat)-1))^(b-1)
def C (b : Nat) : Rat := 1+w0+2/32-w0*(b:Rat)/2
def gap (b : Nat) : Rat := 3*h b-C b-leaf b-totalRho-totalChi (34-b)
def gstar : Rat := (degrees.map gap).foldl min 1

def rootMax : Rat := 52554804416118716/42678201002609655
def rootOffsetMax : Rat := (([1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16] : List Nat).map
  (fun r => h (2*r)-M r)).foldl max 0

def cutDen (z x y : Nat) : Rat :=
  let ap : Rat := 33-(x:Rat)
  let bp : Rat := y
  let hp : Rat := 32+(z:Rat)-2*(x:Rat)
  1155*hp-34*(ap^2+bp^2)-2*ap*bp
def cutNum (z x y : Nat) : Rat :=
  let ap : Rat := 33-(x:Rat)
  let bp : Rat := y
  let hp : Rat := 32+(z:Rat)-2*(x:Rat)
  66*hp-(ap+bp)^2
def cutcheck (z : Nat) : Bool := (List.range z).all fun x =>
  (List.range (z-x)).all fun y => decide (0<cutDen z x y ∧
    (w0+E z)*cutDen z x y≤cutNum z x y)
def sharpcheck (z : Nat) : Bool := decide (0<cutDen z (z/2-1) (z/2) ∧
  (w0+E z)*cutDen z (z/2-1) (z/2)=cutNum z (z/2-1) (z/2))

def nodeChargeCheck (K j : Nat) : Bool :=
  let deficit : Nat := 30-j
  decide (0≤a K ∧ a K-d K/2*(deficit:Rat) ≤ a K*(j:Rat)/30)
def nodeChargeKCheck (K : Nat) : Bool :=
  (List.range 31).all fun j => nodeChargeCheck K j

def S5 : Rat := 4*((5*ell+2)/(5*(4*ell+1))-1/34)
def small6Left : Rat := 3*(h 4-M 2)
def small6Right : Rat := 1+w0+2/32+6*gstar
def small7Left : Rat := 3*max (h 4-M 2) (h 6-M 3)
def small7Right : Rat := 1+w0+2/32+7*min (gap 4) (gap 6)

theorem electrical_floor : lowKs.all cutcheck = true := by decide +kernel
theorem sharp_cut_witnesses : lowKs.all sharpcheck = true := by decide +kernel
theorem low_charges : lowKs.all (fun K => decide (0≤a K ∧ a K≤15*d K ∧ 0≤d K)) = true := by decide +kernel
theorem low_node_charges : lowKs.all nodeChargeKCheck = true := by decide +kernel

theorem candidate_density : c=85808614663/4643224827570 := by decide +kernel
theorem coefficient_density : 34*c=85808614663/136565436105 := by decide +kernel
theorem total_reserve_exact : totalA=11027/46928 ∧ totalRho=11027/1642480 := by decide +kernel
theorem total_reserve_positive : 0<totalRho := by decide +kernel

theorem gap_uniform : degrees.all (fun b => decide (gstar≤gap b)) = true := by decide +kernel
theorem gap_exact : gstar=24576388040924916552529/72731379905914963086000 := by decide +kernel
theorem gap_positive : 0<gstar := by decide +kernel

theorem root_offset_exact : rootOffsetMax=rootMax := by decide +kernel
theorem root_offset_at8 : h 16-M 8=rootMax := by decide +kernel
theorem root_offset_at9 : h 18-M 9=rootMax := by decide +kernel
theorem root_tail_n8 : 3*rootMax≤1+w0+2/32+8*gstar := by decide +kernel

theorem small5_score : S5=3483/3485 := by decide +kernel
theorem small5_cap_dual : S5-4*c+4*M 15≤M 2 := by decide +kernel
theorem small6_root : small6Left≤small6Right := by decide +kernel
theorem small7_root : small7Left≤small7Right := by decide +kernel

theorem cycle_density : h 2=2/3 := by decide +kernel
theorem M1_upper : M 1≤c := by decide +kernel
theorem M1_lower : -1/6≤M 1 := by decide +kernel
theorem M_superadditive : ([1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16] : List Nat).all (fun i =>
  ([1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16] : List Nat).all (fun j =>
    decide (if i+j≤16 then M i+M j≤M (i+j) else True)))=true := by decide +kernel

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
#print axioms gap_positive
#print axioms root_offset_exact
#print axioms root_offset_at8
#print axioms root_offset_at9
#print axioms root_tail_n8
#print axioms small5_score
#print axioms small5_cap_dual
#print axioms small6_root
#print axioms small7_root
#print axioms cycle_density
#print axioms M1_upper
#print axioms M1_lower
#print axioms M_superadditive
end NBEvenCap34Baseline32
