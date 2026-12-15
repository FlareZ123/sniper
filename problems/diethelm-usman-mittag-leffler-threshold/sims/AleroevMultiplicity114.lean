import Std
set_option warningAsError true
set_option linter.unusedSectionVars false
open Lean.Grind

namespace Multiplicity114

variable {K M : Type} [Field K] [AddCommGroup M]

def iter (P : M → M) : Nat → M → M
  | 0, x => x
  | n+1, x => P (iter P n x)

theorem iter_add (P : M → M) (i j : Nat) (x : M) :
    iter P j (iter P i x) = iter P (i+j) x := by
  induction j with
  | zero => rfl
  | succ j ih =>
    change P (iter P j (iter P i x)) = P (iter P (i+j) x)
    rw [ih]

-- P = minus the constant resolvent; v = constant resolvent applied to u.
def vCoeff (P : M → M) (v : M) (i : Nat) : M := iter P i v
def rCoeff (P : M → M) (j : Nat) (x : M) : M := -iter P (j+1) x
def dCoeff (P : M → M) (l : M → K) (v : M) : Nat → K
  | 0 => 1-l v
  | n+1 => -l (vCoeff P v (n+1))

theorem trace_summand (P : M → M) (l : M → K)
    (lneg : ∀ x, l (-x) = -l x) (v : M) (i j : Nat) :
    l (rCoeff P j (vCoeff P v i)) = dCoeff P l v (i+j+1) := by
  unfold rCoeff vCoeff
  rw [lneg, iter_add]
  rw [Nat.add_succ]
  rfl

-- Sum over (i,j) with i+j=n, using an offset i0 and descending j.
def traceDiag (P : M → M) (l : M → K) (v : M) (i0 : Nat) : Nat → K
  | 0 => l (rCoeff P 0 (vCoeff P v i0))
  | j+1 => l (rCoeff P (j+1) (vCoeff P v i0)) + traceDiag P l v (i0+1) j

def repeatAdd (a : K) : Nat → K
  | 0 => 0
  | n+1 => a + repeatAdd a n

theorem trace_diag (P : M → M) (l : M → K)
    (lneg : ∀ x, l (-x) = -l x) (v : M) (i0 n : Nat) :
    traceDiag P l v i0 n = repeatAdd (dCoeff P l v (i0+n+1)) (n+1) := by
  induction n generalizing i0 with
  | zero =>
    simp only [traceDiag, trace_summand P l lneg, Nat.add_zero, repeatAdd]
    grind
  | succ n ih =>
    rw [traceDiag, trace_summand P l lneg, ih]
    have h : i0 + 1 + n + 1 = i0 + (n+1) + 1 := by omega
    rw [h]
    rfl

theorem trace_coefficient (P : M → M) (l : M → K)
    (lneg : ∀ x, l (-x) = -l x) (v : M) (n : Nat) :
    traceDiag P l v 0 n = repeatAdd (dCoeff P l v (n+1)) (n+1) := by
  rw [trace_diag P l lneg]
  simp only [Nat.zero_add]

-- Multiplication distributes over repeated addition.
theorem repeatAdd_mul (a b : K) (n : Nat) :
    repeatAdd (a*b) n = repeatAdd a n * b := by
  induction n with
  | zero => simp [repeatAdd, Semiring.zero_mul]
  | succ n ih => simp only [repeatAdd, ih]; grind

-- Leading coefficient in (D'/D) has residue m (as a field element).
-- The hypothesis is the literal leading coefficient equation of D Q = D'.
theorem residue_from_leading (d q : K) (m : Nat) (hd : d ≠ 0)
    (h : d*q = repeatAdd d m) : q = repeatAdd (1 : K) m := by
  have he : repeatAdd d m = repeatAdd (1 : K) m * d := by
    have hh := repeatAdd_mul (1 : K) d m
    simpa only [Semiring.one_mul] using hh
  rw [he] at h
  grind

-- Exact rational inequalities used by the threshold tail estimate.
theorem cut_constant :
    (9/10 : Rat) / ((22/7)*(23/22)^2) / ((8/5)*(3/5)) = 1155/4232 := by grind
theorem cut_gt_quarter : (1155/4232 : Rat) > 1/4 := by grind
theorem sqrt8_cube_bound : (22 : Nat)^2 < 8^3 := by grind
theorem eight_power_bound : (8 : Rat)^3 < (15/4)^5 := by grind
theorem sqrt2_bound : (2 : Rat) < (23/16)^2 := by grind
theorem sine_halfangle_bound :
    (1-(23/16 : Rat)/2)/2 = (3/8)^2 := by grind
theorem exp3_truncation :
    (1 : Rat) + 3 + 9/2 + 27/6 + 81/24 + 243/120 + 729/720 +
      2187/5040 + 6561/40320 = 89641/4480 := by grind
theorem exp3_gt20 : (89641/4480 : Rat) > 20 := by grind

#print axioms iter_add
#print axioms trace_summand
#print axioms trace_coefficient
#print axioms repeatAdd_mul
#print axioms residue_from_leading
#print axioms cut_constant
#print axioms cut_gt_quarter
#print axioms sqrt8_cube_bound
#print axioms eight_power_bound
#print axioms sqrt2_bound
#print axioms sine_halfangle_bound
#print axioms exp3_truncation
#print axioms exp3_gt20
end Multiplicity114
