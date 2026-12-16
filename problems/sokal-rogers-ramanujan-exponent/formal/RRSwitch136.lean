import Std
namespace RRSwitch136
set_option maxRecDepth 100000
set_option maxHeartbeats 10000000
-- Nonnegative rational pairs; all denominators in the formulas are positive.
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
def R : Frac := 81/200
def r : Frac := 7/4
def t : Frac := 7/5
def qmax : Frac := 2/5
def v : Frac := 29/100
def e (j : Nat) : Nat := (j-1)*(j-2)/2
def qint (q : Frac) (j : Nat) : Frac := ((List.range j).map (fun i => q^i)).foldl (· + ·) 0
def c10 : Frac := ((List.range 8).map (fun i => t^(i+2)/qint qmax (i+3))).foldl (· * ·) 1
def tailRatio (k : Nat) : Frac := t^10*R^9*r*11/F (11-k)
def tailBound (k : Nat) : Frac := (if k=0 then 1 else 10)*51000*R^36*r^(10-k)/(1-tailRatio k)
theorem c10Bound : c10 < 51000 := by decide
theorem tailRatio0 : tailRatio 0 < 1 := by decide
theorem tailRatio1 : tailRatio 1 < 1 := by decide
theorem tailBound0 : tailBound 0 < 1/100000 := by decide
theorem tailBound1 : tailBound 1 < 1/100000 := by decide
theorem tailDecay : t*R < 1 := by decide
def anchor : Frac := R + ((List.range 7).map (fun i => R^(e (i+3))*r^(i+3))).foldl (· + ·) 0 + 1/100000
theorem anchorRouche : anchor < r*r+r := by decide
def ratio (a : Frac) : Frac := t^3*R^2*a
def small (a : Frac) : Frac := a + (13/10 : Frac)*R*a^2/(1-ratio a)
theorem rayRatio : ratio (1/4) < 1 := by decide
theorem raySmall : small (1/4) < 1 := by decide
theorem outerRatio : ratio v < 1 := by decide
theorem outerSmall : v+v*small v < R := by decide
theorem outerPower : (R/v)^2 < 2 := by decide
theorem cutNorm : (6/5 : Frac)^2 + (8/25 : Frac)^2 < (5/4 : Frac)^2 := by decide
theorem cutTanUpper : (8/25 : Frac) < 1 := by decide
def sinCheck (y a : Frac) : Prop := let x := y/(6/5); a^2 < x^2/(1+x^2) ∧ a < 2*x/(1+x^2)
instance (y a : Frac) : Decidable (sinCheck y a) := by unfold sinCheck; infer_instance
theorem sin0 : sinCheck (4/100) (3/100) := by decide
theorem sin1 : sinCheck (9/100) (7/100) := by decide
theorem sin2 : sinCheck (12/100) (9/100) := by decide
theorem sin3 : sinCheck (15/100) (12/100) := by decide
def mass (s a : Nat) : Frac := (2/1000 : Frac)*((372/1000 : Frac)/(5/4))^2*(F a/100)/(4*(380/1000 : Frac))*(R/(F s/1000))^155
theorem tailCutoff : 2 < mass 374 3 + mass 376 7 + mass 378 9 + mass 380 12 := by decide
theorem cutoffGrowth : (380/1000 : Frac) < R := by decide
-- Strict signs on opposite sides of the unique cubic/quintic switch.
def c (q : Frac) : Frac := 1+q/(1+q+q^2)
def pleft : Frac := 17485/10000
def pright : Frac := 17482/10000
theorem cLower : (7/6 : Frac) < c (3/10) := by decide
theorem cUpper : c (2/5) < 13/10 := by decide
theorem switchLeft3 : 9*pleft+6*c (309/1000) < pleft^2+20 := by decide
theorem switchLeft5 : 116*pleft^2+496 < 9*pleft^3+459*pleft := by decide
theorem switchRight3 : pright^2+20 < 9*pright+6*c (31/100) := by decide
theorem switchRight5 : 9*pright^3+459*pright < 116*pright^2+496 := by decide
theorem derivative5 : (96 : Nat)+78 < 3+191 := by decide
theorem derivativeSwitch : (232 : Nat)*2 < 27+459 := by decide
-- b=2-p. Endpoint inequalities use positive sides of the root polynomials.
def bVal (n : Nat) : Frac := F n/10000
def qVal (n : Nat) : Frac := F n/1000
def lhs2 (b : Frac) : Frac := b^2+5*b
def rhs2 (q : Frac) : Frac := 6*q/(1+q+q^2)
def lhs3 (b : Frac) : Frac := b^3+18*b^2+47*b+30
def rhs3 (q b : Frac) : Frac := (60*b+180)*q/(1+q+q^2)
def slab2 (l u bl bh : Nat) : Prop := lhs2 (bVal bl) <= rhs2 (qVal l) ∧ rhs2 (qVal u) <= lhs2 (bVal bh)
def slab3 (l u bl bh : Nat) : Prop := lhs3 (bVal bl) <= rhs3 (qVal l) (bVal bl) ∧ rhs3 (qVal u) (bVal bh) <= lhs3 (bVal bh)
instance (l u bl bh : Nat) : Decidable (slab2 l u bl bh) := by unfold slab2; infer_instance
instance (l u bl bh : Nat) : Decidable (slab3 l u bl bh) := by unfold slab3; infer_instance
theorem slabCubic : slab2 300 310 2468 2519 := by decide
theorem slabQuintic0 : slab3 309 320 2502 2728 := by decide
theorem slabQuintic1 : slab3 320 330 2727 2924 := by decide
theorem slabQuintic2 : slab3 330 340 2923 3114 := by decide
theorem slabQuintic3 : slab3 340 350 3113 3297 := by decide
theorem slabQuintic4 : slab3 350 360 3296 3474 := by decide
theorem slabQuintic5 : slab3 360 370 3473 3644 := by decide
theorem slabQuintic6 : slab3 370 380 3643 3809 := by decide
theorem slabQuintic7 : slab3 380 390 3808 3968 := by decide
theorem slabQuintic8 : slab3 390 400 3967 4121 := by decide
theorem recurrenceNorm : (354 : Frac)*(1/512)/(1-1/512) < 1 := by decide
#print axioms c10Bound
#print axioms tailRatio0
#print axioms tailRatio1
#print axioms tailBound0
#print axioms tailBound1
#print axioms tailDecay
#print axioms anchorRouche
#print axioms rayRatio
#print axioms raySmall
#print axioms outerRatio
#print axioms outerSmall
#print axioms outerPower
#print axioms cutNorm
#print axioms cutTanUpper
#print axioms sin0
#print axioms sin1
#print axioms sin2
#print axioms sin3
#print axioms tailCutoff
#print axioms cutoffGrowth
#print axioms cLower
#print axioms cUpper
#print axioms switchLeft3
#print axioms switchLeft5
#print axioms switchRight3
#print axioms switchRight5
#print axioms derivative5
#print axioms derivativeSwitch
#print axioms slabCubic
#print axioms slabQuintic0
#print axioms slabQuintic1
#print axioms slabQuintic2
#print axioms slabQuintic3
#print axioms slabQuintic4
#print axioms slabQuintic5
#print axioms slabQuintic6
#print axioms slabQuintic7
#print axioms slabQuintic8
#print axioms recurrenceNorm
end RRSwitch136
