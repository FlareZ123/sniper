import Std.Tactic

namespace TournamentExact124

-- Exact median product identities (doubled notation avoids halves).
theorem positive_product (k t alpha h J e : Int)
    (hs : k = alpha + 2*t*(alpha-t) + 2*h*J + e) :
    2*k+1 = (2*t+1)*(2*(alpha-t)+1) + 2*(2*h*J+e) := by
  grind

theorem negative_product (k u gamma s J e : Int)
    (hs : k = 2*u*(gamma-u) + 4*u-gamma-2-(2*s+1)*J-e) :
    2*k+1 = (2*u-1)*(2*(gamma-u)+3) + 2*(-(2*s+1)*J-e) := by
  grind

-- If a median-approximated doubled sum lies between the extreme sums
-- of complementary positive cuts (both excluding the low median),
-- its arithmetic error is bounded exactly, not up to an O constant.
theorem positive_exact_error (k L alpha E : Int)
    (hl : k-L <= k-alpha-E) (hu : k-alpha-E <= k+L-2*alpha) :
    alpha+E <= L ∧ alpha-E <= L := by omega

-- Complementary negative cuts excluding the high median.
theorem negative_exact_error (k L gamma E : Int)
    (hl : -k+2*gamma-L <= -k+gamma+E)
    (hu : -k+gamma+E <= -k+L) :
    gamma+E <= L ∧ gamma-E <= L := by omega

-- In the construction, medians t+b, t, and the total residual e satisfy
-- k=t+(2t+1)*b+e. These are the adjacent k-cut profiles.
theorem construction_profile (k t b e : Int)
    (hk : k=t+(2*t+1)*b+e) :
    k*t+t*(b-k)=t*b ∧
    k*t+(t+1)*(b-k)=-t*b-t-e := by
  grind

theorem construction_positive_bound (k t b e : Int)
    (hk : k=t+(2*t+1)*b+e) (_he : 0<=e) :
    k-2*(t*b)=t+b+e := by grind

theorem construction_negative_bound (k t b e : Int)
    (hk : k=t+(2*t+1)*b+e) (_he : e<=0) :
    k-2*(t*b+e)=t+b-e := by grind

theorem construction_negative_gap (t b e q : Int)
    (ht : 0<=t) (hqlo : min e 0<=q) (hqhi : q<=max e 0) :
    -t*b-t-e+q <= -(t*b+min e 0) := by
  grind

#print axioms positive_product
#print axioms negative_product
#print axioms positive_exact_error
#print axioms negative_exact_error
#print axioms construction_profile
#print axioms construction_positive_bound
#print axioms construction_negative_bound
#print axioms construction_negative_gap
end TournamentExact124
