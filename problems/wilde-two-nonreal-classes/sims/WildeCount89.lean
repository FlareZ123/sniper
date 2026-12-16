import Std
set_option warningAsError true
namespace WildeCount89
-- Common-denominator exact cover bound at n=2.
theorem n2_bound :
  4^9 * (2*810) * 16^6 + 4^9 * (2*81) * 16^5 + 16^9 +
  4^9 * (8*243*51840) < 4^9 * 16^9 := by decide
-- At n=3 each of the three upper bounds is less than 1/4.
theorem n3_involutions : 4 * (4*3) * 3^(3^2+2*3) < 16^(3^(3-1)) := by decide
theorem n3_exceptional : 4 * 8 * 3^(2*3^2+3*3+1) < 16^(3^3) := by decide
theorem n3_nonprimitive : 4 < 4^(3^3) := by decide
-- Elementary exponent comparisons for the monotone upper bounds.
theorem pow3_ge_linear (n : Nat) (h : 3 <= n) : n+3 <= 3^(n-1) := by
  let k := n-3
  have heq : n=3+k := by dsimp [k]; omega
  rw [heq]
  clear heq
  unfold k
  generalize n-3 = k
  induction k with
  | zero => decide
  | succ k ih =>
    have he : 3+(k+1)-1=(3+k-1)+1 := by omega
    rw [he, Nat.pow_succ]
    omega

theorem involution_exponents (n : Nat) (h : 3 <= n) :
    4*n+7 < 8*3^(n-1) := by
  have t := pow3_ge_linear n h
  omega

theorem exceptional_exponents (n : Nat) (h : 3 <= n) :
    8*n+10 < 8*3^n := by
  have t := pow3_ge_linear n h
  have he : n=n-1+1 := by omega
  have hp : 3^n = 3^(n-1)*3 := by
    calc
      3^n = 3^(n-1+1) := congrArg (fun z : Nat => 3^z) he
      _ = 3^(n-1)*3 := Nat.pow_succ _ _
  omega

#print axioms n2_bound
#print axioms n3_involutions
#print axioms n3_exceptional
#print axioms n3_nonprimitive
#print axioms pow3_ge_linear
#print axioms involution_exponents
#print axioms exceptional_exponents
end WildeCount89
