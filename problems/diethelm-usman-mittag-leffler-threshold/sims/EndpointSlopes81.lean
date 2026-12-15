import Std
set_option warningAsError true
set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace EndpointSlopes81

-- Unreduced numerator/positive-denominator arithmetic, to avoid any
-- dependency on native rational evaluation or a computational axiom.
structure Q where
  num : Int
  den : Nat

def int (n : Int) : Q := ⟨n,1⟩
def frac (n : Int) (d : Nat) : Q := ⟨n,d⟩
def add (a b : Q) : Q :=
  ⟨a.num * Int.ofNat b.den + b.num * Int.ofNat a.den, a.den*b.den⟩
def neg (a : Q) : Q := ⟨-a.num,a.den⟩
def sub (a b : Q) : Q := add a (neg b)
def mul (a b : Q) : Q := ⟨a.num*b.num,a.den*b.den⟩
def divNat (a : Q) (b : Nat) : Q := ⟨a.num,a.den*b⟩
def pow (a : Q) (n : Nat) : Q := ⟨a.num^n,a.den^n⟩
def lt (a b : Q) : Prop := a.num*Int.ofNat b.den < b.num*Int.ofNat a.den
instance (a b : Q) : Decidable (lt a b) := Int.decLt _ _

def p : Q := frac 157 50
def q : Q := frac 22 7
def g : Q := frac 57 100
def l : Q := frac 114 100

def factorial : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*factorial n

def harmonic : Nat → Q
  | 0 => int 0
  | n+1 => add (harmonic n) (frac 1 (n+1))

-- 2*sum_{k=0}^{N-1} z^(2k+1)/(2k+1), the atanh series.
def logPartial (z : Q) : Nat → Q
  | 0 => int 0
  | n+1 => add (logPartial z n) (divNat (mul (int 2) (pow z (2*n+1))) (2*n+1))

def log2Upper : Q := add (logPartial (frac 1 3) 6) (frac 18 (3^13 * 13 * 8))

def gammaLower : Q := sub (harmonic 127) (mul (int 7) log2Upper)
def logPiLower : Q := logPartial (frac 107 207) 6

theorem gamma_lower_arithmetic : lt g gammaLower := by decide

theorem log_pi_lower_arithmetic : lt l logPiLower := by decide

-- Alternating Ci terms through k=5 and Si terms through k=5;
-- use q for every negative power, p for every positive power.
def ciTerm (k : Nat) : Q :=
  if k % 2 = 0 then divNat (pow p (2*k)) (2*k*factorial (2*k))
  else neg (divNat (pow q (2*k)) (2*k*factorial (2*k)))

def ciPartial : Nat → Q
  | 0 => int 0
  | n+1 => add (ciPartial n) (ciTerm (n+1))

def siTerm (k : Nat) : Q :=
  if k % 2 = 0 then divNat (pow p (2*k+1)) ((2*k+1)*factorial (2*k+1))
  else neg (divNat (pow q (2*k+1)) ((2*k+1)*factorial (2*k+1)))

def siPartial : Nat → Q
  | 0 => int 0
  | n+1 => add (siPartial n) (siTerm n)

def ciLower : Q := add (add g l) (ciPartial 5)
def siLower : Q := siPartial 6
def slopeLower : Q := divNat (add (mul p ciLower) siLower) 2

theorem positive_denominators :
  0 < gammaLower.den ∧ 0 < logPiLower.den ∧ 0 < ciLower.den ∧
  0 < siLower.den ∧ 0 < slopeLower.den := by decide

theorem ci_positive_arithmetic : lt (int 0) ciLower := by decide
theorem exact_slope_lower_arithmetic : lt (int 1) slopeLower := by decide
theorem tail_ratio_arithmetic : lt (mul q q) (int 16) := by decide

#print axioms gamma_lower_arithmetic
#print axioms log_pi_lower_arithmetic
#print axioms positive_denominators
#print axioms ci_positive_arithmetic
#print axioms exact_slope_lower_arithmetic
#print axioms tail_ratio_arithmetic

end EndpointSlopes81
