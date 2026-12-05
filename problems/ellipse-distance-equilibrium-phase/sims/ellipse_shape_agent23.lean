import Std

/-! Independent finite rational certificate, K=12, J=20, M=8.
    Analytic transfer to the infinite ellipse system is given in the report.
    No floating point input enters the checker. -/
namespace EllipseShape23
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def kMax : Nat := 12
def jMax : Nat := 20
def mMax : Nat := 8
def r : Rat := 1/3
def rho : Rat := 7/10
def u : Rat := r/rho
def v : Rat := r*rho
def delta : Rat := 2/5

def sumR (n : Nat) (f : Nat → Rat) : Rat := (List.range n).foldl (fun s i => s + f i) 0
def dif (i j : Nat) : Nat := max i j - min i j
def alpha (i j : Nat) : Rat := (16*(i:Rat)^2-1)/(4*((i+j:Nat):Rat)^2-1)
def beta (i j : Nat) : Rat := (16*(i:Rat)^2-1)/(4*((dif i j:Nat):Rat)^2-1)
def gamma (i : Nat) : Rat := (16*(i:Rat)^2-1)/(4*(i:Rat)^2-1)
def weight (i j : Nat) : Rat := rho^j/rho^i

def bs : Array Rat := Id.run do
  let mut b : Array Rat := #[0, 1/2]
  for n in [1:65] do
    b := b.push (b[n]! * (2*(n:Rat)-1)/(2*(n:Rat)+2))
  return b

def b (n : Nat) : Rat := bs[n]!
def hn : Array (Array Int) := #[#[0,0,0,0,0,0,0,0,0,0,0,0,0],
#[0,83333333333333333333,0,-18630952380952380952,0,5087583266669098533,0,-1354984271577775028,0,342417513615383448,0,-85628449779969774,0],
#[0,0,30833333333333333333,0,-1737885913811839738,0,-407786147480020208,0,-10051206074622629,0,35005163132940446,0,-7190308389880000],
#[0,0,0,10995737801293356849,0,-666128680087993237,0,136550556240144732,0,-79955844058562699,0,17625901787118993,0],
#[0,0,0,0,3852217526986045505,0,-241601318911391457,0,48734673961452040,0,-15858728143116128,0,2841384521615338],
#[0,0,0,0,0,1335587891676762410,0,-85425558300844159,0,17047104387668520,0,-5589432527618342,0],
#[0,0,0,0,0,0,459903526613978325,0,-29780470933346545,0,5897885944885798,0,-1944420427502050],
#[0,0,0,0,0,0,0,157604066835280289,0,-10290425398235065,0,2026628256715946,0],
#[0,0,0,0,0,0,0,0,53816192821529324,0,-3534531300583221,0,693157301499252],
#[0,0,0,0,0,0,0,0,0,18325604653767724,0,-1208816815092992,0],
#[0,0,0,0,0,0,0,0,0,0,6226580204508769,0,-412083895696824],
#[0,0,0,0,0,0,0,0,0,0,0,2111856529567292,0],
#[0,0,0,0,0,0,0,0,0,0,0,0,715212538832292]]
def h (i d : Nat) : Rat := (hn[i]![d]! : Rat)/(10^20 : Rat)
def H (i : Nat) : Rat := sumR (kMax+1) (h i)
def V (i : Nat) : Rat := sumR (kMax+1) (fun d => (h i d).abs)

def qcoeff (k d : Nat) : Rat :=
  if d = k then (if k = 0 then 1 else -b k*r^k)
  else if k < d && (d-k)%2 == 0 && (d-k)/2 <= mMax then
    b ((d-k)/2)*b ((d-k)/2+k)*r^d
  else 0

def qtab : Array (Array Rat) := Array.ofFn (n := jMax+kMax+1) (fun k =>
  Array.ofFn (n := jMax+2*kMax+2*mMax+1) (fun d => qcoeff k.val d.val))
def err (k : Nat) : Rat := r^(2*mMax+2+k)/(4*(1-r*r))
def qprod (Q : Array (Array Rat)) (k j d : Nat) : Rat :=
  sumR (min kMax d + 1) (fun e => h j e * Q[k]![d-e]!)
def resCoeff (Q : Array (Array Rat)) (i d : Nat) : Rat :=
  -gamma i * Q[i]![d]! - sumR kMax (fun j0 => let j := j0+1
    alpha i j * qprod Q (dif i j) j d + beta i j * qprod Q (i+j) j d)
def rowResidual (Q : Array (Array Rat)) (i : Nat) : Rat :=
  let errSum := (gamma i).abs * err i + sumR kMax (fun j0 => let j := j0+1
    V j * ((alpha i j).abs*err (dif i j) + (beta i j).abs*err (i+j)))
  (sumR (jMax+2*kMax+2*mMax+1) (fun d => (resCoeff Q i d).abs)+errSum)/rho^i

def a0 : Rat := 5/2 + 2*sumR kMax (fun j0 => let j := j0+1; V j / r^j)
def b0 : Rat := 8/3 * sumR kMax (fun j0 => let j := j0+1; V j * r^j)
def residualTail : Rat := u^(jMax+1)*(a0 + b0*((jMax+1:Nat):Rat)^2)

def rowSum (i : Nat) : Rat :=
  sumR 32 (fun j0 => let j := j0+1
    if i = j then 0 else (alpha i j*b (dif i j)*r^(dif i j) + beta i j*b (i+j)*r^(i+j))*weight i j)
  + 2*v^(33-i)/(1-v) + 8/3*(i:Rat)^2*u^i*v^33/(1-v)
def largeRow : Rat :=
  4/3*sumR 4 (fun k0 => let k := k0+1; b k*(u^k+v^k))
    + 1/2*(u^5/(1-u)+v^5/(1-v)) + 2/3*(16:Rat)^2*u^16*v/(1-v)

def choose (n k : Nat) : Nat :=
  if k > n then 0 else ((List.range k).foldl (fun a l => a*(n-l)) 1) / ((List.range k).foldl (fun a l => a*(l+1)) 1)
def sign (n : Nat) : Rat := if n%2=0 then 1 else -1
def tc (i l : Nat) : Rat :=
  sumR (i+1) (fun k => if k > l then 0 else sign (i-k) * (choose (2*i) (2*k) : Rat) * (choose (kMax-i) (l-k) : Rat))/(choose kMax l : Rat)
def tcd (i l : Nat) : Rat := (kMax:Rat)/2*(tc i (l+1)-tc i l)
def Pcoeff (l k : Nat) : Rat :=
  2*sumR (k+1) (fun d => (choose k d : Rat)/(choose (kMax-1) d : Rat)*sumR kMax (fun i0 => let i := i0+1; h i (d+1)*tcd i l))
def minorProposal : Rat := 1+2*sumR kMax (fun i0 => let i := i0+1; sign i*H i)

theorem support : (List.range kMax).all (fun i0 => (List.range (i0+1)).all (fun d => hn[i0+1]![d]! == 0)) = true := by decide +kernel

theorem row_margin_finite : (List.range 15).all (fun i => decide (rowSum (i+1) < 3/5)) = true := by native_decide

theorem row_margin_large : largeRow < 3/5 ∧ (17/16:Rat)^2*u < 1 := by decide +kernel

theorem residual_finite : (let Q := qtab; (List.range jMax).all (fun i => decide (rowResidual Q (i+1) < 1/3000))) = true := by native_decide

theorem residual_tail : residualTail < 1/3000 ∧ ((jMax+2:Nat):Rat)^2*u < ((jMax+1:Nat):Rat)^2 := by decide +kernel

theorem bernstein_positive : (List.range kMax).all (fun l => (List.range kMax).all (fun k => decide (Pcoeff l k > 1/5))) = true := by native_decide

theorem derivative_transfer : 1/5 - 2*rho*(1+rho)/(1-rho)^3/delta/3000 > (1/8:Rat) := by decide +kernel

theorem minor_transfer : minorProposal - 2*rho/(1-rho)/delta/3000 > (1/25:Rat) := by decide +kernel

#print axioms support
#print axioms row_margin_finite
#print axioms row_margin_large
#print axioms residual_finite
#print axioms residual_tail
#print axioms bernstein_positive
#print axioms derivative_transfer
#print axioms minor_transfer
end EllipseShape23
