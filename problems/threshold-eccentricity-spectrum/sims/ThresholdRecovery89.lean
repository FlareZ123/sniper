import Std

namespace ThresholdRecovery89

-- Multiplicities at 0 and -2, plus parity of S, determine both totals.
theorem totals_unique (q m0 m2 S D r delta eps S' D' r' delta' eps' : Nat)
    (h : S + D = q) (h' : S' + D' = q)
    (h0 : m0 + r = S + eps) (h0' : m0 + r' = S' + eps')
    (h2 : m2 + r = D + delta) (h2' : m2 + r' = D' + delta')
    (hd : delta <= 1) (he : eps <= 1) (hd' : delta' <= 1) (he' : eps' <= 1)
    (hpar : S % 2 = S' % 2) : S = S' ∧ D = D' := by omega

-- Once S,D are fixed, run counts can differ only if both exceptional bits change.
theorem runs_differ (m0 m2 S D r delta eps r' delta' eps' : Nat)
    (h0 : m0 + r = S + eps) (h0' : m0 + r' = S + eps')
    (h2 : m2 + r = D + delta) (h2' : m2 + r' = D + delta')
    (hd : delta <= 1) (he : eps <= 1) (hd' : delta' <= 1) (he' : eps' <= 1)
    (hr : r < r') : r' = r + 1 ∧ delta = 0 ∧ eps = 0 ∧ delta' = 1 ∧ eps' = 1 := by omega

-- Integer border degeneracies.
theorem exceptional (t d : Nat) (ht : 1 <= t) (hd : 1 <= d)
    (h : t * (d - 1) = 2*d) : (t = 3 ∧ d = 3) ∨ (t = 4 ∧ d = 2) := by
  have hnot1 : d ≠ 1 := by intro hh; subst d; simp at h
  have hnot2 : t > 2 := by
    by_cases hn : t > 2
    · exact hn
    · have hb : t <= 2 := by omega
      have hh := Nat.mul_le_mul_right (d-1) hb
      omega
  have h1 : t * (d-1) = 2*(d-1) + 2 := by omega
  have hprod : (t-2)*(d-1) = 2 := by
    rw [Nat.sub_mul, h1]
    omega
  have hdpos : 1 <= d-1 := by omega
  have htpos : 1 <= t-2 := by omega
  have hdle : d-1 <= 2 := by
    have hh := Nat.mul_le_mul_right (d-1) htpos
    simp at hh
    omega
  have htle : t-2 <= 2 := by
    have hh := Nat.mul_le_mul_left (t-2) hdpos
    simp at hh
    omega
  have hd23 : d = 2 ∨ d = 3 := by omega
  rcases hd23 with hd2 | hd3
  · subst d; simp at hprod; omega
  · subst d; simp at hprod; omega

-- The first two moments recover a single positive level and its count.
theorem single_level (s a s' a' : Int) (hs : 0 < s) (ha : 0 < a)
    (_hs' : 0 < s') (ha' : 0 < a') (h1 : s*a = s'*a')
    (h2 : s*a*a = s'*a'*a') : a = a' ∧ s = s' := by
  have hmul : (s*a)*(a-a') = 0 := by grind
  have hpos : 0 < s*a := Int.mul_pos hs ha
  have hzero : a-a' = 0 := by
    rcases Int.mul_eq_zero.mp hmul with h | h
    · omega
    · exact h
  have heq : a = a' := by omega
  subst a'
  have hz : (s-s')*a = 0 := by grind
  rcases Int.mul_eq_zero.mp hz with h | h
  · omega
  · omega

-- The variance identity used in the exceptional 2-versus-3 run comparison.
theorem variance (u v x d : Int) :
  (u+v)*(u*x*x+v*(x+d)*(x+d))-(u*x+v*(x+d))^2 = u*v*d*d := by grind

-- First minimum-moment comparison, before dividing by M or a.
theorem min_moment_one (u v x d : Int) :
  (u*x*x+v*(x+d)*(x+d))*(u*u*x+2*u*v*x+v*v*(x+d))
    -(u*x+v*(x+d))^3 =
  u*v*d*((u*x+v*(x+d))*d-(u*x*x+v*(x+d)*(x+d))) := by grind

-- Second minimum-moment comparison.
theorem min_moment_two (u v x d : Int) :
  (u*u*x*x+2*u*v*x*x+v*v*(x+d)*(x+d))
    -(u*x+v*(x+d))^2 = -2*u*v*x*d := by grind

-- Substitution of the common first and second moments into the variance identity.
theorem variance_reduced (u v x d s a : Int)
    (h1 : u*x+v*(x+d) = s*a)
    (h2 : u*x*x+v*(x+d)*(x+d) = s*a*a) :
    (u+v-s)*s*a*a = u*v*d*d := by
  have h := variance u v x d
  rw [h1,h2] at h
  grind

-- Equality of the leading -2 coefficients, together with variance, forces d>a.
theorem leading_minus_two (u v x d s a l D : Int)
    (hu : 0 < u) (hv : 0 < v) (hx : 0 < x) (hd : 0 < d) (_ha : 0 < a)
    (hl : 1 < l) (hD : D = x+d+l)
    (hvar : (u+v-s)*s*a*a = u*v*d*d)
    (hcoeff : (u+v-s)*s*a*(D-a) = (x+1)*u*v*d*l) : a < d := by
  have hmul : (u*v*d)*(d*(D-a)-(x+1)*l*a) = 0 := by grind
  have hup : 0 < u*v*d := Int.mul_pos (Int.mul_pos hu hv) hd
  have heq : d*(D-a)=(x+1)*l*a := by
    rcases Int.mul_eq_zero.mp hmul with h | h
    · omega
    · omega
  have hrew : (d-a)*(d+(x+1)*l) = d*x*(l-1) := by grind
  have hpos : 0 < d*x*(l-1) := Int.mul_pos (Int.mul_pos hd hx) (by omega)
  have hpos2 : 0 < d+(x+1)*l := by
    have h := Int.mul_pos (by omega : 0 < x+1) (by omega : 0 < l)
    omega
  by_cases hn : a < d
  · exact hn
  · have hn' : d-a <= 0 := by omega
    have hnon := Int.mul_nonpos_of_nonpos_of_nonneg hn' (by omega : 0 <= d+(x+1)*l)
    omega

-- The trace-four equality has the opposite strict implication.
theorem trace_four_direction (D t a x d : Int)
    (hD : 0 < D) (ht : 0 < t) (ha : 0 < a) (hx : 0 < x)
    (h : (4*D+t)*(a-d) = 4*x*a) : d < a := by
  have hp : 0 < 4*x*a := Int.mul_pos (Int.mul_pos (by decide : 0 < (4:Int)) hx) ha
  by_cases hn : d < a
  · exact hn
  · have hnon := Int.mul_nonneg (by omega : 0 <= 4*D+t) (by omega : 0 <= d-a)
    have hneg : (4*D+t)*(d-a) = -(4*x*a) := by grind
    omega

-- The exact final contradiction for the only possible cross-run ambiguity.
theorem exceptional_no_collision (u v x d s a l D t : Int)
    (hu : 0 < u) (hv : 0 < v) (hx : 0 < x) (hd : 0 < d) (ha : 0 < a)
    (hl : 1 < l) (hD : D = x+d+l) (ht : 0 < t)
    (h1 : u*x+v*(x+d) = s*a)
    (h2 : u*x*x+v*(x+d)*(x+d) = s*a*a)
    (hcoeff : (u+v-s)*s*a*(D-a) = (x+1)*u*v*d*l)
    (htrace : (4*D+t)*(a-d) = 4*x*a) : False := by
  have hvar := variance_reduced u v x d s a h1 h2
  have hlt := leading_minus_two u v x d s a l D hu hv hx hd ha hl hD hvar hcoeff
  have hgt := trace_four_direction D t a x d (by omega) ht ha hx htrace
  omega

#print axioms totals_unique
#print axioms runs_differ
#print axioms exceptional
#print axioms single_level
#print axioms variance
#print axioms min_moment_one
#print axioms min_moment_two
#print axioms variance_reduced
#print axioms leading_minus_two
#print axioms trace_four_direction
#print axioms exceptional_no_collision
end ThresholdRecovery89
