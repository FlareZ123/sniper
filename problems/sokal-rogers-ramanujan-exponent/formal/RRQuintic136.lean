import Std
namespace RRQuintic136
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
def t : Frac := 3/2
def qmax : Frac := 1/2
def R0 : Frac := 2/5
def r0 : Frac := 7/4
def R : Frac := 23/50
def Rtail : Frac := 461/1000
def r : Frac := 5/2
def qint (q : Frac) (j : Nat) : Frac := ((List.range j).map (fun i => q^i)).foldl (· + ·) 0
def c10 : Frac := ((List.range 8).map (fun i => t^(i+2)/qint qmax (i+3))).foldl (· * ·) 1
def c16 : Frac := ((List.range 14).map (fun i => t^(i+2)/qint qmax (i+3))).foldl (· * ·) 1
def l10 (k : Nat) : Frac := t^10*R0^9*r0*11/F (11-k)
def m10 (k : Nat) : Frac := (if k=0 then 1 else 10)*284000*R0^36*r0^(10-k)/(1-l10 k)
def l16 (k : Nat) : Frac := t^16*Rtail^15*r*17/F (17-k)
def m16 (k : Nat) : Frac := (if k=0 then 1 else 16)*72000000000000000*Rtail^105*r^(16-k)/(1-l16 k)
theorem c10Bound : c10 < 284000 := by decide
theorem c16Bound : c16 < 72000000000000000 := by decide
theorem l10zero : l10 0 < 1 := by decide
theorem l10one : l10 1 < 1 := by decide
theorem m10zero : m10 0 < 1/100000 := by decide
theorem m10one : m10 1 < 1/100000 := by decide
theorem l16zero : l16 0 < 1 := by decide
theorem l16one : l16 1 < 1 := by decide
theorem m16zero : m16 0 < 1/1000000000 := by decide
theorem m16one : m16 1 < 1/1000000000 := by decide
theorem tailDecay : t*Rtail < 1 := by decide
def ratio (a : Frac) : Frac := t^3*R^2*a
def small (a : Frac) : Frac := a + (13/10 : Frac)*R*a^2/(1-ratio a)
theorem rayRatio : ratio (1/4) < 1 := by decide
theorem raySmall : small (1/4) < 1 := by decide
theorem outerRatio : ratio (8/25) < 1 := by decide
theorem outerSmall : 8/25+(8/25 : Frac)*small (8/25) < R := by decide
theorem outerPower : (R/(8/25))^2 < 3 := by decide
theorem c3Upper : (1+2/7 : Frac) < 13/10 := by decide
theorem sinOne : (3/20 : Frac)/(5/2) > 1/25 := by decide
theorem sinTwo : (2*(3/20 : Frac))/(5/2)^2 > 1/25 := by decide
def mass (s : Nat) : Frac := (1/400 : Frac)*((159/400 : Frac)/(5/2))^2*(1/25)/(4*(41/100 : Frac))*(R/(F s/400))^99
theorem tailCutoff : 3 < mass 160+mass 161+mass 162+mass 163+mass 164 := by decide
theorem cutoffGrowth : (41/100 : Frac) < R := by decide
-- Quintic threshold b=2-p, monotonic in q. Exact endpoint enclosures.
def bVal (n : Nat) : Frac := F n/10000
def qVal (n : Nat) : Frac := F n/1000
def lhs3 (b : Frac) : Frac := b^3+18*b^2+47*b+30
def rhs3 (q b : Frac) : Frac := (60*b+180)*q/(1+q+q^2)
def slab3 (l u bl bh : Nat) : Prop := lhs3 (bVal bl) <= rhs3 (qVal l) (bVal bl) ∧ rhs3 (qVal u) (bVal bh) <= lhs3 (bVal bh)
instance (l u bl bh : Nat) : Decidable (slab3 l u bl bh) := by unfold slab3; infer_instance
theorem slab0 : slab3 400 410 4120 4269 := by decide
theorem slab1 : slab3 410 420 4268 4411 := by decide
theorem slab2 : slab3 420 430 4410 4549 := by decide
theorem slab3 : slab3 430 440 4548 4681 := by decide
theorem slab4 : slab3 440 450 4680 4809 := by decide
theorem slab5 : slab3 450 460 4808 4932 := by decide
theorem slab6 : slab3 460 470 4931 5051 := by decide
theorem slab7 : slab3 470 480 5050 5165 := by decide
theorem slab8 : slab3 480 490 5164 5275 := by decide
theorem slab9 : slab3 490 500 5274 5380 := by decide
#print axioms c10Bound
#print axioms c16Bound
#print axioms l10zero
#print axioms l10one
#print axioms m10zero
#print axioms m10one
#print axioms l16zero
#print axioms l16one
#print axioms m16zero
#print axioms m16one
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
#print axioms slab0
#print axioms slab1
#print axioms slab2
#print axioms slab3
#print axioms slab4
#print axioms slab5
#print axioms slab6
#print axioms slab7
#print axioms slab8
#print axioms slab9
end RRQuintic136
