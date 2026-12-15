import Std

/-! Arithmetic core of the exact expansion-ratio obstruction (p < q).
    This is not a formalization of Newton's inequalities or the binomial theorem. -/
namespace GroupedExpansion134

theorem twoPowGtTwice (n : Nat) (hn : 3 ≤ n) : 2*n < 2^n := by
  induction n with
  | zero => omega
  | succ k ih =>
    by_cases hk : 3 ≤ k
    · have h := ih hk
      rw [Nat.pow_succ]
      omega
    · have h : k = 2 := by omega
      subst k
      decide

theorem strictDeficit (n W T B : Int) (hB : 0 < B) (hW : 2*n < W) :
    T + (n-1)*B + n*T + (W-n-1)*(T-B) < W*T := by
  have hp : 0 < (W-2*n)*B := Int.mul_pos (by omega) hB
  have e : T + (n-1)*B + n*T + (W-n-1)*(T-B) =
      W*T - (W-2*n)*B := by grind
  rw [e]
  omega

theorem binomialRatioIndex (n m : Nat) (hn : 1 ≤ n) (hm : 1 ≤ m) :
    m*n - 1 - (m-1) = (n-1)*m := by
  have h : m ≤ m*n := by
    exact Nat.le_mul_of_pos_right m (by omega)
  omega

-- Abstract summation consequence of strict excess mass in both tails
-- and at least baseline mass in the intervening indices.
theorem twoTailContradiction (a b c A B C : Rat)
    (ha : A < a) (hb : B ≤ b) (hc : C < c)
    (hs : a+b+c = A+B+C) : False := by grind

#print axioms twoPowGtTwice
#print axioms strictDeficit
#print axioms binomialRatioIndex
#print axioms twoTailContradiction

end GroupedExpansion134
