import Std

/-! Agent 3: exact rational certificates for metric core and series extensions.
The electrical network, tree quotient, and chain discharging arguments are analytic. -/
namespace NBEvenCap18Metric

def ell : Rat := 17/16
def A (k : Rat) : Rat :=
  let a := 19-k
  a*(a-1)/(18*k*19*(1+18*ell)) + a/((a+1)*(1+(k-1)*ell)) +
    k*(k-2)/(18*(a+1)*20*(1+19*ell))
def c : Rat := (2/3-1/18+A 16)/20
def M (r : Nat) : Rat := if r=0 then 0 else max (A (2*(r:Rat))-19*c) ((r:Rat)*(A 2-19*c))
def h (b : Nat) : Rat := 1/18+c-M (9-b/2)
def w0 : Rat := 2/19
def B : Rat := 34
def rootMax : Rat := 36851711037161/32058185939325
def C (b : Nat) : Rat := 1+w0+2/B-w0*(b:Rat)/2

def E (K : Nat) : Rat := match K with
  | 4 => 1666/10165
  | 6 => 34/399
  | 8 => 850/17917
  | 10 => 68/2603
  | 12 => 34/2565
  | 14 => 34/6175
  | 16 => 34/25669
  | _ => 0

def W (K : Nat) : Rat := 2/(K:Rat)-2/((K:Rat)+2)
def de (K : Nat) : Rat := E K-E (K+2)
def a (K : Nat) : Rat := W K-de K
def b (K : Nat) : Rat := 7*de K
def v : Rat := a 16-b 16
def rho16 : Rat := (a 16+3*v)/22

def cutDen (z x y : Nat) : Rat :=
  let a' : Rat := 17-(x:Rat)
  let b' : Rat := y
  let h' : Rat := 16+(z:Rat)-2*(x:Rat)
  323*h'-18*(a'^2+b'^2)-2*a'*b'
def cutNum (z x y : Nat) : Rat :=
  let a' : Rat := 17-(x:Rat)
  let b' : Rat := y
  let h' : Rat := 16+(z:Rat)-2*(x:Rat)
  34*h'-(a'+b')^2

def lowKs : List Nat := [4,6,8,10,12,14,16]
def highKs : List Nat := [18,20,22,24,26,28,30,32]
def degrees : List Nat := [4,6,8,10,12,14,16,18]

def cutcheck (z : Nat) : Bool := (List.range z).all fun x =>
  (List.range (z-x)).all fun y => decide (0 < cutDen z x y ∧
    (w0+E z)*cutDen z x y ≤ cutNum z x y)

theorem electrical_floor : lowKs.all cutcheck = true := by decide +kernel

theorem low_charges : ([4,6,8,10,12,14] : List Nat).all
    (fun K => decide (0 ≤ a K ∧ a K ≤ b K ∧ 0 ≤ de K)) = true := by decide +kernel

theorem middle_charges : 0 ≤ de 16 ∧ 0 ≤ v-rho16 ∧ b 16 ≤ 18*rho16 ∧
  max (v-18*rho16) (a 16-19*rho16)+v-rho16 ≤ 0 ∧ v-rho16 ≤ 8*rho16 := by decide +kernel

def S (K : Nat) : Nat := ((List.range 10).filter (fun t => decide (t*(19-t)≤2*K))).foldl max 0
def P (K : Nat) : Nat := 19-S K
def rr (K : Nat) : Rat := 2*((S K:Rat)+1)/(19+2*(S K:Rat))
def f (t : Nat) : Rat := (t:Rat)*(19-(t:Rat))
def maxRat (l : List Rat) : Rat := l.foldl max 0

def al (K : Nat) : Rat := maxRat (((List.range 18).filter (fun t => t≥2)).map
  (fun (t : Nat) => (18-(t:Rat))/(f t-(K:Rat))))
def be (K : Nat) : Rat := maxRat (((List.range (P K)).filter (fun t => t>S K)).map
  (fun (t : Nat) => ((P K:Rat)-(t:Rat))/(f t-2*(K:Rat))))
def ga (K : Nat) : Rat := maxRat (((List.range (2*S K+1)).filter (fun t => t>S K)).map
  (fun (t : Nat) => (t:Rat)/(f t-2*(K:Rat))))

theorem high_profiles : highKs.all (fun K => decide (1 ≤ S K ∧ 2*(P K:Rat) ≥ 19 ∧
    0 < rr K ∧ rr K < 1 ∧ 0 ≤ al K ∧ 0 ≤ be K ∧ 0 ≤ ga K) &&
    ((List.range 18).filter (fun t => t≥2)).all (fun t => decide (0 < f t-(K:Rat))) &&
    ((List.range (P K)).filter (fun t => t>S K)).all (fun t => decide (0 < f t-2*(K:Rat))) &&
    ((List.range (2*S K+1)).filter (fun t => t>S K)).all (fun t => decide (0 < f t-2*(K:Rat)))) = true := by decide +kernel

theorem middle_profiles : ((List.range 19).filter (fun t => t≥2)).all
  (fun t => decide (0 < f t-16 ∧ 19-(t:Rat) ≤ (17/18)*(f t-16))) = true := by decide +kernel

theorem middle_middle : ((List.range 18).filter (fun t => t≥2)).all
  (fun t => decide (0 < f t-32 ∧ 18-(t:Rat) ≤ 8*(f t-32))) = true := by decide +kernel

def rho (K : Nat) : Rat := if K≤14 then a K/19 else if K=16 then rho16 else W K*rr K

def charge (K j : Nat) : Rat :=
  if K≤14 then a K*(j:Rat)/14 else if K=16 then
    max (rho16*min ((17/18)*(j:Rat)) 17)
      (max (rho16*min (8*(j:Rat)) 16) ((v-rho16)*min (j:Rat) 2)) + de 16/2*min (j:Rat) 14
  else
  let r := rr K
  W K*max (min (r*al K*(j:Rat)) (r*16))
    (max (min (r*be K*(j:Rat)) (r*((P K:Rat)-(S K:Rat)-1)))
      (min ((1-r)*ga K*(j:Rat)) ((1-r)*2*(S K:Rat))))

def totalRho : Rat := ((lowKs++highKs).map rho).foldl (·+·) 0
def totalCharge (j : Nat) : Rat := ((lowKs++highKs).map (fun K => charge K j)).foldl (·+·) 0

def mu (b : Nat) : Rat := (b:Rat)*((b:Rat)+16)/(18*(b:Rat)-1)
def leaf (b : Nat) : Rat := (2/(b:Rat)-2/B)*(((b:Rat)-mu b)/((b:Rat)-1))^(b-1)
def gap (b : Nat) : Rat := 3*h b-C b-leaf b-totalRho-totalCharge (18-b)

def leafK (b k : Nat) : Rat :=
  let mu' := max 1 (((b-k:Nat):Rat)*((b:Rat)+16)/(18*(b:Rat)-1))
  (2/(b:Rat)-2/B)*(((b:Rat)-mu')/((b:Rat)-1))^(b-1)
def incidence : Rat := 9/125
def virtualCost : Rat := 77/250
def nonunitReserve : Rat := 1/12
def c0 : Rat := 1+w0+2/B
def alpha4 : Rat := 4/9
def alphaB : Rat := alpha4+1/2-2/B
def sigma : Rat := 1521/3800

def negConst (K : Nat) : Rat := if K≤14 then a K+2*de K else if K=16 then a K+2*de K+5*(v-rho16) else
  W K*(1+(1-rr K)*(3*(S K:Rat)+2))
def sumConst : Rat := ((lowKs++highKs).map negConst).foldl (·+·) 0

theorem uniform_gap : degrees.all (fun b => decide (1/1250 ≤ gap b)) = true := by decide +kernel

theorem incidence_cost : degrees.all (fun b => (List.range (b+1)).all (fun k => decide (
  leafK b k-leaf b + totalCharge (18-b+k)-totalCharge (18-b) ≤ incidence*(k:Rat)))) = true := by decide +kernel
theorem nonunit_budget : nonunitReserve+2*incidence ≤ 1-w0-1/2-E 4 ∧ nonunitReserve+2*incidence ≤ 1/2 := by decide +kernel
theorem virtual_budget : E 4+2*incidence ≤ virtualCost := by decide +kernel

theorem const_bound : 487/500 ≤ sumConst ∧ (lowKs++highKs).all (fun K => decide (negConst K ≤ 53*rho K)) = true := by decide +kernel

theorem class_constants : alphaB=271/306 ∧
  sigma=(3/2-w0)/(1+1/9)-alpha4-1/(2*(1+1/9)^2)-(1/9)^2/(2*(1+1/9)) := by decide +kernel

theorem class_infty (r L : Rat) (hr : 2 ≤ r) (hL : r ≤ L) :
  r/2-L/2-(r-1)/9 ≤ alpha4*(r-1)-sigma := by unfold alpha4 sigma; grind

theorem class_length (L r : Rat) (hr : 0 ≤ r) (hL : r ≤ L) :
  0 ≤ (L+r/9)^2-L*r*(10/9)^2 := by
  have hh := Rat.mul_nonneg (show 0 ≤ L-r by grind) (show 0 ≤ L-r/81 by grind)
  grind

theorem class_finite (r z : Rat) (hr : 2 ≤ r) (hz : r*z=81/100) :
  alpha4*r-(3/2-w0)/(10/9)+z+1/180 ≤ alpha4*(r-1)-sigma := by
  have hp : 0 < r := by grind
  have hq : r*z ≤ r*(81/200) := by grind
  have hq' := Rat.le_of_mul_le_mul_left hq hp
  unfold alpha4 w0 sigma
  grind

theorem one_core_tail : 3*rootMax < c0+1700/1250+487/500 ∧ 3*rootMax < c0+28*nonunitReserve := by decide +kernel

theorem leaf_tail : 13/25 ≤ 1000/1250+487/500-alphaB-virtualCost ∧
  13/25 ≤ 21*nonunitReserve-alphaB-virtualCost := by decide +kernel

theorem inner_tail : 0 < sigma-virtualCost ∧
  0 ≤ 200/1250+487/500+sigma-2*virtualCost-alphaB ∧
  0 ≤ 14*nonunitReserve+sigma-2*virtualCost-alphaB ∧
  0 ≤ 13*(sigma-virtualCost)-alphaB-virtualCost := by decide +kernel

theorem tree_finish : 3*rootMax < c0+alphaB+sigma+2*(13/25) := by decide +kernel

def oldA : Rat := 47/34
def oldS (b : Nat) : Rat := 3*h b-((oldA-3/2)*(b:Rat)/2+3-oldA)
def deltaA : Rat := 3/2-w0-oldA

theorem low_core : 0 ≤ deltaA ∧ 0 < sigma-deltaA ∧
  0 ≤ 2*oldS 16+sigma-deltaA-alpha4 ∧
  13/25 ≤ 5*oldS 16+3/4-alpha4 ∧
  ([2,3,4] : List Nat).all (fun t => decide (13/25 ≤ (t:Rat)*(oldS 4+2*(13/34))-13/34*(1+(t:Rat)*((t:Rat)-1)/2)-alpha4)) = true := by decide +kernel

#print axioms electrical_floor
#print axioms low_charges
#print axioms middle_charges
#print axioms high_profiles
#print axioms middle_profiles
#print axioms middle_middle
#print axioms uniform_gap
#print axioms incidence_cost
#print axioms nonunit_budget
#print axioms virtual_budget
#print axioms const_bound
#print axioms class_constants
#print axioms class_infty
#print axioms class_length
#print axioms class_finite
#print axioms one_core_tail
#print axioms leaf_tail
#print axioms inner_tail
#print axioms tree_finish
#print axioms low_core
end NBEvenCap18Metric
