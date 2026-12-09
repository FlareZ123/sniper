import Std

/-! Finite algebra core for the binary quadratic-primary (2,2) obstruction.
    GF(4) encoded by 0,1,a,a+1 with a^2+a+1=0.
    No native_decide, external solver, or sorry is used. -/
namespace AU22Carrier49

set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- The nonzero character equation for five nested carriers.
theorem fourierCounts (a b p : Nat) (hab : a <= b) (hbp : b <= p)
    (hp : p <= 5) (eq : 16*a+p = 4*b+1) (ha : 0 < a) :
    a = 1 ∧ b = 5 ∧ p = 5 := by omega

abbrev F := Fin 4

def add (a b : F) : F := Fin.ofNat 4 (a.val ^^^ b.val)
def mul (a b : F) : F :=
  match a.val with
  | 0 => 0
  | 1 => b
  | 2 => match b.val with
         | 0 => 0 | 1 => 2 | 2 => 3 | _ => 1
  | _ => match b.val with
         | 0 => 0 | 1 => 3 | 2 => 1 | _ => 2

def sq (a : F) : F := mul a a

def poly2 (a b c t : F) : F := add (add a (mul b t)) (mul c (sq t))
def poly3 (a b c d t : F) : F := add (poly2 a b c t) (mul d (mul (sq t) t))

-- A four-point polynomial evaluation determines all four coefficients.
theorem cubicZero : ∀ a b c d : F,
    (∀ t : F, poly3 a b c d t = 0) → a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 := by decide

-- For the 11 diagonal, the chart coordinates have support {1,t,t^2}.
-- Alignment and nonvanishing force a nonzero constant scalar, including
-- at the omitted projective point after rehomogenization.
theorem chart11 : ∀ a b c d e f : F,
    (∀ t : F, poly2 d e f t = mul t (poly2 a b c t)) →
    (∀ t : F, poly2 a b c t ≠ 0) →
    a ≠ 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 ∧ e = a ∧ f = 0 := by decide

-- All three normalized graph coefficients must be distinct and nonzero.
-- They are h01 + k*h11 as k runs through the three nonzero scalars.
theorem graphCoefficients : ∀ u v : F,
    let x := add u v
    let y := add u (mul 2 v)
    let z := add u (mul 3 v)
    (x ≠ 0 ∧ y ≠ 0 ∧ z ≠ 0 ∧ x ≠ y ∧ y ≠ z ∧ x ≠ z) →
    u = 0 ∧ v ≠ 0 := by decide

-- A nonzero semilinear coefficient prevents a scalar-linear graph:
-- the two evaluations at 1 and alpha cannot both vanish.
theorem noLinearGraph : ∀ r c : F,
    c ≠ 0 → ¬ (∀ s : F, add (mul r s) (mul c (sq s)) = 0) := by decide

-- A binary-linear endomorphism P of K preserving the extra slope alpha
-- is determined by P(1) and P(alpha). The explicit scalar equation is
-- sufficient for this elementary reduction.
theorem extraSlope : ∀ p q : F,
    q = mul 2 p → ∀ s : F,
    (match s.val with | 0 => 0 | 1 => p | 2 => q | _ => add p q) = mul p s := by decide

#print axioms fourierCounts
#print axioms cubicZero
#print axioms chart11
#print axioms graphCoefficients
#print axioms noLinearGraph
#print axioms extraSlope
end AU22Carrier49
