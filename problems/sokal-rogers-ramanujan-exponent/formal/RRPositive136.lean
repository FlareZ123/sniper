import Std

namespace RRPositive136
set_option maxRecDepth 100000
set_option maxHeartbeats 5000000

-- Unnormalized nonnegative rational pairs. Positive denominators are explicit
-- in these formulas; subtraction is only used where the left value is larger.
-- Comparisons and equivalence are literal cross-multiplications in Nat.
structure Frac where
  num : Nat
  den : Nat
instance (n : Nat) : OfNat Frac n := ⟨⟨n,1⟩⟩
instance : Add Frac := ⟨fun a b => ⟨a.num*b.den+b.num*a.den,a.den*b.den⟩⟩
instance : Sub Frac := ⟨fun a b => ⟨a.num*b.den-b.num*a.den,a.den*b.den⟩⟩
instance : Mul Frac := ⟨fun a b => ⟨a.num*b.num,a.den*b.den⟩⟩
instance : Div Frac := ⟨fun a b => ⟨a.num*b.den,a.den*b.num⟩⟩
instance : Pow Frac Nat := ⟨fun a k => ⟨a.num^k,a.den^k⟩⟩
instance : LT Frac := ⟨fun a b => a.num*b.den < b.num*a.den⟩
instance : LE Frac := ⟨fun a b => a.num*b.den <= b.num*a.den⟩
instance (a b : Frac) : Decidable (a < b) := inferInstanceAs (Decidable (a.num*b.den < b.num*a.den))
instance (a b : Frac) : Decidable (a <= b) := inferInstanceAs (Decidable (a.num*b.den <= b.num*a.den))
def equiv (a b : Frac) : Prop := a.num*b.den = b.num*a.den
instance (a b : Frac) : Decidable (equiv a b) := inferInstanceAs (Decidable (a.num*b.den = b.num*a.den))
def ofNat (n : Nat) : Frac := ⟨n,1⟩

-- All quantities below are the literal rational formulas in the analytic proof.
def R : Frac := 2/5
def r : Frac := 7/4
def t : Frac := 13/10
def v : Frac := 1/4
def tri (j : Nat) : Nat := j*(j-1)/2
def expo (j : Nat) : Nat := (j-1)*(j-2)/2
def tailRatio (k : Nat) : Frac := t^10 * R^9 * r * (11 : Frac) / ofNat (11-k)
def tailBound (k : Nat) : Frac :=
  (if k = 0 then 1 else 10) * t^(tri 10) * R^(expo 10) * r^(10-k) / (1-tailRatio k)

theorem tailRatio0 : tailRatio 0 < 1 := by decide
theorem tailRatio1 : tailRatio 1 < 1 := by decide
theorem tailBound0 : tailBound 0 < 1/100000 := by decide
theorem tailBound1 : tailBound 1 < 1/100000 := by decide
-- Ratio decreases because t*R < 1.
theorem tailDecay : t*R < 1 := by decide

def smallRatio : Frac := t^3*R^2*v
def smallBound : Frac := v + t^3*R*v^2/(1-smallRatio)
theorem smallRatioLtOne : smallRatio < 1 := by decide
theorem raySmall : smallBound < 1 := by decide
theorem outerSmall : v+v*smallBound < R := by decide
theorem outerPower : (R/v)^2 < 3 := by decide

def anchor : Frac := R + ((List.range 7).map (fun i => R^(expo (i+3))*r^(i+3))).foldl (· + ·) 0 + 1/100000
theorem anchorRouche : anchor < r*r+r := by decide

theorem cutNorm : (21/20 : Frac)^2 + (7/20 : Frac)^2 < (10/9 : Frac)^2 := by decide
theorem tangentLow : equiv ((3/25 : Frac)/(21/20 : Frac)) (4/35) := by decide
theorem tangentHigh : equiv ((7/20 : Frac)/(3/4 : Frac)) (7/15) := by decide
theorem tangentHighLtOne : (7/15 : Frac) < 1 := by decide
theorem sinLowSquared : (4/35 : Frac)^2/(1+(4/35 : Frac)^2) > 1/100 := by decide
theorem sinDoubleLow : 2*(4/35 : Frac)/(1+(4/35 : Frac)^2) > 1/10 := by decide
theorem wLow : equiv ((9/25 : Frac)/(10/9 : Frac)) (81/250) := by decide
theorem mass : (73/200-9/25 : Frac)*(81/250 : Frac)^2/(10*4*(73/200 : Frac)) > 1/30000 := by decide
theorem cutoff : (80 : Nat)^125 > 90000*73^125 := by decide
theorem cutoffGrowth : (80 : Nat) > 73 := by decide

-- Exact b=2-p* endpoint enclosures; b satisfies b²+5b=6q/(1+q+q²).
def bValue (n d : Nat) : Frac := ofNat n / ofNat d
def cValue (n d : Nat) : Frac :=
  let q : Frac := ofNat n / ofNat d
  6*q/(1+q+q^2)
def bPoly (n d : Nat) : Frac := (bValue n d)^2+5*bValue n d

theorem slab0 : bPoly 0 1000 <= cValue 0 100 ∧ cValue 5 100 <= bPoly 57 1000 := by decide
theorem slab1 : bPoly 56 1000 <= cValue 5 100 ∧ cValue 10 100 <= bPoly 106 1000 := by decide
theorem slab2 : bPoly 105 1000 <= cValue 10 100 ∧ cValue 15 100 <= bPoly 150 1000 := by decide
theorem slab3 : bPoly 149 1000 <= cValue 15 100 ∧ cValue 20 100 <= bPoly 187 1000 := by decide
theorem slab4 : bPoly 186 1000 <= cValue 20 100 ∧ cValue 25 100 <= bPoly 219 1000 := by decide
theorem slab5 : bPoly 218 1000 <= cValue 250 1000 ∧ cValue 275 1000 <= bPoly 234 1000 := by decide
theorem slab6 : bPoly 233 1000 <= cValue 275 1000 ∧ cValue 290 1000 <= bPoly 242 1000 := by decide
theorem slab7 : bPoly 241 1000 <= cValue 290 1000 ∧ cValue 300 1000 <= bPoly 247 1000 := by decide

-- Universal denominator compatibility for every convolution index.
theorem floorCarry (a b c : Nat) (hc : 0<c) :
  (a+b)/c = a/c+b/c ∨ (a+b)/c = a/c+b/c+1 := by
  rw [Nat.add_div hc]
  split <;> simp

theorem rootDenominator (n t d : Nat) (ht : t<=n) (hd : 0<d) (hdt : d<=t) :
  (n-t)/d+1 <= n/d := by
  have h : n = (n-t)+t := by omega
  have h1 : 1 <= t/d := (Nat.le_div_iff_mul_le hd).2 (by simpa using hdt)
  have h2 := Nat.div_add_div_le_add_div (x:=n-t) (y:=t) (z:=d)
  rw [← h] at h2
  omega

-- Coefficient-packing majorant: 26 times the geometric sum with ratio 1/32
-- is <1, giving the induction bound 512^n for the reduced power recurrence.
theorem powerMajorant : (26 : Frac)*(1/32)/(1-1/32) < 1 := by decide

#print axioms tailRatio0
#print axioms tailRatio1
#print axioms tailBound0
#print axioms tailBound1
#print axioms tailDecay
#print axioms smallRatioLtOne
#print axioms raySmall
#print axioms outerSmall
#print axioms outerPower
#print axioms anchorRouche
#print axioms cutNorm
#print axioms tangentLow
#print axioms tangentHigh
#print axioms tangentHighLtOne
#print axioms sinLowSquared
#print axioms sinDoubleLow
#print axioms wLow
#print axioms mass
#print axioms cutoff
#print axioms cutoffGrowth
#print axioms slab0
#print axioms slab1
#print axioms slab2
#print axioms slab3
#print axioms slab4
#print axioms slab5
#print axioms slab6
#print axioms slab7
#print axioms floorCarry
#print axioms rootDenominator
#print axioms powerMajorant
end RRPositive136
