import Std
namespace NBNormLeverage10
set_option maxHeartbeats 1500000

-- The root-independent two-forest identity is an analytic dependency.
-- The following lemma checks its scalar conversion, for the two branches
-- of the resistance pivot r0=3/4 and the K>=4 completion bound.
theorem pivot_lower (r w j : Rat) (hr : r <= 3/4) (hj : j <= w*w) :
    (4*r/9)*(w*w) + (2*r/9)*w + (1-4*r/3)*j <=
      (1-8*r/9)*w*w+(2*r/9)*w := by
  have h := Rat.mul_le_mul_of_nonneg_left hj (by grind : 0 <= 1-4*r/3)
  grind

theorem pivot_upper (r w j : Rat) (hr : 3/4 <= r) (hj : w*w/2 <= j) :
    (4*r/9)*(w*w) + (2*r/9)*w + (1-4*r/3)*j <=
      (1/2-2*r/9)*w*w+(2*r/9)*w := by
  have h := Rat.mul_le_mul_of_nonneg_left hj (by grind : 0 <= 4*r/3-1)
  grind

-- Chord from the shorted-star floor ell to the trivial upper bound 1.
theorem leverage_chord (ell w A B : Rat) (he : ell <= w) (hw : w <= 1) (ha : 0 <= A) :
    A*w*w+B*w <= A*ell*ell+B*ell+(A*(1+ell)+B)*(w-ell) := by
  have h := Rat.mul_nonneg (by grind : 0 <= w-ell) (by grind : 0 <= 1-w)
  have h' := Rat.mul_nonneg ha h
  grind

theorem pivot_slope_lower (r ell : Rat) (hr : 1/2 <= r) (hr' : r <= 3/4) (_he : 0 <= ell) (he' : ell <= 1/2) :
    (1-8*r/9)*(1+ell)+2*r/9 <= 17/18 := by
  have h := Rat.mul_le_mul_of_nonneg_left he' (by grind : 0 <= 1-8*r/9)
  grind

theorem pivot_slope_upper (r ell : Rat) (hr : 3/4 <= r) (hr' : r <= 1) (_he : 0 <= ell) (he' : ell <= 1/2) :
    (1/2-2*r/9)*(1+ell)+2*r/9 <= 17/18 := by
  have h := Rat.mul_le_mul_of_nonneg_left he' (by grind : 0 <= 1/2-2*r/9)
  grind

theorem shorted_floor_half (x y ell : Rat) (_hx : 0 <= x) (_hy : 0 <= y)
    (hx' : x <= 1/3) (hy' : y <= 1/3)
    (h : ell*(1-x*y)=x+y-2*x*y) (hd : 0 < 1-x*y) : ell <= 1/2 := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hx' (by grind : 0 <= 1-3*y/2)
  have h2 : x+y-2*x*y <= (1-x*y)/2 := by grind
  by_cases hn : ell <= 1/2
  · exact hn
  · have h3 := Rat.mul_pos (by grind : 0 < ell-1/2) hd
    grind

-- Kantorovich's finite-vector inequality follows from the per-coordinate
-- interval product and this square after summing.
theorem interval_square (m M t : Rat) (hl : m <= t) (hu : t <= M) :
    t*t <= (m+M)*t-m*M := by
  have h := Rat.mul_nonneg (by grind : 0 <= t-m) (by grind : 0 <= M-t)
  grind

theorem kantorovich_clear (m M S d : Rat) :
    (m+M)*(m+M)*S*S-4*d*m*M*((m+M)*S-d*m*M) =
      ((m+M)*S-2*d*m*M)*((m+M)*S-2*d*m*M) := by grind

theorem ratio_bound (r : Rat) (hl : 1 <= r) (hu : r <= 3/2) :
    (r+1)*(r+1) <= (25/6)*r := by
  have h := Rat.mul_nonneg (by grind : 0 <= 3/2-r) (by grind : 0 <= r-2/3)
  grind

-- Cleared polynomial identity for the exact Bernstein certificate.
-- Here z=4a, w=b/a, x=zX/(4D), y=zY/(4D).
-- B=16D^2-z^2XY, L=4D(X+Y)-2zXY.
theorem clearing (z w X Y D B L a b x y ell loss : Rat)
    (ha : 4*a=z) (hb : 4*b=z*w) (hx : 4*D*x=z*X) (hy : 4*D*y=z*Y)
    (hB : B=16*D*D-z*z*X*Y) (hL : L=4*D*(X+Y)-2*z*X*Y)
    (he : B*ell=z*L) (hd : 4*D*B*loss=z*z*X*Y*(8*D-z*(X+Y)))
    (A : Rat) :
    16*D*D*B*B*( (190+9*z*(1+w))*(x*x+y*y) - 10*A*ell*ell
      -10*(13+z*(1+w))*loss + 40*(a*y+b*x)) =
    z*z*((190+9*z*(1+w))*(X*X+Y*Y)*B*B-160*A*D*D*L*L
      -40*(13+z*(1+w))*X*Y*(8*D-z*(X+Y))*D*B+40*(Y+w*X)*D*B*B) := by
  clear hB hL
  calc
    _ = (190+9*z*(1+w))*B*B*((4*D*x)*(4*D*x)+(4*D*y)*(4*D*y))
        -160*A*D*D*(B*ell)*(B*ell)-40*(13+z*(1+w))*D*B*(4*D*B*loss)
        +40*D*B*B*((4*a)*(4*D*y)+(4*b)*(4*D*x)) := by
          clear ha hb hx hy he hd
          grind
    _ = _ := by
      rw [hx,hy,he,hd,ha,hb]
      clear ha hb hx hy he hd
      grind

-- We use only the maximum P=52/45 in the displayed affine corollary;
-- the exact Bernstein proof establishes the stronger P(s)=19/18+s/5.
theorem moment_cancellation (q k M0 am0 S2 A : Rat)
    (hM : M0 <= k/4) (ham : am0 <= M0/4) (h2 : S2 <= (25/24)*A) :
    1-A+(2/9)*(q-M0-A+am0)+(52/45)*S2+(17/18)*(M0-1) <=
      (2/9)*q+(7/36)*k+1/18-A/54 := by grind

theorem infinite_q (q k : Rat) (hq : 101 <= q) (hk : 1 <= k) :
    0 < (16651/73260)*q+(19147/73260)*(k-2)-((2/9)*q+(7/36)*k+1/18) := by grind

theorem infinite_k (q k : Rat) (hq : 9 <= q) (hk : 8 <= k) :
    0 < (16651/73260)*q+(19147/73260)*(k-2)-((2/9)*q+(7/36)*k+1/18) := by grind

theorem root_zero (q : Rat) (hq : 9 <= q) :
    0 < (16651/73260)*q-2*(19147/73260)-((2/9)*q+1/18-3/4) := by grind

#print axioms pivot_lower
#print axioms pivot_upper
#print axioms leverage_chord
#print axioms pivot_slope_lower
#print axioms pivot_slope_upper
#print axioms shorted_floor_half
#print axioms interval_square
#print axioms kantorovich_clear
#print axioms ratio_bound
#print axioms clearing
#print axioms moment_cancellation
#print axioms infinite_q
#print axioms infinite_k
#print axioms root_zero
end NBNormLeverage10
