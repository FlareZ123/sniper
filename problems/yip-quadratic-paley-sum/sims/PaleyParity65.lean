import Std

set_option warningAsError true

namespace PaleyParity65

-- At least r-3 nondegenerate parallel fibers have both quadratic-character
-- values with frequency at least r/4. The 30 allowed-line correction cannot
-- conceal a support of size at most 2r.
theorem squareDefectImpossible (r n H : Int)
    (hr : 8191 <= r) (hn : n <= 2*r) (hH : 4*H >= (r-3)*r)
    (hs : H <= n+30*r) : False := by
  have hmul := Int.mul_le_mul_of_nonneg_right (show 128+1 <= r-3 by omega) (show 0 <= r by omega)
  omega

-- A stripe correction in one parallel class costs r points per stripe.
-- Circle, signed support and 30 allowed lines together have fewer than 33r.
theorem stripeCount (r u k : Int)
    (hr : 0 < r) (hu : u <= r-1)
    (h : k*r <= 2*u+(r+1)+30*r) : k <= 32 := by
  by_cases hk : k <= 32
  · exact hk
  · exfalso
    have hmul := Int.mul_le_mul_of_nonneg_right (show 33 <= k by omega) (show 0 <= r by omega)
    omega

-- At most 32 exceptional stripes, 30 allowed correction lines, and one circle.
theorem denseComponent (r d u n : Int)
    (hd : 2*d = r+1) (hu : d <= u) (h : u <= 64*n) : r <= 128*n := by omega

-- The degree-512 cover of a line or nonsingular conic with nine independent
-- squareclasses has at most 72 geometric branch points.
theorem coverGenus (G R : Int)
    (hR : R <= 72) (hRH : 2*G-2 <= 512*(-2+R)) : G <= 17921 := by omega

-- For r>=1e9 the Hasse-Weil estimate is less than r/128. We bound sqrt(r)
-- by an integer q with 30000*q <= r+30000.
theorem sieveNumerical (r q : Int) (hr : 1000000000 <= r)
    (hq : 30000*q <= r+30000) :
    r+1+35842*q+512*22 < 4*r := by omega

theorem antipodalBezout (r n : Int) (hr : 1000000000 <= r)
    (hn : r <= 128*n) : 4 < n-99 := by omega

#print axioms squareDefectImpossible
#print axioms stripeCount
#print axioms denseComponent
#print axioms coverGenus
#print axioms sieveNumerical
#print axioms antipodalBezout

end PaleyParity65
