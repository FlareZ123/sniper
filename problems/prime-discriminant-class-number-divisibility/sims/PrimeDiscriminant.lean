import Std

/-! Small kernel-checked arithmetic core of the prime-discriminant proof.
The ordinary Deuring theorem, genus/ring-class formula and modular-curve
identities remain classical mathematical inputs, not Lean-formalized here. -/
namespace PrimeDiscriminant

def A : Nat → Int
  | 0 => 2
  | 1 => 1
  | n+2 => A (n+1) - 2 * A n

theorem odd_trace_pair (n : Nat) :
    A (2*n+3) % 8 = 3 ∧ A (2*n+4) % 8 = 1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    have e1 : A (2*(n+1)+3) = A (2*n+4) - 2*A (2*n+3) := by
      rw [show 2*(n+1)+3 = (2*n+3)+2 by omega, A]
    have e2 : A (2*(n+1)+4) = -A (2*n+4) - 2*A (2*n+3) := by
      rw [show 2*(n+1)+4 = (2*n+4)+2 by omega, A]
      rw [show 2*n+4+1 = 2*(n+1)+3 by omega, e1]
      omega
    rw [e1,e2]
    rcases ih with ⟨h1,h2⟩
    constructor <;> omega

-- This proves the parity of the four exact integer quotients in (3)
-- from their numerators, without assuming natural-number truncation.
theorem four_sector_parity (q a upp upm ump umm : Int)
    (hq : q % 8 = 0) (ha : a % 8 = 3)
    (hpp : 4*upp = q-3+a) (hpm : 4*upm = q-1-a)
    (hmp : 4*ump = q-1-a) (hmm : 4*umm = q+1+a) :
    upp % 2 = 0 ∧ upm % 2 = 1 ∧ ump % 2 = 1 ∧ umm % 2 = 1 := by
  omega

-- At squarefree t>1 with k distinct primes, all 2^k divisor
-- coefficients of Möbius inversion are odd, and 2^k-1 divisors exceed 1.
theorem odd_nonempty_subsets (k : Nat) (hk : k > 0) :
    (2^k - 1) % 2 = 1 := by
  cases k with
  | zero => omega
  | succ k =>
    rw [Nat.pow_succ]
    have h : 0 < 2^k := Nat.pow_pos (by decide)
    omega

theorem exact_squarefree_sectors (k : Nat) (hk : k > 0) :
    let c := 2^k - 1
    (c*0)%2 = 0 ∧ (c*1)%2 = 1 ∧ (c*1)%2 = 1 ∧ (c*1+1)%2 = 0 := by
  have h := odd_nonempty_subsets k hk
  dsimp
  omega

-- The old prime field at squarefree t would imply r | h_D,
-- while h_D ≤ H_D < D < r, a contradiction.
theorem old_field_excluded (r D h H : Nat)
    (hh : h > 0) (hdvd : r ∣ h) (hle : h ≤ H)
    (hclass : H < D) (hlargest : D < r) : False := by
  have hrh := Nat.le_of_dvd hh hdvd
  omega

#print axioms odd_trace_pair
#print axioms four_sector_parity
#print axioms odd_nonempty_subsets
#print axioms exact_squarefree_sectors
#print axioms old_field_excluded
end PrimeDiscriminant
