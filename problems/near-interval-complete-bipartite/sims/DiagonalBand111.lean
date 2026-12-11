import Std
namespace DiagonalBand111

theorem reserve_total (r e d g x : Int) (h : x=g*r-d*e) :
  (d+1)*e = g*r+e-x := by grind

theorem initial_gap_budget (r e d g x : Int) (h : x=g*r-d*e) :
  (d+1)*e-(g-1)*r+x=r+e := by grind

theorem regular_shifted_capacity (r e q d g x : Int) (h : r=q+d) (hx : x=g*r-d*e) :
  r*(g*(q-1)+e)-(d+1)*e-(r+e)*(q-1)=(g-1)*r*(q-1) := by grind

theorem old_complement (r e q d g k x : Int) (h : r=q+d) (hx : x=g*r-d*e) :
  r*(g*(q-1)+e)-k*(g*r+e)-((r+e)*(q-k)-x)=(g-1)*r*(q-k) := by grind

theorem new_complement (r e g k x : Int) :
  (k+1)*(g*r+e)-(g*r+e-x)-((r+e)*k+x)=(g-1)*r*k := by grind

theorem pair_ordinary_unshifted (r e q g x : Int) (hr : r>e) (he : e>=0) (hg : g>=3) (hq : q>=1) (hx : x<r) :
  r*(g*(q-1)+e+1)>=r*(q+e-1)+(r+e)*(q-1)+x := by
  have h1 : 0<=((g-2)*r-e)*(q-1) := by
    have h2 : 0<= (g-3)*r := Int.mul_nonneg (by omega) (by omega)
    have h3 : 0<= (g-2)*r-e := by grind
    exact Int.mul_nonneg h3 (by omega)
  grind

theorem pair_bound_identity (r e q g : Int) :
  g*r*(q-2)+e*(r-1)-2*(r+e)*(q-1) = ((g-2)*r-2*e)*(q-2)+r*(e-2)-3*e := by grind

theorem pair_bound_g3_high (r e q : Int) (hr : r>=7) (he : e<r) (hq : q<=r-3) (he2 : 2*e>=r) :
  (r-2*e)*(q-2)+r*(e-2)-3*e >= 0 := by
  have h1 : 0<= (2*e-r)*(r-3-q) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0<= (r-e)*(r-7) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem extras_pair_identity (r e q g x : Int) :
  r*(g*(q-1)+e+1)-(g*r+e-x)-(r+e)*q = ((g-1)*r-e)*(q-2)+r*(e-1)-3*e+x := by grind

theorem pair_y_last (r e g q x : Int) (hr : r>=e) (he : e>=0) (hg : g>=3) (hq : q>=1) :
  (q-1)*(g*r+e)+x>=2*(r+e)*(q-1)+x := by
  have h1 : 0<= (g-3)*r := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0<= ((g-2)*r-e)*(q-1) := Int.mul_nonneg (by grind) (by omega)
  grind

#print axioms reserve_total
#print axioms initial_gap_budget
#print axioms regular_shifted_capacity
#print axioms old_complement
#print axioms new_complement
#print axioms pair_ordinary_unshifted
#print axioms pair_bound_identity
#print axioms pair_bound_g3_high
#print axioms extras_pair_identity
#print axioms pair_y_last
end DiagonalBand111
