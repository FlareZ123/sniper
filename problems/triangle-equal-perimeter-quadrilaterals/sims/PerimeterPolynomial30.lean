import Lean
namespace PerimeterPoly30

/-- The expanded polynomial in the short-perimeter estimate.  Its last three
terms are grouped to expose the exact sum-of-squares certificate. -/
def polyExpanded (x y z : Nat) : Int :=
  let X : Int := x
  let Y : Int := y
  let Z : Int := z
  32*X^3*Y + 4*X^3*Z + 64*X^2*Y^2 + 2*X^2*Y*Z +
  24*X^2*Z^2 + 40*X*Y^3 + 12*X*Y^2*Z + 3*X*Y*Z^2 +
  17*X*Z^3 + 6*Y^3*Z + 4*Y*Z^3 +
  (8*Y^4 - 3*Y^2*Z^2 + 3*Z^4)

/-- Sum-of-squares form of the same polynomial. -/
def polySOS (x y z : Nat) : Int :=
  let X : Int := x
  let Y : Int := y
  let Z : Int := z
  32*X^3*Y + 4*X^3*Z + 64*X^2*Y^2 + 2*X^2*Y*Z +
  24*X^2*Z^2 + 40*X*Y^3 + 12*X*Y^2*Z + 3*X*Y*Z^2 +
  17*X*Z^3 + 6*Y^3*Z + 4*Y*Z^3 +
  2*(2*Y^2-Z^2)^2 + 5*Y^2*Z^2 + Z^4

theorem int_square_nonneg (a : Int) : 0 ≤ a^2 := by
  have hpow : a^2 = a*a := by
    calc
      a^2 = a^1*a := Int.pow_succ a 1
      _ = a*a := by rw [Int.pow_one]
  rw [hpow]
  rcases Int.le_total 0 a with h | h
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos h h

theorem sq_expand (u v : Int) : (2*u-v)^2 = 4*u^2 - 4*u*v + v^2 := by
  have h4 : u*(u*4) = 4*(u*u) := by ac_rfl
  have h2 : u*(v*2) = 2*(u*v) := by ac_rfl
  have hmul : u*(u*4) - u*(v*2) - (u*(v*2)-v*v) = 4*(u*u) - 4*(u*v) + v*v := by
    rw [h4, h2]
    omega
  calc
    (2*u-v)^2 = u*(u*4) - u*(v*2) - (u*(v*2)-v*v) := by
      simp [Int.pow_succ, Int.mul_sub, Int.two_mul, Int.mul_comm, Int.mul_left_comm]
    _ = 4*(u*u) - 4*(u*v) + v*v := hmul
    _ = 4*u^2 - 4*u*v + v^2 := by
      simp [Int.pow_succ]
      ac_rfl

theorem core_factor (y z : Int) :
    8*y^4 - 3*y^2*z^2 + 3*z^4 = 2*(2*y^2-z^2)^2 + 5*y^2*z^2 + z^4 := by
  rw [sq_expand (y^2) (z^2)]
  simp [Int.pow_succ]
  have hy : y*y*(y*y) = y*y*y*y := by ac_rfl
  have hz : z*z*(z*z) = z*z*z*z := by ac_rfl
  have hyz : 4*(y*y)*(z*z) = 4*(y*y*z*z) := by ac_rfl
  have hyz5 : 5*(y*y)*(z*z) = 5*(y*y*z*z) := by ac_rfl
  have hyz3 : 3*(y*y)*(z*z) = 3*(y*y*z*z) := by ac_rfl
  rw [hy, hz, hyz, hyz5, hyz3]
  omega

theorem poly_eq_sos (x y z : Nat) : polyExpanded x y z = polySOS x y z := by
  simp [polyExpanded, polySOS, core_factor, Int.add_assoc]

private theorem sosRest_nonneg (x y z : Nat) : 0 ≤
    (32:Int)*(x:Int)^3*(y:Int) + (4:Int)*(x:Int)^3*(z:Int) +
    (64:Int)*(x:Int)^2*(y:Int)^2 + (2:Int)*(x:Int)^2*(y:Int)*(z:Int) +
    (24:Int)*(x:Int)^2*(z:Int)^2 + (40:Int)*(x:Int)*(y:Int)^3 +
    (12:Int)*(x:Int)*(y:Int)^2*(z:Int) + (3:Int)*(x:Int)*(y:Int)*(z:Int)^2 +
    (17:Int)*(x:Int)*(z:Int)^3 + (6:Int)*(y:Int)^3*(z:Int) + (4:Int)*(y:Int)*(z:Int)^3 +
    (2:Int)*(2*(y:Int)^2-(z:Int)^2)^2 + (5:Int)*(y:Int)^2*(z:Int)^2 := by
  let X : Int := x
  let Y : Int := y
  let Z : Int := z
  have hX : 0 ≤ X := Int.natCast_nonneg x
  have hY : 0 ≤ Y := Int.natCast_nonneg y
  have hZ : 0 ≤ Z := Int.natCast_nonneg z
  have hX2 : 0 ≤ X^2 := Int.pow_nonneg hX
  have hX3 : 0 ≤ X^3 := Int.pow_nonneg hX
  have hY2 : 0 ≤ Y^2 := Int.pow_nonneg hY
  have hY3 : 0 ≤ Y^3 := Int.pow_nonneg hY
  have hZ2 : 0 ≤ Z^2 := Int.pow_nonneg hZ
  have hZ3 : 0 ≤ Z^3 := Int.pow_nonneg hZ
  have h1 : 0 ≤ (32:Int)*X^3*Y := Int.mul_nonneg (Int.mul_nonneg (by decide) hX3) hY
  have h2 : 0 ≤ (4:Int)*X^3*Z := Int.mul_nonneg (Int.mul_nonneg (by decide) hX3) hZ
  have h3 : 0 ≤ (64:Int)*X^2*Y^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) hX2) hY2
  have h4 : 0 ≤ (2:Int)*X^2*Y*Z := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) hX2) hY) hZ
  have h5 : 0 ≤ (24:Int)*X^2*Z^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) hX2) hZ2
  have h6 : 0 ≤ (40:Int)*X*Y^3 := Int.mul_nonneg (Int.mul_nonneg (by decide) hX) hY3
  have h7 : 0 ≤ (12:Int)*X*Y^2*Z := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) hX) hY2) hZ
  have h8 : 0 ≤ (3:Int)*X*Y*Z^2 := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) hX) hY) hZ2
  have h9 : 0 ≤ (17:Int)*X*Z^3 := Int.mul_nonneg (Int.mul_nonneg (by decide) hX) hZ3
  have h10 : 0 ≤ (6:Int)*Y^3*Z := Int.mul_nonneg (Int.mul_nonneg (by decide) hY3) hZ
  have h11 : 0 ≤ (4:Int)*Y*Z^3 := Int.mul_nonneg (Int.mul_nonneg (by decide) hY) hZ3
  have h12 : 0 ≤ (2:Int)*(2*Y^2-Z^2)^2 := Int.mul_nonneg (by decide) (int_square_nonneg _)
  have h13 : 0 ≤ (5:Int)*Y^2*Z^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) hY2) hZ2
  have s2 : 0 ≤ (32:Int)*X^3*Y + (4:Int)*X^3*Z := Int.add_nonneg h1 h2
  have s3 : 0 ≤ (32:Int)*X^3*Y + (4:Int)*X^3*Z + (64:Int)*X^2*Y^2 := Int.add_nonneg s2 h3
  have s4 : 0 ≤ (32:Int)*X^3*Y + (4:Int)*X^3*Z + (64:Int)*X^2*Y^2 + (2:Int)*X^2*Y*Z := Int.add_nonneg s3 h4
  have s5 : 0 ≤ (32:Int)*X^3*Y + (4:Int)*X^3*Z + (64:Int)*X^2*Y^2 + (2:Int)*X^2*Y*Z + (24:Int)*X^2*Z^2 := Int.add_nonneg s4 h5
  have s6 : 0 ≤ (32:Int)*X^3*Y + (4:Int)*X^3*Z + (64:Int)*X^2*Y^2 + (2:Int)*X^2*Y*Z + (24:Int)*X^2*Z^2 + (40:Int)*X*Y^3 := Int.add_nonneg s5 h6
  have s7 : 0 ≤ (32:Int)*X^3*Y + (4:Int)*X^3*Z + (64:Int)*X^2*Y^2 + (2:Int)*X^2*Y*Z + (24:Int)*X^2*Z^2 + (40:Int)*X*Y^3 + (12:Int)*X*Y^2*Z := Int.add_nonneg s6 h7
  have s8 : 0 ≤ (32:Int)*X^3*Y + (4:Int)*X^3*Z + (64:Int)*X^2*Y^2 + (2:Int)*X^2*Y*Z + (24:Int)*X^2*Z^2 + (40:Int)*X*Y^3 + (12:Int)*X*Y^2*Z + (3:Int)*X*Y*Z^2 := Int.add_nonneg s7 h8
  have s9 : 0 ≤ (32:Int)*X^3*Y + (4:Int)*X^3*Z + (64:Int)*X^2*Y^2 + (2:Int)*X^2*Y*Z + (24:Int)*X^2*Z^2 + (40:Int)*X*Y^3 + (12:Int)*X*Y^2*Z + (3:Int)*X*Y*Z^2 + (17:Int)*X*Z^3 := Int.add_nonneg s8 h9
  have s10 : 0 ≤ (32:Int)*X^3*Y + (4:Int)*X^3*Z + (64:Int)*X^2*Y^2 + (2:Int)*X^2*Y*Z + (24:Int)*X^2*Z^2 + (40:Int)*X*Y^3 + (12:Int)*X*Y^2*Z + (3:Int)*X*Y*Z^2 + (17:Int)*X*Z^3 + (6:Int)*Y^3*Z := Int.add_nonneg s9 h10
  have s11 : 0 ≤ (32:Int)*X^3*Y + (4:Int)*X^3*Z + (64:Int)*X^2*Y^2 + (2:Int)*X^2*Y*Z + (24:Int)*X^2*Z^2 + (40:Int)*X*Y^3 + (12:Int)*X*Y^2*Z + (3:Int)*X*Y*Z^2 + (17:Int)*X*Z^3 + (6:Int)*Y^3*Z + (4:Int)*Y*Z^3 := Int.add_nonneg s10 h11
  have s12 : 0 ≤ (32:Int)*X^3*Y + (4:Int)*X^3*Z + (64:Int)*X^2*Y^2 + (2:Int)*X^2*Y*Z + (24:Int)*X^2*Z^2 + (40:Int)*X*Y^3 + (12:Int)*X*Y^2*Z + (3:Int)*X*Y*Z^2 + (17:Int)*X*Z^3 + (6:Int)*Y^3*Z + (4:Int)*Y*Z^3 + (2:Int)*(2*Y^2-Z^2)^2 := Int.add_nonneg s11 h12
  have s13 : 0 ≤ (32:Int)*X^3*Y + (4:Int)*X^3*Z + (64:Int)*X^2*Y^2 + (2:Int)*X^2*Y*Z + (24:Int)*X^2*Z^2 + (40:Int)*X*Y^3 + (12:Int)*X*Y^2*Z + (3:Int)*X*Y*Z^2 + (17:Int)*X*Z^3 + (6:Int)*Y^3*Z + (4:Int)*Y*Z^3 + (2:Int)*(2*Y^2-Z^2)^2 + (5:Int)*Y^2*Z^2 := Int.add_nonneg s12 h13
  change 0 ≤ (32:Int)*X^3*Y + (4:Int)*X^3*Z + (64:Int)*X^2*Y^2 + (2:Int)*X^2*Y*Z + (24:Int)*X^2*Z^2 + (40:Int)*X*Y^3 + (12:Int)*X*Y^2*Z + (3:Int)*X*Y*Z^2 + (17:Int)*X*Z^3 + (6:Int)*Y^3*Z + (4:Int)*Y*Z^3 + (2:Int)*(2*Y^2-Z^2)^2 + (5:Int)*Y^2*Z^2
  exact s13

theorem polySOS_pos (x y z : Nat) (hz : 0 < z) : 0 < polySOS x y z := by
  let X : Int := x
  let Y : Int := y
  let Z : Int := z
  have hZ : 0 < Z := Int.natCast_pos.mpr hz
  have hZ4 : 0 < Z^4 := Int.pow_pos hZ
  have hRest : 0 ≤
      (32:Int)*X^3*Y + (4:Int)*X^3*Z + (64:Int)*X^2*Y^2 + (2:Int)*X^2*Y*Z +
      (24:Int)*X^2*Z^2 + (40:Int)*X*Y^3 + (12:Int)*X*Y^2*Z + (3:Int)*X*Y*Z^2 +
      (17:Int)*X*Z^3 + (6:Int)*Y^3*Z + (4:Int)*Y*Z^3 +
      (2:Int)*(2*Y^2-Z^2)^2 + (5:Int)*Y^2*Z^2 := by
    have h := sosRest_nonneg x y z
    simpa [X, Y, Z] using h
  have hsum : 0 <
      (32:Int)*X^3*Y + (4:Int)*X^3*Z + (64:Int)*X^2*Y^2 + (2:Int)*X^2*Y*Z +
      (24:Int)*X^2*Z^2 + (40:Int)*X*Y^3 + (12:Int)*X*Y^2*Z + (3:Int)*X*Y*Z^2 +
      (17:Int)*X*Z^3 + (6:Int)*Y^3*Z + (4:Int)*Y*Z^3 +
      (2:Int)*(2*Y^2-Z^2)^2 + (5:Int)*Y^2*Z^2 + Z^4 :=
    Int.add_pos_of_nonneg_of_pos hRest hZ4
  simpa [polySOS, X, Y, Z] using hsum
theorem polyExpanded_pos (x y z : Nat) (hz : 0 < z) : 0 < polyExpanded x y z := by
  rw [poly_eq_sos]
  exact polySOS_pos x y z hz

end PerimeterPoly30
#print axioms PerimeterPoly30.polyExpanded_pos
#print axioms PerimeterPoly30.core_factor
