import Std

namespace GapProfile33

/-- Finite telescoping along an arithmetic-progression tail. -/
def diffSum (h : Nat → Int) (m g : Nat) : Nat → Int
  | 0 => 0
  | n+1 => h g - h (g+m) + diffSum h m (g+m) n

theorem diffSum_telescopes (h : Nat → Int) (m g n : Nat) :
    diffSum h m g n = h g - h (g+n*m) := by
  induction n generalizing g with
  | zero => simp [diffSum]
  | succ n ih =>
    rw [diffSum, ih]
    have he : g + m + n * m = g + (n+1)*m := by
      rw [Nat.add_mul, Nat.one_mul]
      omega
    rw [he]
    omega

/-- The two-state contraction is invariant under any additive row/column update,
    not just one-sided rank-one updates. All quantities are arbitrary integers. -/
def contraction (a b c d t u v w : Int) : Int :=
  (a+c) * (1+v*b+w*d-(t*b+u*d)) +
  (b+d) * (1+t*a+u*c-(v*a+w*c))

theorem additive_update (a b c d t u v w r s x y : Int) :
    contraction a b c d (t+r+x) (u+r+y) (v+s+x) (w+s+y) =
    contraction a b c d t u v w := by
  unfold contraction
  grind

theorem additive_zero (a b c d r s x y : Int) :
    contraction a b c d (r+x) (r+y) (s+x) (s+y) = a+b+c+d := by
  unfold contraction
  grind

/-- In Q[x]/(x^2-x+1), the determinant of the real-coordinate pair
    A/xi-B/(1-xi) and C/xi-D/(1-xi) is the Parikh cross product. -/
theorem derivative_coordinates (a b c d : Int) :
    a * (-c-d) - c * (-a-b) = b*c-a*d := by grind

/-- Distinct slopes forbid proportional derivative coordinates over Q. -/
theorem distinct_slopes_no_real_ratio (a b c d x y : Int)
    (hn : a*d ≠ b*c) (hy : y ≠ 0)
    (h1 : y*a = x*c) (h2 : y*(-a-b) = x*(-c-d)) : False := by
  have h3 : y*b = x*d := by grind
  have h4 : y*(a*d-b*c) = 0 := by
    calc
      y*(a*d-b*c) = (y*a)*d-(y*b)*c := by grind
      _ = (x*c)*d-(x*d)*c := by rw [h1,h3]
      _ = 0 := by grind
  rcases Int.mul_eq_zero.mp h4 with h | h
  · exact hy h
  · exact hn (by omega)

#print axioms diffSum_telescopes
#print axioms additive_update
#print axioms additive_zero
#print axioms derivative_coordinates
#print axioms distinct_slopes_no_real_ratio

end GapProfile33
