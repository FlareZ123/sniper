import Std

namespace EremenkoWeyl17
open Lean.Grind
attribute [local instance] Lean.Grind.Semiring.natCast
universe u
variable {R : Type u} [CommRing R]

-- All matrices are represented by Nat-indexed arrays; only indices < n enter.
def fsum (f : Nat → R) : Nat → R
  | 0 => 0
  | n+1 => fsum f n + f n

theorem fsum_congr (f g : Nat → R) (n : Nat)
    (h : ∀ i, i < n → f i = g i) : fsum f n = fsum g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [fsum, fsum, ih (fun i hi => h i (by omega)), h n (by omega)]

theorem fsum_add (f g : Nat → R) (n : Nat) :
    fsum (fun i => f i + g i) n = fsum f n + fsum g n := by
  induction n with
  | zero => simp [fsum, Semiring.add_zero]
  | succ n ih =>
    simp only [fsum, ih]
    grind

theorem fsum_zero (n : Nat) : fsum (fun _ => (0 : R)) n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [fsum, ih, Semiring.add_zero]

theorem fsum_const_one (n : Nat) : fsum (fun _ => (1 : R)) n = (n : R) := by
  induction n with
  | zero => exact (Semiring.natCast_zero (α := R)).symm
  | succ n ih => simp [fsum, ih, Semiring.natCast_succ]

-- Fubini for finite rectangular sums, proved without an assumed trace identity.
theorem fsum_swap (f : Nat → Nat → R) (m n : Nat) :
    fsum (fun i => fsum (f i) n) m = fsum (fun j => fsum (fun i => f i j) m) n := by
  induction m with
  | zero =>
    simp only [fsum]
    exact (fsum_zero n).symm
  | succ m ih =>
    simp only [fsum, ih]
    rw [fsum_add]

def matmul (A B : Nat → Nat → R) (n i j : Nat) : R :=
  fsum (fun k => A i k * B k j) n

def trace (A : Nat → Nat → R) (n : Nat) : R :=
  fsum (fun i => A i i) n

theorem trace_cycle (A B : Nat → Nat → R) (n : Nat) :
    trace (matmul A B n) n = trace (matmul B A n) n := by
  unfold trace matmul
  rw [fsum_swap (fun i j => A i j * B j i) n n]
  apply fsum_congr
  intro j hj
  apply fsum_congr
  intro i hi
  exact CommSemiring.mul_comm _ _

-- A finite-dimensional Weyl representation would force n·1 = 0.
-- Only diagonal entries of the commutator need equal 1.
theorem weyl_trace (A B : Nat → Nat → R) (n : Nat)
    (h : ∀ i, i < n → matmul A B n i i = matmul B A n i i + 1) :
    (n : R) = 0 := by
  have ht := trace_cycle A B n
  have hs : trace (matmul A B n) n =
      trace (matmul B A n) n + (n : R) := by
    unfold trace
    calc
      fsum (fun i => matmul A B n i i) n =
          fsum (fun i => matmul B A n i i + 1) n := fsum_congr _ _ _ h
      _ = fsum (fun i => matmul B A n i i) n + (n : R) := by
        rw [fsum_add, fsum_const_one]
  grind

theorem no_positive_weyl (A B : Nat → Nat → R) (n : Nat)
    (hn : 0 < n) [IsCharP R 0]
    (h : ∀ i, i < n → matmul A B n i i = matmul B A n i i + 1) : False :=
  Nat.ne_of_gt hn (by simpa using (IsCharP.natCast_eq_zero_iff (α := R) 0 n).mp (weyl_trace A B n h))

#print axioms fsum_swap
#print axioms trace_cycle
#print axioms weyl_trace
#print axioms no_positive_weyl
end EremenkoWeyl17
