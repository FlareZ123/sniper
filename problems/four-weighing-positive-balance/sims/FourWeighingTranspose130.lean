import Std

/-!
A source-faithful, finite counterexample to row/column equivalence in the
positive-integral balance condition from MathOverflow 513797.

The matrix has order four. `IsFourWeighing` encodes entries in {0,1,-1},
exactly four nonzero entries in every row and column, and A^T A = 4 I.
`Balance` is literally h^T A e = 2 h^T e, where every entry of e is one.
`Admissible` encodes integer entries greater than one as 2 <= h_i.

The universal transpose obstruction quantifies over every Int-valued
vector; it is not a finite search over possible h. This is a correction
and exact characterization for this matrix, not a purported resolution
of the source's broader open-ended request.
-/

namespace FourWeighingTranspose130

abbrev Vector4 := Fin 4 -> Int
abbrev Matrix4 := Fin 4 -> Fin 4 -> Int

def sum4 (f : Fin 4 -> Int) : Int := f 0 + f 1 + f 2 + f 3

def sum4Nat (f : Fin 4 -> Nat) : Nat := f 0 + f 1 + f 2 + f 3

def ones : Vector4 := fun _ => 1

def dot (x y : Vector4) : Int := sum4 (fun i => x i * y i)

def matVec (A : Matrix4) (x : Vector4) : Vector4 :=
  fun i => sum4 (fun j => A i j * x j)

def transpose (A : Matrix4) : Matrix4 := fun i j => A j i

def rowSum (A : Matrix4) (i : Fin 4) : Int := sum4 (fun j => A i j)

def colSum (A : Matrix4) (j : Fin 4) : Int := sum4 (fun i => A i j)

def rowNonzero (A : Matrix4) (i : Fin 4) : Nat :=
  sum4Nat (fun j => if A i j = 0 then 0 else 1)

def colNonzero (A : Matrix4) (j : Fin 4) : Nat :=
  sum4Nat (fun i => if A i j = 0 then 0 else 1)

def IsFourWeighing (A : Matrix4) : Prop :=
  (forall i j, A i j = 0 ∨ A i j = 1 ∨ A i j = -1) ∧
  (forall i, rowNonzero A i = 4) ∧
  (forall j, colNonzero A j = 4) ∧
  (forall i j, sum4 (fun t => A t i * A t j) =
    if i = j then 4 else 0)

def Admissible (h : Vector4) : Prop := forall i, 2 <= h i

def Balance (A : Matrix4) (h : Vector4) : Prop :=
  dot h (matVec A ones) = 2 * dot h ones

def SourceFeasible (A : Matrix4) : Prop :=
  Exists (fun h : Vector4 => Admissible h ∧ Balance A h)

def W : Matrix4 := fun i j =>
  match i.val, j.val with
  | 0, _ => 1
  | 1, 0 => 1
  | 1, 1 => -1
  | 1, 2 => 1
  | 1, 3 => -1
  | 2, 0 => -1
  | 2, 1 => -1
  | 2, 2 => 1
  | 2, 3 => 1
  | 3, 0 => 1
  | 3, 1 => -1
  | 3, 2 => -1
  | 3, 3 => 1
  | _, _ => 0

def witness : Vector4 := fun i =>
  match i.val with
  | 0 => 6
  | _ => 2

theorem entries_are_signs : forall i j, W i j = 1 ∨ W i j = -1 := by
  decide

theorem four_nonzero_each_row : forall i, rowNonzero W i = 4 := by
  decide

theorem four_nonzero_each_column : forall j, colNonzero W j = 4 := by
  decide

theorem column_orthogonality :
    forall i j, sum4 (fun t => W t i * W t j) =
      if i = j then 4 else 0 := by
  decide

theorem row_orthogonality :
    forall i j, sum4 (fun t => W i t * W j t) =
      if i = j then 4 else 0 := by
  decide

theorem W_is_four_weighing : IsFourWeighing W := by
  unfold IsFourWeighing
  decide

theorem transpose_is_four_weighing : IsFourWeighing (transpose W) := by
  unfold IsFourWeighing
  decide

theorem row_sums : forall i, rowSum W i = if i = 0 then 4 else 0 := by
  decide

theorem column_sums : forall j, colSum W j = if j = 1 then -2 else 2 := by
  decide

theorem witness_admissible : Admissible witness := by
  unfold Admissible
  decide

theorem witness_balance : Balance W witness := by
  unfold Balance
  decide

/-- The complete integer balance condition for the displayed W. -/
theorem balance_iff (h : Vector4) :
    Balance W h ↔ h 0 = h 1 + h 2 + h 3 := by
  change
    (h 0 * 4 + h 1 * 0 + h 2 * 0 + h 3 * 0 =
      2 * (h 0 * 1 + h 1 * 1 + h 2 * 1 + h 3 * 1)) ↔
    h 0 = h 1 + h 2 + h 3
  constructor <;> intro hbalance <;> omega

/-- Index 1 is the second coordinate, using Lean's zero-based Fin indexing. -/
theorem transpose_balance_iff (h : Vector4) :
    Balance (transpose W) h ↔ h 1 = 0 := by
  change
    (h 0 * 2 + h 1 * (-2) + h 2 * 2 + h 3 * 2 =
      2 * (h 0 * 1 + h 1 * 1 + h 2 * 1 + h 3 * 1)) ↔ h 1 = 0
  constructor <;> intro hbalance <;> omega

/-- Every admissible integer vector fails for the transpose. -/
theorem no_admissible_transpose_balance (h : Vector4)
    (positive : Admissible h) : Not (Balance (transpose W) h) := by
  intro balanced
  have zero : h 1 = 0 := (transpose_balance_iff h).mp balanced
  have lower : 2 <= h 1 := positive 1
  omega

theorem W_source_feasible : SourceFeasible W := by
  exact ⟨witness, witness_admissible, witness_balance⟩

theorem transpose_not_source_feasible : Not (SourceFeasible (transpose W)) := by
  intro feasible
  cases feasible with
  | intro h properties =>
    exact no_admissible_transpose_balance h properties.1 properties.2

/-- Both matrices meet every weighing hypothesis, but feasibility differs. -/
theorem source_counterexample :
    IsFourWeighing W ∧
    IsFourWeighing (transpose W) ∧
    SourceFeasible W ∧
    Not (SourceFeasible (transpose W)) := by
  exact ⟨W_is_four_weighing, transpose_is_four_weighing,
    W_source_feasible, transpose_not_source_feasible⟩

#print axioms entries_are_signs
#print axioms four_nonzero_each_row
#print axioms four_nonzero_each_column
#print axioms column_orthogonality
#print axioms row_orthogonality
#print axioms W_is_four_weighing
#print axioms transpose_is_four_weighing
#print axioms row_sums
#print axioms column_sums
#print axioms witness_admissible
#print axioms witness_balance
#print axioms balance_iff
#print axioms transpose_balance_iff
#print axioms no_admissible_transpose_balance
#print axioms W_source_feasible
#print axioms transpose_not_source_feasible
#print axioms source_counterexample

end FourWeighingTranspose130
