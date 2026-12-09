import Std

namespace IncidenceForest96

-- A variable-rooted alternating incidence tree. EForest lists child clauses;
-- VForest lists child variables of one clause (or independent roots).
mutual
  inductive VarTree : Type where
    | node : EForest -> VarTree
  inductive EForest : Type where
    | nil : EForest
    | cons : VForest -> EForest -> EForest
  inductive VForest : Type where
    | nil : VForest
    | cons : VarTree -> VForest -> VForest
end

def cross (xs ys : List Nat) : List Nat :=
  xs.flatMap (fun x => ys.map (fun y => x * y))

def total (xs : List (Bool × Nat)) : Nat := (xs.map Prod.snd).sum

def nonall (xs : List (Bool × Nat)) : Nat :=
  total (xs.filter fun p => !p.1)

def prependRows (b : Bool) (xs : List Nat) (ys : List (Bool × Nat)) : List (Bool × Nat) :=
  xs.flatMap (fun x => ys.map (fun p => (b && p.1, x * p.2)))

-- Literal weighted enumeration. A row is retained exactly when each clause
-- has some unselected incident variable; the flag records all roots selected.
mutual
  def vEnum (z : Nat) : VarTree -> Bool -> List Nat
    | .node es, b => (eEnum z es b).map (fun x => (if b then z else 1) * x)
  def eEnum (z : Nat) : EForest -> Bool -> List Nat
    | .nil, _ => [1]
    | .cons vs es, b =>
      cross (((vfEnum z vs).filter fun p => !(b && p.1)).map Prod.snd)
        (eEnum z es b)
  def vfEnum (z : Nat) : VForest -> List (Bool × Nat)
    | .nil => [(true,1)]
    | .cons t vs => prependRows false (vEnum z t false) (vfEnum z vs) ++
                    prependRows true (vEnum z t true) (vfEnum z vs)
end

-- Dynamic programming, with only two numbers at a variable/edge boundary.
-- The pair for a list of variable roots is (total, not-all-selected).
mutual
  def vDP (z : Nat) : VarTree -> Bool -> Nat
    | .node es, b => (if b then z else 1) * eDP z es b
  def eDP (z : Nat) : EForest -> Bool -> Nat
    | .nil, _ => 1
    | .cons vs es, b =>
      (if b then (vfDP z vs).2 else (vfDP z vs).1) * eDP z es b
  def vfDP (z : Nat) : VForest -> Nat × Nat
    | .nil => (1,0)
    | .cons t vs =>
      let a := vDP z t false
      let b := vDP z t true
      let p := vfDP z vs
      ((a+b)*p.1, a*p.1+b*p.2)
end

theorem sum_map_mul (a : Nat) (xs : List Nat) :
    (xs.map (fun x => a*x)).sum = a*xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.mul_add]

theorem cross_sum (xs ys : List Nat) : (cross xs ys).sum = xs.sum * ys.sum := by
  induction xs with
  | nil => simp [cross]
  | cons x xs ih =>
    simp [cross, sum_map_mul, Nat.add_mul] at ih ⊢
    rw [ih]

theorem total_append (xs ys : List (Bool × Nat)) :
    total (xs ++ ys) = total xs + total ys := by
  simp [total]

theorem nonall_append (xs ys : List (Bool × Nat)) :
    nonall (xs ++ ys) = nonall xs + nonall ys := by
  simp [nonall, total_append]

theorem total_map_prefix (b : Bool) (a : Nat) (ys : List (Bool × Nat)) :
    total (ys.map fun p => (b && p.1, a*p.2)) = a * total ys := by
  induction ys with
  | nil => simp [total]
  | cons p ys ih =>
    simp [total, Nat.mul_add] at ih ⊢
    rw [ih]

theorem nonall_map_prefix_false (a : Nat) (ys : List (Bool × Nat)) :
    nonall (ys.map fun p => (false && p.1, a*p.2)) = a*total ys := by
  induction ys with
  | nil => simp [nonall,total]
  | cons p ys ih =>
    simp [nonall,total,Nat.mul_add] at ih ⊢
    rw [ih]

theorem nonall_map_prefix_true (a : Nat) (ys : List (Bool × Nat)) :
    nonall (ys.map fun p => (true && p.1, a*p.2)) = a*nonall ys := by
  induction ys with
  | nil => simp [nonall,total]
  | cons p ys ih =>
    rcases p with ⟨b,w⟩
    cases b <;> simp [nonall,total,Nat.mul_add] at ih ⊢ <;> rw [ih]

theorem total_prefix (b : Bool) (xs : List Nat) (ys : List (Bool × Nat)) :
    total (prependRows b xs ys) = xs.sum * total ys := by
  induction xs with
  | nil => simp [prependRows,total]
  | cons x xs ih =>
    simp [prependRows, total_append, total_map_prefix, Nat.add_mul] at ih ⊢
    rw [ih]

theorem nonall_prefix_false (xs : List Nat) (ys : List (Bool × Nat)) :
    nonall (prependRows false xs ys) = xs.sum * total ys := by
  induction xs with
  | nil => simp [prependRows,nonall,total]
  | cons x xs ih =>
    simp [prependRows, nonall_append, Nat.add_mul] at ih ⊢
    rw [ih]
    rw [show nonall (List.map (fun p : Bool × Nat => (false,x*p.2)) ys) = x*total ys from nonall_map_prefix_false x ys]

theorem nonall_prefix_true (xs : List Nat) (ys : List (Bool × Nat)) :
    nonall (prependRows true xs ys) = xs.sum * nonall ys := by
  induction xs with
  | nil => simp [prependRows,nonall,total]
  | cons x xs ih =>
    simp [prependRows, nonall_append, Nat.add_mul] at ih ⊢
    rw [ih]
    rw [show nonall (List.map (fun p : Bool × Nat => (p.1,x*p.2)) ys) = x*nonall ys from nonall_map_prefix_true x ys]

theorem filter_sum (b : Bool) (ys : List (Bool × Nat)) :
    ((ys.filter fun p => !(b && p.1)).map Prod.snd).sum =
      if b then nonall ys else total ys := by
  cases b with
  | false =>
    induction ys with
    | nil => rfl
    | cons p ys ih => simp [total] at ih ⊢; rw [ih]
  | true => rfl

mutual
  theorem variable_correct (z : Nat) (t : VarTree) (b : Bool) :
      (vEnum z t b).sum = vDP z t b := by
    cases t with
    | node es =>
      rw [vEnum, vDP, sum_map_mul, edge_correct z es b]
  termination_by structural t

  theorem edge_correct (z : Nat) (es : EForest) (b : Bool) :
      (eEnum z es b).sum = eDP z es b := by
    cases es with
    | nil => simp [eEnum,eDP]
    | cons vs rest =>
      have h := roots_correct z vs
      rw [eEnum, eDP, cross_sum, filter_sum, edge_correct z rest b]
      rw [h.1,h.2]
  termination_by structural es

  theorem roots_correct (z : Nat) (vs : VForest) :
      total (vfEnum z vs) = (vfDP z vs).1 ∧
      nonall (vfEnum z vs) = (vfDP z vs).2 := by
    cases vs with
    | nil => simp [total,nonall,vfEnum,vfDP]
    | cons t rest =>
      have h := roots_correct z rest
      constructor
      · rw [vfEnum, vfDP, total_append, total_prefix, total_prefix,
            variable_correct z t false, variable_correct z t true, h.1]
        exact (Nat.add_mul _ _ _).symm
      · rw [vfEnum, vfDP, nonall_append, nonall_prefix_false, nonall_prefix_true,
            variable_correct z t false, variable_correct z t true, h.1,h.2]
  termination_by structural vs
end

-- The complement of a cylinder is a disjoint first-unselected partition.
theorem nonall_identity (z : Nat) (vs : VForest) :
    (vfDP z vs).2 ≤ (vfDP z vs).1 := by
  cases vs with
  | nil => simp [vfDP]
  | cons t rest =>
    have ih := nonall_identity z rest
    simp [vfDP,Nat.add_mul]
    exact Nat.mul_le_mul_left _ ih
termination_by structural vs

-- Concrete literal incidence tree of two clauses sharing one variable.
def leaf : VarTree := .node .nil

def twoClauses : VarTree := .node (.cons (.cons leaf .nil) (.cons (.cons leaf .nil) .nil))

example : vDP 2 twoClauses false + vDP 2 twoClauses true = 11 := by decide
example : vDP 1 twoClauses false + vDP 1 twoClauses true = 5 := by decide

#print axioms variable_correct
#print axioms edge_correct
#print axioms roots_correct
#print axioms nonall_identity
end IncidenceForest96
