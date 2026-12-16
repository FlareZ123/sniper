import Lean

namespace PhaseKeys96

def fall (x : Int) : Nat → Int
  | 0 => 1
  | k+1 => (x-(k:Int))*fall x k

theorem fallingStep (x : Int) (k : Nat) :
    x*fall x k = fall x (k+1)+(k:Int)*fall x k := by
  simp [fall]
  grind

theorem fallZero (x k : Nat) (h : x<k) : fall (x:Int) k=0 := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h1 : x=k
    · subst x
      simp [fall]
    · have h2 : x<k := by omega
      simp [fall, ih h2]

-- Negative falling factorial equals the alternating rising product.
def rise (x : Int) : Nat → Int
  | 0 => 1
  | k+1 => (x+(k:Int))*rise x k

theorem fallNeg (x : Int) (k : Nat) : fall (-x) k = (-1)^k * rise x k := by
  induction k with
  | zero => simp [fall,rise]
  | succ k ih =>
    simp [fall,rise,ih,Int.pow_succ]
    grind

-- A finite linear combination of falling-factorial functions.  The
-- multiplication-by-x operation preserves integer coefficients.
def eval (cs : List Int) (x : Int) (start : Nat) : Int :=
  match cs with
  | [] => 0
  | c::tail => c*fall x start+eval tail x (start+1)

def mulIndex (cs : List Int) (start : Nat) : List Int :=
  match cs with
  | [] => []
  | c::tail => ((start:Int)*c)::mulIndex tail (start+1)

theorem evalIndex (cs : List Int) (x : Int) (start : Nat) :
    eval (mulIndex cs start) x start + eval cs x (start+1) = x*eval cs x start := by
  induction cs generalizing start with
  | nil => simp [eval,mulIndex]
  | cons c tail ih =>
    simp only [eval,mulIndex]
    have ht := ih (start+1)
    have hf := fallingStep x start
    grind

-- Star safe-anchor simplification: the Q3 terms cancel exactly.
theorem starCancel (t q1 q2 q3 q4 : Int) :
    (t-1)*q1 + 12*((t-2)*q2-(t-3)*q3)
      +12*((t-3)*q3-(t-4)*q4) =
    (t-1)*q1+12*(t-2)*q2-12*(t-4)*q4 := by grind

-- The coefficient of the centered exceptional branch is the ordinary
-- coefficient with the effective clique parameter incremented by one.
theorem exceptionalShift (rho H F : Int) :
    -(2*rho-1)*H+F-(2*rho-1)=-(2*rho-1)*(H+1)+F := by grind

-- Cross-multiplied identity for the successive omission-tail weights.
theorem tailDifference (D l f : Int) :
    D*f-(D+l)*f = -l*f := by grind

theorem triangularResidue (h p b : Nat)
    (he : 2*b=h*(h+1)+2*p) (hp : p=h) :
    2*(b+1)=(h+1)*(h+2) := by grind

#print axioms fallingStep
#print axioms fallZero
#print axioms fallNeg
#print axioms evalIndex
#print axioms starCancel
#print axioms exceptionalShift
#print axioms tailDifference
#print axioms triangularResidue

end PhaseKeys96
