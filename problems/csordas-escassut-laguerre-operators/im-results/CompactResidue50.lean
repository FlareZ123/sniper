import Std

theorem sq_nonneg (x : Rat) : 0 <= x*x := by
  by_cases hx : 0 <= x
  . exact Rat.mul_nonneg hx hx
  . have hn : 0 <= -x := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

-- The x-dependent transport cancels after retaining the original compensator.
theorem canonical_transport_cancel (x r ell : Rat) :
  x-r+ell+r = x+ell := by grind

theorem canonical_reciprocal_numerator (x r ell : Rat) :
  r+(x-r+ell) = x+ell := by grind

theorem canonical_denominator_bound (r K ell : Rat)
    (_hr : 0 < r) (_hK : 0 <= K) (h : 2*K <= r) (he : ell <= K) :
    r/2 <= r-ell := by grind

theorem canonical_denominator_bound_neg (r K ell : Rat)
    (_hr : r < 0) (_hK : 0 <= K) (h : 2*K <= -r) (he : -K <= ell) :
    -r/2 <= ell-r := by grind

theorem imaginary_reference_weight (r Y : Rat) :
    r*r <= r*r+Y*Y := by
  have hy := sq_nonneg Y
  grind

theorem shifted_circle_room (X R b : Rat) (_hX : 0 < X)
    (hR : R < 3*X/4) (hb : -X/4 <= b) (hb' : b <= X/4) :
    R < X-b ∧ -X-b < -R := by grind

theorem large_degree_shift (X s m : Rat)
    (_hX : 0 <= X) (_hs : 0 <= s) (_hm : 0 <= m)
    (h : X*X <= 16*(s+1)*m) :
    X*X + 16*s*m <= (32*s+16)*m := by grind

theorem local_nonreal_count (s R Rnext : Nat) (_hs : 0 < s)
    (hR : R <= s) (_hn : Rnext <= s-1) (h : R <= Rnext+1) :
    s-1-Rnext <= s-R := by omega

theorem local_tail_count (k R Rnext : Nat) (hR : R <= Rnext) :
    k-Rnext <= k-R := by omega

#print axioms canonical_transport_cancel
#print axioms canonical_reciprocal_numerator
#print axioms canonical_denominator_bound
#print axioms canonical_denominator_bound_neg
#print axioms imaginary_reference_weight
#print axioms shifted_circle_room
#print axioms large_degree_shift
#print axioms local_nonreal_count
#print axioms local_tail_count
