import Std
namespace IntegerPower49
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- A,B,C,D,E are the powers of M, low degree, an unselected middle,
-- the low-saturated outer, and the other outer, respectively.
def ab (z : Int) : Int := if 0 ≤ z then z else -z

def gainLiteral (r k v e0 e3 m A B C D E : Int) : Int :=
  let q := r-k
  let d1 := if m=3 then A else C
  let d2 := if m≥2 then A else C
  k*q*ab (A-B)+(k-v)*ab (A-D)+k*ab (A-d1)+k*ab (A-d2)+v*ab (A-E)+
  q*ab (D-B)+(if m=3 then q*ab (d1-B) else 0)+
  (if m≥2 then q*ab (d2-B) else 0)+
  ab (D-d1)+ab (d1-d2)+ab (d2-E)+e0*(D-1)+e3*(E-1)

def gainRaw (r k v e0 e3 m A B C D E : Int) : Int :=
  let q := r-k
  let z := k+m
  z*q*(A-B)+(3-m)*k*(A-C)+(k-q)*A+
  (q-k+v)*D-v*E+
  (if m=1 then D-E else if m=2 then 2*A+D-2*C-E else 2*A-D-E)+
  e0*(D-1)+e3*(E-1)

theorem literalGain1 (r k v e0 e3 A B C D E : Int)
    (_h1 : E≤C) (_h2 : C≤D) (_h3 : D≤A) (_h4 : B≤D) :
    gainLiteral r k v e0 e3 1 A B C D E = gainRaw r k v e0 e3 1 A B C D E := by
  simp (disch := omega) [gainLiteral,gainRaw,ab]
  <;> grind

theorem literalGain2 (r k v e0 e3 A B C D E : Int)
    (_h1 : E≤C) (_h2 : C≤D) (_h3 : D≤A) (_h4 : B≤D) :
    gainLiteral r k v e0 e3 2 A B C D E = gainRaw r k v e0 e3 2 A B C D E := by
  simp (disch := omega) [gainLiteral,gainRaw,ab]
  <;> grind

theorem literalGain3 (r k v e0 e3 A B C D E : Int)
    (_h1 : E≤C) (_h2 : C≤D) (_h3 : D≤A) (_h4 : B≤D) :
    gainLiteral r k v e0 e3 3 A B C D E = gainRaw r k v e0 e3 3 A B C D E := by
  simp (disch := omega) [gainLiteral,gainRaw,ab]
  <;> grind

-- Hold the small high group v fixed and the low degree z fixed.
theorem outerGainShift (r k v e0 e3 A B C D E : Int) :
    gainRaw r (k-1) v e0 e3 2 A B B D E - gainRaw r k v e0 e3 1 A B C D E =
      2*k*C-2*(k+1)*B+2*D := by
  simp [gainRaw]
  grind

theorem outerGainTie (r k v e0 e3 A B C D E : Int) :
    gainRaw r k v e0 e3 2 A B B D E = gainRaw r (k-1) v e0 e3 3 A B C D E := by
  simp [gainRaw]
  grind

def reducedGain (M z j e A B D E : Int) : Int :=
  z*(M-z)*(A-B)+(3*z-M-2)*A-z*B+(M-2*z+j+2+e)*D-j*E-e

theorem reducedGainExact (r k v e A B D E : Int) :
    gainRaw r k v e 0 2 A B B D E = reducedGain (r+2) (k+2) (v+1) e A B D E := by
  simp [gainRaw,reducedGain]
  grind

-- No low-saturated outer: D,E are the two outer powers, B=(k+m)^a,
-- C=(k+2)^a. The selected middle has power A=M^a.
def middleLiteral (r k s e0 e3 m A B C D E : Int) : Int :=
  let q := r-k
  let d1 := if m≥1 then A else C
  let d2 := if m≥2 then A else C
  k*q*ab (A-B)+s*ab (A-D)+k*ab (A-d1)+k*ab (A-d2)+(k-s)*ab (A-E)+
  (if m≥1 then q*ab (d1-B) else 0)+(if m≥2 then q*ab (d2-B) else 0)+
  ab (D-d1)+ab (d1-d2)+ab (d2-E)+e0*(D-1)+e3*(E-1)

def middleRaw (r k s e0 e3 m A B C D E : Int) : Int :=
  let q := r-k
  (k+m)*q*(A-B)+(2-m)*k*(A-C)+k*A+
  2*(if m=0 then C else A)-(s+1-e0)*D-(k-s+1-e3)*E-e0-e3

theorem literalMiddle0 (r k s e0 e3 A B C D E : Int)
    (_h1 : D≤C) (_h2 : E≤C) (_h3 : C≤A) (_h4 : B≤A) :
    middleLiteral r k s e0 e3 0 A B C D E = middleRaw r k s e0 e3 0 A B C D E := by
  simp (disch := omega) [middleLiteral,middleRaw,ab]
  <;> grind

theorem literalMiddle1 (r k s e0 e3 A B C D E : Int)
    (_h1 : D≤C) (_h2 : E≤C) (_h3 : C≤A) (_h4 : B≤A) :
    middleLiteral r k s e0 e3 1 A B C D E = middleRaw r k s e0 e3 1 A B C D E := by
  simp (disch := omega) [middleLiteral,middleRaw,ab]
  <;> grind

theorem literalMiddle2 (r k s e0 e3 A B C D E : Int)
    (_h1 : D≤C) (_h2 : E≤C) (_h3 : C≤A) (_h4 : B≤A) :
    middleLiteral r k s e0 e3 2 A B C D E = middleRaw r k s e0 e3 2 A B C D E := by
  simp (disch := omega) [middleLiteral,middleRaw,ab]
  <;> grind

-- Core score, before subtracting optimized outer/tail costs.
def middleCore (r k m A B C : Int) : Int :=
  (k+m)*(r-k)*(A-B)+(2-m)*k*(A-C)+k*A+2*(if m=0 then C else A)

theorem squareShift0 (r k A : Int) :
    middleCore r (k-1) 1 A (k^2) ((k+1)^2) - middleCore r k 0 A (k^2) ((k+2)^2) =
      5*k^2+k-7 := by
  simp [middleCore]
  grind

theorem squareShift1 (r k A : Int) :
    middleCore r (k-1) 2 A ((k+1)^2) ((k+1)^2) - middleCore r k 1 A ((k+1)^2) ((k+2)^2) =
      k^2+k-1 := by
  simp [middleCore]
  grind

def f0 (h : Int) : Int := (h+1)^3
def f1 (h : Int) : Int := h*(h+2)^2

theorem squareTailCost (h : Int) : f1 h + 1 - f0 h = h^2+h := by
  simp [f0,f1]
  grind

theorem squareSplitDiff (k s : Int) :
    f0 (s+1)+f1 (k-s-1)-f0 s-f1 (k-s) = (6*k+14)*s-3*k^2-5*k+6 := by
  simp [f0,f1]
  grind

theorem squareEvenNoTail (h : Int) : 4*(f0 h+f0 h)=(2*h+2)^3 := by
  simp [f0]
  grind

theorem squareOddNoTail (h : Int) : 4*(f0 h+f0 (h+1))=(2*h+3)^3+3*(2*h+3) := by
  simp [f0]
  grind

theorem squareEvenTail (h : Int) :
    4*(f0 h+f1 h+1)=(2*h+2)^3+(2*h+2)^2-2*(2*h+2) := by
  simp [f0,f1]
  grind

theorem squareOddTail (h : Int) :
    4*(f0 (h+1)+f1 h+1)=(2*h+3)^3+(2*h+3)^2-(2*h+3)+3 := by
  simp [f0,f1]
  grind

-- Uniform power inequalities underlying the scalar phase and pattern shift.
theorem powTwo (b : Nat) : 2+(b+2)*(b+3) ≤ 2*2^(b+2) := by
  induction b with
  | zero => decide
  | succ b ih =>
    have h : 2+(b+3)*(b+4) ≤ 2*(2+(b+2)*(b+3)) := by
      simp [Nat.add_mul,Nat.mul_add]
      omega
    calc
      2+(b+1+2)*(b+1+3) = 2+(b+3)*(b+4) := by simp [Nat.add_assoc]
      _ ≤ 2*(2+(b+2)*(b+3)) := h
      _ ≤ 2*(2*2^(b+2)) := Nat.mul_le_mul_left 2 ih
      _ = 2*2^(b+1+2) := by rw [show b+1+2=b+2+1 by omega, Nat.pow_succ 2 (b+2)]; ac_rfl

theorem powFive (b : Nat) : 3^(b+7)*(b+7) < 5^(b+6) := by
  induction b with
  | zero => decide
  | succ b ih =>
    have h : 3*(b+8) ≤ 5*(b+7) := by omega
    calc
      3^(b+1+7)*(b+1+7) = 3^(b+7)*(3*(b+8)) := by rw [show b+1+7=b+7+1 by omega,Nat.pow_succ]; grind
      _ ≤ 3^(b+7)*(5*(b+7)) := Nat.mul_le_mul_left _ h
      _ = 5*(3^(b+7)*(b+7)) := by grind
      _ < 5*5^(b+6) := Nat.mul_lt_mul_of_pos_left ih (by decide)
      _ = 5^(b+1+6) := by rw [show b+1+6=b+6+1 by omega,Nat.pow_succ]; grind

theorem powerShift (k b : Nat) (hk : 0<k) : (k+1)^(b+3) < k*(k+2)^(b+2) := by
  induction b with
  | zero =>
    have h : 0<k*k := Nat.mul_pos hk hk
    simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add]
    grind
  | succ b ih =>
    calc
      (k+1)^(b+1+3) = (k+1)^(b+3)*(k+1) := by rw [show b+1+3=b+3+1 by omega,Nat.pow_succ]
      _ < (k*((k+2)^(b+2)))*(k+1) := Nat.mul_lt_mul_of_pos_right ih (by omega)
      _ ≤ (k*((k+2)^(b+2)))*(k+2) := Nat.mul_le_mul_left _ (by omega)
      _ = k*(k+2)^(b+1+2) := by rw [show b+1+2=b+2+1 by omega,Nat.pow_succ]; grind

-- Positive-denominator cross multiplications of the rational inequalities.
def stationLt (a n d : Nat) : Bool :=
  (n-d)*((n+d)^a-d^a) < a*n*d^a
def advantagePos (a n d : Nat) : Bool :=
  2^a*(3*n-2*d)*(3*n+2*d)^a+(3*d)^(a+1) >
    2^a*d^(a+1)+2^a*(a+1)*n*3*(3*d)^a

theorem phaseSmall : stationLt 3 4 3 = true ∧ advantagePos 3 4 3 = true ∧
    stationLt 4 6 5 = true ∧ advantagePos 4 6 5 = true ∧
    stationLt 5 9 8 = true ∧ advantagePos 5 9 8 = true := by decide

#print axioms literalGain1
#print axioms literalGain2
#print axioms literalGain3
#print axioms outerGainShift
#print axioms outerGainTie
#print axioms reducedGainExact
#print axioms literalMiddle0
#print axioms literalMiddle1
#print axioms literalMiddle2
#print axioms squareShift0
#print axioms squareShift1
#print axioms squareTailCost
#print axioms squareSplitDiff
#print axioms squareEvenNoTail
#print axioms squareOddNoTail
#print axioms squareEvenTail
#print axioms squareOddTail
#print axioms powTwo
#print axioms powFive
#print axioms powerShift
#print axioms phaseSmall
end IntegerPower49
