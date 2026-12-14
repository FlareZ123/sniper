import Std

/-!
# Exact finite certificate for MathOverflow 516934

This file imports only Std. It checks the integer arithmetic in the
eight-variable obstruction for c(4) = -1/2, c(6) = c(9) = 1/2.

The prescribed covariance matrix is multiplied by two, so its diagonal
entries are 2. Unspecified pairs are temporarily assigned 0; the theorem
unknown_coefficients_vanish proves that this choice cannot affect the
certificate. The Gram coefficient matrix is a a^T + b b^T, and its pairing
with twice the prescribed covariance is -4.

Scope: this is a kernel-checkable finite certificate. It does NOT formalize
the all-chain positivity lemma, real probability, or the general theorem
that covariance matrices are positive semidefinite. Those bridges are
proved in the accompanying manuscript.

Compilation status at creation: pending. The local execution environment
lost its Lean installation during a filesystem failure.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 800000

namespace MultiplicativeChainCertificate

/-- The eight actual positive-integer indices, in level order. -/
def node (i : Nat) : Nat :=
  match i with
  | 0 => 2
  | 1 => 3
  | 2 => 12
  | 3 => 18
  | 4 => 72
  | 5 => 108
  | 6 => 432
  | 7 => 648
  | _ => 0

/-- Twice the counterexample kernel. -/
def twiceKernel (n : Nat) : Int :=
  if n = 1 then 2
  else if n = 4 then -1
  else if n = 6 ∨ n = 9 then 1
  else 0

/-- First integer coefficient vector. -/
def a (i : Nat) : Int :=
  match i with
  | 0 => 1
  | 1 => 0
  | 2 => -1
  | 3 => -1
  | 4 => 0
  | 5 => 2
  | 6 => 1
  | 7 => -1
  | _ => 0

/-- Second integer coefficient vector. -/
def b (i : Nat) : Int :=
  match i with
  | 0 => 0
  | 1 => 1
  | 2 => 1
  | 3 => -1
  | 4 => -2
  | 5 => 0
  | 6 => 1
  | 7 => 1
  | _ => 0

/-- Entries of the Gram witness a a^T + b b^T. -/
def witness (i j : Nat) : Int :=
  a i * a j + b i * b j

/--
Twice the prescribed covariance, with zero as a placeholder at incomparable
pairs. The cancellation theorem below proves that all such placeholders
are multiplied by zero in the witness pairing.
-/
def twiceCov (i j : Nat) : Int :=
  if node i ∣ node j then twiceKernel (node j / node i)
  else if node j ∣ node i then twiceKernel (node i / node j)
  else 0

/-- A fixed finite sum, avoiding any external finite-set library. -/
def sum8 (f : Nat → Int) : Int :=
  f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7

def twicePairing : Int :=
  sum8 (fun i => sum8 (fun j => twiceCov i j * witness i j))

def diagonalPairing : Int :=
  sum8 (fun i => twiceCov i i * witness i i)

theorem nodes_positive :
    ∀ i : Fin 8, 0 < node i.val := by
  decide

theorem nodes_distinct :
    ∀ i j : Fin 8, node i.val = node j.val → i = j := by
  decide

theorem matrix_symmetric :
    ∀ i j : Fin 8, twiceCov i.val j.val = twiceCov j.val i.val := by
  decide

theorem matrix_diagonal :
    ∀ i : Fin 8, twiceCov i.val i.val = 2 := by
  decide

/-- All comparable entries are exactly the source-prescribed quotients. -/
theorem prescribed_entries_exact :
    ∀ i j : Fin 8,
      node i.val ∣ node j.val →
      twiceCov i.val j.val =
        twiceKernel (node j.val / node i.val) := by
  decide

/-- The only unprescribed pairs are the two distinct nodes in one level. -/
theorem incomparable_pairs_exact :
    ∀ i j : Fin 8,
      (¬ node i.val ∣ node j.val ∧ ¬ node j.val ∣ node i.val) ↔
      (i.val / 2 = j.val / 2 ∧ i ≠ j) := by
  decide

/-- Thus every unspecified covariance has coefficient zero. -/
theorem unknown_coefficients_vanish :
    ∀ i j : Fin 8,
      ¬ node i.val ∣ node j.val →
      ¬ node j.val ∣ node i.val →
      witness i.val j.val = 0 := by
  decide

theorem witness_is_gram (i j : Nat) :
    witness i j = a i * a j + b i * b j := by
  rfl

theorem first_squared_norm : sum8 (fun i => a i * a i) = 9 := by
  decide

theorem second_squared_norm : sum8 (fun i => b i * b i) = 9 := by
  decide

theorem first_coefficient_sum : sum8 a = 1 := by
  decide

theorem second_coefficient_sum : sum8 b = 1 := by
  decide

theorem exact_diagonal_pairing : diagonalPairing = 36 := by
  decide

/-- The unscaled covariance pairing is therefore -2. -/
theorem exact_negative_pairing : twicePairing = -4 := by
  decide

theorem pairing_strictly_negative : twicePairing < 0 := by
  decide

/--
Single theorem recording the complete finite arithmetic certificate:
every prescribed entry is correct, every unspecified coefficient vanishes,
and the sum of the two squared-form pairings is strictly negative.
-/
theorem exact_certificate :
    (∀ i j : Fin 8,
      node i.val ∣ node j.val →
      twiceCov i.val j.val =
        twiceKernel (node j.val / node i.val)) ∧
    (∀ i j : Fin 8,
      ¬ node i.val ∣ node j.val →
      ¬ node j.val ∣ node i.val →
      witness i.val j.val = 0) ∧
    twicePairing = -4 ∧ twicePairing < 0 := by
  decide

#print axioms exact_certificate

end MultiplicativeChainCertificate
