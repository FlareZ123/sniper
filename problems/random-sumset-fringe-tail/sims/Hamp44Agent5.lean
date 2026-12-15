import Std

/- Finite arithmetic and local combinatorial certificate for the independent
   HAMP 4.4 review. No probability-library axioms are introduced. -/
namespace Hamp44Agent5

inductive PairState where
  | empty | left | right
  deriving DecidableEq, Repr

def left : PairState -> Bool
  | .left => true
  | _ => false

def right : PairState -> Bool
  | .right => true
  | _ => false

def missing (l r : Bool) : Nat := if !l && !r then 1 else 0

def zeros (x y : PairState) : Nat :=
  missing (left x) (right y) + missing (left y) (right x)

-- Rows and columns: 00, 10, 01. These are the nine allowed joint states
-- after conditioning on absence of the mirror sum.
theorem mirrorTable :
  [ [zeros .empty .empty, zeros .empty .left, zeros .empty .right],
    [zeros .left .empty, zeros .left .left, zeros .left .right],
    [zeros .right .empty, zeros .right .left, zeros .right .right] ] =
  [[2,1,1],[1,0,1],[1,1,0]] := by decide +kernel

-- A missing sum must have both own-index bits absent (anchored zero).
theorem missingDominated (sumPresent leftBit rightBit : Bool)
    (hl : leftBit = true -> sumPresent = true)
    (hr : rightBit = true -> sumPresent = true) :
    (if sumPresent then 0 else 1 : Nat) <= missing leftBit rightBit := by
  cases sumPresent <;> cases leftBit <;> cases rightBit <;> simp_all [missing]

structure Params where
  a : Rat
  b : Rat
  z : Rat
  Q : Rat
  deriving DecidableEq, Repr

def c (p : Params) : Rat := p.b + (1-p.b)*p.z
def d (p : Params) : Rat := 1 - (1-p.a)*c p

def step (p : Params) : Params :=
  let b' := p.b / c p
  if b' < p.a then
    ⟨b', p.a, c p, p.Q*p.a/d p⟩
  else
    ⟨p.a, b', c p, p.Q*p.a/d p⟩

def p0 : Params := ⟨1/2,1/2,2,1⟩
def p1 : Params := step p0
def p2 : Params := step p1
def p3 : Params := step p2
def p4 : Params := step p3
def p5 : Params := step p4
def p6 : Params := step p5

abbrev admissible (p : Params) : Prop :=
  0 < p.a ∧ p.a < 1 ∧ 0 < p.b ∧ p.b < 1 ∧ 1 <= p.z ∧ 0 < d p

theorem stepsAdmissible : admissible p0 ∧ admissible p1 ∧ admissible p2 ∧
    admissible p3 ∧ admissible p4 ∧ admissible p5 := by decide +kernel

theorem stepFour : p4 = ⟨32/101,1/3,101/92,1840/259⟩ := by decide +kernel

def u (p : Params) : Rat := (1-p.a)*(1-p.b)
def v (p : Params) : Rat := p.a*(1-p.b)
def w (p : Params) : Rat := (1-p.a)*p.b

def H (p : Params) : Rat := u p * p.z + v p + w p

def T (p : Params) : Rat :=
  u p * u p * p.z * p.z + 2*u p*(v p+w p)*p.z +
  v p*v p + w p*w p + 2*v p*w p*p.z

def terminal (p : Params) : Rat :=
  p.Q*(1 + (p.z-1)*u p*(1+H p)/(1-T p))

theorem terminalFour : T p4 < 1 ∧
    terminal p4 = (132008960/10364921 : Rat) ∧ terminal p4 < 13 := by decide +kernel

theorem terminalSix : T p6 < 1 ∧
    terminal p6 = (1490864433004544/125316052464449 : Rat) ∧ terminal p6 < 12 := by decide +kernel

-- Numerics of the original source's proved comparisons (Theorem 3.20).
theorem sourcePrefix : (18713/100000 : Rat) > 18614/100000 ∧
    (18434/100000 : Rat) > 16019/100000 ∧
    (15728/100000 : Rat) > 12255/100000 ∧
    (12165/100000 : Rat) > 12119/100000 ∧
    (11801/100000 : Rat) > 8523/100000 ∧
    (8188/100000 : Rat) > 5700/100000 := by decide +kernel

theorem tailThreshold : (256 : Rat)*(5355/100000) > 13 := by decide +kernel

-- The exact final comparison once weights have been cleared of denominators.
theorem renewalGap (U W U' : Nat) (h : W < U) (rec : U' = U+W) :
    U' < 2*U := by omega

theorem renewalMonotone (U W U' : Nat) (rec : U' = U+W) : U <= U' := by omega

-- Algebraic weighted sum of the nine mirror states.
theorem mirrorPolynomial (u v w z : Rat) :
  u*u*z^2 + u*v*z + u*w*z + v*u*z + v*v + v*w*z +
  w*u*z + w*v*z + w*w =
  u*u*z*z+2*u*(v+w)*z+v*v+w*w+2*v*w*z := by grind

-- All-tail criterion for the exact normalized renewal formula.
theorem tailMonotone (U W : Nat -> Rat)
    (rec : forall k, U (k+1) = U k + W (k+1))
    (nonneg : forall k, 0 <= W k) (start : 13 < U 6) :
    forall j, 13 < U (6+j) := by
  intro j
  induction j with
  | zero => exact start
  | succ j ih =>
    have h := rec (6+j)
    have g := nonneg (6+j+1)
    grind

theorem tailOrder (U W ell : Nat -> Rat)
    (rec : forall k, U (k+1) = U k + W (k+1))
    (nonneg : forall k, 0 <= W k) (start : 13 < U 6)
    (bound : forall k, W k < 13)
    (norm : forall k, ell k = U k / (2:Rat)^(k+2)) :
    forall j, ell (6+j+1) < ell (6+j) := by
  intro j
  let k := 6+j
  have h : 13 < U k := tailMonotone U W rec nonneg start j
  have g : W (k+1) < 13 := bound (k+1)
  have t : U (k+1) < 2*U k := by
    have := rec k
    grind
  change ell (k+1) < ell k
  rw [norm, norm]
  have hp : 0 < (2:Rat)^(k+2) := Rat.pow_pos (by decide)
  have hp' : 0 < (2:Rat)^(k+1+2) := Rat.pow_pos (by decide)
  apply (Rat.div_lt_iff hp').2
  have e : (2:Rat)^(k+1+2) = (2:Rat)^(k+2)*2 := by
    have h : k+1+2 = k+2+1 := by omega
    rw [h, Rat.pow_succ]
  rw [e]
  have hn : (2:Rat)^(k+2) ≠ 0 := by grind
  have hcancel : U k / (2:Rat)^(k+2) * ((2:Rat)^(k+2)*2) = 2*U k := by
    rw [← Rat.mul_assoc (U k / (2:Rat)^(k+2))]
    -- Explicit cancellation, avoiding a nonzero denominator assumption hidden in division.
    grind
  rw [hcancel]
  exact t

#print axioms mirrorPolynomial
#print axioms tailMonotone
#print axioms tailOrder
#print axioms mirrorTable
#print axioms missingDominated
#print axioms stepsAdmissible
#print axioms stepFour
#print axioms terminalFour
#print axioms terminalSix
#print axioms sourcePrefix
#print axioms tailThreshold
#print axioms renewalGap
#print axioms renewalMonotone
end Hamp44Agent5
