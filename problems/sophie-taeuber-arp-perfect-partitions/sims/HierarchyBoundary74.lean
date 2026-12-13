import Std

namespace HierarchyBoundary74

-- The three exact boundary pentagon formulae in axial coordinates.
-- t is the inward length at the acute start, u at the obtuse end.
theorem zero_corner (t u l K : Rat) (hu : 0<=u) (hut : u<=t)
    (hl : t-u<=l) (hK : K=2*l*t-(t-u)*(t-u)) :
    l*t<=K ∧ t*t-u*u<=K := by
  have ht : 0<=t := by grind
  have hd : 0<=t-u := by grind
  have hdt : t-u<=t := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hl ht
  have h2 := Rat.mul_le_mul_of_nonneg_left hdt hd
  have h3 := Rat.mul_le_mul_of_nonneg_right hl ht
  grind

theorem one_corner (t u l K : Rat) (hu : 0<=u) (hut : u<=t)
    (hul : u<=l) (hK : K=2*l*t-u*u) : l*t<=K ∧ u*t<=K := by
  have ht : 0<=t := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hul ht
  have h2 := Rat.mul_le_mul_of_nonneg_left hut hu
  grind

theorem two_corner (t u a c K : Rat) (hu : 0<=u) (hc : 0<=c)
    (hct : c<=t) (ha : a=u+c) (hK : K=2*a*t-c*c) :
    a*t<=K ∧ 2*u*t<=K := by
  have ht : 0<=t := by grind
  have hca : c<=a := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hca ht
  have h2 := Rat.mul_le_mul_of_nonneg_left hct hc
  have h3 := Rat.mul_nonneg hc ht
  have heq : 2*a*t=2*u*t+2*c*t := by rw [ha]; grind
  grind

-- The least incoming transition belongs to a two-corner pentagon.
-- Its area forces its reciprocal length to be controlled by the maximum T.
theorem min_max_product (m T u c a A K : Rat)
    (hm : 0<m) (hmt : m<=T) (hu : u<=T) (hc0 : 0<=c)
    (hc : c<=m) (ha : a=u+c) (hK : K=2*a*m-c*c)
    (hA : A<=K) : A<=4*T*m := by
  have hle : a<=2*T := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hle (Rat.le_of_lt hm)
  have h2 := Rat.mul_nonneg hc0 hc0
  grind

theorem segment_bound (m T A M l : Rat) (hm : 0<m)
    (hA : A<=4*T*m) (hM : M<=2*A) (hl : l*m<=M) : l<=8*T := by
  by_cases h : l<=8*T
  · exact h
  · have hh : 8*T<l := Rat.not_le.mp h
    have hmul := Rat.mul_lt_mul_of_pos_right hh hm
    grind

-- After a largest transition, a run of zero-corner tiles can lose at most
-- one maximum tile area per step in the squared inward length.
theorem squared_tail (T u B M : Rat) (hT : 0<=T) (hu : 0<=u)
    (hdrop : T*T-u*u<=B*M) (hlarge : 2*B*M<=T*T) : T<=2*u := by
  by_cases h : T<=2*u
  · exact h
  · have hh : 2*u<T := Rat.not_le.mp h
    have hp : 0<T+2*u := by grind
    have h1 := Rat.mul_lt_mul_of_pos_right hh hp
    have h0 := Rat.mul_nonneg hu hu
    grind

theorem tail_segment (T u l M : Rat) (hl : 0<=l)
    (hT : T<=2*u) (harea : l*u<=M) : l*T<=2*M := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hT hl
  grind

theorem narrow_strip_area (b T M P W K : Rat) (hb : 1<=b)
    (hT : 0<T) (hM : 0<=M) (hP : P<=10*b*T) (hW0 : 0<=W)
    (hW : W*T<=(2*b+1)*M) (hK : K<=2*P*W) : K<=60*b*b*M := by
  have hb0 : 0<=b := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hP hW0
  have h2 := Rat.mul_le_mul_of_nonneg_left hW hb0
  have hb1 : 2*b+1<=3*b := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_right hb1 hM
  have h4 := Rat.mul_le_mul_of_nonneg_left h3 hb0
  grind

theorem short_perimeter_area (b T M P K : Rat) (hb : 1<=b)
    (hT : 0<=T) (hP0 : 0<=P) (hP : P<=10*b*T)
    (hsmall : T*T<=2*b*M) (hK : K<=2*P*P) : K<=400*b*b*b*M := by
  have hb0 : 0<=b := by grind
  have hBT := Rat.mul_nonneg hb0 hT
  have h1 := Rat.mul_le_mul_of_nonneg_right hP hP0
  have h2 := Rat.mul_le_mul_of_nonneg_left hP (show 0<=10*b*T by grind)
  have hb2 := Rat.mul_nonneg hb0 hb0
  have h3 := Rat.mul_le_mul_of_nonneg_left hsmall hb2
  grind

-- For a regular parent, a two-corner tile spans a whole side n. If
-- 2*n^2>=M, even a nondecreasing transition is impossible.
theorem regular_parent_no_increase (n t u c M K : Rat) (hn : 0<n)
    (hc : 0<c) (ht : t=n+c) (hu : t<=u)
    (hM : M<=2*n*n) (hK : K<=M) (hprod : 2*u*t<=K) : False := by
  have ht0 : 0<t := by grind
  have hn_lt : n<t := by grind
  have h1 := Rat.mul_lt_mul_of_pos_right hn_lt hn
  have h2 := Rat.mul_lt_mul_of_pos_left hn_lt ht0
  have h3 := Rat.mul_le_mul_of_nonneg_right hu (Rat.le_of_lt ht0)
  grind

-- Exact planar slack. All variables are counts; b = boundary pentagons,
-- q = interior pentagons, h = interior hexagons; a,c,s,v = deficits.
theorem core_slack (b q h eII eBI eBB a c s v delta : Nat)
    (ht : 3<=h+q) (ha : eII+a+6=3*(h+q))
    (hc : eBB=b+c) (hs : 2*eBB+eBI+s+6=4*b+q)
    (hv : 6*h+5*q+v=2*eII+eBI) (hd : b+q=9+delta) :
    2*a+2*c+s+v=2*delta := by omega

-- The off-outer part of the core has at least five neighbours per
-- vertex, six except for at most s pentagons. Its degree ledger is
-- incompatible with the at-most-four cross edges at slack delta<=2.
theorem off_outer_impossible (m eMM eOM s delta : Nat)
    (hm : 1<=m) (hs : s<=2*delta) (hd : delta<=2)
    (hdeg5 : 5*m<=2*eMM+eOM) (hdeg6 : 6*m<=2*eMM+eOM+s)
    (hc : eOM<=2*delta)
    (h1 : m=1 → eMM=0) (h2 : m=2 → eMM<=1)
    (h3 : 3<=m → eMM+6<=3*m) : False := by
  omega

theorem off_outer_cross_bound (u a s eOO eOM delta : Nat)
    (hu : u<=3+a) (hcycle : u<=eOO)
    (hcurv : 12+2*a+2*eOO+eOM<=6*u+s)
    (hs : 2*a+s<=2*delta) : eOM<=2*delta := by omega

theorem small_branch_core (h q b k t delta : Nat)
    (ht : t=h+q) (hh : 1<=h) (hk : k=b+t) (h12 : k<=12)
    (hd : b+q=9+delta) (ht3 : 3<=t) (htb : t<=3+delta) :
    h<=3 ∧ delta<=2 ∧ t<=5 := by omega

end HierarchyBoundary74
#print axioms HierarchyBoundary74.zero_corner
#print axioms HierarchyBoundary74.one_corner
#print axioms HierarchyBoundary74.two_corner
#print axioms HierarchyBoundary74.min_max_product
#print axioms HierarchyBoundary74.segment_bound
#print axioms HierarchyBoundary74.squared_tail
#print axioms HierarchyBoundary74.tail_segment
#print axioms HierarchyBoundary74.narrow_strip_area
#print axioms HierarchyBoundary74.short_perimeter_area
#print axioms HierarchyBoundary74.regular_parent_no_increase
#print axioms HierarchyBoundary74.core_slack
#print axioms HierarchyBoundary74.off_outer_impossible
#print axioms HierarchyBoundary74.off_outer_cross_bound
#print axioms HierarchyBoundary74.small_branch_core
