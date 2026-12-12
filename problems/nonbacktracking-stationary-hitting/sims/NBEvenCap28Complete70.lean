import NBEvenCap28Balanced70

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace NBEvenCap28Complete70
open NBEvenCap28Balanced70

def Mstar (r : Nat) : Rat := max (M0 r) ((r : Rat)/13*M0 13-9/200)
def hstar (b : Nat) : Rat := 1/28+c-Mstar ((28-b)/2)
def Rstar : Rat := 6510226382983/8102365678260
def allowance : Rat := 1/20
def sigp : Rat := sigma-allowance
def base : Rat := 3-A0+alpha+sigma
def req (b : Nat) : Rat := 3*(hstar b-Mstar (b/2))-(3-A0)
def reqmax : Rat := 3*Rstar-(3-A0)

theorem new_potentials : Mstar 0=0 ∧ Mstar 13=M0 13 ∧ hstar 2=2/3 ∧ Mstar 1<=c ∧ Mstar 1>= -(2*(1+1/26)/(3*(3+2/26)) : Rat) ∧
  (rs.all fun i => (List.range (14-i)).all fun j => decide (Mstar i+Mstar j<=Mstar (i+j))) = true := by decide +kernel

theorem new_root_bounds : ((rs.drop 1).all fun r => decide (hstar (2*r)-Mstar r <= Rstar)) = true := by decide +kernel

theorem class_credit : base-allowance>3*Rstar ∧ base-2*allowance>3*(hstar 2-Mstar 1) ∧ sigma<=alpha+a ∧ 2*(alpha+a)>=sigma+1/(2*(1+a)^2) ∧ sigp>V := by decide +kernel

def kappa : Rat := 53/500
def R0 : Rat := 2/27
def bead (w : Rat) : Rat :=
  let k := (2-29*w)/(2*29*27)
  let sw2 := 351*w0^2+54*(w0+k)^2+w^2
  let grad := 54*k^2+4/29*(28/29+2*k)
  let Ruv := R0*(1-w)
  let virt := (1-w)*(w0+Ruv/2-3*w/2)
  3*29*hstar 28-(3-A0)-3/2*(sw2+grad)+virt

theorem bead_credit : bead 0-alpha=12060309777619/3524529070043100 ∧ bead 0>alpha ∧
  ([0,1/2,1] : List Rat).all (fun w => decide (bead w=bead 0-2225/1566*w-w*w/54))=true ∧
  R0*(2225/1566+R0/(2*(1+a)*54))<kappa ∧ kappa/(1+a)<1/(6*(1+a)^2) ∧ kappa/(2*(1+a))<allowance := by decide +kernel

def Gstar (b : Nat) : Rat := 3*hstar b-(C4 b-zeta)-leafCost b 0-R-X (28-b)
def sbstar (b : Nat) : Rat := 3*hstar b-C4 b

theorem degree_gaps : (bs.all fun b => decide (Gstar b>g+thetaG*((28-b)/2 : Nat) ∧ (b=28 ∨ Gstar b>128/1000)))=true := by decide +kernel

theorem all_order_tails : 85*g+D 85-zeta>reqmax ∧ 76*g+D 76-zeta-V>alpha ∧
  2*g+D 2-zeta+10*eta>reqmax ∧ 2*g+D 2-zeta-V+10*eta>alpha ∧
  2*g+D 2-zeta-16*V>alpha-15*sigp ∧
  10*(128/1000)+D 10-zeta>reqmax ∧ 9*(128/1000)+D 9-zeta-V>alpha := by decide +kernel

theorem low_small_new : ((nrange 2 10).all fun t => (bs.filter (fun b => b<28)).all fun b => decide (
  (t : Rat)*(sbstar b+gamma*((b+1-t : Nat) : Rat)/2)>reqmax ∧
  ((nrange 1 16).all fun p => decide ((t : Rat)*(sbstar b+gamma*((b+1-t : Nat) : Rat)/2)-gamma*(p : Rat)>alpha-sigp*((p-1 : Nat) : Rat)))=true))=true := by decide +kernel

def root4ok (t : Nat) : Prop :=
  let lamH : Rat := 57-(t : Rat)
  let ll : Rat := 15/4
  lamH>ll ∧ (4-ll*((t-1 : Nat) : Rat)/(t : Rat))*(lamH-ll)>=4*(1-4/((t-1 : Nat) : Rat)) ∧
  ((t-1 : Nat) : Rat)/29+1/5+1/ll^2+((t-2 : Nat) : Rat)/lamH^2<=((t-1 : Nat) : Rat)*hstar 28+Mstar 2

instance (t : Nat) : Decidable (root4ok t) := by unfold root4ok; infer_instance

theorem root4_cases : ((nrange 33 40).all fun t => decide (root4ok t))=true := by decide +kernel

def smallCut (T : Nat) : Nat := ((List.range 15).filter (fun j => j*(29-j)<=T)).foldl max 0
def largeQ (t K u : Nat) : Nat :=
  let s1 := smallCut (K+u)
  let p1 := 29-s1
  let s2 := smallCut (2*K+u)
  let p2 := 29-s2
  if s1==14 then t-1 else
    ((nrange 2 (t/p1+1)).map fun l =>
      ((List.range (min (l-2) (t-l*p1)+1)).map fun U =>
        let mass := t-l*p1-U
        let mass' := if s2<14 ∧ mass<p2 then min mass ((l+U-1)*s2) else mass
        l+U+mass'-1).foldl max 0).foldl max 0

def upperQ (t K u : Nat) : Nat :=
  let s1 := smallCut (K+u)
  if s1==14 then t-1 else
    let sm := ((nrange 2 (min s1 (t/2)+1)).map fun j =>
      let z := j*(29-j)-K
      if z>0 then min (t/j) (u/z) else t/j).foldl (·+·) 0
    min (t-1) (sm+largeQ t K u)

def cost54 (t : Nat) : Rat := (ks.map fun K =>
  let q := upperQ t K 4
  if q==0 then 0 else max 0 (ak K*(q : Rat)-2*dk K)).foldl (·+·) 0

def cost74 (t : Nat) : Rat := cost54 t+((nrange 27 37).map fun j =>
  let K := 2*j
  W K*((largeQ t K 4 : Rat)+((t-1 : Nat) : Rat)/4)).foldl (·+·) 0

def H3 (b : Nat) : Rat := sbstar b+(1/2-2/74)-(2/(b : Rat)-2/74)*(((b : Rat)-mu b 0)/((b : Rat)-1))^(b-1)

theorem two_vertex_probability : ([50,54] : List Nat).all (fun n =>
  let N : Rat := n
  let mm := w0*(N+1)-1
  decide (((N-mm)/(N-1))^(n-1)<1/4))=true := by decide +kernel

theorem root24_cases : ((nrange 58 62).all fun t => decide (
  ((t-1 : Nat) : Rat)*H3 28+H3 24-(1/2-2/74)-cost74 t>=req 24))=true := by decide +kernel

#print axioms new_potentials
#print axioms new_root_bounds
#print axioms class_credit
#print axioms bead_credit
#print axioms degree_gaps
#print axioms all_order_tails
#print axioms low_small_new
#print axioms root4_cases
#print axioms two_vertex_probability
#print axioms root24_cases

end NBEvenCap28Complete70
