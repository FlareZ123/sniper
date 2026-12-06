import Lean
import Std

/-! Alternating exceptional-factor compatibility.  The scalar recurrences below are
    the degree-one and dual projections of the formal exterior-contraction word
    evaluation, not a formalization of exterior algebras or vector-space rank. -/
namespace AlternatingSpectrumAgent30
open Lean.Grind

inductive SquareWord (ι : Type) where
  | base : ι → ι → SquareWord ι
  | right : SquareWord ι → ι → SquareWord ι
  | left : ι → SquareWord ι → SquareWord ι
  | both : SquareWord ι → SquareWord ι → SquareWord ι

structure Summary (R : Type) where
  graphDot : R
  graphGradeOne : R
  lineLambda : R
  lineGradeOne : R
  baseContribution : R

variable {R : Type} [CommRing R] {ι : Type} [DecidableEq ι]

def delta (i k : ι) : R := if i = k then 1 else 0

def evaluate (a b : ι → R) (k : ι) : SquareWord ι → Summary R
  | .base i j =>
      ⟨b j * a i - b i * a j,
       a j * delta i k - a i * delta j k,
       a j * (b i - a i) - a i * (b j - a j),
       (b j - a j) * delta i k - (b i - a i) * delta j k,
       b j * delta i k - b i * delta j k⟩
  | .right w i =>
      let x := evaluate a b k w
      ⟨b i * x.graphDot, -x.graphDot * delta i k,
       b i * x.lineLambda, -x.lineLambda * delta i k, 0⟩
  | .left i w =>
      let x := evaluate a b k w
      ⟨-(b i * x.graphDot), x.graphDot * delta i k,
       -(b i * x.lineLambda), x.lineLambda * delta i k, 0⟩
  | .both _ _ => ⟨0, 0, 0, 0, 0⟩

-- For every monomial with at least two leaves, the quotient at a line signature
-- (a,b-a) is determined by the graph at b and its degree-two coefficient.
theorem wordCompatibility (a b : ι → R) (k : ι) (w : SquareWord ι) :
    let x := evaluate a b k w
    x.lineLambda = -x.graphDot ∧
      x.lineGradeOne + x.graphGradeOne = x.baseContribution := by
  induction w with
  | base i j => simp only [evaluate]; constructor <;> grind
  | right w i ih => simp only [evaluate]; constructor <;> grind
  | left i w ih => simp only [evaluate]; constructor <;> grind
  | both x y ihx ihy => simp only [evaluate]; constructor <;> grind

def zeroSummary : Summary R := ⟨0, 0, 0, 0, 0⟩

def addScaled (c : R) (x y : Summary R) : Summary R :=
  ⟨c*x.graphDot+y.graphDot, c*x.graphGradeOne+y.graphGradeOne,
   c*x.lineLambda+y.lineLambda, c*x.lineGradeOne+y.lineGradeOne,
   c*x.baseContribution+y.baseContribution⟩

def evaluateLinear (a b : ι → R) (k : ι) : List (R × SquareWord ι) → Summary R
  | [] => zeroSummary
  | (c,w)::ws => addScaled c (evaluate a b k w) (evaluateLinear a b k ws)

theorem polynomialCompatibility (a b : ι → R) (k : ι)
    (ws : List (R × SquareWord ι)) :
    let x := evaluateLinear a b k ws
    x.lineLambda = -x.graphDot ∧
      x.lineGradeOne + x.graphGradeOne = x.baseContribution := by
  induction ws with
  | nil => simp only [evaluateLinear, zeroSummary]; constructor <;> grind
  | cons cw ws ih =>
    obtain ⟨c,w⟩ := cw
    have hw := wordCompatibility a b k w
    simp only [evaluateLinear, addScaled]
    constructor <;> grind

-- This is the exact line-quotient kernel test used in the dimension proof.
theorem lineQuotientZero (a b : ι → R) (k : ι)
    (ws : List (R × SquareWord ι))
    (hd : (evaluateLinear a b k ws).graphDot = 0)
    (hg : (evaluateLinear a b k ws).graphGradeOne = 0)
    (hc : (evaluateLinear a b k ws).baseContribution = 0) :
    (evaluateLinear a b k ws).lineLambda = 0 ∧
      (evaluateLinear a b k ws).lineGradeOne = 0 := by
  have h := polynomialCompatibility a b k ws
  grind

-- On the line dual coordinate, T_i(z,lambda)=(a_i z+delta_i lambda,b_i lambda).
-- Its commutator is the rank-one map with image in ker(t), t=b-a.
theorem commutatorCoordinate (ai aj bi bj di dj z l : R) :
    ai*(aj*z+dj*l)+di*(bj*l) - (aj*(ai*z+di*l)+dj*(bi*l)) =
      ((bj-aj)*di-(bi-ai)*dj)*l := by grind

-- The commutator is killed in the one-dimensional quotient.
theorem commutatorQuotient (bi bj l : R) : bi*(bj*l)-bj*(bi*l)=0 := by grind

-- All arithmetic in the closed form is checked separately from the analytic
-- vector-space dimensions, using a doubled formula to avoid division.
theorem graphOddCorrection (n m : Int) :
    2*(n*m) - n*(n+3) =
      2*((n-1)*(m-1)+m-2*n) - (n-1)*(n-2) := by grind
theorem graphEvenCorrection (n m : Int) :
    (n-1)*m+1-n = (n-1)*(m-1) := by grind

def residual (n q : Nat) (oddChar : Bool) : Nat :=
  let m := 2^n
  let r := q^n
  (r-1)*(r-q)*(n*m-n-1) + r*((n-1)*(m-1)+(if oddChar then m-2*n else 0))
    - (if oddChar then (n-1)*(n-2)/2 else 0)

theorem knownResiduals : residual 2 2 false = 42 ∧ residual 2 3 true = 267 ∧
    residual 3 2 false = 952 := by decide

#print axioms wordCompatibility
#print axioms polynomialCompatibility
#print axioms lineQuotientZero
#print axioms commutatorCoordinate
#print axioms commutatorQuotient
#print axioms graphOddCorrection
#print axioms graphEvenCorrection
#print axioms knownResiduals
end AlternatingSpectrumAgent30
