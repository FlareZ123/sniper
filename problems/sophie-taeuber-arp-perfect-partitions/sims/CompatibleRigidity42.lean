import Std

namespace CompatibleRigidity42

def area (x y c d : Int) : Int := 2*x*y-c*c-d*d

def polar (x y c d X Y C E : Int) : Int := x*Y+y*X-c*C-d*E

-- The nonzero short-span null direction cannot fit a narrow area band.
theorem null_direction (X Y C E a b c d D : Int)
    (hX : X > D) (hD : D >= 0) (hY : Y > 0) (hXY : X >= Y)
    (hC : C >= 0) (hE : E >= 0) (hCE : C+E <= Y)
    (hb : b >= 1) (ha : a >= 0)
    (hc : 2*c <= 2*a+b) (hd : 2*d <= 2*a+b)
    (hp : 2*polar X Y C E a b c d <= D) : False := by
  have h1 := Int.mul_nonneg hC (show 2*a+b-2*c >= 0 by omega)
  have h2 := Int.mul_nonneg hE (show 2*a+b-2*d >= 0 by omega)
  have h3 := Int.mul_nonneg (show Y-C-E >= 0 by omega) (show 2*a+b >= 0 by omega)
  have h4 := Int.mul_nonneg (show X-Y >= 0 by omega) (show b >= 0 by omega)
  have h5 := Int.mul_nonneg (show X >= 0 by omega) (show b-1 >= 0 by omega)
  unfold polar at hp
  grind

theorem null_coordinate_bound (a b c d : Int) (ha : 0 <= a) (hb : 0 <= b)
    (hq : 2*a*b = c*c+d*d) : 2*c <= 2*a+b := by
  by_cases h : 2*c <= 2*a+b
  · exact h
  · exfalso
    have hpos : 0 < 2*c-(2*a+b) := by omega
    have hsum : 0 < 2*c+(2*a+b) := by omega
    have h1 := Int.mul_pos hpos hsum
    have h2 : 0 <= (2*a-b)*(2*a-b) := by simpa [Int.pow_succ] using Int.sq_nonneg (2*a-b)
    have h3 : 0 <= d*d := by simpa [Int.pow_succ] using Int.sq_nonneg d
    grind

theorem zero_short (a c d : Int) (hq : area a 0 c d = 0) : c=0 ∧ d=0 := by
  unfold area at hq
  have hc : 0 <= c*c := by simpa [Int.pow_succ] using Int.sq_nonneg c
  have hd : 0 <= d*d := by simpa [Int.pow_succ] using Int.sq_nonneg d
  have hc0 : c*c = 0 := by omega
  have hd0 : d*d = 0 := by omega
  exact ⟨Int.mul_eq_zero.mp hc0 |>.elim id id, Int.mul_eq_zero.mp hd0 |>.elim id id⟩

theorem rounding_gate (K L P : Int) (hK : K > 0) (hL : L > 0)
    (hP : P >= 0) (hprod : P*P >= K*L)
    (hgate : (K-L)*(K-L) < 2*(K+L)-1) : 2*P >= K+L := by
  by_cases h : 2*P >= K+L
  · exact h
  · exfalso
    have h1 := Int.mul_nonneg (show K+L-1-2*P >= 0 by omega)
      (show K+L-1+2*P >= 0 by omega)
    grind

theorem mixed_difference (x y c d X Y C E m n : Int) :
    area (m*x-n*X) (m*y-n*Y) (m*c-n*C) (m*d-n*E) =
      m*m*area x y c d+n*n*area X Y C E-2*m*n*polar x y c d X Y C E := by
  unfold area polar
  grind

theorem null_area_interpolation (x y c d X Y C E : Int)
    (hn : area (x-X) (y-Y) (c-C) (d-E) = 0) :
    area (x+X) (y+Y) (c+C) (d+E) = 2*(area x y c d+area X Y C E) := by
  unfold area at *
  grind

theorem pentagon_corner_drop (a b t n : Int) (ha : a > 0) (hb : b > 0)
    (ht : t > 0) (hfit : a+t <= n) (hfull : b = n) : a < b+t := by omega

theorem pentagon_three_corners_impossible (a b t n : Int) (ha : a > 0)
    (hfit : a+t <= n) (hfull : t=n) : False := by omega

#print axioms null_direction
#print axioms null_coordinate_bound
#print axioms zero_short
#print axioms rounding_gate
#print axioms mixed_difference
#print axioms null_area_interpolation
#print axioms pentagon_corner_drop
#print axioms pentagon_three_corners_impossible

end CompatibleRigidity42
