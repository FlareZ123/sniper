import Std

namespace ShiftedPowerBezout87

abbrev Poly := List Int
abbrev Matrix := List (List Int)

def factorial : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*factorial n

def choose (n k : Nat) : Nat :=
  if k ≤ n then factorial n / (factorial k * factorial (n-k)) else 0

/-- Coefficients of d^n*(1-z)^(n+1)*sum_{k>=0}(k-a/d)^n z^k,
    calculated literally from integer samples, not a Newton recurrence. -/
def numerator (n : Nat) (a d : Int) : Poly :=
  (List.range (n+1)).map fun j =>
    ((List.range (j+1)).map fun k =>
      (if (j-k)%2=0 then (1:Int) else -1) * (choose (n+1) (j-k):Int) * (d*(k:Int)-a)^n).sum

def derivCoeff (p : Poly) (j : Nat) : Int := (j+1:Int)*p.getD (j+1) 0

/-- Coefficient of x^i y^j in (P(x)P'(y)-P(y)P'(x))/(x-y). -/
def bezEntry (p : Poly) (i j : Nat) : Int :=
  ((List.range (min i j+1)).map fun l =>
    let h := i+j+1-l
    p.getD h 0 * derivCoeff p l - p.getD l 0 * derivCoeff p h).sum

def bezout (p : Poly) : Matrix :=
  let n := p.length-1
  (List.range n).map fun i => (List.range n).map fun j => bezEntry p i j

def entry (A : Matrix) (i j : Nat) : Int := (A.getD i []).getD j 0

/-- Bareiss elimination, checking exact divisibility at every step.
    Pivots are the leading principal determinants by the bordered-minor identity. -/
def pivots : Nat → Int → Matrix → Option (List Int)
  | 0, _, _ => some []
  | n+1, prev, A =>
    let pivot := entry A 0 0
    if prev == 0 || pivot == 0 then none else
      let raw := (List.range n).map fun i => (List.range n).map fun j =>
        pivot*entry A (i+1) (j+1)-entry A (i+1) 0 * entry A 0 (j+1)
      if raw.all (fun r => r.all (fun x => x%prev==0)) then
        let next := raw.map (fun r => r.map (fun x => x/prev))
        (pivots n pivot next).map (pivot :: ·)
      else none

def pivotOK (n : Nat) (o : Option (List Int)) : Bool :=
  match o with
  | none => false
  | some ps => (ps.length == n) && ps.all (fun x => decide (x > 0))

def certificate (n : Nat) (a d : Int) : Prop :=
  let p := numerator n a d
  let q := numerator (n+2) a d
  let A := bezout p
  let B := bezout q
  p.headD 0 = a^n ∧ p.getLastD 0 = (d+a)^n ∧
  q.headD 0 = a^(n+2) ∧ q.getLastD 0 = (d+a)^(n+2) ∧
  entry A 0 0 > 0 ∧ entry A 0 0 * entry A 1 1 - entry A 0 1 * entry A 1 0 < 0 ∧
  q.all (· > 0) = true ∧
  pivotOK (n+2) (pivots (n+2) 1 B) = true

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem c2 : certificate 2 11 50 := by unfold certificate; decide
theorem c4 : certificate 4 49 200 := by unfold certificate; decide
theorem c6 : certificate 6 259 1000 := by unfold certificate; decide
theorem c8 : certificate 8 133 500 := by unfold certificate; decide
theorem c10 : certificate 10 27 100 := by unfold certificate; decide
theorem c12 : certificate 12 137 500 := by unfold certificate; decide
theorem c14 : certificate 14 553 2000 := by unfold certificate; decide

#print axioms c2
#print axioms c4
#print axioms c6
#print axioms c8
#print axioms c10
#print axioms c12
#print axioms c14
end ShiftedPowerBezout87
