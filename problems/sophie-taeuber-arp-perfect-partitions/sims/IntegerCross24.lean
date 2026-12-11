import Std

namespace IntegerCross24

def Q (x y c d : Int) : Int := 2*x*y-c*c-d*d

def P (x y c d X Y C D : Int) : Int := x*Y+y*X-c*C-d*D

-- The integer rounding gate does not need analytic square roots.
theorem cross_rounding (k l p : Int) (_hk : 0 < k) (_hl : 0 < l)
    (hp : 0 < p) (hrev : k*l <= p*p)
    (hclose : (k-l)*(k-l) < 2*(k+l)-1) : k+l <= 2*p := by
  by_cases h : k+l <= 2*p
  · exact h
  · have h1 : 2*p <= k+l-1 := by omega
    have h2 : (2*p)*(2*p) <= (k+l-1)*(k+l-1) :=
      Int.mul_self_le_mul_self (by omega) h1
    have h3 : 4*(k*l) <= (2*p)*(2*p) := by grind
    have h4 : 4*(k*l) <= (k+l-1)*(k+l-1) := Int.le_trans h3 h2
    grind

theorem close_band (k l p a d : Int) (ha : 0 < a) (_hd : 0 <= d)
    (hk : a <= k) (hl : a <= l) (hkp : k <= a+d) (hlp : l <= a+d)
    (hp : 0 < p) (hrev : k*l <= p*p) (hsmall : d*d < 4*a-1) :
    k+l <= 2*p := by
  have h1 : -d <= k-l := by omega
  have h2 : k-l <= d := by omega
  have h3 : (k-l)*(k-l) <= d*d := by
    by_cases h : 0 <= k-l
    · exact Int.mul_self_le_mul_self h h2
    · have h4 : 0 <= l-k := by omega
      have h5 : l-k <= d := by omega
      have h6 := Int.mul_self_le_mul_self h4 h5
      grind
  apply cross_rounding k l p (by omega) (by omega) hp hrev
  omega

theorem difference_null (x y c d X Y C D : Int)
    (h : Q x y c d + Q X Y C D = 2*P x y c d X Y C D) :
    Q (x-X) (y-Y) (c-C) (d-D) = 0 := by
  simp [Q, P] at *
  grind

-- If all signed face contributions have the same sign and sum to zero,
-- every face contribution vanishes. The list supplies arbitrary arity.
theorem sum_nonneg (xs : List Int) (h : forall x, x ∈ xs -> 0 <= x) :
    0 <= xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp [List.sum_cons]
    omega

theorem sum_zero_forces_zero (xs : List Int)
    (h : forall x, x ∈ xs -> 0 <= x) (hs : xs.sum = 0) :
    forall x, x ∈ xs -> x = 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : forall x, x ∈ xs -> 0 <= x := fun x hx => h x (by simp [hx])
    have hz := sum_nonneg xs ht
    simp [List.sum_cons] at hs
    have hza : a = 0 := by omega
    have hzs : xs.sum = 0 := by omega
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact hza
    · exact ih ht hzs x hx

-- Homothetic parents have negative total difference quadratic at
-- distinct scales when expressed as 2*cross - first area - second area.
theorem side_gap (k n m : Int) (hk : 0 < k) (hne : n ≠ m) :
    2*k*n*m < k*n*n+k*m*m := by
  have hsq : 0 < (n-m)*(n-m) := by
    by_cases h : 0 < n-m
    · exact Int.mul_pos h h
    · have h1 : 0 < m-n := by omega
      have hp := Int.mul_pos h1 h1
      grind
  have hprod := Int.mul_pos hk hsq
  grind

-- Rational equal-area lattice template gate.  q*cross is compared with
-- n*templateArea; all quantities are integers, no square roots needed.
-- If q*p <= n*l-j and p>0, the actual area k must lose at least
-- (2*n*l*j-j*j)/(q*q*l) relative to n^2*l/q^2.
theorem rational_deficit (q n l p k j : Int)
    (hq : 0 < q) (_hl : 0 < l) (hp : 0 < p)
    (_hj : 0 <= j) (hrev : k*l <= p*p)
    (hcross : q*p <= n*l-j) :
    2*n*l*j-j*j <= n*n*l*l-q*q*k*l := by
  have hqp : 0 <= q*p := Int.mul_nonneg (by omega) (by omega)
  have hs := Int.mul_self_le_mul_self hqp hcross
  have hq2 : 0 <= q*q := Int.mul_nonneg (by omega) (by omega)
  have h1 := Int.mul_le_mul_of_nonneg_left hrev hq2
  grind

-- Exact triangle projection in the canonical frame of the reference.
theorem triangle_projection (x y c d : Int) :
    (x+y-d)*(x+y-d)-Q x y c d =
       (x-d)*(x-d)+(y-d)*(y-d)+c*c := by
  simp [Q]
  grind

-- Projection to a missing clipped corner or to a parallelogram.
theorem corner_projection (x y c d : Int) :
    Q x y 0 d-Q x y c d = c*c := by
  simp [Q]
  grind

theorem para_projection (x y c d : Int) :
    Q x y 0 0-Q x y c d = c*c+d*d := by
  simp [Q]
  grind

-- For central symmetry the projected clip values may be half-integral;
-- multiply the quadratic identity by four.
theorem central_projection (x y c d : Int) :
    Q (2*x) (2*y) (c+d) (c+d)-4*Q x y c d = 2*(c-d)*(c-d) := by
  simp [Q]
  grind

theorem central_cross (x y c d X Y C : Int) :
    P (2*x) (2*y) (c+d) (c+d) X Y C C = 2*P x y c d X Y C C := by
  simp [P]
  grind

theorem triangle_factor (x y c d : Int) :
    Q x y c d + ((x-d)*(x-d)+(y-d)*(y-d)+c*c) = (x+y-d)*(x+y-d) := by
  simp [Q]
  grind

theorem central_factor (a b c : Int) :
    2*(a+c)*(b+c) = 2*(a*b+b*c+c*a)+2*c*c := by grind

theorem pentagon_factor (a b t : Int) :
    2*(a+t)*(b+t) = t*t+2*t*(a+b)+2*a*b+t*t := by grind

-- If short coordinates are shared and the area band is narrower than
-- 2*y, the long coordinate is unique. This is the sparse-repeat gate.
theorem same_short_unique (x X y c d w : Int) (hy : 0 < y)
    (hband : w < 2*y) (h1 : Q x y c d - Q X y c d <= w)
    (h2 : Q X y c d - Q x y c d <= w) : x = X := by
  by_cases h : x <= X
  · by_cases hn : x = X
    · exact hn
    · have hgap : 1 <= X-x := by omega
      have h := Int.mul_le_mul_of_nonneg_right hgap (by omega : 0 <= 2*y)
      simp [Q] at *
      grind
  · have hgap : 1 <= x-X := by omega
    have h := Int.mul_le_mul_of_nonneg_right hgap (by omega : 0 <= 2*y)
    simp [Q] at *
    grind

-- Any of the four possible axis sides can collapse.  The Lorentz
-- projection of the equation y=d is written here; the other three
-- follow by swapping axes and/or the two clips.
theorem axis_side_projection (x y c d : Int) :
    Q (x+(y-d)) y c (d+(y-d))-Q x y c d = (y-d)*(y-d) := by
  simp [Q]
  grind

theorem axis_side_cross (x y c d X Y C : Int) :
    P (x+(y-d)) y c (d+(y-d)) X Y C Y = P x y c d X Y C Y := by
  simp [P]
  grind

theorem trapezoid_near_factor (x y c u : Int) :
    Q x y c (y-u)+c*c+u*u = y*(2*x-y+2*u) := by
  simp [Q]
  grind

-- Mirror constraints in the canonical sorted frame are x=y (two
-- largest short lengths equal) and y=c+d (two smallest equal).
theorem mirror_large_projection (x y c d : Int) :
    Q (x+y) (x+y) (2*c) (2*d)-4*Q x y c d = 2*(x-y)*(x-y) := by
  simp [Q]
  grind

theorem mirror_large_cross (x y c d X C D : Int) :
    P (x+y) (x+y) (2*c) (2*d) X X C D = 2*P x y c d X X C D := by
  simp [P]
  grind

theorem mirror_small_projection (x y c d : Int) :
    Q (2*x+y-c-d) (2*y) (c+y-d) (d+y-c)-4*Q x y c d =
       2*(y-c-d)*(y-c-d) := by
  simp [Q]
  grind

theorem mirror_small_cross (x y c d X C D : Int) :
    P (2*x+y-c-d) (2*y) (c+y-d) (d+y-c) X (C+D) C D =
        2*P x y c d X (C+D) C D := by
  simp [P]
  grind

theorem mirror_small_factor (x y c j : Int) :
    Q x y c (y-j-c)+c*c+(j+c)*(j+c) = y*(2*x-y+2*(j+c)) := by
  simp [Q]
  grind

-- If a common side n is odd, the two clip types (0,0) and (0,n)
-- with common width n cannot have exactly the same area.
theorem odd_clip_area (n x X j : Int) (_hn : 0 < n) (hodd : n = 2*j+1) :
    Q x n 0 0 ≠ Q X n 0 n := by
  intro h
  have h1 : n*(2*x-2*X+n) = 0 := by
    simp [Q] at h
    grind
  have h2 : 2*x-2*X+n = 0 := by
    rcases Int.mul_eq_zero.mp h1 with h0 | h0
    · omega
    · exact h0
  omega

#print axioms cross_rounding
#print axioms close_band
#print axioms difference_null
#print axioms sum_nonneg
#print axioms sum_zero_forces_zero
#print axioms side_gap
#print axioms rational_deficit
#print axioms triangle_projection
#print axioms corner_projection
#print axioms para_projection
#print axioms central_projection
#print axioms central_cross
#print axioms triangle_factor
#print axioms central_factor
#print axioms pentagon_factor
#print axioms same_short_unique
#print axioms axis_side_projection
#print axioms axis_side_cross
#print axioms trapezoid_near_factor
#print axioms mirror_large_projection
#print axioms mirror_large_cross
#print axioms mirror_small_projection
#print axioms mirror_small_cross
#print axioms mirror_small_factor
#print axioms odd_clip_area

end IntegerCross24
