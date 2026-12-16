import Std
namespace NearFive111

-- Algebra for the multi-group first-band residual flow.
theorem big_quota (g r q d e : Int) (h : r = q+d) :
    (r+e)*(g*q+e)-(g-1)*r*(q+e) = q*(r+2*e)+e*e-(g-2)*d*e := by
  grind

theorem local_balance (g r q d e k : Int) (hr : r = q+d) :
    (g-2)*r*(q+e)+(q*(r+2*e)+e*e-(g-2)*d*e)+
    (r*(q-k)+e*(r-k))+(r+e)*(k+1) = (r+e)*(g*q+e+1) := by
  grind

theorem old_extra_small_quota (g r q e k : Int) :
    (q-k)*g*r+e*(r-k)-(r*(q-k)+e*(r-k)) = (g-1)*r*(q-k) := by
  grind

theorem new_extra_small_quota (g r e k : Int) :
    (k+1)*(g*r+e)-(r+e)*(k+1) = (g-1)*r*(k+1) := by
  grind

theorem e_le_q_plus_one (r q d e : Int) (hd : 1 <= d) (hq : 1 <= q)
    (hr : r=q+d) (he : d*e<=r) : e<=q+1 := by
  by_cases h : e <= q+1
  · exact h
  · have h1 : q+2 <= e := by omega
    have h2 := Int.mul_le_mul_of_nonneg_left h1 (by omega : 0<=d)
    have h3 := Int.mul_nonneg (by omega : 0<=d-1) (by omega : 0<=q)
    grind

theorem big_quota_gate (g r q d e : Int) (hg : 2<=g) (hgq : g<=q+2)
    (hr : 0<=r) (hq : 0<=q) (he : 0<=e) (hde : d*e<=r) :
    0 <= q*(r+2*e)+e*e-(g-2)*d*e := by
  have h1 := Int.mul_le_mul_of_nonneg_left hde (by omega : 0<=g-2)
  have h2 := Int.mul_nonneg hq he
  have h3 := Int.mul_nonneg he he
  have h4 := Int.mul_le_mul_of_nonneg_right (by omega : g-2<=q) hr
  grind

theorem small_old_cut (g r q e k : Int) (hg : 3<=g) (hr : 0<=r)
    (hq : 0<=q) (hk : 0<=k) (he : 0<=e) (heq : e<=q+1) :
    r*(q+e)+(r*(q-k)+e*(r-k)) <= r*(g*q+e+1) := by
  have h1 := Int.mul_le_mul_of_nonneg_left heq hr
  have h2 := Int.mul_nonneg (by omega : 0<=g-3) hq
  have h3 := Int.mul_nonneg hr h2
  have h4 := Int.mul_nonneg hr hk
  have h5 := Int.mul_nonneg he hk
  grind

theorem small_new_cut (g r q e k : Int) (hg : 3<=g) (hr : 0<=r)
    (hq : 0<=q) (he : 0<=e) (her : e<=r) (hk : k+1<=q) :
    r*(q+e)+(r+e)*(k+1) <= r*(g*q+e+1) := by
  have h1 := Int.mul_le_mul_of_nonneg_left hk (by omega : 0<=r+e)
  have h2 := Int.mul_le_mul_of_nonneg_right her hq
  have h3 := Int.mul_nonneg (by omega : 0<=g-3) hq
  have h4 := Int.mul_nonneg hr h3
  grind

theorem extras_cut (g r q e k : Int) (hg : 2<=g) (hr : 0<=r)
    (hq : 1<=q) (he : e<=r) :
    r*(q-k)+e*(r-k)+(r+e)*(k+1) <= r*(g*q+e+1) := by
  have h1 := Int.mul_nonneg (by omega : 0<=g-2) (by omega : 0<=q)
  have h2 := Int.mul_nonneg hr h1
  have h3 := Int.mul_le_mul_of_nonneg_left hq hr
  grind

theorem two_ordinary_cut (g r q e : Int) (hg : 3<=g) (hr : 0<=r)
    (hq : 0<=q) (heq : e<=q+1) :
    2*r*(q+e)<=r*(g*q+e+1) := by
  have h1 := Int.mul_le_mul_of_nonneg_left heq hr
  have h2 := Int.mul_nonneg (by omega : 0<=g-3) hq
  have h3 := Int.mul_nonneg hr h2
  grind

-- Reverse fifth-frontier carry: r+u=2q+8, b=r-6.
theorem reverse_final_carry (r u q b : Int) (hr : r+u=2*q+8) :
    (b-6)+2*(q-2)+4 = b+(r+u-14) := by omega

theorem reverse_final_quota (r u x b : Int) (hx : x=r+u-14) (hb : b=r-6) :
    x+2+2+(r-2-u)=2*b := by omega

theorem reverse_small_quota (r u b : Int) (hr : r+u=12) (hb : b=r-6) :
    (b-2)+2+2+(r-2-u)=3*b := by omega

theorem reverse_common_lower (r d : Int) (hd : 2*d>r+8) :
    2*(d-3)>r+2 := by omega

#print axioms big_quota
#print axioms local_balance
#print axioms old_extra_small_quota
#print axioms new_extra_small_quota
#print axioms e_le_q_plus_one
#print axioms big_quota_gate
#print axioms small_old_cut
#print axioms small_new_cut
#print axioms extras_cut
#print axioms two_ordinary_cut
#print axioms reverse_final_carry
#print axioms reverse_final_quota
#print axioms reverse_small_quota
#print axioms reverse_common_lower
end NearFive111
