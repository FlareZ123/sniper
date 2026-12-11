import Std

namespace WeakReference24

def area (a b c t : Int) : Int :=
  t*t + 2*t*(a+b+c) + 2*(a*b+b*c+c*a)

def Q (x y c d : Int) : Int := 2*x*y-c*c-d*d

def B (x y c d X Y C D : Int) : Int := x*Y+y*X-c*C-d*D

-- Sorted short-side normal form, in the frame of the longest side.
theorem normal_frame (a b c t : Int) :
    area a b c t = Q (a+c+t) (b+c+t) c (c+t) := by
  simp [area, Q]
  grind

theorem frame_product_bounds (a b c t : Int)
    (ha : b <= a) (hb : c <= b) (hc : 0 <= c) (ht : 0 <= t) :
    (a+c+t)*(b+c+t) <= area a b c t /\
      area a b c t <= 2*(a+c+t)*(b+c+t) := by
  let x := a+c+t
  let y := b+c+t
  have hy : 0 <= y := by dsimp [y]; omega
  have hxy : y <= x := by dsimp [x,y]; omega
  have h0 : 0 <= c+t := by omega
  have h1 : c+(c+t) <= y := by dsimp [y]; omega
  have h2 : (c+(c+t))*(c+(c+t)) <= y*y := by
    exact Int.mul_self_le_mul_self (by omega) h1
  have h3 : y*y <= x*y := Int.mul_le_mul_of_nonneg_right hxy hy
  have h4 : 0 <= c*(c+t) := Int.mul_nonneg hc h0
  have h5 : c*c+(c+t)*(c+t) <= x*y := by grind
  have h6 : 0 <= c*c := Int.mul_nonneg hc hc
  have h7 : 0 <= (c+t)*(c+t) := Int.mul_nonneg h0 h0
  rw [normal_frame]
  change x*y <= Q x y c (c+t) /\ Q x y c (c+t) <= 2*x*y
  simp [Q]
  grind

-- Polarization, area conservation along the straight interpolation,
-- and the exact fixed-(y,c,d) arithmetic step.
theorem polarization (x y c d X Y C D : Int) :
    Q (x+X) (y+Y) (c+C) (d+D) =
      Q x y c d + Q X Y C D + 2*B x y c d X Y C D := by
  simp [Q, B]
  grind

theorem clipped_step (x y c d k : Int) :
    Q (x+k) y c d - Q x y c d = 2*k*y := by
  simp [Q]
  grind

theorem lorentz_discriminant (s t p q : Int) :
    (s*t-p*q)*(s*t-p*q)-(s*s-p*p)*(t*t-q*q) =
      (s*q-t*p)*(s*q-t*p) := by grind

-- The denominator of the balanced reference boost is safe:
-- 0 <= c0,d0 and c0+d0 <= w force the clipped-square sum <= w^2.
theorem clip_square (c d w : Int) (hc : 0 <= c) (hd : 0 <= d)
    (h : c+d <= w) : c*c+d*d <= w*w := by
  have h1 : (c+d)*(c+d) <= w*w :=
    Int.mul_self_le_mul_self (by omega) h
  have h2 : 0 <= c*d := Int.mul_nonneg hc hd
  grind

-- Area-band thickness and linear step. The analytic counting argument
-- sums these scalar facts over all possible triples.
theorem thickness_square (a b c t K : Int) (ha : b <= a) (hb : c <= b)
    (hc : 0 <= c) (_ht : 0 <= t) (hK : 2*a*b <= K) (hT : t*t <= K) :
    (b+c+t)*(b+c+t) <= 9*K := by
  have hB : 0 <= b := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right ha hB
  have h2 := Int.mul_self_le_mul_self hc hb
  have h3 : 0 <= (b-c)*(b-c) := by simpa [Int.pow_succ] using Int.sq_nonneg (b-c)
  have h4 : 0 <= (b-t)*(b-t) := by simpa [Int.pow_succ] using Int.sq_nonneg (b-t)
  have h5 : 0 <= (c-t)*(c-t) := by simpa [Int.pow_succ] using Int.sq_nonneg (c-t)
  have h6 : 0 <= a*b := Int.mul_nonneg (by omega) hB
  grind

theorem band_step (a b c t k : Nat) :
    t*t + 2*t*(a+k+b+c) + 2*((a+k)*b+b*c+c*(a+k)) =
    t*t + 2*t*(a+b+c) + 2*(a*b+b*c+c*a) + 2*k*(b+c+t) := by
  grind

-- The small-window branch: 7/8 of labels are good, at most one
-- (y,c,d) triple per reference class, and s <= r/2.
theorem small_window_gate (r s G A n D : Nat) (hn : 0 < n)
    (hgood : 7*r <= 8*G) (hs : 2*s <= r)
    (hcount : A*G <= A*s + 4*s*n*D)
    (harea : n*n <= r*A) : 3*n <= 32*s*D := by
  have h1 := Nat.mul_le_mul_left A hgood
  have h2 := Nat.mul_le_mul_left A hs
  have h3 := Nat.mul_le_mul_left 8 hcount
  have h4 := Nat.mul_le_mul_left 3 harea
  have h5 : 3*(r*A) <= 32*s*n*D := by
    have e1 : A*(7*r) = 7*(r*A) := by grind
    have e2 : A*(8*G) = 8*(A*G) := by grind
    have e3 : A*(2*s) = 2*(A*s) := by grind
    have e4 : A*r = r*A := by grind
    have e5 : 8*(A*s+4*s*n*D) = 8*(A*s)+32*s*n*D := by grind
    rw [e1,e2] at h1
    rw [e3,e4] at h2
    rw [e5] at h3
    omega
  have h6 : (3*n)*n <= (32*s*D)*n := by grind
  exact Nat.le_of_mul_le_mul_right h6 hn

-- Isotropic counting branch: eliminate r and A from the band count.
theorem isotropic_gate (n r A D s C : Nat) (hn : 0 < n)
    (ha : n*n <= r*A)
    (hcount : r*A*A <= C*s*D^4)
    (hband : r*r <= C*D*n*n) :
    n^6 <= C^3*s^2*D^9 := by
  have h1 : n^4 <= (r*A)*(r*A) := by
    have h := Nat.mul_le_mul ha ha
    grind
  have h2 := Nat.mul_le_mul_right r hcount
  have h3 : n^4 <= (C*s*D^4)*r := by grind
  have h4 := Nat.mul_le_mul h3 h3
  have h5 := Nat.mul_le_mul_left (C^2*s^2*D^8) hband
  have h6 : n^6*(n*n) <= (C^3*s^2*D^9)*(n*n) := by grind
  exact Nat.le_of_mul_le_mul_right h6 (Nat.mul_pos hn hn)

-- Anisotropic counting branch: both upper bounds on the second term
-- hold simultaneously, so no fractional powers are needed in Lean.
theorem anisotropic_gate (n r A D s C : Nat) (hn : 0 < n)
    (ha : n*n <= r*A)
    (hfirst : r*r*A <= C^2*s^2*D^4)
    (hsecond : r*A*A <= C*s*n*D^3) :
    n^5 <= C^3*s^3*D^7 := by
  have h1 := Nat.mul_le_mul_right r ha
  have h2 : n*n*r <= C^2*s^2*D^4 := by grind
  have h3 := Nat.mul_le_mul ha ha
  have h4 := Nat.mul_le_mul_right r hsecond
  have h5 : n^3*n <= (C*s*D^3*r)*n := by grind
  have h6 : n^3 <= C*s*D^3*r := Nat.le_of_mul_le_mul_right h5 hn
  have h7 := Nat.mul_le_mul_right (n*n) h6
  have h8 := Nat.mul_le_mul_left (C*s*D^3) h2
  grind

#print axioms normal_frame
#print axioms frame_product_bounds
#print axioms polarization
#print axioms clipped_step
#print axioms lorentz_discriminant
#print axioms clip_square
#print axioms thickness_square
#print axioms band_step
#print axioms small_window_gate
#print axioms isotropic_gate
#print axioms anisotropic_gate

end WeakReference24
