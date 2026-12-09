import Std

-- Algebraic concatenation and the reversed-transposed normalization.
-- These integer polynomial identities also hold after reduction modulo P.
theorem chainSplit (l r i j p q : Int)
    (hl : i = -l * p) (hr : j = -r * q) :
    r*i + l*(j-r) = -(l*r)*(p+q+1) := by
  grind

theorem chainRowStep (x y p : Int) (hy : y = 1+x) :
    (p-x) - y*(-1) = p+1 := by
  omega

theorem chainPair (p0 p1 q0 q1 k : Int) :
    (p0+q0+1)+k*(p1+q1+1) =
      (p0+k*p1)+(q0+k*q1)+1+k := by
  grind

theorem chainPairFour (p0 p1 p2 p3 q0 q1 q2 q3 a b c : Int) :
    (p0+q0+1)+a*(p1+q1+1)+b*(p2+q2+1)+c*(p3+q3+1) =
      (p0+a*p1+b*p2+c*p3)+(q0+a*q1+b*q2+c*q3)+1+a+b+c := by
  grind

def primeMod : Nat := 2305843009213693921
def goldenResidue : Nat := 1461179484001767453

theorem goldenModularRoot :
    (goldenResidue^4+3*goldenResidue^2+1) % primeMod = 0 := by decide

theorem goldenUnit :
    ((1+goldenResidue)*1547504576764636862) % primeMod = 1 := by decide

#print axioms chainSplit
#print axioms chainRowStep
#print axioms chainPair
#print axioms chainPairFour
#print axioms goldenModularRoot
#print axioms goldenUnit

namespace ChainWord90
-- true is a row, false a column. A column preceding a row is an edge.
def rows : List Bool → Nat
  | [] => 0
  | b::w => (if b then 1 else 0) + rows w

def cols : List Bool → Nat
  | [] => 0
  | b::w => (if b then 0 else 1) + cols w

-- Deletion/inclusion recurrence at the first letter.
def eval (x : Int) : List Bool → Int
  | [] => 1
  | true::w => (1+x)*eval x w
  | false::w => eval x w + x*(1+x)^cols w

theorem rowsAppend (u v : List Bool) : rows (u++v) = rows u + rows v := by
  induction u with
  | nil => simp [rows]
  | cons b w ih => simp [rows, ih, Nat.add_assoc]

theorem colsAppend (u v : List Bool) : cols (u++v) = cols u + cols v := by
  induction u with
  | nil => simp [cols]
  | cons b w ih => simp [cols, ih, Nat.add_assoc]

theorem concatEval (x : Int) (u v : List Bool) :
    eval x (u++v) = (1+x)^cols v * eval x u +
      (1+x)^rows u * (eval x v - (1+x)^cols v) := by
  induction u with
  | nil => simp [eval, rows]; omega
  | cons b w ih =>
    cases b
    · simp only [List.cons_append, eval, rows, Bool.false_eq_true, ite_false,
        Nat.zero_add, colsAppend, ih, Int.pow_add]
      grind
    · simp only [List.cons_append, eval, rows, ite_true, ih,
        Int.pow_add, Int.pow_one]
      grind

-- Reverse order and interchange the two sides.
def dual (w : List Bool) := (w.map not).reverse

theorem dualCons (b : Bool) (w : List Bool) :
    dual (b::w) = dual w ++ [!b] := by simp [dual]

theorem dualCols (w : List Bool) : cols (dual w) = rows w := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    cases b <;> simp [dualCons, rows, cols, colsAppend, ih] <;> omega

theorem dualRows (w : List Bool) : rows (dual w) = cols w := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    cases b <;> simp [dualCons, rows, cols, rowsAppend, ih] <;> omega

theorem dualEval (x : Int) (w : List Bool) : eval x (dual w) = eval x w := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    cases b <;> simp [dualCons, concatEval, cols, eval, ih, dualRows] <;> grind
end ChainWord90

#print axioms ChainWord90.concatEval
#print axioms ChainWord90.dualEval
