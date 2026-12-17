import Std

/-! Scalar identities and estimates for the bounded unit-area rectangle
construction. The analytic minimization, compactness over real sequences,
and planar coverage are proved separately in the manuscript. These rational
arithmetic lemmas do not assert existence of a rational or real orbit. -/
namespace NormalRectangle110

theorem fixed_configuration (B C : Rat) (hC : C = 1-2*B)
    (hB : B*(1-B) = 1/6) : C*C = 1/3 := by grind

/-- The reciprocal difference identity, without assumptions on signs. -/
theorem reciprocal_difference (x y ix iy k : Rat)
    (hx : x*ix=1) (hy : y*iy=1) (hk : k*x*y=1) :
    ix-iy = -k*(x-y) := by grind

/-- The boundary stationarity equation has a positive forcing term after
alternating the sign of the deviation from the constant configuration. -/
theorem boundary_linearization (l m d0 d1 f : Rat)
    (h : f-l*d0 = m*(d0+d1)) : (l+m)*d0+m*d1=f := by grind

/-- Linearization of interior stationarity after alternating signs. -/
theorem interior_linearization (l m n p z q : Rat)
    (h : -l*z=m*(z-p)+n*(z-q)) : (l+m+n)*z=m*p+n*q := by grind

/-- At a negative minimum a positive diagonal surplus makes the left
side strictly negative, excluding a nonnegative forcing. -/
theorem negative_minimum (l m n p z q : Rat) (hl : 0<l)
    (hm : 0<=m) (hn : 0<=n) (hz : z<0) (hp : z<=p) (hq : z<=q) :
    (l+m+n)*z-m*p-n*q<0 := by
  have h1 := Rat.mul_lt_mul_of_pos_left hz hl
  have h2 := Rat.mul_le_mul_of_nonneg_left hp hm
  have h3 := Rat.mul_le_mul_of_nonneg_left hq hn
  grind

/-- At an interior zero minimum, nonnegative neighbors must vanish. -/
theorem zero_propagates (m n p q : Rat) (hm : 0<m) (hn : 0<n)
    (hp : 0<=p) (hq : 0<=q) (heq : m*p+n*q=0) : p=0 ∧ q=0 := by
  have h1 := Rat.mul_nonneg (show 0<=m by grind) hp
  have h2 := Rat.mul_nonneg (show 0<=n by grind) hq
  constructor
  · by_cases hp0 : p=0
    · exact hp0
    · have := Rat.mul_pos hm (show 0<p by grind)
      grind
  · by_cases hq0 : q=0
    · exact hq0
    · have := Rat.mul_pos hn (show 0<q by grind)
      grind

/-- Any nondecreasing positive step propagates strictly upward. -/
theorem increase_propagates (l m n p z q : Rat) (hl : 0<l)
    (hm : 0<=m) (hn : 0<n) (hz : 0<z) (hp : p<=z)
    (heq : (l+m+n)*z=m*p+n*q) : z<q := by
  have h1 := Rat.mul_pos hl hz
  have h2 := Rat.mul_le_mul_of_nonneg_left hp hm
  by_cases hnq : z<q
  · exact hnq
  · have h3 := Rat.mul_le_mul_of_nonneg_left (show q<=z by grind) (show 0<=n by grind)
    grind

/-- With lambda >=16 and mu <=5, every positive decreasing solution of the
linearized recurrence contracts by at least a factor four per step. -/
theorem geometric_contraction (l m n p z q : Rat) (hl : 16<=l)
    (hm : 0<m) (hm5 : m<=5) (hn : 0<=n) (hz : 0<=z) (hq : q<=z)
    (heq : (l+m+n)*z=m*p+n*q) : 4*z<=p := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hq hn
  have h2 := Rat.mul_le_mul_of_nonneg_right (show 3*m<=l by grind) hz
  by_cases h : 4*z<=p
  · exact h
  · have h3 := Rat.mul_lt_mul_of_pos_left (show p<4*z by grind) hm
    grind

theorem gaps_decrease (z0 z1 z2 : Rat) (h0 : 0<z0) (_h1 : 0<=z1)
    (h2 : 0<=z2) (h01 : 4*z1<=z0) (_h12 : 4*z2<=z1) :
    0<z0-z1 ∧ z1-z2<z0-z1 := by grind

/-- Lower width estimate follows directly from the contraction and
bounds for B and the initial width. -/
theorem lower_width (B b0 z : Rat) (hB : 1/5<B) (hb : b0<=1/3)
    (_hz : 0<=z) (hz4 : 4*z<=b0-B) : 1/6<B-z := by grind

/-- Pairwise disjoint width groups: even and odd c_n cases. -/
theorem width_groups (B C z0 wEven wOdd : Rat) (hB : 1/5<B)
    (hC : 1/2<C ∧ C<3/5) (hz : z0<=1/3-B)
    (hE : 0<=wEven ∧ wEven<=z0) (hO : 0<=wOdd ∧ 4*wOdd<=z0) :
    (1/3<C-wEven ∧ C-wEven<2/3) ∧
    (1/3<C+wOdd ∧ C+wOdd<2/3) := by grind

/-- Skyline transition: after the two pieces abutting the old lower
interval and the third piece straddling its former seam are placed,
the new difference is precisely the next reciprocal cross-width. -/
theorem skyline_transition (aOld bOld aNew bNew c hB hA hC hNext lo hi : Rat)
    (hw : aOld+bOld=1) (hs : bNew+c=aOld) (hm : aNew=c+bOld)
    (h1 : hi=lo+hC) (hrec : hB-hA=hC+hNext) :
    aNew+bNew=1 ∧ (lo+hB)-(hi+hA)=hNext := by grind

/-- An area-preserving horizontal scale chosen in (2.5,2.8) gives
both side lengths in [5/12,12/5] if width was in [1/6,5/6]. -/
theorem scaled_bounds (w s x y : Rat) (hw : 1/6<=w ∧ w<=5/6)
    (hs : 5/2<=s ∧ s<=14/5) (hx : x=s*w) (hy : x*y=1)
    (_hypos : 0<y) :
    5/12<=x ∧ x<=12/5 ∧ 5/12<=y ∧ y<=12/5 := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hw.1 (show 0<=s by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_right hs.1 (show 0<=(1/6:Rat) by grind)
  have h3 := Rat.mul_le_mul_of_nonneg_left hw.2 (show 0<=s by grind)
  have h4 := Rat.mul_le_mul_of_nonneg_right hs.2 (show 0<=(5/6:Rat) by grind)
  have h5 : 5/12<=x := by grind
  have h6 : x<=12/5 := by grind
  refine ⟨h5,h6,?_,?_⟩
  · by_cases h : 5/12<=y
    · exact h
    · have h7 := Rat.mul_lt_mul_of_pos_left (show y<5/12 by grind) (show 0<x by grind)
      have h8 := Rat.mul_le_mul_of_nonneg_right h6 (show 0<=(5/12:Rat) by grind)
      grind
  · by_cases h : y<=12/5
    · exact h
    · have h7 := Rat.mul_lt_mul_of_pos_left (show 12/5<y by grind) (show 0<x by grind)
      have h8 := Rat.mul_le_mul_of_nonneg_right h5 (show 0<=(12/5:Rat) by grind)
      grind

/-- For reciprocal sides lying in [5/12,12/5], both possible aspect
ratios are strictly less than six. -/
theorem aspect_ratio (x y : Rat) (hx : 5/12<=x ∧ x<=12/5)
    (hy : 5/12<=y ∧ y<=12/5) : x<6*y ∧ y<6*x := by grind

/-- A sharp perimeter bound for the reciprocal interval. -/
theorem perimeter_bound (x y : Rat) (hx : 5/12<=x ∧ x<=12/5)
    (hxy : x*y=1) : 2*(x+y)<=169/30 := by
  have h1 := Rat.mul_nonneg (show 0<=x-5/12 by grind) (show 0<=12/5-x by grind)
  by_cases h : 2*(x+y)<=169/30
  · exact h
  · have h2 := Rat.mul_pos (show 0<x by grind) (show 0<x+y-169/60 by grind)
    grind

end NormalRectangle110

#print axioms NormalRectangle110.fixed_configuration
#print axioms NormalRectangle110.reciprocal_difference
#print axioms NormalRectangle110.boundary_linearization
#print axioms NormalRectangle110.interior_linearization
#print axioms NormalRectangle110.negative_minimum
#print axioms NormalRectangle110.zero_propagates
#print axioms NormalRectangle110.increase_propagates
#print axioms NormalRectangle110.geometric_contraction
#print axioms NormalRectangle110.gaps_decrease
#print axioms NormalRectangle110.lower_width
#print axioms NormalRectangle110.width_groups
#print axioms NormalRectangle110.skyline_transition
#print axioms NormalRectangle110.scaled_bounds
#print axioms NormalRectangle110.aspect_ratio
#print axioms NormalRectangle110.perimeter_bound
