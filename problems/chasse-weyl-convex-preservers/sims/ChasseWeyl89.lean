import Std

namespace ChasseWeyl89

-- Coefficient sequences in the translated variable x=z-a. This identity is
-- coefficientwise for arbitrary rational sequences (not bounded-degree tests).
def Coeff := Nat → Rat

def mulX (p : Coeff) : Coeff
  | 0 => 0
  | n+1 => p n

def deriv (p : Coeff) : Coeff := fun n => (n+1 : Nat) * p (n+1)

def eulerTwo (p : Coeff) : Coeff := fun n => (n+2 : Nat) * p n

theorem weighted_derivative_identity (p : Coeff) :
    deriv (mulX (mulX p)) = mulX (eulerTwo p) := by
  funext n
  cases n with
  | zero => simp [deriv, mulX]
  | succ n => simp [deriv, mulX, eulerTwo, Nat.add_assoc]

-- Normalized monomial operators: false=M_x, true=D, in application order.
-- An arbitrary scalar multiple is handled in the final theorem.
def step (op : Bool) (v : Nat × Rat) : Nat × Rat :=
  if op then (v.1-1, (v.1 : Rat)*v.2) else (v.1+1, v.2)

def eval (ops : List Bool) (n : Nat) : Rat :=
  (ops.foldl (fun v op => step op v) (n,1)).2

theorem count_sum (ops : List Bool) :
    ops.count false + ops.count true = ops.length := by
  induction ops with
  | nil => decide
  | cons h t ih => cases h <;> simp at * <;> omega

theorem two_ops (ops : List Bool) (hm : ops.count false = 1)
    (hd : ops.count true = 1) : ops = [false,true] ∨ ops = [true,false] := by
  have hlen := count_sum ops
  have h : ops.length = 2 := by omega
  cases ops with
  | nil => simp at h
  | cons x tail =>
    cases tail with
    | nil => simp at h
    | cons y rest =>
      have hr : rest.length = 0 := by simpa [List.length_cons] using Nat.add_right_cancel (Nat.add_right_cancel h)
      have he := List.eq_nil_of_length_eq_zero hr
      subst rest
      cases x <;> cases y <;> simp_all

-- A factor D^k M_(x^d) applies d copies of M_x, then k copies of D.
def word (f : Nat × Nat) : List Bool :=
  List.replicate f.2 false ++ List.replicate f.1 true

def flatten : List (Nat × Nat) → List Bool
  | [] => []
  | f :: fs => word f ++ flatten fs

theorem flatten_mult (fs : List (Nat × Nat)) :
    (flatten fs).count false = (fs.map Prod.snd).sum := by
  induction fs with
  | nil => rfl
  | cons f fs ih => simp [flatten, word, List.count_append, List.count_replicate, ih]

theorem flatten_deriv (fs : List (Nat × Nat)) :
    (flatten fs).count true = (fs.map Prod.fst).sum := by
  induction fs with
  | nil => rfl
  | cons f fs ih => simp [flatten, word, List.count_append, List.count_replicate, ih]

theorem no_normalized_factorization (fs : List (Nat × Nat))
    (hm : (fs.map Prod.snd).sum = 1) (hd : (fs.map Prod.fst).sum = 1)
    (c : Rat) : ¬ (c * eval (flatten fs) 0 = 2 ∧
                 c * eval (flatten fs) 1 = 3) := by
  have h1 := flatten_mult fs
  have h2 := flatten_deriv fs
  rw [hm] at h1
  rw [hd] at h2
  rcases two_ops (flatten fs) h1 h2 with h | h <;> rw [h] <;> simp [eval, step] <;> grind

-- C223 witness: exact low-degree coefficient checks over Z.
def TmonCoeff (degree n : Nat) : Int :=
  (if n = degree then 1 - (degree : Int) + 9 * degree * (degree-1 : Nat) else 0) +
  (if n+1 = degree then 2 * degree else 0)

theorem t_one : TmonCoeff 0 0 = 1 := by decide
theorem t_z : TmonCoeff 1 1 = 0 ∧ TmonCoeff 1 0 = 2 := by decide
theorem t_zsq : TmonCoeff 2 2 = 17 ∧ TmonCoeff 2 1 = 4 := by decide

#print axioms weighted_derivative_identity
#print axioms count_sum
#print axioms two_ops
#print axioms flatten_mult
#print axioms flatten_deriv
#print axioms no_normalized_factorization
#print axioms t_one
#print axioms t_z
#print axioms t_zsq

end ChasseWeyl89
