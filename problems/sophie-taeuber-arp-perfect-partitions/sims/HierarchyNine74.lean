import Std

namespace HierarchyNine74

-- The exact planar degree ledger: no three interior children, nor two hexagons.
theorem three_interior_impossible (h q b eII eBI k : Nat)
    (hh : 1 <= h) (hk : k = h+q+b) (h9 : k <= 9)
    (hpl : eII + 6 <= 3*(h+q))
    (hdeg : 6*h+5*q <= 2*eII+eBI)
    (hbd : eBI+6 <= 2*b+q) : False := by omega

theorem two_hexagons_impossible (h q b eII eBI k : Nat)
    (hh : 2 <= h) (hi : h+q=2) (hk : k=h+q+b) (h9 : k<=9)
    (hpl : eII<=1) (hdeg : 6*h+5*q<=2*eII+eBI)
    (hbd : eBI+6<=2*b+q) : False := by omega

theorem mixed_ring_saturation (b eII eBI eBB k : Nat)
    (hk : k=b+2) (h9 : k<=9) (hpl : eII<=1)
    (hdeg : 11<=2*eII+eBI) (hbd : 2*eBB+eBI+6<=4*b+1)
    (hcycle : b<=eBB) : b=7 ∧ eII=1 ∧ eBI=9 ∧ eBB=7 := by omega

-- The strict area comparison works with an extended (rather than exact) next side.
theorem strict_decrease (K K' D d e l m : Int)
    (hd : 0<d) (he : d<e) (hD : 0<=D)
    (hA : D*D<4*K) (hband : K'<=K+D)
    (hlo : K-d*d<=2*d*l)
    (hhi : 2*e*(m+d)<=K'+d*d) : m<l := by
  have hs : 0 <= (2*d-D)*(2*d-D) := by simpa [Int.pow_succ] using (Int.sq_nonneg _)
  have heq : (2*d-D)*(2*d-D)=4*(d*d)-4*(D*d)+D*D := by grind
  have hpos : D*d<K+d*d := by omega
  have hDp := Int.mul_nonneg hD (Int.le_of_lt hd)
  have hx : 0 <= K+d*d := by omega
  have hde : 1 <= e-d := by omega
  have ha := Int.mul_le_mul_of_nonneg_right hde hx
  have hb : K'-K <= D := by omega
  have hc := Int.mul_le_mul_of_nonneg_left hb (Int.le_of_lt hd)
  have hcross_eq : e*(K+d*d)-d*(K'+d*d)=(e-d)*(K+d*d)-d*(K'-K) := by grind
  have hdD : d*D = D*d := Int.mul_comm ..
  have hcross : d*(K'+d*d)<e*(K+d*d) := by omega
  have hep : 0<=e := by omega
  have hdp : 0<=d := by omega
  have hh : K+d*d<=2*d*(l+d) := by
    have heq2 : 2*d*(l+d)=2*d*l+2*(d*d) := by grind
    omega
  have hle := Int.mul_le_mul_of_nonneg_left hh hep
  have hge := Int.mul_le_mul_of_nonneg_left hhi hdp
  apply Int.lt_of_not_ge
  intro hnot
  have hlm : l+d<=m+d := by omega
  have hmulp : 0<=2*d*e := Int.mul_nonneg (Int.mul_nonneg (by decide) hdp) hep
  have hmul := Int.mul_le_mul_of_nonneg_left hlm hmulp
  have ha' : e*(2*d*(l+d))=2*d*e*(l+d) := by grind
  have hb' : d*(2*e*(m+d))=2*d*e*(m+d) := by grind
  rw [ha'] at hle
  rw [hb'] at hge
  omega

-- Start wedge, middle wedge, end pentagon and corner-pentagon area algebra.
theorem start_wedge (K d s l : Int) (hK : K=2*d*(l+s)-s*s)
    (hs : 0<=s) (hsd : s<=d) : 2*d*l<=K ∧ K<=2*d*l+d*d := by
  have hp := Int.mul_nonneg hs (show 0<=2*d-s by omega)
  have hq : 0 <= (d-s)*(d-s) := by simpa [Int.pow_succ] using (Int.sq_nonneg (d-s))
  have e1 : s*(2*d-s)=2*(d*s)-s*s := by grind
  have e2 : (d-s)*(d-s)=d*d-2*(d*s)+s*s := by grind
  have e3 : 2*d*(l+s)=2*d*l+2*(d*s) := by grind
  omega

theorem end_pentagon (K e s l : Int)
    (hK : K=l*l+2*e*l+2*s*(e+l))
    (he : 0<=e) (hs : 0<=s) (hl : 0<=l) : l*l<=K ∧ 2*e*l<=K := by
  have h1 := Int.mul_nonneg he hl
  have h2 := Int.mul_nonneg hs (show 0<=e+l by omega)
  have h3 : 0 <= l*l := by simpa [Int.pow_succ] using (Int.sq_nonneg l)
  have h4 : 2*e*l=2*(e*l) := by grind
  have h5 : 2*s*(e+l)=2*(s*(e+l)) := by grind
  omega

theorem corner_pentagon (K a c x : Int)
    (hK : K=2*a*c+2*c*x-x*x) (hx : 0<=x) (hxc : x<=c) : K<=2*a*c+c*c := by
  have h : 0 <= (c-x)*(c-x) := by simpa [Int.pow_succ] using (Int.sq_nonneg (c-x))
  have heq : (c-x)*(c-x)=c*c-2*(c*x)+x*x := by grind
  have heq2 : 2*c*x=2*(c*x) := by grind
  omega

-- Dimensionless rational scalar implications. These are homogeneous after scaling;
-- no claim that the real normalization itself or polygon geometry is formalized.
theorem start_small_gap_bound (K d s l : Rat)
    (hK : K = 2*d*(l+s)-s*s) (hA : (1:Rat)/2<=K)
    (hd : 0<d) (hs : 0<=s) (hsd : s<=d) : (1:Rat)/2<=2*d*l+d*d := by
  have h : 0 <= (d-s)*(d-s) := by exact Rat.mul_nonneg (by grind) (by grind)
  grind

theorem corner_forces_large_gap (d e z K : Rat)
    (hd : 0<d) (hdsmall : d<=(1:Rat)/16)
    (hz : z<=1) (hA : (1:Rat)/2<=K)
    (hK : K<=2*(e+z)*d+d*d) : (1:Rat)/8 <= e*d := by
  have hdn : 0<=d := Rat.le_of_lt hd
  have h1 := Rat.mul_le_mul_of_nonneg_right hz hdn
  have h2 := Rat.mul_le_mul_of_nonneg_right hdsmall hdn
  grind

-- Cross-corner lower product and short tails imply a bounded transverse scale.
theorem tail_bound (d e t : Rat) (he : 0<e)
    (hp : (1:Rat)/8<=e*d) (ht : 2*e*t<=1) : t<=4*d := by
  by_cases hn : t<=4*d
  · exact hn
  · have hlt : 4*d<t := Rat.not_le.mp hn
    have hm := Rat.mul_lt_mul_of_pos_left hlt he
    grind

theorem start_gap_from_long (d x : Rat) (hd : 0<d)
    (hx : 16<=x) (hp : 2*d*x<=1) : d<=(1:Rat)/32 := by
  have hm := Rat.mul_le_mul_of_nonneg_left hx (Rat.le_of_lt hd)
  grind

theorem middle_bound_from_start (d e x y : Rat)
    (hd : 0<d) (hde : d<=e) (hx : 0<=x) (hy : 0<=y)
    (hstart : (1:Rat)/2<=2*d*x+d*d) (hmiddle : 2*e*y<=1) : y<=2*x+1 := by
  by_cases h : d<=1
  · have hm := Rat.mul_le_mul_of_nonneg_right hde hy
    have hdpos : 0<=d := Rat.le_of_lt hd
    have hds := Rat.mul_le_mul_of_nonneg_left h hdpos
    by_cases hn : y<=2*x+1
    · exact hn
    · have ht : 2*x+1<y := Rat.not_le.mp hn
      have hmul := Rat.mul_lt_mul_of_pos_left ht hd
      grind
  · have h1 : 1<d := by grind
    have hm := Rat.mul_le_mul_of_nonneg_right hde hy
    have hn := Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt h1) hy
    grind

-- The q=1 flat-end inequality: extending a side cannot obstruct the order argument.
theorem closure_contradiction (l1 l2 l3 l4 l5 : Int)
    (h1 : l2<l1) (h2 : l3<l2) (h3 : l4<l3) (h4 : l5<l4)
    (hc : l1+l2=l4+l5) : False := by omega

-- Exact hierarchy bookkeeping. P = paths; G = good producers + terminals.
theorem hierarchy_bound (r N J U P Bad G L : Nat)
    (hJ : J<=2*L) (hP : P<=1+9*J) (hBad : Bad<=J)
    (hG : G<=40008*P) (hU : U<=Bad+G) (hN : N=J+U)
    (hr : r<=8*N+1) : r<=6000000*(L+1) := by omega

end HierarchyNine74
#print axioms HierarchyNine74.three_interior_impossible
#print axioms HierarchyNine74.two_hexagons_impossible
#print axioms HierarchyNine74.mixed_ring_saturation
#print axioms HierarchyNine74.strict_decrease
#print axioms HierarchyNine74.start_wedge
#print axioms HierarchyNine74.end_pentagon
#print axioms HierarchyNine74.corner_pentagon
#print axioms HierarchyNine74.start_small_gap_bound
#print axioms HierarchyNine74.corner_forces_large_gap
#print axioms HierarchyNine74.tail_bound
#print axioms HierarchyNine74.start_gap_from_long
#print axioms HierarchyNine74.middle_bound_from_start
#print axioms HierarchyNine74.closure_contradiction
#print axioms HierarchyNine74.hierarchy_bound
