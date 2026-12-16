import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 1000
namespace SokalCut114

-- Unreduced rational pairs; all denominators used below are positive.
structure Q where
  num : Int
  den : Int
  deriving Repr

def q (n d : Int) : Q := ⟨n,d⟩
instance (n : Nat) : OfNat Q n := ⟨q n 1⟩
instance : Mul Q := ⟨fun a b => q (a.num*b.num) (a.den*b.den)⟩
instance : Add Q := ⟨fun a b => q (a.num*b.den+b.num*a.den) (a.den*b.den)⟩
instance : Sub Q := ⟨fun a b => q (a.num*b.den-b.num*a.den) (a.den*b.den)⟩
instance : Div Q := ⟨fun a b => q (a.num*b.den) (a.den*b.num)⟩
def qp (a : Q) : Nat → Q | 0 => 1 | n+1 => a * qp a n
instance : Pow Q Nat := ⟨qp⟩
def lt (a b : Q) : Bool := decide (a.den>0 ∧ b.den>0 ∧ a.num*b.den < b.num*a.den)

def t : Q := 2/5
def Y : Q := 8/5
def R : Q := 9/25
def qprod : Q := (1-t)*(1-t^2)*(1-t^3)*(1-t^4/(1-t))
def xprod : Q := (Y/t-1)*(Y-1)*(1-Y*t)*(1-Y*t^2)*(1-Y*t^3)*(1-Y*t^4/(1-t))
def yprod : Q := 1-t^2/(Y*(1-t))
def ntail : Q := t^2/Y/(1-t^3/Y)

theorem separation : lt ntail (qprod*xprod*yprod) = true := by decide
theorem productFactors : lt 0 qprod && lt 0 xprod && lt 0 yprod = true := by decide
theorem discriminantBound : lt (4*Y^2) 11 = true := by decide
theorem tailBound : lt (11*(R/t)^121/(1-R/t)) (1/1000) = true := by decide
theorem outerBound : lt (Y/R) 5 = true := by decide
theorem arcBound : lt (12*2*R/64 + 11*(R/t)^121/(1-R/t)) (1/5) = true := by decide

theorem supportInterval : lt (31/100/(49/50)) (8/25) = true := by decide
theorem lowerDensityConstant : lt ((2*8/25)^2) (5*(3/10)) = true := by decide
theorem massBound : lt (Y/(3*3/10)) 2 = true := by decide
theorem smallExponent : (11:Nat)^4 < 64*4^4 := by decide
theorem determinantConstant : (2:Nat)*16*64^2 = 131072 := by decide
theorem cutoffBase : 50*31^299*131072*300^5 < (36:Nat)^299 := by decide
theorem cutoffStep : 31*301^5 < 36*(300:Nat)^5 := by decide
theorem epsBase : 5*31^299 < (36:Nat)^299 := by decide

#print axioms separation
#print axioms productFactors
#print axioms discriminantBound
#print axioms tailBound
#print axioms outerBound
#print axioms arcBound
#print axioms supportInterval
#print axioms lowerDensityConstant
#print axioms massBound
#print axioms smallExponent
#print axioms determinantConstant
#print axioms cutoffBase
#print axioms cutoffStep
#print axioms epsBase
end SokalCut114
