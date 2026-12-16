import Std

namespace TrackWidth30

-- Twice the unit-triangle area inequality at a side of maximum length a+t.
theorem areaWidth (a b c t : Int) :
  4*(a+t)*(b+c+t)+(b+c+t)*(b+c+t) -
    2*(t*t+2*t*(a+b+c)+2*(a*b+b*c+c*a)) =
    (b-c)*(b-c)+2*t*(b+c)+3*t*t := by
  grind

theorem areaWidthBound (a b c t : Int) (hb : 0 <= b) (hc : 0 <= c)
    (ht : 0 <= t) :
    2*(t*t+2*t*(a+b+c)+2*(a*b+b*c+c*a)) <=
      4*(a+t)*(b+c+t)+(b+c+t)*(b+c+t) := by
  have h1 : 0 <= (b-c)*(b-c) := by simpa [Int.pow_succ] using Int.sq_nonneg (b-c)
  have h2 : 0 <= 2*t*(b+c) := Int.mul_nonneg (by omega) (by omega)
  have h3 : 0 <= 3*t*t := Int.mul_nonneg (by omega) ht
  have h := areaWidth a b c t
  omega

-- U may be ceil(sqrt A). The corresponding real inequality is proved
-- by the identical split at sqrt A.
theorem spanLower (A U w h : Nat) (hs : A <= U*U)
    (ha : 2*A <= 4*w*h+h*h) : A <= 2*h*(w+U) := by
  by_cases hh : U <= h
  · have h1 := Nat.mul_le_mul_right U hh
    grind
  · have h2 := Nat.mul_le_mul_left h (by omega : h <= U)
    grind

-- Loss of a maximum product when the two width variables drift.
theorem maxGap (X Y x y u v L H e f : Int)
    (hX : 0 <= X) (hY : 0 <= Y) (_hx : x <= X) (hy : y <= Y)
    (hu : 0 <= u ∧ u <= X) (hv : v <= Y)
    (hxx : 0 <= x) (hL : L <= x*y) (hH : u*v <= L+H)
    (he : X-u <= e) (hf : Y-v <= f) :
    (X-x)*Y <= H+e*Y+X*f := by
  have h1 := Int.mul_le_mul_of_nonneg_left hy hxx
  have h2 := Int.mul_le_mul_of_nonneg_right he hY
  have h3 := Int.mul_le_mul_of_nonneg_right hu.2 (by omega : 0 <= Y-v)
  have h4 := Int.mul_le_mul_of_nonneg_left hf hX
  grind

-- For the general Vandermonde reduction, multiply a row by x^d.
-- Each negative column y^j becomes N^j*x^(d-j).
theorem rowGeneral (x y N d j : Nat) (h : x*y=N) (hj : j <= d) :
    x^d * y^j = N^j * x^(d-j) := by
  have hh : j+(d-j)=d := by omega
  calc
    x^d * y^j = (x^j * x^(d-j)) * y^j := by rw [← Nat.pow_add, hh]
    _ = (x^j*y^j)*x^(d-j) := by ac_rfl
    _ = N^j*x^(d-j) := by rw [← Nat.mul_pow, h]

-- The first nontrivial determinant, after multiplying its three rows
-- by their positive first coordinates. The general formula follows
-- by Vandermonde after rowGeneral and is proved in the manuscript.
theorem detThree (x1 x2 x3 y1 y2 y3 N : Int)
    (h1 : x1*y1=N) (h2 : x2*y2=N) (h3 : x3*y3=N) :
    x1*x2*x3*(y1*(x3-x2)-y2*(x3-x1)+y3*(x2-x1)) =
      N*(x2-x1)*(x3-x1)*(x3-x2) := by
  grind

#print axioms areaWidth
#print axioms areaWidthBound
#print axioms spanLower
#print axioms maxGap
#print axioms rowGeneral
#print axioms detThree
end TrackWidth30
