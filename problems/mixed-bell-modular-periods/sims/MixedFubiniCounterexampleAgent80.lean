import Std

namespace MixedFubiniCounterexampleAgent80

-- Literal Stirling recurrence, with all out-of-range coefficients zero.
def stirling : Nat → Nat → Nat
  | 0, k => if k = 0 then 1 else 0
  | n+1, 0 => 0
  | n+1, k+1 => (k+1) * stirling n (k+1) + stirling n k

-- Integer coefficient (m+k)!/m!, without rational arithmetic.
def rising (m : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => (m+k+1) * rising m k

def sum (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => sum f n + f n

def mixedFubini (n m : Nat) : Nat :=
  sum (fun k => rising m k * stirling n (m+k)) (n+1)

-- Yaqubi–Mirzavaziri arXiv:2608.30097v1, Theorem 3.4(iv), p=3,m=3,n=1.
theorem literal_values : mixedFubini 4 3 = 10 ∧ mixedFubini 2 3 = 0 := by decide

theorem false_prime_shift : ¬ (mixedFubini (1+3) 3 % 3 = mixedFubini (1+1) 3 % 3) := by decide

#print axioms literal_values
#print axioms false_prime_shift
end MixedFubiniCounterexampleAgent80
