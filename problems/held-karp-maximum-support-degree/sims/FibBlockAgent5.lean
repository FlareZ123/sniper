import Std

/- Arithmetic only for the matching-block denominator defect theorem.
   The combinatorial SCC decomposition and signed elimination are not formalized.
   The addition identity proof uses the recurrence induction pattern of Agent39. -/
namespace Sniper.FibBlock

def fib : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n+2 => fib (n+1) + fib n

@[simp] theorem fib_zero : fib 0 = 0 := rfl
@[simp] theorem fib_one : fib 1 = 1 := rfl
@[simp] theorem fib_step (n : Nat) : fib (n+2) = fib (n+1)+fib n := rfl

theorem fib_pos (n : Nat) : 1 ≤ fib (n+1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [show n+1+1=n+2 by omega, fib_step]
    omega

theorem fib_add (a b : Nat) :
    fib (a+b+1) = fib (a+1)*fib (b+1)+fib a*fib b := by
  induction a using Nat.strongRecOn with
  | ind a ih =>
    cases a with
    | zero => simp [Nat.zero_add]
    | succ a =>
      cases a with
      | zero =>
        rw [show 1+b+1=b+2 by omega, fib_step]
        simp
      | succ a =>
        have h1 := ih (a+1) (by omega)
        have h0 := ih a (by omega)
        rw [show a+1+1+b+1=(a+b+1)+2 by omega, fib_step]
        rw [show a+b+1+1=a+1+b+1 by omega, h1, h0]
        rw [show a+1+1+1=(a+1)+2 by omega, fib_step]
        rw [show a+1+2=(a+1)+2 by rfl, fib_step]
        have hrec : fib (a+1+1)=fib (a+1)+fib a := rfl
        rw [hrec]
        simp only [Nat.add_mul, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm]

-- A strict loss for splitting b positive ordinary ports across two blocks.
theorem strict_product (a b : Nat) :
    fib (a+2)*fib (b+2) < fib ((a+1)+(b+1)+1) := by
  rw [fib_add (a+1) (b+1)]
  change fib (a+2)*fib (b+2) < fib (a+2)*fib (b+2)+fib (a+1)*fib (b+1)
  have h := Nat.mul_le_mul (fib_pos a) (fib_pos b)
  change 1 ≤ fib (a+1)*fib (b+1) at h
  omega

-- Exact loss identity when both block sizes are at least two.
theorem two_block_identity (a b : Nat) :
    2*fib (a+b+3) = fib (a+3)*fib (b+3)+fib a*fib b := by
  rw [show a+b+3=(a+1)+(b+1)+1 by omega, fib_add (a+1) (b+1)]
  have hA : fib (a+3)=fib (a+2)+fib (a+1) := rfl
  have hB : fib (b+3)=fib (b+2)+fib (b+1) := rfl
  rw [hA, hB, fib_step a, fib_step b]
  simp only [Nat.mul_add, Nat.add_mul]
  omega

theorem two_block_bound (a b : Nat) :
    fib (a+3)*fib (b+3) ≤ 2*fib (a+b+3) := by
  rw [two_block_identity]
  omega

-- Shift a unit-size block and a block of size at least three to sizes 2 and n-1.
theorem transfer_one (a : Nat) : fib (a+4) ≤ 2*fib (a+3) := by
  have h1 : fib (a+4)=fib (a+3)+fib (a+2) := rfl
  have h2 : fib (a+3)=fib (a+2)+fib (a+1) := rfl
  omega

#print axioms strict_product
#print axioms two_block_identity
#print axioms two_block_bound
#print axioms transfer_one

end Sniper.FibBlock
