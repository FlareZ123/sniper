import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace NBEvenCap28Balanced70

def bs : List Nat := (List.range 13).map (fun i => 4+2*i)
def ks : List Nat := (List.range 25).map (fun i => 4+2*i)
def rs : List Nat := List.range 14
def w0 : Rat := 2/29
def A0 : Rat := 3/2-w0
def beta : Rat := 2/54
def zeta : Rat := 1/2-beta
def lam : Rat := 27/26
def A (k : Nat) : Rat :=
  let K : Rat := k
  let m := 29-K
  m*(m-1)/(28*K*29*(1+28*lam))+
  m/((m+1)*(1+(K-1)*lam))+K*(K-2)/(28*(m+1)*30*(1+29*lam))
def c : Rat := (2/3-1/28+A 26)/30
def M0 (r : Nat) : Rat := if r == 0 then 0 else
  max (A (2*r)-29*c) ((r : Rat)*(A 2-29*c))
def M (r : Nat) : Rat := max (M0 r) ((r : Rat)/13*M0 13-1/20)
def h (b : Nat) : Rat := 1/28+c-M ((28-b)/2)
def Rmax : Rat := 8239062549707/10127957097825

theorem potentials : M 0=0 ∧ M 13=M0 13 ∧ h 2=2/3 ∧ M 1<=c ∧ M 1>= -(2*(1+1/26)/(3*(3+2/26)) : Rat) ∧
  (rs.all fun i => (List.range (14-i)).all fun j => decide (M i+M j<=M (i+j))) = true := by decide +kernel

theorem root_bounds : ((rs.drop 1).all fun r => decide (h (2*r)-M r <= Rmax)) = true := by decide +kernel

def cutFloor (z : Nat) : Rat :=
  let s : Rat := z/2
  28*26/(2*27*s*(28-s)-28)
def excess (z : Nat) : Rat := if z >= 28 then 0 else cutFloor z-w0
def dk (k : Nat) : Rat := excess k-excess (k+2)
def W (k : Nat) : Rat := 2/(k : Rat)-2/((k+2 : Nat) : Rat)
def ak (k : Nat) : Rat := W k-dk k
def v26 : Rat := ak 26-12*dk 26
def r26 : Rat := (ak 26+3*v26)/32

def S (k : Nat) : Nat := ((List.range 15).filter (fun s => s*(29-s)<=2*k)).foldl max 0
def P (k : Nat) : Nat := 29-S k
def nrange (a b : Nat) : List Nat := (List.range (b-a)).map (fun j => a+j)
def f (t : Nat) : Rat := (t : Rat)*(29-(t : Rat))
def al (k : Nat) : Rat := ((nrange 2 28).map (fun (t : Nat) => (28-(t : Rat))/(f t-(k : Rat)))).foldl max 0
def be (k : Nat) : Rat := ((nrange (S k+1) (P k)).map (fun (t : Nat) => ((P k : Rat)-(t : Rat))/(f t-2*(k : Rat)))).foldl max 0
def ga (k : Nat) : Rat := ((nrange (S k+1) (2*S k+1)).map (fun (t : Nat) => (t : Rat)/(f t-2*(k : Rat)))).foldl max 0
def r (k : Nat) : Rat := 2*((S k : Rat)+1)/(29+2*(S k : Rat))

def rho (k : Nat) : Rat := if k<=24 then ak k/29 else if k==26 then r26 else W k*r k
def Ck (k : Nat) : Rat := if k<=24 then ak k+2*dk k else if k==26 then ak k+2*dk k+5*(v26-r26) else W k*(1+(1-r k)*(3*(S k : Rat)+2))
def chi (k j : Nat) : Rat :=
  let J : Rat := j
  if k<=24 then ak k*J/24 else if k==26 then
    max (r26*min (27*J/28) 27) (max (r26*min (13*J) 26) ((v26-r26)*min J 2)) + dk 26/2*min J 24
  else W k*max (min (r k*al k*J) (r k*26)) (max (min (r k*be k*J) (r k*((P k-S k-1 : Nat) : Rat))) (min ((1-r k)*ga k*J) ((1-r k)*2*(S k : Rat))))

theorem lower_profiles : ((ks.filter (fun k => k<=24)).all fun k => decide (dk k>0 ∧ 0<=ak k ∧ ak k<=12*dk k)) = true := by decide +kernel

theorem mid_profile : v26>=r26 ∧ r26>0 ∧ 28*r26>=12*dk 26 ∧ max (v26-28*r26) (ak 26-29*r26)+v26-r26<=0 ∧
  ((nrange 2 29).all fun t => decide (f t>26 ∧ (29-(t : Rat))/(f t-26)<=27/28))=true ∧
  ((nrange 2 28).all fun t => decide (f t>52 ∧ (28-(t : Rat))/(f t-52)<=13))=true := by decide +kernel

theorem high_profiles : ((ks.filter (fun k => k>=28)).all fun k => decide (r k>0 ∧ r k<1 ∧ 2*P k>=29 ∧
  ((nrange 2 28).all fun t => decide (f t>(k : Rat)))=true ∧
  ((nrange (S k+1) (P k)).all fun t => decide (f t>2*(k : Rat)))=true ∧
  ((nrange (S k+1) (2*S k+1)).all fun t => decide (f t>2*(k : Rat)))=true))=true := by decide +kernel

def R : Rat := (ks.map rho).foldl (·+·) 0
def X (j : Nat) : Rat := (ks.map (fun k => chi k j)).foldl (·+·) 0
def D (t : Nat) : Rat := (ks.map (fun k => min (rho k*(t : Rat)) (Ck k))).foldl (·+·) 0

def mu (b k : Nat) : Rat := max 1 (((b-k : Nat) : Rat)*((b : Rat)+26)/(28*(b : Rat)-1))
def leafCost (b k : Nat) : Rat := (2/(b : Rat)-beta)*(((b : Rat)-mu b k)/((b : Rat)-1))^(b-1)
def C4 (b : Nat) : Rat := (A0-3/2)*(b : Rat)/2+3-A0
def G (b : Nat) : Rat := 3*h b-(C4 b-zeta)-leafCost b 0-R-X (28-b)
def g : Rat := 23/5000
def glo : Rat := 7/50
def thetaG : Rat := 129/10000
def inc : Rat := 53/1000
def V : Rat := 3/10
def eta : Rat := 13/100

theorem gap_and_incidence : (bs.all fun b => decide (G b>g+thetaG*((28-b)/2 : Nat) ∧ (b=28 ∨ G b>glo)))=true ∧
  (bs.all fun b => (List.range (b+1)).all fun k => decide (leafCost b k-leafCost b 0+X (28-b+k)-X (28-b)<=inc*(k : Rat)))=true := by decide +kernel

def a : Rat := 1/14
def alpha : Rat := (1-a)/2
def sigma : Rat := A0/(1+a)-alpha-1/(2*(1+a)^2)-a*a/(2*(1+a))
def gamma : Rat := 1/2-w0
def req0 : Rat := 3*Rmax-(3-A0)

theorem class_and_cost : excess 4+2*inc<=V ∧ min (gamma-excess 4) (1/2)-2*inc>=eta ∧ sigma=2828/6525 ∧ sigma>V ∧ sigma>gamma ∧ 3-A0+alpha+sigma>3*Rmax := by decide +kernel

theorem tails : (ks.all fun k => decide (rho k>0 ∧ Ck k>0))=true ∧
  92*g+D 92-zeta>req0 ∧ 76*g+D 76-zeta-V>alpha ∧
  2*g+D 2-zeta+10*eta>req0 ∧ 2*g+D 2-zeta-V+10*eta>alpha ∧
  2*g+D 2-zeta-10*V>alpha-9*sigma ∧
  9*glo+D 9-zeta>req0 ∧ 8*glo+D 8-zeta-V>alpha := by decide +kernel

def sb (b : Nat) : Rat := 3*h b-C4 b
def theta : Rat := 82/1000
def thetaL : Rat := 46/1000
def beta28 : Rat := 1/2-2/28

theorem degree_envelopes : (bs.all fun b => decide (sb b>=sb 28+theta*((28-b)/2 : Nat) ∧ sb b+(1/2-2/(b : Rat))>=sb 28+beta28+thetaL*((28-b)/2 : Nat)))=true := by decide +kernel

theorem low_small : ((nrange 2 9).all fun t => (bs.filter (fun b => b<28)).all fun b => decide ((t : Rat)*(sb b+gamma*((b+1-t : Nat) : Rat)/2)>req0 ∧ (t : Rat)*(sb b+gamma*((b+1-t : Nat) : Rat)/2)-gamma>alpha))=true := by decide +kernel

#print axioms potentials
#print axioms root_bounds
#print axioms lower_profiles
#print axioms mid_profile
#print axioms high_profiles
#print axioms gap_and_incidence
#print axioms class_and_cost
#print axioms tails
#print axioms degree_envelopes
#print axioms low_small

end NBEvenCap28Balanced70
