import Lean

/-! Algebraic support for MO84877: a cubic quaternion norm-map not in the
word-generated family. No mathlib dependency. The matrix variable is the
complexification of (z,w) -> [[z,w],[-conj w,conj z]].
-/
namespace QuaternionWords64
open Lean.Grind
variable {K : Type} [CommRing K]

structure M (K : Type) where
  a : K
  b : K
  c : K
  d : K

def mul (X Y : M K) : M K :=
  ⟨X.a*Y.a+X.b*Y.c, X.a*Y.b+X.b*Y.d,
   X.c*Y.a+X.d*Y.c, X.c*Y.b+X.d*Y.d⟩
def adj (X : M K) : M K := ⟨X.d,-X.b,-X.c,X.a⟩
def det (X : M K) : K := X.a*X.d-X.b*X.c
def one : M K := ⟨1,0,0,1⟩
def scale (t : K) (X : M K) : M K := ⟨t*X.a,t*X.b,t*X.c,t*X.d⟩
def zero : M K := ⟨0,0,0,0⟩
def outer (u v r s : K) : M K := ⟨u*r,u*s,v*r,v*s⟩
def wedge (X Y : M K) : K := X.a*Y.c-X.c*Y.a

theorem mul_assoc (X Y Z : M K) : mul (mul X Y) Z = mul X (mul Y Z) := by
  cases X; cases Y; cases Z; simp [mul]; congr <;> grind

theorem one_mul (X : M K) : mul one X = X := by
  cases X; simp [mul,one]; congr <;> grind

theorem mul_one (X : M K) : mul X one = X := by
  cases X; simp [mul,one]; congr <;> grind

theorem adj_mul (X Y : M K) : adj (mul X Y) = mul (adj Y) (adj X) := by
  cases X; cases Y; simp [adj,mul]; congr <;> grind

theorem adj_adj (X : M K) : adj (adj X) = X := by
  cases X; simp [adj]; congr <;> grind

theorem adj_one : adj (one : M K) = one := by
  simp [adj,one]; congr <;> grind

theorem det_mul (X Y : M K) : det (mul X Y) = det X * det Y := by
  simp [det,mul]; grind

theorem cancel_pos_neg (X : M K) (t : K) :
    mul (mul X (scale t one)) (adj X) = scale (t*det X) one := by
  cases X; simp [mul,scale,one,adj,det]; congr <;> grind

theorem cancel_neg_pos (X : M K) (t : K) :
    mul (mul (adj X) (scale t one)) X = scale (t*det X) one := by
  cases X; simp [mul,scale,one,adj,det]; congr <;> grind

theorem det_outer (u v r s : K) : det (outer u v r s) = 0 := by
  simp [det,outer]; grind

theorem adj_outer (u v r s : K) : adj (outer u v r s) = outer (-s) r (-v) u := by
  simp [adj,outer]; congr <;> grind

-- Candidate in complexified matrix coordinates: on real quaternions
-- gamma=(1+i*sqrt(3))/2 and delta=conj gamma, so gamma+delta=gamma*delta=1.
def candidate (gamma delta : K) (X : M K) : M K :=
  ⟨X.a^3, X.b*(X.a*X.d+gamma*det X),
    X.c*(X.a*X.d+delta*det X), X.d^3⟩

theorem candidate_det (gamma delta : K) (hs : gamma+delta=1)
    (hp : gamma*delta=1) (X : M K) : det (candidate gamma delta X) = det X ^ 3 := by
  simp [det,candidate]
  grind

theorem candidate_scale (gamma delta t : K) (X : M K) :
    candidate gamma delta (scale t X) = scale (t^3) (candidate gamma delta X) := by
  cases X; simp [candidate,scale,det]; congr <;> grind

-- On the rank-one cone the image of C X Y depends only on the column
-- of X, and the image of C adj(X) Y depends only on the row of X.
theorem pos_wedge (C A B : M K) (u v r s t w : K) :
    wedge (mul (mul C (outer u v r s)) A)
          (mul (mul C (outer u v t w)) B) = 0 := by
  simp [wedge,mul,outer]; grind

theorem neg_wedge (C A B : M K) (u v r s t w : K) :
    wedge (mul (mul C (adj (outer u v r s))) A)
          (mul (mul C (adj (outer t w r s))) B) = 0 := by
  simp [wedge,mul,adj,outer]; grind

theorem candidate_pos_witness (gamma delta : K) :
    wedge (candidate gamma delta (outer 1 1 1 1))
          (candidate gamma delta (outer 1 1 1 2)) = 1 := by
  simp [candidate,wedge,outer,det]; grind

theorem candidate_neg_witness (gamma delta : K) :
    wedge (candidate gamma delta (outer 1 1 1 1))
          (candidate gamma delta (outer 1 2 1 1)) = 3 := by
  simp [candidate,wedge,outer,det]; grind

theorem candidate_nonradial (gamma delta : K) (h01 : (1:K) ≠ 0) :
    ∃ X : M K, det X = 0 ∧ candidate gamma delta X ≠ zero := by
  refine ⟨outer 1 1 1 1, det_outer _ _ _ _, ?_⟩
  intro h
  have ha := congrArg M.a h
  simp [candidate,outer,zero,Semiring.pow_succ,Semiring.pow_zero,Semiring.mul_one] at ha
  exact h01 ha

theorem candidate_not_pos_head (gamma delta : K) (C : M K)
    (tail : M K → M K) (h01 : (1:K) ≠ 0) :
    ¬ (∀ X : M K, det X=0 → candidate gamma delta X = mul (mul C X) (tail X)) := by
  intro h
  have h1 := h (outer 1 1 1 1) (det_outer _ _ _ _)
  have h2 := h (outer 1 1 1 2) (det_outer _ _ _ _)
  have hz := pos_wedge C (tail (outer 1 1 1 1)) (tail (outer 1 1 1 2)) 1 1 1 1 1 2
  rw [← h1, ← h2, candidate_pos_witness] at hz
  exact h01 hz

theorem candidate_not_neg_head (gamma delta : K) (C : M K)
    (tail : M K → M K) (h30 : (3:K) ≠ 0) :
    ¬ (∀ X : M K, det X=0 → candidate gamma delta X = mul (mul C (adj X)) (tail X)) := by
  intro h
  have h1 := h (outer 1 1 1 1) (det_outer _ _ _ _)
  have h2 := h (outer 1 2 1 1) (det_outer _ _ _ _)
  have hz := neg_wedge C (tail (outer 1 1 1 1)) (tail (outer 1 2 1 1)) 1 1 1 1 1 2
  rw [← h1, ← h2, candidate_neg_witness] at hz
  exact h30 hz

-- Opposite-sign bridges vanish identically precisely for a scalar constant.
def bridge (A : M K) (r s : K) : K := r*(A.a*(-s)+A.b*r)+s*(A.c*(-s)+A.d*r)
theorem bridge_scalar (A : M K) (h : ∀ r s : K, bridge A r s = 0) :
    A = scale A.a one := by
  have hb := h 1 0
  have hc := h 0 1
  have hd := h 1 1
  cases A; simp [bridge,scale,one] at *; congr <;> grind

-- Literal word semantics, including arbitrary composition and conjugation.
inductive Letter (K : Type) where
  | const : M K → Letter K
  | pos : Letter K
  | neg : Letter K

def letterEval (x : M K) : Letter K → M K
  | .const c => c
  | .pos => x
  | .neg => adj x

def eval (x : M K) : List (Letter K) → M K
  | [] => one
  | l :: ls => mul (letterEval x l) (eval x ls)

def adjLetter : Letter K → Letter K
  | .const c => .const (adj c)
  | .pos => .neg
  | .neg => .pos

def invWord (w : List (Letter K)) := w.reverse.map adjLetter

theorem eval_append (x : M K) (u v : List (Letter K)) :
    eval x (u ++ v) = mul (eval x u) (eval x v) := by
  induction u with
  | nil => simp [eval,one_mul]
  | cons l ls ih => simp [eval,ih,mul_assoc]

theorem letter_adjoint (x : M K) (l : Letter K) :
    letterEval x (adjLetter l) = adj (letterEval x l) := by
  cases l <;> simp [letterEval,adjLetter,adj_adj]

theorem eval_inv (x : M K) (w : List (Letter K)) : eval x (invWord w) = adj (eval x w) := by
  induction w with
  | nil => simp [eval,invWord,adj_one]
  | cons l ls ih =>
    simp [invWord,List.reverse_cons,List.map_append,eval_append,eval,mul_one,letter_adjoint,adj_mul] at *
    rw [ih]

def substLetter (w : List (Letter K)) : Letter K → List (Letter K)
  | .const c => [.const c]
  | .pos => w
  | .neg => invWord w

def substWord (u v : List (Letter K)) := u.flatMap (substLetter v)

theorem eval_subst_letter (x : M K) (v : List (Letter K)) (l : Letter K) :
    eval x (substLetter v l) = letterEval (eval x v) l := by
  cases l <;> simp [substLetter,eval,letterEval,mul_one,eval_inv]

theorem eval_subst (x : M K) (u v : List (Letter K)) :
    eval x (substWord u v) = eval (eval x v) u := by
  induction u with
  | nil => simp [substWord,eval]
  | cons l ls ih =>
    simp [substWord,eval_append,eval_subst_letter,eval, List.flatMap_cons] at *
    rw [ih]

#print axioms candidate_det
#print axioms candidate_scale
#print axioms candidate_nonradial
#print axioms candidate_not_pos_head
#print axioms candidate_not_neg_head
#print axioms cancel_pos_neg
#print axioms cancel_neg_pos
#print axioms bridge_scalar
#print axioms eval_append
#print axioms eval_inv
#print axioms eval_subst
end QuaternionWords64
