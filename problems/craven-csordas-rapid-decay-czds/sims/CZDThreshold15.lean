import Std

namespace Agent15CZDThreshold
open Lean.Grind
open Std
attribute [local instance] Semiring.natCast

section Ring
variable {F : Type} [CommRing F]

-- Input e^x times a quadratic, after multiplication of its coefficients by k!.
theorem centered_coeff (m k : F) :
    m^2+2+(1-2*m)*k+k*(k-1) = (k-m)^2+2 := by grind

-- The normalized centered Euler operator on a separated pair block.
theorem centered_model (t L z : F) :
    (t^2+2)*(1+z)*(1+L*z) + (2*t+1)*z*((1+L)+2*L*z) + 2*L*z^2 =
      (t^2+2)+((t+1)^2+2)*(1+L)*z+((t+2)^2+2)*L*z^2 := by grind

-- The discriminants of the two neighboring pair blocks are identical.
theorem two_block_discriminants (L : F) :
    (3*(1+L))^2-4*6*(2*L) = 9*(1+L)^2-48*L ∧
    (3*(1+L))^2-4*2*(6*L) = 9*(1+L)^2-48*L ∧
    9*(1+L)^2-48*L = 3*(3*L-1)*(L-3) := by grind

theorem input_discriminant (m : F) : (1-2*m)^2-4*(m^2+2) = -4*m-7 := by grind

-- General pair ratio approaches 16/3 from below as L tends to 3.
theorem ratio_gap (L : F) : 16*L-3*(1+L)^2 = (3-L)*(3*L-1) := by grind

def sqSum : List F → F
  | [] => 0
  | a::as => a*a+sqSum as

def adjacentFrom (a : F) : List F → F
  | [] => 0
  | b::bs => a*b+adjacentFrom b bs

def diffsFrom (a : F) : List F → F
  | [] => 0
  | b::bs => (a-b)^2+diffsFrom b bs

def lastFrom (a : F) : List F → F
  | [] => a
  | b::bs => lastFrom b bs

-- Exact identity for the quadratic form of the tridiagonal matrix with
-- diagonal 1, off-diagonal 1/2, conjugated by alternating signs.
theorem path_energy (a : F) (xs : List F) :
    2*(a^2+sqSum xs-adjacentFrom a xs) =
      a^2+(lastFrom a xs)^2+diffsFrom a xs := by
  induction xs generalizing a with
  | nil => simp [sqSum, adjacentFrom, lastFrom, diffsFrom]; grind
  | cons b bs ih =>
    simp only [sqSum, adjacentFrom, lastFrom, diffsFrom]
    have h := ih b
    grind

-- Normalizing the three consecutive moments makes the reciprocal
-- second quotient the square of the neighbor entry.
theorem neighbor_normalization (a b c s t R A : F)
    (hs : s*s=a) (ht : t*t=c) (hA : A*s*t=b) (hR : R*b*b=a*c) :
    (R*A*A-1)*(b*b)=0 := by
  -- Multiply hR by A^2 and use the square of hA.
  grind

end Ring

section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [LawfulOrderLT F]
    [IsLinearOrder F] [OrderedRing F]

-- Both local quadratics lose their real roots simultaneously for 1<L<3.
theorem two_block_negative (L : F) (hL : 1 < L) (h3 : L < 3) :
    (3*(1+L))^2 < 4*6*(2*L) ∧
    (3*(1+L))^2 < 4*2*(6*L) := by
  have p := OrderedRing.mul_pos (show 0 < 3*L-1 by grind) (show 0 < 3-L by grind)
  have h := ratio_gap L
  grind

theorem input_negative (m : F) (hm : 0 <= m) :
    (1-2*m)^2 < 4*(m^2+2) := by
  have h := input_discriminant m
  grind

-- Factorial correction gives a uniform deficit below 4 over a long
-- high-index block even when the ordinary coefficient ratio is slightly >4.
theorem factorial_deficit (J k T R : F) (hJ : 1 <= J) (hk : 0 <= k)
    (hkJ : k <= 4*J+1) (hT : 12*J*T <= 4*(12*J+1))
    (hR : R*(k+1)=k*T) : 12*J*R <= 4*(12*J-1) := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hT hk
  have h2 : 2*k <= 12*J-1 := by grind
  have h3 : 4*k*(12*J+1) <= 4*(12*J-1)*(k+1) := by grind
  have heq : (12*J*R)*(k+1) = 12*J*T*k := by grind
  have h4 : (12*J*R)*(k+1) <= (4*(12*J-1))*(k+1) := by
    rw [heq]
    grind
  by_cases hn : 12*J*R <= 4*(12*J-1)
  · exact hn
  · have hn' : 4*(12*J-1) < 12*J*R := by grind
    have h5 := OrderedRing.mul_lt_mul_of_pos_right hn' (show 0 < k+1 by grind)
    grind

-- If R<=4(1-e), a normalized positive Hankel neighbor is >=1/2+e/4.
theorem neighbor_excess (R A e : F) (_hR : 0 < R) (hA : 0 < A)
    (he : 0 <= e) (hRbound : R <= 4*(1-e)) (hnorm : R*A*A=1) :
    2+e <= 4*A := by
  have e2 : 0 <= e*e := OrderedRing.mul_nonneg he he
  have e3 : 0 <= e*e*e := OrderedRing.mul_nonneg e2 he
  have p : 0 <= (2+e)*(2+e) := OrderedRing.mul_nonneg (by grind) (by grind)
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hRbound p
  have h2 : 4*(1-e)*(2+e)*(2+e) <= 16 := by grind
  have h3 : R*(2+e)*(2+e) <= 16 := by grind
  have h4 := OrderedRing.mul_le_mul_of_nonneg_right h3 (show 0 <= A*A by exact OrderedRing.mul_nonneg (by grind) (by grind))
  have h5 : (2+e)*(2+e) <= (4*A)*(4*A) := by grind
  by_cases hn : 2+e <= 4*A
  · exact hn
  · have hn' : 4*A < 2+e := by grind
    have h6 := OrderedRing.mul_lt_mul_of_pos_right hn' (show 0 < 4*A by grind)
    have h7 := OrderedRing.mul_lt_mul_of_pos_left hn' (show 0 < 2+e by grind)
    grind

-- Tent weights have a quadratic energy of L, and adjacent mass of order
-- L^3. If J<=4DL and L>=600D, their negative excess dominates L+error.
theorem tent_negative (L J D S err Q : F)
    (hD : 1 <= D) (hJ : 0 < J) (hL : 600*D <= L)
    (hJL : J <= 4*D*L) (hS : L^3 <= 2*S)
    (he : err <= L) (hQ : 24*J*Q <= 24*J*(L+err)-S) : Q < -L := by
  have lpos : 0 < L := by grind
  have lsq : 0 <= L*L := OrderedRing.mul_nonneg (by grind) (by grind)
  have u1 := OrderedRing.mul_le_mul_of_nonneg_right hJL (show 0 <= 72*L by grind)
  have u2 := OrderedRing.mul_le_mul_of_nonneg_right hL lsq
  have u3 : 72*J*L <= 288*D*L*L := by grind
  have u4 : 600*D*L*L <= L^3 := by grind
  have dp : 0 < D*L*L := OrderedRing.mul_pos (OrderedRing.mul_pos (by grind) lpos) lpos
  have u5 : 2*(72*J*L) < L^3 := by grind
  have u6 : 72*J*L < S := by grind
  have u7 := OrderedRing.mul_le_mul_of_nonneg_left he (show 0 <= 24*J by grind)
  have u8 : 24*J*(L+err)-S < -(24*J*L) := by grind
  have u9 : 24*J*Q < -(24*J*L) := by grind
  by_cases hn : Q < -L
  · exact hn
  · have hp := OrderedRing.mul_nonneg (show 0 <= 24*J by grind) (show 0 <= Q+L by grind)
    grind

-- Exact adjacent mass for tent weights: 3S=2(L^3-L) implies S>=L^3/2.
theorem tent_mass (L S : F) (hL : 2 <= L) (hS : 3*S=2*(L^3-L)) : L^3 <= 2*S := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hL (show 0 <= L by grind)
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right hL (show 0 <= (2:F)*L by grind)
  have h3 := OrderedRing.mul_le_mul_of_nonneg_left (show 4*L <= L*L*L by
    have h := OrderedRing.mul_le_mul_of_nonneg_right h1 (show 0 <= L by grind)
    grind) (show 0 <= (1:F) by grind)
  grind

-- The elementary two-coordinate bound behind strict diagonal dominance.
theorem two_cross_bound (x y b d : F) (hd : 0 <= d)
    (hb : -d <= b ∧ b <= d) : 2*b*x*y <= d*(x*x+y*y) := by
  have p : 0 <= (x-y)^2 := OrderedRing.sq_nonneg
  have q : 0 <= (x+y)^2 := OrderedRing.sq_nonneg
  by_cases hxy : 0 <= x*y
  · have h1 := OrderedRing.mul_le_mul_of_nonneg_right hb.2 hxy
    have h2 := OrderedRing.mul_le_mul_of_nonneg_left (show 2*x*y <= x*x+y*y by grind) hd
    grind
  · have hp : 0 <= -(x*y) := by grind
    have h1 := OrderedRing.mul_le_mul_of_nonneg_right (show -b <= d by grind) hp
    have h2 := OrderedRing.mul_le_mul_of_nonneg_left (show -2*x*y <= x*x+y*y by grind) hd
    grind

end Ordered
end Agent15CZDThreshold

#print axioms Agent15CZDThreshold.centered_coeff
#print axioms Agent15CZDThreshold.centered_model
#print axioms Agent15CZDThreshold.two_block_discriminants
#print axioms Agent15CZDThreshold.input_discriminant
#print axioms Agent15CZDThreshold.ratio_gap
#print axioms Agent15CZDThreshold.path_energy
#print axioms Agent15CZDThreshold.neighbor_normalization
#print axioms Agent15CZDThreshold.two_block_negative
#print axioms Agent15CZDThreshold.input_negative
#print axioms Agent15CZDThreshold.factorial_deficit
#print axioms Agent15CZDThreshold.neighbor_excess
#print axioms Agent15CZDThreshold.tent_negative
#print axioms Agent15CZDThreshold.tent_mass
#print axioms Agent15CZDThreshold.two_cross_bound
