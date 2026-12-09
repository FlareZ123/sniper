import Std
import Std.Tactic

namespace Projection20447

def choose2 (n : Nat) : Nat := n * (n - 1) / 2
def choose3 (n : Nat) : Nat := n * (n - 1) * (n - 2) / 6

-- All numbers are scaled by 17: avoid rational arithmetic.
theorem triple_budget : choose3 204 < 14 * 204 * 512 := by decide

theorem forbidden_budget :
    17 * 6 * 203 + 12 * choose2 203 + 184 * 13 <
      17 * (7 * 5220 - choose2 204) := by decide

theorem local_large (n b d : Nat) (hn : 17 <= n) (hn' : n <= 22)
    (h : n*b <= 2*d) : 17*(23-n)*b <= 12*d := by
  have hn'' : n=17 ∨ n=18 ∨ n=19 ∨ n=20 ∨ n=21 ∨ n=22 := by omega
  rcases hn'' with h' | h' | h' | h' | h' | h' <;> subst n <;> omega

theorem local_a_ge_ten (a b d : Nat) (ha : 10 <= a) (_ha' : a <= 16)
    (hb : b <= 16-a) (hd : a*(16-a) <= d) : 119*b <= 12*d := by
  have hh : 10*(16-a) <= a*(16-a) := Nat.mul_le_mul_right (16-a) ha
  omega

theorem local_a_nine (b d : Nat) (hb : b <= 6) (hd : 63 <= d) :
    119*b <= 12*d := by omega

theorem local_nonextremal (b d : Nat) (hb : b <= 7) (hd : 70 <= d) :
    119*b <= 12*d := by omega

theorem local_extremal_noncenter (b : Nat) (hb : b <= 8) :
    119*b <= 12*92 := by omega

theorem local_exception (b : Nat) (hb : b <= 8) :
    119*b <= 12*64 + 184 := by omega

#print axioms triple_budget
#print axioms forbidden_budget
#print axioms local_large
#print axioms local_a_ge_ten
#print axioms local_a_nine
#print axioms local_nonextremal
#print axioms local_extremal_noncenter
#print axioms local_exception
end Projection20447
