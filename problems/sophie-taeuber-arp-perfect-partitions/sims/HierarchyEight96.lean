import Std

namespace HierarchyEight96

-- h interior hexagons, q interior pentagons, b boundary pentagons.
theorem three_interior_impossible (h q b eII eBI k : Nat)
    (hh : 1 <= h) (hk : k = h+q+b) (h8 : k <= 8)
    (_hI : 3 <= h+q) (hpl : eII + 6 <= 3*(h+q))
    (hdeg : 6*h+5*q <= 2*eII+eBI)
    (hbd : eBI+6 <= 2*b+q) : False := by omega

theorem two_interior_impossible (h q b eII eBI k : Nat)
    (hh : 1 <= h) (hi : h+q=2) (hk : k=h+q+b) (h8 : k<=8)
    (hpl : eII<=1) (hdeg : 6*h+5*q<=2*eII+eBI)
    (hbd : eBI+6<=2*b+q) : False := by omega

theorem discriminant (K D d : Int) (h : D*D < 4*K) : D*d < K+d*d := by
  have sq : 0 <= (2*d-D)*(2*d-D) := by simpa [Int.pow_succ] using (Int.sq_nonneg _)
  have heq : (2*d-D)*(2*d-D)=4*(d*d)-4*(D*d)+D*D := by grind
  omega

theorem area_lower_bound (K d e l : Int)
    (heq : K=2*d*l+d*d-(d-e)*(d-e)) : K-d*d<=2*d*l := by
  have hs : 0 <= (d-e)*(d-e) := by simpa [Int.pow_succ] using (Int.sq_nonneg _)
  omega

theorem branch_area_lower_bound (K d s l : Int)
    (heq : K=2*d*(l+s)-s*s) : K-d*d<=2*d*l := by
  have hs : 0 <= (d-s)*(d-s) := by simpa [Int.pow_succ] using (Int.sq_nonneg _)
  have hrel : (d-s)*(d-s) = d*d-2*(d*s)+s*s := by grind
  have hrel2 : 2*d*(l+s)=2*(d*l)+2*(d*s) := by grind
  have hrel3 : 2*d*l=2*(d*l) := by grind
  omega

theorem cross_product_strict (K K' D d e : Int)
    (hd : 0 < d) (he : d < e) (hD : 0<=D)
    (hA : D*d < K+d*d) (hband : K'<=K+D) :
    d*(K'+d*d) < e*(K+d*d) := by
  have hpos : 0 <= D*d := Int.mul_nonneg hD (Int.le_of_lt hd)
  have hx : 0 <= K+d*d := by omega
  have hde : 1 <= e-d := by omega
  have ha := Int.mul_le_mul_of_nonneg_right hde hx
  have hb : K'-K <= D := by omega
  have hc := Int.mul_le_mul_of_nonneg_left hb (Int.le_of_lt hd)
  have heq : e*(K+d*d)-d*(K'+d*d)=(e-d)*(K+d*d)-d*(K'-K) := by grind
  have h1 : 1*(K+d*d) = K+d*d := by simp
  have h2 : d*D = D*d := Int.mul_comm ..
  omega

theorem decreasing_lengths (K K' D d e l m : Int)
    (hd : 0<d) (he : d<e) (hD : 0<=D)
    (hA : D*D<4*K) (hband : K'<=K+D)
    (hlo : K-d*d<=2*d*l)
    (heq : K'=2*e*m+2*e*d-d*d) : m<l := by
  have hcross := cross_product_strict K K' D d e hd he hD (discriminant K D d hA) hband
  have hep : 0<=e := by omega
  have hdp : 0<=d := by omega
  have hh : K+d*d<=2*d*(l+d) := by
    have heq2 : 2*d*(l+d)=2*d*l+2*(d*d) := by grind
    omega
  have hm : K'+d*d=2*e*(m+d) := by grind
  have hle := Int.mul_le_mul_of_nonneg_left hh hep
  apply Int.lt_of_not_ge
  intro hnot
  have hlm : l+d<=m+d := by omega
  have hmulp : 0<=2*d*e := Int.mul_nonneg (Int.mul_nonneg (by decide) hdp) hep
  have hmul := Int.mul_le_mul_of_nonneg_left hlm hmulp
  have ha : e*(2*d*(l+d))=2*d*e*(l+d) := by grind
  have hb : d*(2*e*(m+d))=2*d*e*(m+d) := by grind
  rw [ha] at hle
  rw [hm,hb] at hcross
  omega

theorem closure_contradiction (l1 l2 l3 l4 l5 : Int)
    (h1 : l2<l1) (h2 : l3<l2) (h3 : l4<l3) (h4 : l5<l4)
    (hc : l2-l5 = l4-l1) : False := by omega

theorem hierarchy_bound (r N C U P L : Nat)
    (hC : C<=2*L) (hP : P<=C) (hU : U<=1+8*C+P)
    (hN : N=C+U) (hr : r<=7*N+1) : r<=140*L+8 := by omega

end HierarchyEight96
#print axioms HierarchyEight96.three_interior_impossible
#print axioms HierarchyEight96.two_interior_impossible
#print axioms HierarchyEight96.discriminant
#print axioms HierarchyEight96.area_lower_bound
#print axioms HierarchyEight96.branch_area_lower_bound
#print axioms HierarchyEight96.cross_product_strict
#print axioms HierarchyEight96.decreasing_lengths
#print axioms HierarchyEight96.closure_contradiction
#print axioms HierarchyEight96.hierarchy_bound
