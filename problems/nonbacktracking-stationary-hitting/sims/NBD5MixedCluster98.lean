import Std.Tactic

namespace NBD5MixedCluster98

theorem hub_credit : (3*572127 + 3*1884041 : Int)*5 = 4*9210630 := by decide
theorem exterior_linear_price : (43 : Int)*9210630 < 1884041*450 := by decide
theorem exterior_tail_price : (9210630 : Int) < 1884041*9 := by decide
theorem root_credit_price : (9210630 : Int) < 1884041*30 := by decide
theorem root_debit_positive : (0 : Int) < 2*1884041 - 3*572127 := by decide

theorem affine_tail (q : Int) (hq : 185 <= q) :
    56322797249559 * q > 10410102719633390 := by omega

theorem triple_needs_stub (b cut : Int) (hcut : cut <= 8) (hdegree : 9 <= cut+b) :
    1 <= b := by omega

theorem quotient_packing (L B X P S k ks q N : Int)
    (hL : B+2 <= L) (hX : 0 <= X) (hP : 0 <= P)
    (hcount : N+1 = L+B+X+P+S)
    (hks : 0 <= ks)
    (hs : S <= 2*(X+L+B-1)+3*ks)
    (hcharge : 6*L+B+4*X+2*P+S <= q+5*(k-ks)) :
    11*N-30*k <= 6*q-51 := by omega

end NBD5MixedCluster98

#print axioms NBD5MixedCluster98.hub_credit
#print axioms NBD5MixedCluster98.exterior_linear_price
#print axioms NBD5MixedCluster98.exterior_tail_price
#print axioms NBD5MixedCluster98.root_credit_price
#print axioms NBD5MixedCluster98.root_debit_positive
#print axioms NBD5MixedCluster98.affine_tail
#print axioms NBD5MixedCluster98.triple_needs_stub
#print axioms NBD5MixedCluster98.quotient_packing
