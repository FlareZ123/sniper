import Std

namespace MeteredRectangles46

/-- A time interval of length at most n meets at most two consecutive
    length-n macroblocks. The second endpoint lies before the end of the
    immediately following macroblock. -/
theorem two_macroblocks (a b n : Nat) (hn : 0 < n)
    (hab : a <= b) (hlen : b-a <= n) :
    b <= (a/n+2)*n := by
  have hdiv := Nat.mod_add_div a n
  have hmod := Nat.mod_lt a hn
  have hx : a < (a/n+1)*n := by
    rw [Nat.add_mul, Nat.one_mul]
    rw [Nat.mul_comm (a/n) n]
    omega
  have he : (a/n+2)*n = (a/n+1)*n+n := by
    rw [show a/n+2 = a/n+1+1 by omega, Nat.add_mul, Nat.one_mul]
  omega

/-- Exact rectangle count across a time partition; the predicate encodes a
    spatial interval. -/
def countWhere (f : Nat → Bool) (xs : List Nat) : Nat :=
  (xs.filter f).length

theorem rectangle_add (f : Nat → Bool) (xs ys : List Nat) :
    countWhere f (xs ++ ys) = countWhere f xs + countWhere f ys := by
  simp [countWhere, List.filter_append]

/-- Clearing denominators, two rectangle bounds with coefficient P/M
    imply the same coefficient plus two copies of the slack. -/
theorem two_rectangle_slack (P M E k l : Nat) (f : Nat → Bool)
    (xs ys : List Nat) (_hx : xs.length = k) (_hy : ys.length = l)
    (h1 : M * countWhere f xs <= P*k+M*E)
    (h2 : M * countWhere f ys <= P*l+M*E) :
    M * countWhere f (xs ++ ys) <= P*(k+l)+M*(2*E) := by
  rw [rectangle_add, Nat.mul_add, Nat.mul_add, ← Nat.mul_assoc]
  rw [Nat.mul_comm M 2, Nat.mul_assoc]
  omega

/-- Prefix disabled fraction for a cycle of A enabled arrivals followed by
    D disabled arrivals. If the last partial cycle has r arrivals, its
    disabled contribution is r-A truncated at zero. -/
theorem disabled_partial (A D r : Nat) (hr : r <= A+D) :
    (r-A)*(A+D) <= r*D := by
  by_cases h : r <= A
  · simp [Nat.sub_eq_zero_of_le h]
  · have hh : A <= r := by omega
    have hs : r = A+(r-A) := by omega
    have hd : r-A <= D := by omega
    have hp := Nat.mul_le_mul_right A hd
    calc
      (r-A)*(A+D) = (r-A)*A+(r-A)*D := by rw [Nat.mul_add]
      _ <= D*A+(r-A)*D := Nat.add_le_add_right hp _
      _ = r*D := by rw [Nat.mul_comm D A, ← Nat.add_mul, ← hs]

theorem disabled_prefix (A D q r : Nat) (hr : r <= A+D) :
    (q*D+(r-A))*(A+D) <= (q*(A+D)+r)*D := by
  have h := disabled_partial A D r hr
  rw [Nat.add_mul, Nat.add_mul]
  have he : q*D*(A+D) = q*(A+D)*D := by
    rw [Nat.mul_assoc, Nat.mul_comm D (A+D), ← Nat.mul_assoc]
  omega

/-- Exact algebra behind the improved density coefficient. a/b is sigma;
    (1+sigma/8)(1-15sigma/16) <= (1-sigma/4)(1-sigma/2).
    The difference of the integer-scaled products is 8ab+31a^2. -/
theorem density_coefficient (a b : Int) (ha : 0 <= a) (hb : 0 <= b) :
    (8*b+a)*(16*b-15*a) <= 16*((4*b-a)*(2*b-a)) := by
  have h1 := Int.mul_nonneg ha hb
  have h2 := Int.mul_nonneg ha ha
  grind

#print axioms two_macroblocks
#print axioms rectangle_add
#print axioms two_rectangle_slack
#print axioms disabled_partial
#print axioms disabled_prefix
#print axioms density_coefficient

end MeteredRectangles46
