import Std

/-! Exact scalar certificate for the d=26 local dual with baseline B0=24.
The electrical network, UST quotient-tree, and transfer-current arguments are
proved in the accompanying research note; this file checks their rational
hypotheses and all finite root/gap cases. -/
namespace NBEvenCap26Baseline24

def ell : Rat := 25/24
def A (k : Rat) : Rat :=
  let m := 27-k
  m*(m-1)/(26*k*27*(1+26*ell)) + m/((m+1)*(1+(k-1)*ell)) +
    k*(k-2)/(26*(m+1)*28*(1+27*ell))
def c : Rat := (2/3-1/26+A 24)/28
def M (r : Nat) : Rat := if r=0 then 0 else max (A (2*(r:Rat))-27*c) ((r:Rat)*(A 2-27*c))
def h (b : Nat) : Rat := 1/26+c-M (13-b/2)
def w0 : Rat := 2/27
def rootMax : Rat := 44481777530537/36999170109034

def E (K : Nat) : Rat := match K with
  | 4 => 6050/32049
  | 6 => 625/5778
  | 8 => 50/729
  | 10 => 800/17631
  | 12 => 2450/80649
  | 14 => 25/1242
  | 16 => 1250/96849
  | 18 => 200/25731
  | 20 => 50/11961
  | 22 => 25/13878
  | _ => 0

def Ecap (K : Nat) : Rat := if K≤22 then E K else 0
def W (K : Nat) : Rat := 2/(K:Rat)-2/((K:Rat)+2)
def d (K : Nat) : Rat := Ecap K-Ecap (K+2)
def a (K : Nat) : Rat := W K-d K
def lowKs : List Nat := [4,6,8,10,12,14,16,18,20,22]
def degrees : List Nat := [4,6,8,10,12,14,16,18,20,22,24]
def rho (K : Nat) : Rat := a K/27
def chi (K j : Nat) : Rat := a K*(j:Rat)/22
def totalRho : Rat := (lowKs.map rho).foldl (·+·) 0
def totalChi (j : Nat) : Rat := (lowKs.map (fun K => chi K j)).foldl (·+·) 0

def mu (b : Nat) : Rat := (b:Rat)*((b:Rat)+24)/(26*(b:Rat)-1)
def leaf (b : Nat) : Rat := (2/(b:Rat)-2/24)*(((b:Rat)-mu b)/((b:Rat)-1))^(b-1)
def C (b : Nat) : Rat := 1+w0+2/24-w0*(b:Rat)/2
def gap (b : Nat) : Rat := 3*h b-C b-leaf b-totalRho-totalChi (26-b)
def gstar : Rat := (degrees.map gap).foldl min 1
def rootOffsetMax : Rat := (([1,2,3,4,5,6,7,8,9,10,11,12] : List Nat).map
  (fun r => h (2*r)-M r)).foldl max 0

def cutDen (z x y : Nat) : Rat :=
  let ap : Rat := 25-(x:Rat)
  let bp : Rat := y
  let hp : Rat := 24+(z:Rat)-2*(x:Rat)
  675*hp-26*(ap^2+bp^2)-2*ap*bp
def cutNum (z x y : Nat) : Rat :=
  let ap : Rat := 25-(x:Rat)
  let bp : Rat := y
  let hp : Rat := 24+(z:Rat)-2*(x:Rat)
  50*hp-(ap+bp)^2
def cutcheck (z : Nat) : Bool := (List.range z).all fun x =>
  (List.range (z-x)).all fun y => decide (0<cutDen z x y ∧
    (w0+E z)*cutDen z x y≤cutNum z x y)
def sharpcheck (z : Nat) : Bool := decide (0<cutDen z (z/2-1) (z/2) ∧
  (w0+E z)*cutDen z (z/2-1) (z/2)=cutNum z (z/2-1) (z/2))

theorem quotient_node_deficit_core (t j D : Rat)
    (ht1 : 1 ≤ t) (ht26 : t ≤ 26) (hD4 : 4 ≤ D)
    (hD : t*(27-t) ≤ D+j) : max 0 (22-j) ≤ D-4 := by
  have hp : 0 ≤ (t-1)*(26-t) := mul_nonneg (by linarith) (by linarith)
  have heq : t*(27-t)-26 = (t-1)*(26-t) := by ring
  have hprod : 26 ≤ t*(27-t) := by linarith
  have hD0 : 0 ≤ D-4 := by linarith
  by_cases hj : j ≤ 22
  · have hbound : 26 ≤ D+j := le_trans hprod hD
    have hsmall : 22-j ≤ D-4 := by linarith
    exact max_le hD0 hsmall
  · have hj' : 22 ≤ j := le_of_not_ge hj
    have hsmall : 22-j ≤ 0 := by linarith
    rw [max_eq_left hsmall]
    exact hD0

theorem small_node_charge_core (a d D j : Rat)
    (ha0 : 0 ≤ a) (hd0 : 0 ≤ d) (had : a ≤ 11*d)
    (hD0 : 0 ≤ D) (hDsmall : 22-j ≤ D) :
    a-d/2*D ≤ a*j/22 := by
  have h22 : (0:Rat) < 22 := by decide
  have h2 : (0:Rat) < 2 := by decide
  have hdhalf : 0 ≤ d/2 := div_nonneg hd0 (le_of_lt h2)
  by_cases hj : j ≤ 22
  · have hfac : (22-j)*(a-11*d) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr hj) (sub_nonpos.mpr had)
    have hdiff : 22*(a-d/2*(22-j))-a*j ≤ 0 := by
      calc
        22*(a-d/2*(22-j))-a*j = (22-j)*(a-11*d) := by ring
        _ ≤ 0 := hfac
    have hbase : a-d/2*(22-j) ≤ a*j/22 := by
      apply (le_div_iff₀ h22).2
      exact sub_nonpos.mp hdiff
    have hprod : d/2*(22-j) ≤ d/2*D :=
      mul_le_mul_of_nonneg_left hDsmall hdhalf
    have hstep : a-d/2*D ≤ a-d/2*(22-j) := sub_le_sub_left hprod a
    exact le_trans hstep hbase
  · have hj' : 22 ≤ j := le_of_not_ge hj
    have hprod : 22*a ≤ a*j := mul_le_mul_of_nonneg_left hj' ha0
    have hbase : a ≤ a*j/22 := (le_div_iff₀ h22).2 hprod
    have hneg : 0 ≤ d/2*D := mul_nonneg hdhalf hD0
    exact le_trans (sub_le_self a hneg) hbase

theorem large_node_charge_core (a t : Rat) (ha0 : 0 ≤ a) (ht27 : 27 ≤ t) :
    a ≤ a*t/27 := by
  have h27 : (0:Rat) < 27 := by decide
  exact (le_div_iff₀ h27).2 (mul_le_mul_of_nonneg_left ht27 ha0)

theorem electrical_floor : lowKs.all cutcheck = true := by decide +kernel
theorem sharp_cut_witnesses : lowKs.all sharpcheck = true := by decide +kernel
theorem low_charges : lowKs.all (fun K => decide (0≤a K ∧ a K≤11*d K ∧ 0≤d K)) = true := by decide +kernel

theorem candidate_density : c=6399222989/269646374907 := by decide +kernel
theorem coefficient_density : 26*c=12798445978/20742028839 := by decide +kernel
theorem total_reserve_positive : 0<totalRho := by decide +kernel
theorem gap_uniform : degrees.all (fun b => decide (gstar≤gap b)) = true := by decide +kernel
theorem gap_gt_third : 1/3<gstar := by decide +kernel

theorem root_offset_exact : rootOffsetMax=rootMax := by decide +kernel
theorem root_offset_at6 : h 12-M 6=rootMax := by decide +kernel
theorem root_offset_at7 : h 14-M 7=rootMax := by decide +kernel
theorem root_tail_n8 : 3*rootMax≤1+w0+2/24+8*(1/3) := by decide +kernel

theorem small5_root : 3*(h 4-M 2)≤1+w0+2/24+5*gap 4 := by decide +kernel
theorem small6_root : 3*(h 4-M 2)≤1+w0+2/24+6*gap 4 := by decide +kernel
theorem small7_root : 3*max (h 4-M 2) (h 6-M 3)≤
  1+w0+2/24+7*min (gap 4) (gap 6) := by decide +kernel

theorem cycle_density : h 2=2/3 := by decide +kernel
theorem M1_upper : M 1≤c := by decide +kernel
theorem M1_lower : -49/219≤M 1 := by decide +kernel
theorem M_superadditive : ([1,2,3,4,5,6,7,8,9,10,11] : List Nat).all (fun i =>
  ([1,2,3,4,5,6,7,8,9,10,11] : List Nat).all (fun j =>
    decide (if i+j≤12 then M i+M j≤M (i+j) else True)))=true := by decide +kernel

#print axioms quotient_node_deficit_core
#print axioms small_node_charge_core
#print axioms large_node_charge_core
#print axioms electrical_floor
#print axioms sharp_cut_witnesses
#print axioms low_charges
#print axioms candidate_density
#print axioms coefficient_density
#print axioms total_reserve_positive
#print axioms gap_uniform
#print axioms gap_gt_third
#print axioms root_offset_exact
#print axioms root_offset_at6
#print axioms root_offset_at7
#print axioms root_tail_n8
#print axioms small5_root
#print axioms small6_root
#print axioms small7_root
#print axioms cycle_density
#print axioms M1_upper
#print axioms M1_lower
#print axioms M_superadditive
end NBEvenCap26Baseline24
