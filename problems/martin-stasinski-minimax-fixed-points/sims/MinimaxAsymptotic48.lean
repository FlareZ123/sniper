import Std

/-! Exact certificate for symmetric algebraic involution, constant 203/100.
Analytic bridges in manuscript; degree 490 checked by compiled evaluation,
degree 40 and arithmetic by kernel. -/
namespace MinimaxAsymptotic48

def schurStep (q : List Int) : List Int :=
  let a := q.head!
  let b := q.getLast!
  ((q.zip q.reverse).map (fun (x,y) => b*x-a*y)).drop 1

def row0 : List Int := [9529569,26227152,90627264,91392000,64000000]
def row1 : List Int := [807611357952000,4936506130430784,5599154545342512,4005187314674239]
def row2 : List Int := [15249690926665811115474841949376,18438884338370856911805963580368,15389289320134368101628386229121]
def row3 : List Int := [338511812736911461409328,562488302080814804221087]

def proportional (p q : List Int) : Bool :=
  p.length == q.length && (p.zip q).all (fun (x,y) => x*q.getLast! == y*p.getLast!)

def endpointStrict (p : List Int) : Bool := p.head!.natAbs < p.getLast!.natAbs

theorem schur_certificate :
    endpointStrict row0 = true ∧ endpointStrict row1 = true ∧
    endpointStrict row2 = true ∧ endpointStrict row3 = true ∧
    proportional (schurStep row0) row1 = true ∧
    proportional (schurStep row1) row2 = true ∧
    proportional (schurStep row2) row3 = true ∧
    (schurStep row3).length = 1 ∧ (schurStep row3).head! ≠ 0 := by decide

structure State where
  m : Array Int
  s : Array Int
  l : Array Int
  deriving Inhabited

def initial : State := ⟨#[1],#[1],#[0]⟩

def dot (a b : Array Int) (n lo hi : Nat) : Int :=
  (List.range (hi-lo)).foldl (fun acc j =>
    let i := lo+j
    acc+a[i]! * b[n-i]!) 0

def step (st : State) (n : Nat) : State := Id.run do
  let mn := -(if n=1 then 100 else 0) - 138*st.m[n-1]! + 35*st.s[n-1]! +
    (if n>=2 then 3500*st.m[n-2]! + 3300*st.s[n-2]! else 0)
  let m := st.m.push mn
  let sn := dot m m n 0 (n+1)
  let ln := -(Int.ofNat n)*mn - dot st.l m n 1 n
  return ⟨m,st.s.push sn,st.l.push ln⟩

def build (n : Nat) : State := (List.range n).foldl (fun st k => step st (k+1)) initial

def positiveThrough (n : Nat) : Bool :=
  let st := build n
  (List.range n).all (fun k => st.l[k+1]! > 0)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_positive : positiveThrough 40 = true := by decide

def R : Rat := 26/25
def R0 : Rat := 21/20
def c : Rat := 138/100
def d : Rat := -35/100
def e : Rat := -33/100

def Alo : Rat := R*(-d+e*R)
def Ahi : Rat := R*(-d-e*R)
def Bhi : Rat := 1+c*R-d*R^2
def Dhi : Rat := Bhi^2+4*Ahi*(1+R)
def Slo : Rat := (1-R/R0)^2
def Wlo : Rat := 2*Alo*(R-1)/(Bhi+5)
def Dprimehi : Rat := 34/25 + 2*(3211/2500)*R + 3*(177/500)*R^2 + 4*(49/400)*R^3
def Bprimehi : Rat := c-2*d*R
def Wprimehi : Rat := (Bprimehi+Dprimehi/(2*Slo))/2
def C : Rat := Wprimehi/Wlo

theorem analytic_arithmetic :
    1<R ∧ R<R0 ∧ R0<d/e ∧ 0<Alo ∧ Dhi<25 ∧ 0<Slo ∧ 0<Wlo ∧
    C=12055021813469/55250 ∧ C < R^490 ∧ 0 < 1+c+3*d+2*e ∧
    1+c+d=203/100 := by
  unfold C Wprimehi Dprimehi Bprimehi Wlo Slo Dhi Bhi Ahi Alo R R0 c d e
  decide +kernel

#eval positiveThrough 490
#print axioms schur_certificate
#print axioms finite_positive
#print axioms analytic_arithmetic
end MinimaxAsymptotic48
