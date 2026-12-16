import Lean
open Lean.Grind

namespace FoxSmall5

def H : Rat := 1/2
def fact (n : Nat) : Nat := (List.range (n+1)).foldl (fun a j => a*(max 1 j)) 1
def expLower (x : Rat) (n : Nat) : Rat := (List.range (n+1)).foldl (fun a j => a+x^j/(fact j : Nat)) 0
def expUpper (x : Rat) (n : Nat) : Rat := expLower x n+x^(n+1)/(fact (n+1) : Nat)/(1-x/(n+2 : Nat))
def aLow (v : Rat) : Rat := (List.range 40).foldl (fun s j => s + v^j/(j+2 : Nat)) 0
def aHigh (v : Rat) : Rat := aLow v + v^40/(42*(1-v))
def xlo (i : Nat) : Rat := (i : Rat)/200
def xhi (i : Nat) : Rat := ((i+1 : Nat) : Rat)/200
def ellUpper (i : Nat) : Rat :=
  let l := (xlo i)^2
  let r := (xhi i)^2
  let al := aLow l
  let ah := aHigh r
  let z := l*al/(2+l*al)
  max 0 (1+(1-H)*r*ah-3*al/(2+r*ah)*((List.range 10).foldl (fun s j => s+z^(2*j)/(2*j+1 : Nat)) 0))
def densityUpper (i : Nat) : Rat :=
  let e := ellUpper i
  if e <= H then
    e/expLower ((H-e)*(xlo i)^2) 3
  else
    e*expUpper ((e-H)*(xhi i)^2) 8
def densityCaps : List Nat := [251,251,251,251,251,251,251,251,250,250,250,250,250,250,250,250,250,250,250,250,250,250,249,249,249,249,249,249,249,249,248,248,248,248,248,247,247,247,247,247,246,246,246,246,245,245,245,245,244,244,244,244,243,243,243,242,242,242,241,241,241,240,240,240,239,239,238,238,238,237,237,236,236,236,235,235,234,234,233,233,232,232,231,231,230,230,229,229,228,228,227,227,226,226,225,225,224,223,223,222,222,221,221,220,219,219,218,217,217,216,215,215,214,213,213,212,211,211,210,209,209,208,207,207,206,205,204,204,203,202,201,201,200,199,199,198,197,196,196,195,194,193,193,192,191,190,190,189,188,187,187,186,185,185,184,183,183,182,182,181,180,180,179,179,179,178,178,178,178,177,177,177,178,178,178,179,180,181,182,183,185,187,190,193,197,202,207,215,223,235,250,270,298,339,406,524]

def densityOK (i : Nat) : Bool := decide (0 <= ellUpper i ∧ ellUpper i < 1 ∧ densityUpper i <= (densityCaps[i]! : Rat)/1000)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem densityCells : (List.range 196).all densityOK = true := by decide +kernel

theorem densitySum : densityCaps.length = 196 ∧ densityCaps.sum = 43934 ∧
  (8/5 : Rat)*(densityCaps.sum : Rat)/200000+(203/1000)/((5/4)*H*(16/5)*(89/50)) < 41/100 := by decide +kernel

theorem tailConstants : (157/50 : Rat)*H > (5/4)^2 ∧
  expUpper (16/5) 20 * (1-(98/100)^2) < 1 ∧
  expLower (8/5) 8 > 1000/203 ∧ (89/50 : Rat)^2 < 16/5 := by decide +kernel

def logLower (x : Rat) (n : Nat) : Rat :=
  let t := (x-1)/(x+1)
  2*((List.range n).foldl (fun a j => a+t^(2*j+1)/(2*j+1 : Nat)) 0)
def logUpper (x : Rat) (n : Nat) : Rat :=
  let t := (x-1)/(x+1)
  logLower x n+2*t^(2*n+1)/((2*n+1 : Nat)*(1-t*t))
def harmonic (n : Nat) : Rat := (List.range n).foldl (fun a j => a+1/(j+1 : Nat)) 0

theorem stirlingBound : harmonic 30-logLower 30 80 < 3/5 ∧
  logUpper 2 12 < 694/1000 ∧ logLower 3 12 > 1098/1000 ∧
  (3/5 : Rat)/6-(157/50)^2/12*(1/9-1/36)+(5/12)*(1/27-1/216)+(2/3)*(694/1000)-(1/6)*(1098/1000)-1/6 < 4/25 ∧
  (4/25 : Rat)+1/36 < 19/100 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem kernelMassConstants : expUpper (11/100) 10 < 1117/1000 ∧
  (99/70 : Rat)^2 > 2 ∧ (1117/1000 : Rat)*(99/70)-1 < 58/100 ∧
  expUpper (3/10) 10 - 1 < 7/20 ∧ (12/13 : Rat)^2 < (2+141/100)/4 ∧
  (141/100 : Rat)^2 < 2 := by decide +kernel

-- a >= 1/2, b <= a and 2 <= k <= 3.
theorem massRatio (a b k : Rat) (ha : 1/2 <= a) (hb : b <= a) (hk : 2 <= k) :
  a+b+k-1 <= 2*a*k := by
  have h := Rat.mul_nonneg (show 0 <= 2*a-1 by grind) (show 0 <= k-1 by grind)
  grind

def signOK (i : Nat) (b0 eps : Rat) : Bool :=
  let lo : Rat := 2+(i : Rat)/80
  let hi : Rat := 2+((i+1 : Nat) : Rat)/80
  let p := (43/10 : Rat)*(lo-2)/lo
  let l := 1/expLower p 8
  let t : Rat := 58/100
  let t1 : Rat := 7/20
  let s := t1+(t-t1)*l
  let c := (hi-2)*l/2
  let v4 := 1+12*b0*p/hi+(6*b0*(7/8)*(157/50)/hi)^2
  let z := (1+s)*eps+(1+t)*c
  decide (0 <= s ∧ s < 12/13 ∧ 0 <= z ∧ (12/13-s)^4*v4 > z^4)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem allSignCells : (List.range 80).all (fun i => signOK i 0 (1/8) && signOK i (1/5) (6/25) && signOK i (6/13) (41/100)) = true := by decide +kernel

#print axioms densityCells
#print axioms densitySum
#print axioms tailConstants
#print axioms stirlingBound
#print axioms kernelMassConstants
#print axioms massRatio
#print axioms allSignCells
end FoxSmall5
