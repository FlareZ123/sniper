import Std

/-!
# Eleven-variable exact certificate for MathOverflow 516934

The kernel is c(1)=1, c(4)=c(6)=1/2, and c(n)=0 otherwise.
This file imports only Std and uses kernel-reduced decidable arithmetic.

The eleven literal indices and two integer coefficient vectors below
satisfy: the sum of the two variances would be -3750.
The covariance is doubled here, so the exact pairing is -7500.
All coefficients of the three unspecified covariance pairs cancel.

The actual node quotients, supported entries, and incomparable pairs
are verified from the literal positive integer indices, not assumed.

Scope: exact finite arithmetic and source-quotient verification.
The covariance/variance bridge and chain positivity remain in the manuscript.
Compilation is pending at creation; the parent will run a remote Lean audit.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

namespace MultiplicativeElevenVariableCertificate

def node (i : Nat) : Nat :=
  match i with
  | 0 => 3
  | 1 => 18
  | 2 => 72
  | 3 => 108
  | 4 => 432
  | 5 => 648
  | 6 => 2592
  | 7 => 3888
  | 8 => 15552
  | 9 => 93312
  | 10 => 559872
  | _ => 0

def a (i : Nat) : Int :=
  match i with
  | 0 => -185
  | 1 => 370
  | 2 => -240
  | 3 => -315
  | 4 => 500
  | 5 => 0
  | 6 => -448
  | 7 => 192
  | 8 => 192
  | 9 => -128
  | 10 => 64
  | _ => 0

def b (i : Nat) : Int :=
  match i with
  | 0 => -80
  | 1 => 160
  | 2 => 180
  | 3 => -420
  | 4 => 0
  | 5 => 500
  | 6 => -336
  | 7 => -256
  | 8 => 444
  | 9 => -296
  | 10 => 148
  | _ => 0

def twiceKernel (n : Nat) : Int :=
  if n = 1 then 2
  else if n = 4 ∨ n = 6 then 1
  else 0

def witness (i j : Nat) : Int :=
  a i * a j + b i * b j

/-- Zero at incomparable pairs is a placeholder whose coefficient vanishes. -/
def twiceCov (i j : Nat) : Int :=
  if node i ∣ node j then twiceKernel (node j / node i)
  else if node j ∣ node i then twiceKernel (node i / node j)
  else 0

def sum11 (f : Nat → Int) : Int :=
  f 0 + f 1 + f 2 + f 3 + f 4 + f 5 +
  f 6 + f 7 + f 8 + f 9 + f 10

def twicePairing : Int :=
  sum11 (fun i => sum11 (fun j => twiceCov i j * witness i j))

def twiceFirstPairing : Int :=
  sum11 (fun i => sum11 (fun j => twiceCov i j * a i * a j))

def twiceSecondPairing : Int :=
  sum11 (fun i => sum11 (fun j => twiceCov i j * b i * b j))

def diagonalPairing : Int :=
  sum11 (fun i => twiceCov i i * witness i i)

theorem nodes_positive :
    ∀ i : Fin 11, 0 < node i.val := by
  decide

theorem nodes_distinct :
    ∀ i j : Fin 11, node i.val = node j.val → i = j := by
  decide

theorem matrix_symmetric :
    ∀ i j : Fin 11, twiceCov i.val j.val = twiceCov j.val i.val := by
  decide

theorem matrix_diagonal :
    ∀ i : Fin 11, twiceCov i.val i.val = 2 := by
  decide

theorem prescribed_entries_exact :
    ∀ i j : Fin 11,
      node i.val ∣ node j.val →
      twiceCov i.val j.val =
        twiceKernel (node j.val / node i.val) := by
  decide

theorem supported_quotients_exact :
    ∀ i j : Fin 11, i.val < j.val →
      ((node i.val ∣ node j.val ∧
        (node j.val / node i.val = 4 ∨ node j.val / node i.val = 6)) ↔
       ((i.val = 0 ∧ j.val = 1) ∨
       (i.val = 1 ∧ j.val = 2) ∨
       (i.val = 1 ∧ j.val = 3) ∨
       (i.val = 2 ∧ j.val = 4) ∨
       (i.val = 3 ∧ j.val = 4) ∨
       (i.val = 3 ∧ j.val = 5) ∨
       (i.val = 4 ∧ j.val = 6) ∨
       (i.val = 5 ∧ j.val = 6) ∨
       (i.val = 5 ∧ j.val = 7) ∨
       (i.val = 6 ∧ j.val = 8) ∨
       (i.val = 7 ∧ j.val = 8) ∨
       (i.val = 8 ∧ j.val = 9) ∨
       (i.val = 9 ∧ j.val = 10))) := by
  decide

theorem ratio_nine_entries_exact :
    node 5 / node 2 = 9 ∧ node 2 ∣ node 5 ∧
    node 7 / node 4 = 9 ∧ node 4 ∣ node 7 ∧
    twiceCov 2 5 = 0 ∧ twiceCov 4 7 = 0 := by
  decide

theorem incomparable_pairs_exact :
    ∀ i j : Fin 11,
      (¬ node i.val ∣ node j.val ∧ ¬ node j.val ∣ node i.val) ↔
      ((i.val = 2 ∧ j.val = 3) ∨ (i.val = 3 ∧ j.val = 2) ∨
       (i.val = 4 ∧ j.val = 5) ∨ (i.val = 5 ∧ j.val = 4) ∨
       (i.val = 6 ∧ j.val = 7) ∨ (i.val = 7 ∧ j.val = 6)) := by
  decide

theorem unknown_coefficients_vanish :
    ∀ i j : Fin 11,
      ¬ node i.val ∣ node j.val →
      ¬ node j.val ∣ node i.val →
      witness i.val j.val = 0 := by
  decide

theorem witness_is_gram (i j : Nat) :
    witness i j = a i * a j + b i * b j := by
  rfl

theorem first_squared_norm :
    sum11 (fun i => a i * a i) = 872862 := by
  decide

theorem second_squared_norm :
    sum11 (fun i => b i * b i) = 975888 := by
  decide

theorem exact_diagonal_pairing :
    diagonalPairing = 3697500 := by
  decide

theorem exact_first_pairing :
    twiceFirstPairing = 31284 := by
  decide

theorem exact_second_pairing :
    twiceSecondPairing = -38784 := by
  decide

theorem exact_negative_pairing :
    twicePairing = -7500 := by
  decide

theorem pairing_strictly_negative : twicePairing < 0 := by
  decide

theorem exact_certificate :
    (∀ i j : Fin 11,
      node i.val ∣ node j.val →
      twiceCov i.val j.val =
        twiceKernel (node j.val / node i.val)) ∧
    (∀ i j : Fin 11,
      ¬ node i.val ∣ node j.val →
      ¬ node j.val ∣ node i.val →
      witness i.val j.val = 0) ∧
    twicePairing = -7500 ∧ twicePairing < 0 := by
  decide

#print axioms exact_certificate
#print axioms supported_quotients_exact

end MultiplicativeElevenVariableCertificate
