import Std
set_option warningAsError true
set_option maxHeartbeats 1000000

namespace FourTieAngles94

private theorem sq_nonneg (x : Rat) : 0 <= x^2 := by
  by_cases hx : 0 <= x
  · exact Rat.pow_nonneg hx
  · have hn : 0 <= -x := by grind
    have hp : 0 <= (-x)^2 := Rat.pow_nonneg hn
    have he : x^2 = (-x)^2 := by grind
    rw [he]
    exact hp

-- The denominator Q is at most B/2. This bound uses only the
-- opposite-chord identity and D >= (2-B)^2, not the Hessian bound.
theorem chord_q_bound (B m Q D : Rat)
    (hB : B = 1-m) (hBp : 0 < B) (hm : 0 < m)
    (hQ : 0 < Q) (hD : (1+m)^2 <= D)
    (heq : Q*D = 4*m*B^2) : 2*Q <= B := by
  have hsq := sq_nonneg (1-3*m)
  have he : (1+m)^2 - 8*m*B = (1-3*m)^2 := by grind
  have hdiff : 0 <= (1+m)^2 - 8*m*B := by rw [he]; exact hsq
  have h1 : 8*m*B <= (1+m)^2 := by grind
  have h2 : Q*(1+m)^2 <= Q*D := by
    exact Rat.mul_le_mul_of_nonneg_left hD (by grind)
  have h3 : 8*m*B^2 <= B*(1+m)^2 := by
    have hh := Rat.mul_le_mul_of_nonneg_left h1 (show 0 <= B by grind)
    grind
  have h4 : (2*Q)*(1+m)^2 <= B*(1+m)^2 := by grind
  have hp : 0 < (1+m)^2 := Rat.pow_pos (by grind)
  exact Rat.le_of_mul_le_mul_right h4 hp

-- T + 2B/(QT) >= 4 after multiplication by the positive QT.
theorem extouch_factor (B Q T : Rat)
    (_hB : 0 < B) (hQ : 0 < Q) (_hT : 0 < T)
    (h : 2*Q <= B) : Q*T^2+2*B >= 4*Q*T := by
  have hs := sq_nonneg (T-2)
  have hp := Rat.mul_nonneg (show 0 <= Q by grind) hs
  grind

-- A positive short-base shift and the extouch inequality bound the skew.
theorem skew_bound (a b X s L : Rat)
    (hb : 0 < b) (hX : 0 < X) (hs : 0 < s) (hL : 4 <= L)
    (h : 2*X+b*s*L <= a) : 4*b*s < a := by
  have hbs : 0 <= b*s := Rat.mul_nonneg (by grind) (by grind)
  have h1 := Rat.mul_le_mul_of_nonneg_left hL hbs
  grind

-- The two geometric identities, after multiplying by sin(phi).
theorem sum_shifts (a b c d X Y s t q r : Rat)
    (h1 : 2*X*r = 2*d*q*r+b*s*q-c*t)
    (h2 : 2*Y*r = 2*a*q*r+c*t*q-b*s) :
    2*(X+Y)*r = 2*q*(a+d)*r+(q-1)*(b*s+c*t) := by grind

-- Positivity of both shifts forces the common short-side corner obtuse.
theorem short_corner_obtuse (A z X Y q r : Rat)
    (hA : 0 < A) (hz : 0 < z) (hX : 0 < X) (hY : 0 < Y)
    (hr : 0 < r)
    (h : 2*(X+Y)*r = 2*q*A*r+(q-1)*z) : 0 < q := by
  by_cases hq : 0 < q
  · exact hq
  · have hn : 0 <= -q := by grind
    have h1p := Rat.mul_nonneg (Rat.mul_nonneg hn (show 0 <= A by grind)) (show 0 <= r by grind)
    have h1 : 2*q*A*r <= 0 := by grind
    have h2p := Rat.mul_pos (show 0 < 1-q by grind) hz
    have h2 : (q-1)*z < 0 := by grind
    have h3 : 0 < 2*(X+Y)*r := Rat.mul_pos (by grind) hr
    grind

-- The contact constraints imply a strict 120-degree cap: q=-cos(phi)<1/2.
theorem short_corner_cap (A z X Y q r : Rat)
    (hA : 0 < A) (hz : 0 < z) (hr : 0 < r)
    (hqr : 1-q < r)
    (hgeom : 2*(X+Y)*r = 2*q*A*r+(q-1)*z)
    (hext : 2*(X+Y)+4*z <= A) : 2*q < 1 := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hext (show 0 <= r by grind)
  have hp : 0 < (q-1+4*r)*z := Rat.mul_pos (by grind) hz
  have h2 : 2*q*A*r < A*r := by grind
  have h3 : (2*q)*(A*r) < 1*(A*r) := by grind
  exact Rat.lt_of_mul_lt_mul_right h3 (Rat.mul_nonneg (by grind) (by grind))

-- Height differences are bounded by the quadratic skew penalty.
theorem height_gap (a b s x : Rat)
    (hb : 0 < b) (h : 2*x <= a*s-4*b*s^2) : 32*b*x <= a^2 := by
  have hsq := sq_nonneg (a-8*b*s)
  have h1 := Rat.mul_le_mul_of_nonneg_left h (show 0 <= 16*b by grind)
  grind

#print axioms chord_q_bound
#print axioms extouch_factor
#print axioms skew_bound
#print axioms sum_shifts
#print axioms short_corner_obtuse
#print axioms short_corner_cap
#print axioms height_gap

end FourTieAngles94
