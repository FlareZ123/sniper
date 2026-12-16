import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace NBEvenCap28Metric70

def bs : List Nat := (List.range 12).map (fun i => 4 + 2*i)
def ks : List Nat := (List.range 11).map (fun i => 4 + 2*i)
def rs : List Nat := List.range 14
def w0 : Rat := 2/29
def A0 : Rat := 3/2-w0
def beta : Rat := 2/26
def zeta : Rat := 1/2-beta
def lam : Rat := 27/26
def A (k : Nat) : Rat :=
  let K : Rat := k
  let m := 29-K
  m*(m-1)/(28*K*29*(1+28*lam)) +
  m/((m+1)*(1+(K-1)*lam)) + K*(K-2)/(28*(m+1)*30*(1+29*lam))
def c : Rat := (2/3-1/28+A 26)/30
def M (r : Nat) : Rat := if r == 0 then 0 else
  max (A (2*r)-29*c) ((r : Rat)*(A 2-29*c))
def h (b : Nat) : Rat := 1/28+c-M ((28-b)/2)
def Rmax : Rat := 1067142719999/880691921550

theorem cap_density : c = 897671628751/40511828391300 := by decide +kernel
theorem root_bounds : ((rs.drop 1).all fun r => decide (h (2*r)-M r <= Rmax)) = true := by decide +kernel
theorem root_max_attained : h 14-M 7=Rmax := by decide +kernel
theorem cycle_and_M1 : h 2=2/3 ∧ M 1<=c ∧ M 1>= -(2*(1+1/26)/(3*(3+2/26)) : Rat) := by decide +kernel
theorem superadditive : (rs.all fun i => (List.range (14-i)).all fun j => decide (M i+M j<=M (i+j))) = true := by decide +kernel

def cutFloor (z : Nat) : Rat :=
  let s : Rat := z/2
  28*26/(2*27*s*(28-s)-28)
def excess (z : Nat) : Rat := if z >= 26 then 0 else cutFloor z-w0
def dk (k : Nat) : Rat := excess k-excess (k+2)
def ak (k : Nat) : Rat := 2/(k : Rat)-2/((k+2 : Nat) : Rat)-dk k

def den (z x y : Nat) : Rat :=
  let a := 27-(x : Rat)
  let b : Rat := y
  let h0 := 26+(z : Rat)-2*(x : Rat)
  (28*28-1)*h0-28*(a*a+b*b)-2*a*b
def num (z x y : Nat) : Rat :=
  let a := 27-(x : Rat)
  let b : Rat := y
  let h0 := 26+(z : Rat)-2*(x : Rat)
  54*h0-(a+b)^2

theorem cut_triangles : (ks.all fun z => (List.range z).all fun x => (List.range (z-x)).all fun y =>
  decide (den z x y > 0 ∧ num z x y >= cutFloor z*den z x y)) = true := by decide +kernel
theorem quotient_coefficients : (ks.all fun k => decide (dk k>0 ∧ 0<=ak k ∧ ak k<=12*dk k)) = true := by decide +kernel

def R : Rat := (ks.map ak).foldl (·+·) 0 / 29
def X : Rat := (ks.map ak).foldl (·+·) 0 / 24
def mu (b k : Nat) : Rat := max 1 (((b-k : Nat) : Rat)*((b : Rat)+26)/(28*(b : Rat)-1))
def leafCost (b k : Nat) : Rat := (2/(b : Rat)-beta)*(((b : Rat)-mu b k)/((b : Rat)-1))^(b-1)
def C4 (b : Nat) : Rat := (A0-3/2)*(b : Rat)/2+3-A0
def G (b : Nat) : Rat := 3*h b-(C4 b-zeta)-leafCost b 0-R-X*(28-(b : Rat))
def g : Rat := 177/500
def inc : Rat := 23/500
def V : Rat := 57/200
def Q : Rat := 7/50

theorem reserves : R=120617/15196870 ∧ X=120617/12576720 := by decide +kernel
theorem degree_gaps : (bs.all fun b => decide (G b>g)) = true := by decide +kernel
theorem incidence_cost : (bs.all fun b => (List.range (b+1)).all fun k =>
  decide (leafCost b k-leafCost b 0+X*(k : Rat)<=inc*(k : Rat))) = true := by decide +kernel
theorem nonunit_virtual_cost : excess 4+2*inc<=V ∧ min (1/2-w0-excess 4) (1/2)-2*inc>=Q := by decide +kernel

def a : Rat := 1/14
def alpha : Rat := (1-a)/2
def sigma : Rat := A0/(1+a)-alpha-1/(2*(1+a)^2)-a*a/(2*(1+a))
def gamma : Rat := 1/2-w0
def leaf : Rat := 59/100

theorem class_reserve : 0<a ∧ a<=1 ∧ sigma=2828/6525 ∧ sigma<=alpha+a ∧ sigma>V ∧ sigma>gamma := by decide +kernel
theorem large_cores : 3-A0+8*g-zeta>3*Rmax ∧ 5*g-zeta-V-alpha>leaf ∧ 3-A0+alpha+sigma+2*leaf>3*Rmax := by decide +kernel

def smallVal (t b : Nat) : Rat := 3*h b-C4 b+gamma*((b+1-t : Nat) : Rat)/2

theorem small_single : ((List.range 6).all fun i => bs.all fun b =>
  decide (((i+2 : Nat) : Rat)*smallVal (i+2) b+3-A0>3*Rmax)) = true := by decide +kernel
theorem small_mixed : ((List.range 3).all fun i => bs.all fun b =>
  decide (((i+2 : Nat) : Rat)*smallVal (i+2) b-gamma-alpha>leaf)) = true := by decide +kernel

#print axioms cap_density
#print axioms root_bounds
#print axioms root_max_attained
#print axioms cycle_and_M1
#print axioms superadditive
#print axioms cut_triangles
#print axioms quotient_coefficients
#print axioms reserves
#print axioms degree_gaps
#print axioms incidence_cost
#print axioms nonunit_virtual_cost
#print axioms class_reserve
#print axioms large_cores
#print axioms small_single
#print axioms small_mixed

end NBEvenCap28Metric70
