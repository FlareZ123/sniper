import Std

namespace FirstBandAll111

-- All quantities are integer capacities; the actual group construction is prose.
theorem big_quota (r e q d : Int) (h : r = q+d) :
    (r+e)^2 - d*(r+2*e) = q*(r+2*e)+e^2 := by grind

theorem ordinary_small_quota (r e q d : Int) (h : r = q+d) :
    r*(r+e)-d*(r+e) = q*(r+e) := by grind

theorem old_extra_quota (r e q d k : Int) (h : r=q+d) :
    r*(q-k)+e*(r-k) = (r+e)*(q-k)+d*e := by grind

theorem total_big_demand (g r e q d k : Int) (h : r=q+d) :
    (g-2)*q*(r+e)+(q*(r+2*e)+e^2)+
      (r*(q-k)+e*(r-k))+(r+e)*(k+1) = (r+e)*(g*q+e+1) := by grind

theorem pair_ordinary (g r e q : Int) (hg : g>=4) (hq : q>=0) (hr : r>=0) (he : e>=0) (hre : e<=r) :
    2*q*(r+e) <= r*(g*q+e) := by
  have h1 : 0 <= q*(r-e) := Int.mul_nonneg hq (by omega)
  have h2 : 0 <= r*((g-4)*q) := Int.mul_nonneg hr (Int.mul_nonneg (by omega) hq)
  have h3 : 0 <= r*e := Int.mul_nonneg hr he
  grind

theorem pair_old (g r e q k : Int) (hg : g>=3) (hq : q>=0) (hr : r>=0) (he : e>=0) (hre : e<=r) (hk : k>=0) :
    q*(r+e)+r*(q-k)+e*(r-k) <= r*(g*q+e) := by
  have h1 : 0 <= q*(r-e) := Int.mul_nonneg hq (by omega)
  have h2 : 0 <= r*((g-3)*q) := Int.mul_nonneg hr (Int.mul_nonneg (by omega) hq)
  have h3 : 0 <= k*(r+e) := Int.mul_nonneg hk (by omega)
  grind

theorem pair_new (g r e q k : Int) (hg : g>=3) (hq : q>=0) (hr : r>=0) (he : e>=0) (hre : 2*e<=r) (hk : k+1<=q) :
    q*(r+e)+(r+e)*(k+1) <= r*(g*q+e) := by
  have h1 : 0 <= q*(r-2*e) := Int.mul_nonneg hq (by omega)
  have h2 : 0 <= r*((g-3)*q) := Int.mul_nonneg hr (Int.mul_nonneg (by omega) hq)
  have h3 : 0 <= r*e := Int.mul_nonneg hr he
  have h4 : 0 <= (q-k-1)*(r+e) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem pair_extras (g r e q k : Int) (hg : g>=3) (hq : q>=1) (hr : r>=0) (he : e>=0) (hre : e<=r) :
    r*(q-k)+e*(r-k)+(r+e)*(k+1) <= r*(g*q+e) := by
  have h1 : 0 <= r*(g-3)*q := Int.mul_nonneg (Int.mul_nonneg hr (by omega)) (by omega)
  have h2 : 0 <= 2*r*(q-1) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem reserved_capacity (g r e w : Int) (hg : g>=2) (hr : r>=0) (hw : w<=r) :
    g*r+e-(g-1)*w >= r+e := by
  have h1 : 0 <= (g-1)*(r-w) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem old_complement (g r e q k : Int) :
    (g*r*(q-k)+e*(r-k))-(r*(q-k)+e*(r-k)) = (g-1)*r*(q-k) := by grind

theorem big_complement (g r e q d : Int) (h : r=q+d) :
    (r+e)*(g*q+e)-d*e-(q*(r+2*e)+e^2) = (g-1)*q*(r+e) := by grind

theorem small_complement (g r e q d : Int) (h : r=q+d) :
    r*(g*q+e)-d*e-q*(r+e) = (g-1)*q*r := by grind

#print axioms big_quota
#print axioms ordinary_small_quota
#print axioms old_extra_quota
#print axioms total_big_demand
#print axioms pair_ordinary
#print axioms pair_old
#print axioms pair_new
#print axioms pair_extras
#print axioms reserved_capacity
#print axioms old_complement
#print axioms big_complement
#print axioms small_complement
end FirstBandAll111
