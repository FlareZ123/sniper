import Std
set_option maxHeartbeats 0
namespace GohClique18

theorem sq_nonneg (x : Int) : 0 <= x*x := by
  by_cases h : 0 <= x
  · exact Int.mul_nonneg h h
  · have hh : 0 <= -x := by omega
    have he : (-x)*(-x) = x*x := by grind
    have hm := Int.mul_nonneg hh hh
    omega

theorem overlapPolynomial (q c : Int) (hq : 529 <= q) :
  0 < 3312*c*c - (920*q+2484)*c + 65*(q*q)+207*q := by
  have h1 := Int.mul_nonneg (show 0 <= q from by omega) (show 0 <= q-529 from by omega)
  have h2 : q*(q-529) = q*q-529*q := by grind
  have h3 : 0 <= (6624*c-(920*q+2484))*(6624*c-(920*q+2484)) := sq_nonneg _
  have h4 : 13248*(3312*c*c-(920*q+2484)*c+65*(q*q)+207*q) =
      (6624*c-(920*q+2484))*(6624*c-(920*q+2484)) + 14720*(q*q)-1828224*q-6170256 := by grind
  omega

theorem disjointPolynomial (q c : Int) (hq : 529 <= q) :
  0 < 1656*c*c - (644*q+1242)*c + 65*(q*q)+207*q := by
  have h1 := Int.mul_nonneg (show 0 <= q from by omega) (show 0 <= q-529 from by omega)
  have h2 : q*(q-529) = q*q-529*q := by grind
  have h3 : 0 <= (3312*c-(644*q+1242))*(3312*c-(644*q+1242)) := sq_nonneg _
  have h4 : 6624*(1656*c*c-(644*q+1242)*c+65*(q*q)+207*q) =
      (3312*c-(644*q+1242))*(3312*c-(644*q+1242)) + 15824*(q*q)-228528*q-1542564 := by grind
  omega

theorem overlapTransfer (q b c : Int) (hq : 529 <= q) (hc : q < 12*c) (hp : 2*b+4*c <= q+3) :
  0 < 69*q*b+92*q*c-2*q*q-828*b*c := by
  have h := overlapPolynomial q c hq
  have hm := Int.mul_nonneg (show 0 <= 828*c-69*q from by omega) (show 0 <= q+3-2*b-4*c from by omega)
  have he : 2*(69*q*b+92*q*c-2*q*q-828*b*c) =
    (828*c-69*q)*(q+3-2*b-4*c) + (3312*c*c-(920*q+2484)*c+65*(q*q)+207*q) := by grind
  omega

theorem disjointTransfer (q b c : Int) (hq : 529 <= q) (hc : q < 6*c) (hp : 2*b+4*c <= q+3) :
  0 < 69*q*b+23*q*c-2*q*q-414*b*c := by
  have h := disjointPolynomial q c hq
  have hm := Int.mul_nonneg (show 0 <= 414*c-69*q from by omega) (show 0 <= q+3-2*b-4*c from by omega)
  have he : 2*(69*q*b+23*q*c-2*q*q-414*b*c) =
    (414*c-69*q)*(q+3-2*b-4*c) + (1656*c*c-(644*q+1242)*c+65*(q*q)+207*q) := by grind
  omega

#print axioms overlapPolynomial
#print axioms disjointPolynomial
#print axioms overlapTransfer
#print axioms disjointTransfer
end GohClique18
