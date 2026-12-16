import Std

/-! Scalar arithmetic behind the exact outside-triangle gap construction.
The cyclic interval count and finite rational-moment bridge are in prose. -/
namespace ComparableSingleton109
set_option linter.unusedVariables false

-- All floors are in Z; the integer carry identity bounds the endpoint minimum.
theorem endpoint_floor (k x e c m a b : Int)
    (he : 0 < e) (ha : 0 <= a) (ha' : a < e) (hb : 0 <= b) (hb' : b < e)
    (hx : x=e*c+a) (hkx : k-x=e*c+b) (hm : e*m <= k) (hm' : k<e*(m+1)) :
    m=2*c \/ m=2*c+1 := by
  have h : k=e*(2*c)+(a+b) := by grind
  have h0 : e*(2*c) <= k := by omega
  have h1 : k<e*(2*c+2) := by grind
  have h2 : 2*c <= m := by
    by_cases hc : 2*c <= m
    · exact hc
    · have hl : m+1 <= 2*c := by omega
      have hh := Int.mul_le_mul_of_nonneg_left hl (by omega : 0 <= e)
      grind
  have h3 : m < 2*c+2 := by
    by_cases hc : m < 2*c+2
    · exact hc
    · have hl : 2*c+2 <= m := by omega
      have hh := Int.mul_le_mul_of_nonneg_left hl (by omega : 0 <= e)
      grind
  omega

-- Total active-vector count and the quotient lower bound.
theorem even_residue_bound (r m d e : Int) (hr : 0 <= r) (hm : 1 <= m)
    (hcount : r*(r+1)=m*d+2*m*(r+1)-e*m*(m+1))
    (hquot : d+r < e*(m+1)) : r <= m := by
  have h := Int.mul_lt_mul_of_pos_left hquot (show 0<m by omega)
  by_cases hn : r <= m
  · exact hn
  · have hprod := Int.mul_nonneg (show 0 <= r-m-1 by omega) (show 0 <= r+2 by omega)
    grind

theorem odd_residue_budget (r m d e : Int) (hm : 1 <= m)
    (hcount : r*(r+1)=(m+1)*d+2*m*(r+1)-e*m*(m+1))
    (hquot : d+r < e*(m+1)) : r*(r+1) < d+m*r+2*m := by
  have h := Int.mul_lt_mul_of_pos_left hquot (show 0<m by omega)
  grind

-- One explicit rational size estimate, with no numerical square root.
theorem small_residue (r m d : Int) (hd : 10000 < d) (hm : 1 <= m) (hm' : m<=29)
    (hr : 0<=r) (hb : r*(r+1) < d+m*r+2*m) : 75*r < d := by
  by_cases h : 75*r < d
  · exact h
  · have h1 : d <= 75*r := by omega
    have h2 : 133 <= r := by omega
    have h3 := Int.mul_nonneg (show 0<=r-133 by omega) (show 0<=r by omega)
    have h4 := Int.mul_nonneg (show 0<=29-m by omega) (show 0<=r by omega)
    grind

-- For the gap block, the rational coefficient advantage is at least 1/12.
theorem even_advantage (c : Int) (hc : 1 <= c) :
    12*c*(2*c)-6*(2*c+1)*c >= c*(2*c+1) := by
  have h := Int.mul_nonneg (show 0<=c-1 by omega) (show 0<=c by omega)
  grind

theorem odd_advantage (c : Int) (hc : 2 <= c) :
    12*c*(2*c+1)-6*(2*c+2)*(c+1) >= c*(2*c+2) := by
  have h := Int.mul_nonneg (show 0<=c-2 by omega) (show 0<=10*c+6 by omega)
  grind

-- Missing interval: its positive residue is outside the permitted h range.
theorem missing_interval (d r e j gap h : Int) (hd : 0<d)
    (hgap : 1<=gap) (hgap' : gap<=e*j-r-1) (hquot : e*j<=d+r)
    (hh : h=d-gap) : 0<=h /\ h<d /\ d+r-e*j<h := by omega

-- The m=3 four-step branch: both first terms are present when 2 delta <= X.
theorem three_fourstep (d r e X delta : Int)
    (hdelta : delta=4*e-d) (hpos : 0<delta) (hr : 0<=r)
    (hx : 2*X<=d+r) (hlo : 2*delta<=X) (he : 3*e<=d+r) :
    (0<=X-delta /\ X-delta<=d+r-e) /\
    (0<=X-2*delta /\ X-2*delta<=d+r-2*e) := by omega

-- In the other branch, the two candidate choices of w both satisfy
-- the first and second gap bounds, and the third wraps once.
theorem three_gap_x (d r e X : Int)
    (hd : 10000<d) (hr : 0<=r) (hr' : 75*r<d) (hx : 2*X<=d+r)
    (hxlo : d<3*X) (he : d+r<4*e) (hdelta : 2*(4*e-d)>X)
    (hw : X+d<3*(X+1)) :
    (1<=e-r-1) /\ (1<=X+2 /\ X+2<=2*e-r-1) /\
    (1<=2*X+3-d /\ 2*X+3-d<=3*e-r-1) := by omega

theorem three_gap_div (d r e X w : Int)
    (hd : 10000<d) (hr : 0<=r) (hr' : 75*r<d) (hx : 2*X<=d+r)
    (hxlo : d<3*X) (he : d+r<4*e) (hdelta : 2*(4*e-d)>X)
    (hw : X+1<=w) (hlo : X+d<3*w) (hhi : 3*w<=X+d+3) :
    (1<=w-X /\ w-X<=e-r-1) /\ (1<=2*w-X /\ 2*w-X<=2*e-r-1) /\
    (1<=3*w-X-d /\ 3*w-X-d<=3*e-r-1) := by omega

-- m=1, three e-scaled points do not fit the interval span.
theorem three_point_span (d r gap : Int) (hr : r<gap) (hm : 2*gap+r<d) :
    gap+r<2*gap /\ gap+r<d-gap := by omega

-- The short r=3 survivor fails already at two small modular residues.
theorem short_three (a b : Int) (ha : a=4 \/ a=5) (hb : 1<=b) (hb' : b<=5) :
    2*a ≠ 3*b := by omega

-- Interior target: when r+s=d-1 and rs<=2md, the short side is <=4m.
theorem short_side (r s m d : Int) (hd : 10000<d) (hm : 1<=m) (hm' : m<=29)
    (hr : 0<=r) (hs : 0<=s) (hrs : r+s=d-1) (horder : r<=s)
    (hprod : r*s<=2*m*d) : r<=4*m := by
  by_cases hn : r <= 4*m
  · exact hn
  · have h1 := Int.mul_nonneg (show 0<=r-4*m-1 by omega) (show 0<=s by omega)
    have h2 := Int.mul_nonneg (show 0<=2*s-d+1 by omega) (show 0<=4*m+1 by omega)
    have h3 := Int.mul_nonneg (show 0<=m by omega) (show 0<=d by omega)
    grind

#print axioms endpoint_floor
#print axioms even_residue_bound
#print axioms odd_residue_budget
#print axioms small_residue
#print axioms even_advantage
#print axioms odd_advantage
#print axioms missing_interval
#print axioms three_fourstep
#print axioms three_gap_x
#print axioms three_gap_div
#print axioms three_point_span
#print axioms short_three
#print axioms short_side
end ComparableSingleton109
