import Std

/-!
The arithmetic core of the first-corona angle-star obstruction.

At a vertex of the central convex n-gon, suppose m0 copies contribute a
straight angle pi and m_j copies contribute the j-th interior angle. The
local star equation is

  2*pi - alpha_i = m0*pi + sum_j m_j*alpha_j.

After moving alpha_i to the right, the coefficient of alpha_i is m_i+1,
and the coefficient of pi is 2-m0. If the local relation were proportional
to the global polygon angle-sum relation, all angle coefficients would be
one common integer q, and therefore

  2 - m0 = q * (n - 2),  q = m_i + 1 >= 1.

For n >= 5 and m0 <= 1 this is impossible.
-/

theorem angle_star_relation_not_proportional
    (n m0 mi q : Nat)
    (hn : 5 <= n)
    (hm0 : m0 <= 1)
    (hq : q = mi + 1)
    (hpi : 2 - m0 = q * (n - 2)) : False := by
  omega

/-- The global angle-count identity in the distinct-side matching case
    forces the polygon to be a hexagon. -/
theorem distinct_side_matching_forces_hexagon
    (n : Nat)
    (h : 2 * (n - 2) = n + 2) : n = 6 := by
  omega

/-- Hence this matching pattern is impossible for Mann's n >= 7 range. -/
theorem distinct_side_matching_impossible_for_n_ge_seven
    (n : Nat)
    (hn : 7 <= n)
    (h : 2 * (n - 2) = n + 2) : False := by
  omega
