import Lean

namespace PositiveWidth5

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

def eps : Rat := 1/1000

def limits (n : Nat) : Rat × Rat :=
  if n = 17 then (141/100,71/50) else (0,eps)

def InDomain (x : Nat → Rat) : Prop :=
  ∀ n, (limits n).1 ≤ x n ∧ x n ≤ (limits n).2

def paramBase (n : Nat) : Rat :=
  match n with
  | 0 => 1 | 1 => 2 | 2 => 3
  | 3 => -1 | 4 => -1/2 | 5 => -1/3
  | 6 => 0 | 7 => -3/2 | 8 => -8/3
  | _ => 1

def paramSign (n : Nat) : Rat :=
  if n=0 ∨ n=2 ∨ n=4 ∨ n=6 ∨ n=8 ∨ n=12 ∨ n=13 ∨ n=15 then -1 else 1

def paramExpr (n : Nat) : Expr :=
  .add (.const (paramBase n)) (.mul (.const (paramSign n)) (.var n))
def tExpr : Expr := .var 17

def pExpr (j : Nat) : Expr :=
  .sub (.mul tExpr (paramExpr j)) (.mul (paramExpr 9) (paramExpr (14+j)))
def qExpr (j : Nat) : Expr :=
  .sub (.mul tExpr (paramExpr (3+j))) (.mul (paramExpr (10+j)) (paramExpr 13))
def dExpr (j : Nat) : Expr :=
  .sub (.mul tExpr (paramExpr (6+j))) (.mul (paramExpr (10+j)) (paramExpr (14+j)))
def lam (j : Nat) : Rat := if j=0 then 7/6 else if j=1 then -8/3 else 3/2
def wExpr (j : Nat) : Expr :=
  .mul (.const (lam j)) (.sub (.mul (.const (paramBase (6+j))) tExpr) (.const 1))
def termExpr (j k l : Nat) : Expr :=
  .mul (.mul (wExpr j) (.mul (pExpr j) (qExpr j))) (.mul (dExpr k) (dExpr l))
def H : Expr :=
  .sub (.const 0) (.add (termExpr 0 1 2) (.add (termExpr 1 0 2) (termExpr 2 0 1)))
def sumExpr : Nat → Expr
  | 0 => .const 0
  | k+1 => .add (sumExpr k) (.var k)
def G : Expr := .sub H (sumExpr 17)
def baseEnv (t : Rat) (n : Nat) : Rat := if n=17 then t else 0

theorem G_affine : ∀ i : Fin 17, affine i.val G = true := by
  intro i
  rcases i with ⟨i,hi⟩
  have hc : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 ∨ i=8 ∨ i=9 ∨ i=10 ∨ i=11 ∨ i=12 ∨ i=13 ∨ i=14 ∨ i=15 ∨ i=16 := by omega
  rcases hc with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl
#print axioms G_affine
end PositiveWidth5
