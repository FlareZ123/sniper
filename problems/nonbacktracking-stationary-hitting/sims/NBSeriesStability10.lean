import Std

namespace NBSeriesStability10

-- A class of r series edges has w=1-1/(r+R), R>=0.
theorem series_omission (r R w o a D : Rat)
    (hr : 2<=r) (hR : 0<=R) (hw : (r+R)*(1-w)=1)
    (ho : o=r*(1-w)) (ha : a=(r-1)*o) (hD : D=r*(1-o)) :
    0<=o ∧ o<=1 ∧ a+D+o=r ∧ (r+R)*D=r*R := by
  have hpos : 0<r+R := by grind
  have h1 : (r+R)*o=r := by grind
  have h2 : (r+R)*(1-o)=R := by grind
  have h3 : (r+R)*0<=(r+R)*o := by grind
  have h4 : (r+R)*0<=(r+R)*(1-o) := by grind
  have h5 : 0<=o := Rat.le_of_mul_le_mul_left h3 hpos
  have h6 : 0<=1-o := Rat.le_of_mul_le_mul_left h4 hpos
  constructor
  · exact h5
  constructor
  · grind
  constructor
  · grind
  · have hh : (r+R)*D=r*((r+R)*(1-o)) := by grind
    rw [h2] at hh
    exact hh

-- Each class edge has leverage >= 1/2, by the alternative path.
theorem series_leverage (r R w : Rat) (hr : 2<=r) (hR : 0<=R)
    (hw : (r+R)*(1-w)=1) : 1/2<=w ∧ w<=1 := by
  have hpos : 0<r+R := by grind
  have h1 : (r+R)*(1-w)<= (r+R)*(1/2) := by grind
  have h2 := Rat.le_of_mul_le_mul_left h1 hpos
  have h3 : (r+R)*0 <= (r+R)*(1-w) := by grind
  have h4 := Rat.le_of_mul_le_mul_left h3 hpos
  grind

-- With a leverage floor ell, the normalized count of all series edges
-- is bounded by the total normalized leverage excess.
theorem count_from_excess (ell m W X : Rat)
    (hW : m/2<=W) (hX : W-ell*m<=X) : (1/2-ell)*m<=X := by grind

-- At d>=4, ell=2/(d+1). For m2 class edges this is the finite bound.
theorem finite_series_count (d n m ell : Rat)
    (_hd : 4<=d) (hell : (d+1)*ell=2)
    (h : (1/2-ell)*m*(d+1)<=n-d-1) :
    (d-3)*m<=2*(n-d-1) := by
  have he : (1/2-ell)*(d+1)=(d-3)/2 := by grind
  have hh : (1/2-ell)*m*(d+1)=((1/2-ell)*(d+1))*m := by grind
  rw [hh,he] at h
  grind

-- D class-full weight, O omission count, Q number classes.
-- Every class has at least two edges.
theorem class_count_deficit (D O Q B : Rat)
    (hQ : Q=O+B) (hB : 2*B<=D) : Q<=O+D/2 := by grind

-- If the quotient tree contains r-1 edges of each series class,
-- c-1>=m-q. Bridgeless degree bound gives c<=m.
theorem quotient_size (m q c : Rat) (h1 : m-q<=c-1) (h2 : c<=m) :
    0<=m-c ∧ m-c<=q-1 := by grind

-- Each degree>=3 quotient node charges at least one unit of degree excess.
theorem branching_count (m c b deg2 degB : Rat)
    (hc : c=deg2+b) (hdeg : 2*m=2*deg2+degB)
    (hb : 3*b<=degB) : b<=2*(m-c) := by grind

-- Bound all vertices in small clusters and total excess of large clusters.
theorem cluster_excess (n d m cS cL nS x : Rat)
    (_hd : 1<=d) (hS : nS<=d*cS) (hcut : d*cS<=2*m)
    (hNS : 0<=nS) (hx : n=nS+(d+1)*cL+x) :
    nS<=2*m ∧ x<=n-(d+1)*cL := by
  constructor
  · exact Rat.le_trans hS hcut
  · grind

#print axioms series_omission
#print axioms series_leverage
#print axioms count_from_excess
#print axioms finite_series_count
#print axioms class_count_deficit
#print axioms quotient_size
#print axioms branching_count
#print axioms cluster_excess
end NBSeriesStability10
