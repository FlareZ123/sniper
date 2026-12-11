import Std
namespace SecondBandAll111

theorem residual_balance (r e q d k : Int) (h : r=q+d) :
  r*(q-1)+e*(q-1)+r*(q-k)+(r*k+(d+1)*e) = r*(2*q+e-1) := by grind

theorem initial_balance (r e q d : Int) (h : r=q+d) :
  r*q+e*(q-1)+r*(q-1)+(d+1)*e = r*(2*q+e-1) := by grind

theorem extra_total (r e q d : Int) (h : r=q+d) :
  r*r-(d+1)*(r-e)=r*(q-1)+(d+1)*e := by grind

theorem old_pair_bound (r e q k f : Int) (hr : r>=e) (he : e>=1) (hq : q>=1) (hk : k<=q-1) (hf : f>=2*k) :
  r*(2*q+e-2)-k*(2*r+e)+e*(1+f) >= r*(q-k)+e*(q-1) := by
  have h1 : 0<= (r-e)*(q-1-k) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0<= r*(e-1) := Int.mul_nonneg (by omega) (by omega)
  have h3 : 0<= e*(f-2*k) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem new_pair_bound (r e q d j f : Int) (hr : r>=e) (he : e>=0) (hq : q>=1) (hj : j>=1) (hf : f<=e-2) (hb : d*e<=2*r) :
  j*(2*r+e)+e*(2*q+e-2-2*j-f) >= r*(j-1)+(d+1)*e+e*(q-1) := by
  have h1 : 0<= (j-1)*(r-e) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0<= e*(q-1) := Int.mul_nonneg he (by omega)
  have h3 : 0<= e*(e-2-f) := Int.mul_nonneg he (by omega)
  grind

theorem ordinary_pair_bound (r e q : Int) (hr : r>=e) (he : e>=2) (hq : q>=1) :
  r*(2*q+e-2)>=r*q+e*(q-1) := by
  have h1 : 0<=q*(r-e) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0<=r*(e-2) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem small_single_bound (r e q : Int) (he : e>=2) (hq : q>=1) :
  e*(2*q+e-2)>=e*(q-1) := by
  have h1 : 0<=e*(q+e-1) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem early_deficit (r e d x : Int) (h : x=2*r-d*e) :
  (d+1)*e-r+x=r+e := by grind

#print axioms residual_balance
#print axioms initial_balance
#print axioms extra_total
#print axioms old_pair_bound
#print axioms new_pair_bound
#print axioms ordinary_pair_bound
#print axioms small_single_bound
#print axioms early_deficit
end SecondBandAll111
