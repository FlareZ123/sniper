import Std

/-! Algebraic checks for the higher prescribed-degree construction and
binary sextic moment theorem. The analytic moment inversion, minimization,
SOS support path and Fourier/Gram arguments are in the manuscript. -/

theorem weightedMidpoint (a b c d : Rat) :
    c*(a-d*b)^2=c*a^2-2*c*d*a*b+c*d^2*b^2 := by grind

theorem pairBoundIdentity (A B u : Rat) :
    A-(A*u+B*(1-u*u))=(1-u)*(A-B*(1+u)) := by grind

theorem contractionDet (a b : Rat) :
    (1-a)*(1-a-b)-a*b=(1-a)^2-b := by grind

def rising (a : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => rising a n * (a + n)
def falling (a : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => falling a n * (a - n)
def fac : Nat → Nat
  | 0 => 1
  | n+1 => fac n * (n+1)
def rho (k j : Nat) : Rat := falling k j / rising (k+1 : Nat) j

def binaryConstants (k : Nat) (c2 c3 A B : Rat) : Prop :=
    A=(3/5 : Rat)*c2/rho k 2 ∧
    B=(1/10 : Rat)*c3/rho k 3 ∧ 0 < 2*B ∧ 2*B ≤ A ∧ A < 1

theorem binary5 : binaryConstants 5 (5/7) (1/2) (9/10) (7/25) := by unfold binaryConstants; decide +kernel
theorem binary6 : binaryConstants 6 (13/16) (5/7) (91/100) (3/10) := by unfold binaryConstants; decide +kernel
theorem binary7 : binaryConstants 7 (13/16) (5/7) (117/140) (12/49) := by unfold binaryConstants; decide +kernel
theorem binary8 : binaryConstants 8 1 1 (27/28) (33/112) := by unfold binaryConstants; decide +kernel

def coeff (k r m l : Nat) : Rat :=
    (-1 : Rat)^(r-l) * (fac (2*r) : Rat) /
      ((fac (2*l) : Rat)*(fac (r-l) : Rat)*(4 : Rat)^(r-l)) *
      rising ((k : Rat)+(m : Rat)/2) l / falling k r

def kernelCoeff (k m l j : Nat) : Rat :=
    (fac (2*l) : Rat) /
      ((fac (2*j) : Rat)*(4 : Rat)^(l-j)*(fac (l-j) : Rat)) *
      falling k j / rising ((k : Rat)+(m : Rat)/2) l

def inverseCheck (k r m : Nat) : Bool :=
  (List.range (r+1)).all fun j =>
    let terms := ((List.range (r+1)).filter (fun l => j ≤ l)).map fun l =>
      coeff k r m l * kernelCoeff k m l j
    terms.foldl (· + ·) 0 == (if j == r then 1 else 0)

theorem inversion3 : inverseCheck 5 3 2 = true := by decide +kernel
theorem inversion4 : inverseCheck 9 4 5 = true := by decide +kernel
theorem inversion5 : inverseCheck 12 5 6 = true := by decide +kernel

#print axioms weightedMidpoint
#print axioms pairBoundIdentity
#print axioms contractionDet
#print axioms binary5
#print axioms binary6
#print axioms binary7
#print axioms binary8
#print axioms inversion3
#print axioms inversion4
#print axioms inversion5
