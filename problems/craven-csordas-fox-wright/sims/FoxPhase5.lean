import Lean
open Lean.Grind

namespace FoxPhase5

-- Fractional measure TV bound: H >= 13/18. 98 cells x=i/100.
def H : Rat := 13/18
def aLow (v : Rat) : Rat := (List.range 20).foldl (fun s j => s + v^j/(j+2 : Nat)) 0
def aHigh (v : Rat) : Rat := aLow v + v^20/(22*(1-v))
def xlo (i : Nat) : Rat := (i : Rat)/100
def xhi (i : Nat) : Rat := ((i+1 : Nat) : Rat)/100
def ellUpper (i : Nat) : Rat :=
  let l := (xlo i)^2
  let r := (xhi i)^2
  let al := aLow l
  let ah := aHigh r
  let z := l*al/(2+l*al)
  max 0 (1+(1-H)*r*ah-3*al/(2+r*ah)*((List.range 6).foldl (fun s j => s+z^(2*j)/(2*j+1 : Nat)) 0))
def densityUpper (i : Nat) : Rat :=
  let e := ellUpper i
  let y := (H-e)*(xlo i)^2
  e/(1+y+y^2/2+y^3/6)
def densityCaps : List Nat := [251,251,251,250,250,250,250,250,249,249,248,248,247,246,246,245,244,243,242,241,240,239,238,237,235,234,233,231,230,228,226,225,223,221,219,217,215,213,211,209,206,204,202,199,197,194,191,189,186,183,180,177,174,171,168,165,161,158,155,151,147,144,140,136,133,129,125,121,116,112,108,104,99,95,90,85,81,76,71,66,61,56,51,46,41,35,30,25,20,16,12,8,7,7,13,30,71,197]

def densityOK (i : Nat) : Bool := decide (0 <= ellUpper i ∧ ellUpper i <= H ∧ densityUpper i <= (densityCaps[i]! : Rat)/1000)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem densityCells : (List.range 98).all densityOK = true := by decide +kernel

theorem densitySum : densityCaps.length = 98 ∧ densityCaps.sum = 15990 ∧
  (4/3 : Rat)*(densityCaps.sum : Rat)/100000 + (1/8)/((3/2)*H*(51/10)) < 6/25 := by decide +kernel

-- Tail at v=(98/100)^2: -log(1-v)>3, and sqrt(pi H)>3/2.
def fact (n : Nat) : Nat := (List.range n).foldl (fun a j => a*(j+1)) 1
def expLower (x : Rat) (n : Nat) : Rat := (List.range (n+1)).foldl (fun s j => s+x^j/(fact j : Nat)) 0

theorem tailConstants : (157/50 : Rat)*H > (3/2)^2 ∧
  (11/4 : Rat)^3*(1-(98/100)^2) < 1 ∧
  expLower (3*H) 6 > 8 ∧ (17/10 : Rat)^2 < 3 := by decide +kernel

def logUpper (k : Rat) : Rat :=
  let t := (k-1)/(k+1)
  2*((List.range 12).foldl (fun s j => s+t^(2*j+1)/(2*j+1 : Nat)) 0 + t^25/(25*(1-t*t)))
def expUpper (x : Rat) : Rat := expLower x 10 + 2*x^11/(fact 11 : Nat)
def iUpper (k : Rat) : Rat :=
  let w := 1/k
  (1/2+w)*logUpper k-1+w-(23/40)*w+(5/6)*w^2-(7/18)*w^3+(9/32)*w^4

def signOK (i : Nat) : Bool :=
  let lo : Rat := 2+(i : Rat)/40
  let hi : Rat := 2+((i+1 : Nat) : Rat)/40
  let p := (43/10 : Rat)*(lo-2)/lo
  let l := 1/expLower p 8
  let t := (1117/1000 : Rat)*(99/70+5/14*(hi-2))-1
  let iu := iUpper hi
  let t1 := (1117/1000 : Rat)*expUpper iu-1
  let s := t1+(t-t1)*l
  let c := (hi-2)*l/2
  decide (0 <= iu ∧ iu <= 1/2 ∧ 0 <= t1 ∧ t1 <= t ∧ 0 <= s ∧ s < 23/25 ∧
    (23/25-s)*4/3-(1+s)*6/25-(1+t)*c > 0)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem allSignCells : (List.range 40).all signOK = true := by decide +kernel

theorem phaseConstants : (23/25 : Rat)^2 < (2+7/5)/4 ∧
  (7/5 : Rat)^2 < 2 ∧ (7/16 : Rat)*(157/50)^2 > 43/10 ∧
  expUpper (11/100) < 1117/1000 := by decide +kernel

-- V^4 >= 1 + [A+B(k-2)]/k^2, lower bound > (4/3)^4.
def A : Rat := ((6/5 : Rat)*(7/8)*(157/50))^2
def B : Rat := (12/5 : Rat)*(43/10)
def vMargin (k : Rat) : Rat := A+B*(k-2)-((4/3 : Rat)^4-1)*k^2

theorem vEndpoints : 0 < vMargin 2 ∧ 0 < vMargin 3 := by decide +kernel

theorem vConcavity (k : Rat) (h1 : 2 <= k) (h2 : k <= 3) : 0 < vMargin k := by
  have h : 0 <= (k-2)*(3-k) := Rat.mul_nonneg (by grind) (by grind)
  have he : vMargin k = (3-k)*vMargin 2+(k-2)*vMargin 3+((4/3 : Rat)^4-1)*(k-2)*(3-k) := by unfold vMargin; grind
  have hp := Rat.mul_nonneg (show 0 <= ((4/3 : Rat)^4-1) by decide +kernel) h
  have hE := vEndpoints
  by_cases hk : k = 2
  · simpa [hk] using hE.1
  · have hleft := Rat.mul_nonneg (show 0 <= 3-k by grind) (show 0 <= vMargin 2 by grind)
    have hright := Rat.mul_pos (show 0 < k-2 by grind) hE.2
    grind

-- The fractional scale and amplitude bounds for 1/5 <= b <= 6/13.
theorem scale (k b : Rat) (hk : 2 <= k) (hb : 1/5 <= b) (hb' : b <= 6/13) :
  0 < b ∧ 13/18 * (6*b) <= k ∧ k <= (5*k/6)*(6*b) := by
  have h : 0 <= k*(b-1/5) := Rat.mul_nonneg (by grind) (by grind)
  grind

#print axioms densityCells
#print axioms densitySum
#print axioms tailConstants
#print axioms allSignCells
#print axioms phaseConstants
#print axioms vEndpoints
#print axioms vConcavity
#print axioms scale
end FoxPhase5
