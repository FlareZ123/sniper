import Std

/-!
# Exact two-support covariance certificate for MathOverflow 516934

The kernel is c(1)=1, c(4)=c(6)=1/2, and c(n)=0 otherwise.
This file imports only Std and uses kernel-reduced decidable arithmetic.

The twelve nodes are (2*6^t,3*6^t), 0 <= t <= 5.
The two integer vectors are the real and imaginary coefficient vectors of
17^5 * sum_t h_t * (-(15+8i)/17)^t * (X_t+i Z_t),
where h=(2,3,4,4,3,2).

The unscaled sum of the two variances is -4*17^9.
The file multiplies the covariance by two and checks -8*17^9.
All unprescribed within-level covariance coefficients cancel exactly.

Scope: exact finite arithmetic and source-quotient verification only.
The covariance/variance bridge and all-chain positivity are in the manuscript.
Compilation at creation is pending because the local toolchain was lost.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 2000000

namespace MultiplicativeTwoSupportCertificate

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
  | 8 => 2592
  | 9 => 3888
  | 10 => 15552
  | 11 => 23328
  | _ => 0

def a (i : Nat) : Int :=
  match i with
  | 0 => 2839714
  | 1 => 0
  | 2 => -3758445
  | 3 => 2004504
  | 4 => 3163972
  | 5 => -4716480
  | 6 => -572220
  | 7 => 5650528
  | 8 => -1615629
  | 9 => -3941280
  | 10 => 2186850
  | 11 => 1811536
  | _ => 0

def b (i : Nat) : Int :=
  match i with
  | 0 => 0
  | 1 => 2839714
  | 2 => -2004504
  | 3 => -3758445
  | 4 => 4716480
  | 5 => 3163972
  | 6 => -5650528
  | 7 => -572220
  | 8 => 3941280
  | 9 => -1615629
  | 10 => -1811536
  | 11 => 2186850
  | _ => 0

def twiceKernel (n : Nat) : Int :=
  if n = 1 then 2
  else if n = 4 ∨ n = 6 then 1
  else 0

def witness (i j : Nat) : Int :=
  a i * a j + b i * b j

/-- Zero at incomparable pairs is an arbitrary placeholder, canceled below. -/
def twiceCov (i j : Nat) : Int :=
  if node i ∣ node j then twiceKernel (node j / node i)
  else if node j ∣ node i then twiceKernel (node i / node j)
  else 0

def sum12 (f : Nat → Int) : Int :=
  f 0 + f 1 + f 2 + f 3 + f 4 + f 5 +
  f 6 + f 7 + f 8 + f 9 + f 10 + f 11

def twicePairing : Int :=
  sum12 (fun i => sum12 (fun j => twiceCov i j * witness i j))

def diagonalPairing : Int :=
  sum12 (fun i => twiceCov i i * witness i i)

theorem nodes_positive :
    ∀ i : Fin 12, 0 < node i.val := by
  decide

theorem nodes_distinct :
    ∀ i j : Fin 12, node i.val = node j.val → i = j := by
  decide

theorem matrix_symmetric :
    ∀ i j : Fin 12, twiceCov i.val j.val = twiceCov j.val i.val := by
  decide

theorem matrix_diagonal :
    ∀ i : Fin 12, twiceCov i.val i.val = 2 := by
  decide

theorem prescribed_entries_exact :
    ∀ i j : Fin 12,
      node i.val ∣ node j.val →
      twiceCov i.val j.val =
        twiceKernel (node j.val / node i.val) := by
  decide

theorem incomparable_pairs_exact :
    ∀ i j : Fin 12,
      (¬ node i.val ∣ node j.val ∧ ¬ node j.val ∣ node i.val) ↔
      (i.val / 2 = j.val / 2 ∧ i ≠ j) := by
  decide

theorem unknown_coefficients_vanish :
    ∀ i j : Fin 12,
      ¬ node i.val ∣ node j.val →
      ¬ node j.val ∣ node i.val →
      witness i.val j.val = 0 := by
  decide

theorem witness_is_gram (i j : Nat) :
    witness i j = a i * a j + b i * b j := by
  rfl

theorem first_squared_norm :
    sum12 (fun i => a i * a i) = 58 * 17 ^ 10 := by
  decide

theorem second_squared_norm :
    sum12 (fun i => b i * b i) = 58 * 17 ^ 10 := by
  decide

theorem exact_diagonal_pairing :
    diagonalPairing = 4 * 58 * 17 ^ 10 := by
  decide

theorem exact_negative_pairing :
    twicePairing = -8 * 17 ^ 9 := by
  decide

theorem pairing_strictly_negative : twicePairing < 0 := by
  decide

theorem exact_certificate :
    (∀ i j : Fin 12,
      node i.val ∣ node j.val →
      twiceCov i.val j.val =
        twiceKernel (node j.val / node i.val)) ∧
    (∀ i j : Fin 12,
      ¬ node i.val ∣ node j.val →
      ¬ node j.val ∣ node i.val →
      witness i.val j.val = 0) ∧
    twicePairing = -8 * 17 ^ 9 ∧ twicePairing < 0 := by
  decide

#print axioms exact_certificate

end MultiplicativeTwoSupportCertificate
