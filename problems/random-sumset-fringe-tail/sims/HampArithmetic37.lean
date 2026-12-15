import Std

namespace HampArithmetic37

-- I l counts unconstrained independent sets of a path with l sites.
def fibStep : Nat × Nat → Nat × Nat := fun (a,b) => (b,a+b)
def ind (l : Nat) : Nat := ((List.range l).foldl (fun p _ => fibStep p) (1,2)).1

-- Residue paths have lengths floor(n/d) and floor(n/d)+1.
def unanchored (n d : Nat) : Nat :=
  let l := n/d; let r := n%d
  ind l ^ (d-r) * ind (l+1) ^ r

-- When endpoints lie in the same path, it has both ends forced;
-- otherwise two distinct paths each have one endpoint forced.
def anchored (n d : Nat) : Nat :=
  let l := n/d; let r := n%d
  if d=1 then if n=2 then 0 else ind (n-4)
  else if r=0 then ind l ^ (d-2) * ind (l-2)^2
  else if r=1 then
    (if l+1=2 then 0 else ind (l+1-4)) * ind l ^ (d-1)
  else ind l ^ (d-r) * ind (l+1) ^ (r-2) * ind (l-1)^2

-- Independent formula by direct individual path enumeration.
def onePath (n d a : Nat) (force : Bool) : Nat :=
  let l := (n-1-a)/d+1
  let f := if force then (if a=0 then 1 else 0)+(if a=(n-1)%d then 1 else 0) else 0
  if f=2 && l=2 then 0 else ind (l-2*f)
def productPaths (n d : Nat) (force : Bool) : Nat :=
  ((List.range d).map (fun a => onePath n d a force)).foldl (·*·) 1

def formulaOK (n : Nat) : Bool :=
  (List.range (n-1)).all fun i =>
  let d := i+1
  anchored n d == productPaths n d true && unanchored n d == productPaths n d false

-- Scaled sums: eps_A(n,23)*2^(n-2) and eps(n,floor(n/2))*2^n.
def aSum (n : Nat) : Nat := ((List.range (n-24)).map (fun d => anchored n (d+1))).sum
def bSum (n : Nat) : Nat := ((List.range (n-n/2-1)).map (fun d => unanchored n (d+1))).sum

def G0 : Nat := 8592305829704
def G1 : Nat := 4442759682300
def G2 : Nat := 2367846591103

-- Positivity of Harris lower bound, after multiplying by 16*2^44*2^(n-2).
def harris (n : Nat) : Bool :=
  decide ((4*G2-G0)*2^(n-2) > 4*(G0+G1+G2)*aSum n + 8*(G0+G1)*aSum (n-1) + 12*G0*aSum (n-2))

-- err(n)*2^(n+2), exactly.
def eNum (n : Nat) : Nat := 4*bSum n + 4*3^(n/2+1)*2^(n-2*(n/2))
def errOK (n : Nat) : Bool :=
  decide (200000*eNum n < 2895*2^(n+2)) &&
  decide (18713*2^(n+2) > 100000*(eNum n+4))

def checkAt (n : Nat) : Bool := harris n && errOK n

-- Sharper uniform tail for n>=60: all central residue paths have >=2 sites.
-- q=(3/4), r=(5/6), r^2/q=25/27; sum the geometric series.
-- e_A(m,23) <= (27/2)*q^floor(m/2)+q^22 for m>=58.
-- E(n) <= (33/2)*q^floor(n/2) for n>=60.
def Aden : Nat := 2*4^29
def Anum : Nat := 27*3^29 + 2*3^22*4^7
def Eden : Nat := 2*4^30
def Enum : Nat := 33*3^30

theorem tailBounds : (4*G2-G0)*Aden > (4*(G0+G1+G2)+4*(G0+G1)+3*G0)*Anum ∧
    200000*Enum < 2895*Eden ∧
    18713*Eden*2^60 > 100000*(Enum*2^60+Eden) := by decide

-- (5/6)^2 >= (5/6)/2 + 1/4; (5/6)^2/(3/4)=25/27.
theorem pathRatio : 25*4 ≥ 5*12+36 ∧ 5*24 = 8*15 ∧ 25*4*27 = 36*3*25 := by decide

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem formulaSmall : (List.range 15).all (fun n => formulaOK (n+2)) = true := by decide

theorem block48 : (List.range 12).all (fun i => checkAt (48+i)) = true := by decide

#print axioms tailBounds
#print axioms pathRatio
#print axioms formulaSmall
#print axioms block48
end HampArithmetic37
