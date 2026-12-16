import Std

namespace ShellDigits66

/-- The quotient of the canonical odd representative of Q*e modulo 2*m.
The parity assertion is the rounding identity: rounding a nonnegative
number to its nearest integer is the sum of its adjacent binary digits
modulo two.  The hypotheses express the exact quotient decompositions. -/
theorem rounding_digits (m a b c r : Nat)
    (_hm : 0 < m) (_hr : r < m) (hb : b = 2*a + (2*r)/m)
    (hc : c = a + (2*r)/m) : c % 2 = (a+b)%2 := by
  omega

/-- Literal nearest-integer rounding is the parity difference of
successive binary quotient digits.  No auxiliary quotient hypotheses. -/
theorem literal_rounding (n m : Nat) (hm : 0 < m) :
    ((2*n+m)/(2*m))%2 = (n/m + (2*n)/m)%2 := by
  let q := n/m
  let r := n%m
  have hn : n=m*q+r := by
    dsimp [q,r]
    exact (Nat.div_add_mod n m).symm
  have hr : r<m := Nat.mod_lt _ hm
  have h2 : (2*n)/m=2*q+(2*r)/m := by
    have he : 2*n=m*(2*q)+2*r := by
      rw [hn, Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm 2 m, Nat.mul_assoc]
    rw [he, Nat.mul_add_div hm]
  have h3 : (2*n+m)/(2*m)=q+(2*r+m)/(2*m) := by
    have he : 2*n+m=(2*m)*q+(2*r+m) := by
      rw [hn]; simp [Nat.mul_add, Nat.mul_assoc, Nat.add_assoc]
    rw [he, Nat.mul_add_div (by omega : 0<2*m)]
  have h4 : (2*r+m)/(2*m)=(2*r)/m := by
    by_cases h : 2*r<m
    · rw [Nat.div_eq_of_lt h, Nat.div_eq_of_lt (by omega : 2*r+m<2*m)]
    · have h5 : (2*r)/m=1 := Nat.div_eq_of_lt_le (by omega) (by omega)
      have h6 : (2*r+m)/(2*m)=1 := Nat.div_eq_of_lt_le (by omega) (by omega)
      rw [h5,h6]
  rw [h3,h4,h2]
  change (q+2*r/m)%2=(q+(2*q+2*r/m))%2
  omega

/-- At a nontrivial complementary idempotent pair, the extra Q/2 term
is even, and hence is irrelevant to the odd-solution parity. -/
theorem pair_parity (p l r h : Int) (hp : p = l+r-2*h) :
    p % 2 = (l+r)%2 := by omega

/-- Shell boundary q-T and prime-power correction combine to one
copy of the prime-power indicator precisely in the newest shell. -/
theorem shell_parity (p t : Int) (prime newest : Bool)
    (ht : t % 2 = if newest then 1 else 0) :
    (p - (if prime then t else 0)) % 2 =
      (p + (if prime && newest then 1 else 0)) % 2 := by
  cases prime <;> cases newest <;> simp_all <;> omega

/-- Binary digit parity at a reciprocal pair of residues. -/
theorem complementary_quotients (q a b : Int) (hq : q % 2 = 0)
    (hab : a+b=q-1) : (a+b)%2=1 := by omega

/-- On an old shell, four adjacent dyadic differences telescope exactly. -/
theorem four_telescopes (a b c d e : Nat) :
    ((a+b)+(b+c)+(c+d)+(d+e))%2=(a+e)%2 := by omega

/-- A window on two interleaved rays telescopes to four endpoints. -/
theorem eight_telescopes (a b c d e f g h i j : Nat) :
    ((a+c)+(b+d)+(c+e)+(d+f)+(e+g)+(f+h)+(g+i)+(h+j))%2
      = (a+b+i+j)%2 := by omega

/-- In a binary period derivative, an eventual shift-invariance of the
first differences forces the shift differences themselves to be constant. -/
theorem derivative_constant_step (a b c d : Nat)
    (h : (a+b)%2=(c+d)%2) : (a+c)%2=(b+d)%2 := by omega

/-- Congruence of remainders for a full period of a denominator.
No division approximation is involved. -/
theorem quotient_shift (q r m n h : Nat)
    (hm : 0 < m) (hr : r < m) (hn : n=m*q+r) :
    (n+m*(2*h))/m%2=q%2 := by
  rw [Nat.add_mul_div_left n (2*h) hm, hn, Nat.mul_add_div hm, Nat.div_eq_of_lt hr]
  omega

end ShellDigits66

#print axioms ShellDigits66.rounding_digits
#print axioms ShellDigits66.literal_rounding
#print axioms ShellDigits66.pair_parity
#print axioms ShellDigits66.shell_parity
#print axioms ShellDigits66.complementary_quotients
#print axioms ShellDigits66.four_telescopes
#print axioms ShellDigits66.eight_telescopes
#print axioms ShellDigits66.derivative_constant_step
#print axioms ShellDigits66.quotient_shift
