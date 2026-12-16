import Std
namespace RRJet136
set_option maxRecDepth 100000
set_option maxHeartbeats 10000000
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
def F (n : Nat) : Frac := ⟨n,1⟩
def t : Frac := 31/20
def qmax : Frac := 11/20
def R0 : Frac := 403/1000
def r0 : Frac := 7/4
def R : Frac := 23/50
def Rtail : Frac := 461/1000
def r : Frac := 5/2
def qint (q : Frac) (j : Nat) : Frac := ((List.range j).map (fun i => q^i)).foldl (· + ·) 0
def cn (n : Nat) : Frac := ((List.range (n-2)).map (fun i => t^(i+2)/qint qmax (i+3))).foldl (· * ·) 1
def ratioTail (n k : Nat) (R U : Frac) : Frac := t^n*R^(n-1)*U*F (n+1)/F (n+1-k)
def tailBound (n k : Nat) (R U : Frac) (c : Frac) : Frac := (if k=0 then 1 else F n)*c*R^((n-1)*(n-2)/2)*U^(n-k)/(1-ratioTail n k R U)
theorem c12Bound : cn 12 < 1185000000 := by decide
theorem c18Bound : cn 18 < 356400000000000000000000 := by decide
theorem ratio12zero : ratioTail 12 0 R0 r0 < 1 := by decide
theorem ratio12one : ratioTail 12 1 R0 r0 < 1 := by decide
theorem tail12zero : tailBound 12 0 R0 r0 1185000000 < 1/100000000 := by decide
theorem tail12one : tailBound 12 1 R0 r0 1185000000 < 1/100000000 := by decide
theorem ratio18zero : ratioTail 18 0 Rtail r < 1 := by decide
theorem ratio18one : ratioTail 18 1 Rtail r < 1 := by decide
theorem tail18zero : tailBound 18 0 Rtail r 356400000000000000000000 < 1/1000000000 := by decide
theorem tail18one : tailBound 18 1 Rtail r 356400000000000000000000 < 1/1000000000 := by decide
theorem tailDecay : t*Rtail < 1 := by decide
def ratio (a : Frac) : Frac := t^3*R^2*a
def small (a : Frac) : Frac := a + (13/10 : Frac)*R*a^2/(1-ratio a)
theorem rayRatio : ratio (1/4) < 1 := by decide
theorem raySmall : small (1/4) < 1 := by decide
theorem outerRatio : ratio (8/25) < 1 := by decide
theorem outerSmall : 8/25+(8/25 : Frac)*small (8/25) < R := by decide
theorem outerPower : (R/(8/25))^2 < 3 := by decide
theorem c3Upper : t^2/qint qmax 3 < 13/10 := by decide
theorem sinOne : (1/10 : Frac)/(5/2) > 3/100 := by decide
theorem sinTwo : (2*(1/10 : Frac))/(5/2)^2 > 3/100 := by decide
def s (j : Nat) : Frac := 402/1000+F j/400
def mass (j : Nat) : Frac := (1/400 : Frac)*((402/1000 : Frac)/(5/2))^2*(3/100)/(4*(412/1000 : Frac))*(R/s j)^110
theorem tailCutoff : 3 < mass 1+mass 2+mass 3+mass 4 := by decide
theorem cutoffGrowth : (412/1000 : Frac) < R := by decide
theorem minIm : (1/10 : Frac) < (1885523706413 : Frac)/17592186044416 := by decide
theorem minRe : (1 : Frac) < (23442717585613 : Frac)/17592186044416 := by decide
theorem maxNorm : (39760839305463 : Frac)/17592186044416 < 5/2 := by decide
#print axioms c12Bound
#print axioms c18Bound
#print axioms ratio12zero
#print axioms ratio12one
#print axioms tail12zero
#print axioms tail12one
#print axioms ratio18zero
#print axioms ratio18one
#print axioms tail18zero
#print axioms tail18one
#print axioms tailDecay
#print axioms rayRatio
#print axioms raySmall
#print axioms outerRatio
#print axioms outerSmall
#print axioms outerPower
#print axioms c3Upper
#print axioms sinOne
#print axioms sinTwo
#print axioms tailCutoff
#print axioms cutoffGrowth
#print axioms minIm
#print axioms minRe
#print axioms maxNorm
end RRJet136
