import Lean

namespace PositiveWidth6

inductive Expr where
  | const : Rat → Expr
  | var : Nat → Expr
  | add : Expr → Expr → Expr
  | sub : Expr → Expr → Expr
  | mul : Expr → Expr → Expr
  deriving Repr, DecidableEq

def eval (x : Nat → Rat) : Expr → Rat
  | .const a => a
  | .var n => x n
  | .add a b => eval x a + eval x b
  | .sub a b => eval x a - eval x b
  | .mul a b => eval x a * eval x b

def derive (n : Nat) : Expr → Expr
  | .const _ => .const 0
  | .var i => .const (if i = n then 1 else 0)
  | .add a b => .add (derive n a) (derive n b)
  | .sub a b => .sub (derive n a) (derive n b)
  | .mul a b => .add (.mul (derive n a) b) (.mul a (derive n b))

def occurs (n : Nat) : Expr → Bool
  | .const _ => false
  | .var i => i == n
  | .add a b | .sub a b | .mul a b => occurs n a || occurs n b

def affine (n : Nat) : Expr → Bool
  | .const _ | .var _ => true
  | .add a b | .sub a b => affine n a && affine n b
  | .mul a b => affine n a && affine n b && (!occurs n a || !occurs n b)

def eps : Rat := 1 / 1000

def limits (n : Nat) : Rat × Rat :=
  if n = 20 then (79/100,4/5) else (0,eps)

def InDomain (x : Nat → Rat) : Prop :=
  ∀ n, (limits n).1 ≤ x n ∧ x n ≤ (limits n).2

def A (i : Nat) : Rat :=
  if i = 0 ∨ i = 1 then 1 else if i = 4 then -8/7 else -4
def dSign (_i : Nat) : Rat := -1
def eSign (i : Nat) : Rat := if i = 2 ∨ i = 3 then -1 else 1
def vSign (i : Nat) : Rat := if i = 4 then -1 else 1
def uSign (i : Nat) : Rat := if i = 0 ∨ i = 2 then -1 else 1

def tExpr : Expr := .var 20
def dExpr (i : Nat) : Expr := .add (.const (A i)) (.mul (.const (dSign i)) (.var i))
def eExpr (i : Nat) : Expr := .add (.const (-A i)) (.mul (.const (eSign i)) (.var (5+i)))
def vExpr (i : Nat) : Expr := .add (.const 1) (.mul (.const (vSign i)) (.var (10+i)))
def uExpr (i : Nat) : Expr := .add (.const 1) (.mul (.const (uSign i)) (.var (15+i)))

def pExpr (i : Nat) : Expr :=
  .sub (.mul tExpr (dExpr i)) (.mul (vExpr i) (uExpr i))
def rExpr (i : Nat) : Expr :=
  .sub (.mul tExpr (eExpr i)) (.mul (vExpr i) (uExpr ((i+1)%5)))

def prod5 (p : Nat → Expr) : Expr :=
  .mul (.mul (.mul (.mul (p 0) (p 1)) (p 2)) (p 3)) (p 4)

def G : Expr := .sub (prod5 rExpr) (prod5 pExpr)

def baseEnv (t : Rat) (n : Nat) : Rat := if n = 20 then t else 0

theorem G_affine : ∀ i : Fin 20, affine i.val G = true := by decide

#print axioms G_affine
end PositiveWidth6
