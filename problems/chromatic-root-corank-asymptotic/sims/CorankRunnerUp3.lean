import Std
namespace CorankRunnerUp3
inductive Mask | none | x | y | both deriving DecidableEq, Repr

def hasX : Mask -> Bool
  | .x | .both => true
  | _ => false

def hasY : Mask -> Bool
  | .y | .both => true
  | _ => false

def inter (a b : Mask) : Nat :=
  (if hasX a && hasX b then 1 else 0) + (if hasY a && hasY b then 1 else 0)

def merge : Mask -> Mask
  | .none => .none
  | _ => .x

def cc (a b : Mask) : Nat := if a = .both ∧ b = .both then 1 else 0

def xy (a b : Mask) : Nat := if (a = .x ∧ b = .y) ∨ (a = .y ∧ b = .x) then 1 else 0

theorem edgeCoefficient (a b : Mask) :
  (inter a b : Int) - (inter (merge a) (merge b) : Int) =
  (cc a b : Int) - (xy a b : Int) := by
  cases a <;> cases b <;> decide

def totalCC (es : List (Mask × Mask)) : Nat := (es.map fun e => cc e.1 e.2).sum

def totalXY (es : List (Mask × Mask)) : Nat := (es.map fun e => xy e.1 e.2).sum

def coeff (es : List (Mask × Mask)) : Int :=
  (es.map fun e => (inter e.1 e.2 : Int) - (inter (merge e.1) (merge e.2) : Int)).sum

theorem totalCoefficient (es : List (Mask × Mask)) :
  coeff es = (totalCC es : Int) - (totalXY es : Int) := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    rcases e with ⟨a,b⟩
    simp only [coeff, totalCC, totalXY, List.map_cons, List.sum_cons] at ih ⊢
    have h := edgeCoefficient a b
    omega

theorem edgeBudget (ell a b u eCC eXY : Nat)
  (h1 : a+b+u ≤ 2*ell) (_h2 : 2*eCC ≤ u) (h3 : 2*(eCC+eXY) ≤ a+b+u) :
  eCC+eXY ≤ ell := by omega

theorem positiveOneDefect (a b u eCC eXY : Nat)
  (h1 : a+b+u ≤ 2) (h2 : 2*eCC ≤ u) (h3 : 2*(eCC+eXY) ≤ a+b+u)
  (hp : (eXY : Int) < (eCC : Int)) :
  a=0 ∧ b=0 ∧ u=2 ∧ eCC=1 ∧ eXY=0 := by omega

theorem exactBlockBudget (k b a y u : Nat)
  (h : a+y+u+2*k=2*(b+1)) (hmax : b ≤ k) (hu : u=2) :
  b=k ∧ a=0 ∧ y=0 := by omega

theorem noThetaBlock (k c b : Nat) (hc : c ≤ b+1) (hb : b ≤ k) (hne : c ≠ k+1) : c ≤ k := by omega

theorem fullExcess (k c b a y u : Nat) (hc : c=k+1) (hb : b ≤ k)
    (h : a+y+u+2*c=2*(b+1)) : b=k ∧ a=0 ∧ y=0 ∧ u=0 := by omega

#print axioms edgeCoefficient
#print axioms totalCoefficient
#print axioms edgeBudget
#print axioms positiveOneDefect
#print axioms exactBlockBudget
#print axioms noThetaBlock
#print axioms fullExcess
end CorankRunnerUp3
