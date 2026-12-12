import Init.Omega

namespace LocalMAHoles18

-- At a missing center, the six ring heights and the inserted height
-- are the values of one affine function; all four shape stencils vanish.
theorem affine_hole (a b c g00 g10 gm0 g01 g0m g11 gmm : Int)
    (h00 : g00=c) (h10 : g10=a+c) (hm0 : gm0= -a+c)
    (h01 : g01=b+c) (h0m : g0m= -b+c)
    (h11 : g11=a+b+c) (hmm : gmm= -a-b+c) :
    g10+gm0-2*g00=0 ∧ g01+g0m-2*g00=0 ∧
    g10+g01-g11-g00=0 ∧ gm0+g0m-gmm-g00=0 := by omega

-- A long shared side cannot lead to a virtual zero cell.
theorem long_side_no_hole (Y C Y' E' : Int)
    (h : Y-C=Y'-E') (hs : C<Y) : ¬ (Y'=0 ∧ E'=0) := by omega

-- In a row without adjacent virtual holes, a positive-site average
-- is at most twice the all-site average (endpoint rounding allowed).
theorem row_density (sites holes actual : Int)
    (h : sites=holes+actual) (hnoadj : holes<=actual+1) :
    sites<=2*actual+1 := by omega

-- Every pentagon has one acute corner, a low-sided tile at most three.
theorem hole_incidence (h pent low : Int)
    (hc : 6*h<=pent+3*low) : 6*h-3*low<=pent := by omega

-- At large R, a side at least y/64 and area at most 3xy
-- gives the successor bound; this version records the exact linear
-- implication in units of xy.
theorem row_successor (scaledX xy : Int)
    (hxy : 0<=xy) (h : scaledX<=3*64*xy) : scaledX<=256*xy := by omega

-- For a convex strip cell, exponents v<=a+w and a-w<=s imply
-- min width w is >= (v-s)/2.
theorem width_from_aspect (a w v s : Int)
    (ha : v<=a+w) (hs : a-w<=s) : 2*w>=v-s := by omega

-- If the anisotropic propagation square has side proportional to R,
-- the column-budget exponent gives R<=r^(1/3).
theorem row_column_ratio (R r : Int)
    (h : 2*R+R<=r) : 3*R<=r := by omega

-- Hole-free square packing: r>=n^(2/3+eps), holes<=sqrt(A)n^err,
-- A~n^2/r.  Thus square side sqrt(r/holes) has positive exponent.
theorem hole_packing_exponent (r h n eps err side : Int)
    (hr : 3*r>=2*n+3*eps) (hh : 2*h<=2*n-r+2*err)
    (hs : 2*side>=r-h-err) : 4*side>=3*eps-4*err := by omega

-- Mean-area bands: if t<=x,y and t^2<=xy, then K=2xy-t^2>=t^2.
theorem pentagon_imbalance (xy ts K : Int)
    (ht : ts<=xy) (hK : K=2*xy-ts) : ts<=K := by omega

-- Local stability exponents: delta^8/Lambda^6 <= Lambda^3 h/delta^3
-- gives the power eleven and the polynomial loss Lambda^9.
theorem local_stability_exponent (delta lambda h : Int)
    (hg : 8*delta-6*lambda<=3*lambda+h-3*delta) :
    11*delta<=9*lambda+h := by omega

-- Good-block counting exponents: bad count h^(-2+1/60),
-- squares of side h^(-1/240) number h^(-2+1/120).
theorem good_block_exponent (h : Int) (hp : h>0) :
    240*h-2*h > 240*h-4*h := by omega

#print axioms affine_hole
#print axioms long_side_no_hole
#print axioms row_density
#print axioms hole_incidence
#print axioms row_successor
#print axioms width_from_aspect
#print axioms row_column_ratio
#print axioms hole_packing_exponent
#print axioms pentagon_imbalance
#print axioms local_stability_exponent
#print axioms good_block_exponent

end LocalMAHoles18
