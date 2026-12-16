import Lean

/- Algebraic certificates accompanying the analytic A91 proof. -/
set_option maxHeartbeats 600000

namespace PairedCurve91

theorem pair_cube (a x b c : Int) :
    4*((a*x+b)^3+(-a*x+c)^3) = (b+c)^3+3*(b+c)*(2*a*x+b-c)^2 := by grind

-- Cross-product norm formula (no field division or unstated invertibility).
theorem cross_norm (c1 c2 c3 a1 a2 a3 w1 w2 w3 : Int) :
    c1*(c2*a2*w3-c3*a3*w2)^2+
    c2*(c3*a3*w1-c1*a1*w3)^2+
    c3*(c1*a1*w2-c2*a2*w1)^2+
    c1*c2*c3*(a1*w1+a2*w2+a3*w3)^2 =
    (c1*a1^2+c2*a2^2+c3*a3^2)*(c2*c3*w1^2+c3*c1*w2^2+c1*c2*w3^2) := by grind

theorem cross_orthogonal (c1 c2 c3 a1 a2 a3 w1 w2 w3 : Int) :
    c1*a1*(c2*a2*w3-c3*a3*w2)+
    c2*a2*(c3*a3*w1-c1*a1*w3)+
    c3*a3*(c1*a1*w2-c2*a2*w1)=0 := by grind

-- Parabolic isometry of h*u*v+g*z^2. The main proof takes k a multiple
-- of 4*d to make the induced map in (a,b,z) integral and parity preserving.
theorem unipotent_norm (h g k u v z : Int) :
    h*u*(v-2*k*g*z-k*k*h*g*u)+g*(z+k*h*u)^2 = h*u*v+g*z^2 := by grind

theorem hyperbolic_change (h g d a b z : Int) :
    h*(b+d*a)*(b-d*a)+g*z^2 = (-d^2*h)*a^2+h*b^2+g*z^2 := by grind

-- Explicit integral form of the same isometry, with k=4*d*m.
def ra (d h g m a b z : Int) : Int := a+4*m*g*z+8*d*m^2*h*g*(b+d*a)
def rb (d h g m a b z : Int) : Int := b-4*d*m*g*z-8*d^2*m^2*h*g*(b+d*a)
def rz (d h m a b z : Int) : Int := z+4*d*m*h*(b+d*a)

theorem ra_delta (d h g m a b z : Int) :
    ra d h g m a b z-a=4*(m*g*z+2*d*m^2*h*g*(b+d*a)) := by unfold ra; grind

theorem rb_delta (d h g m a b z : Int) :
    rb d h g m a b z-b=4*(-d*m*g*z-2*d^2*m^2*h*g*(b+d*a)) := by unfold rb; grind

theorem rz_delta (d h m a b z : Int) :
    rz d h m a b z-z=4*(d*m*h*(b+d*a)) := by unfold rz; grind

theorem explicit_isometry (d h g m a b z : Int) :
    -d^2*h*(ra d h g m a b z)^2+h*(rb d h g m a b z)^2+g*(rz d h m a b z)^2 =
    -d^2*h*a^2+h*b^2+g*z^2 := by unfold ra rb rz; grind

theorem explicit_bilinear (d h g m a b z a' b' z' : Int) :
    -d^2*h*(ra d h g m a b z)*(ra d h g m a' b' z')+
    h*(rb d h g m a b z)*(rb d h g m a' b' z')+
    g*(rz d h m a b z)*(rz d h m a' b' z') =
    -d^2*h*a*a'+h*b*b'+g*z*z' := by unfold ra rb rz; grind

-- Osculating conic coefficients in w = y - f1*x coordinates.
-- The restriction w=f2*x^2+f3*x^3+f4*x^4+... has coefficients
-- of degrees 2,3,4 equal to zero; uniqueness is proved in the manuscript.
theorem osc_second (f2 : Rat) : f2^3*f2-f2^4=0 := by grind

theorem osc_third (f2 f3 : Rat) : f2^3*f3-f2^2*f3*f2=0 := by grind

theorem osc_fourth (f2 f3 f4 : Rat) :
    f2^3*f4-f2^2*f3*f3+(f3^2-f2*f4)*f2^2=0 := by grind

-- Arithmetic in F_3, modeled directly by residues in Fin 3. The two
-- nondegenerate reductions AB-b*A^2+b^-1*Z^2 and B^2 both exclude
-- A=B != 0, Z=0 when b=-1. (b^-1=b=-1 in F_3.)
theorem exceptional_conic_residue :
    forall a b z : Fin 3, Ne a 0 -> a=b -> z=0 -> Ne (a*b+a*a-z*z) 0 := by decide

theorem exceptional_square_residue :
    forall b : Fin 3, Ne b 0 -> Ne (b*b) 0 := by decide

-- Literal integral construction for a variable square ratio. Here h is
-- half the common factor of C1 and C2, and g=w+v, z=w-v.
def slope1 (r s h w v : Int) : Int := s*(1+32*r^2*s^2*h*(w+v))
def slope2 (r s h w v : Int) : Int := r*(1-32*r^2*s^2*h*(w+v))
def slope3 (r s h : Int) : Int := 16*r^2*s^2*h

theorem square_ratio_identity (r s h w v x : Int) :
    (slope1 r s h w v*x-r^2*h+2*s*(w+v)*(w-v))^3+
    (-slope1 r s h w v*x-r^2*h-2*s*(w+v)*(w-v))^3+
    (slope2 r s h w v*x+s^2*h-2*r*(w+v)*(w-v))^3+
    (-slope2 r s h w v*x+s^2*h+2*r*(w+v)*(w-v))^3+
    (slope3 r s h*x+w)^3+(-slope3 r s h*x+v)^3 =
    2*h^3*(s^6-r^6)+w^3+v^3 := by
  unfold slope1 slope2 slope3
  grind (splits := 0)

theorem square_ratio_nonzero (r s h w v : Int) (hr : Ne r 0) (hs : Ne s 0) (hh : Ne h 0) :
    Ne (slope1 r s h w v) 0 /\ Ne (slope2 r s h w v) 0 /\ Ne (slope3 r s h) 0 := by
  have t1 : Ne (1+32*(r^2*s^2*h*(w+v))) 0 := by omega
  have t2 : Ne (1-32*(r^2*s^2*h*(w+v))) 0 := by omega
  have k1 : 1+32*r^2*s^2*h*(w+v)=1+32*(r^2*s^2*h*(w+v)) := by grind
  have k2 : 1-32*r^2*s^2*h*(w+v)=1-32*(r^2*s^2*h*(w+v)) := by grind
  unfold slope1 slope2 slope3
  rw [k1,k2]
  exact And.intro (Int.mul_ne_zero hs t1) (And.intro (Int.mul_ne_zero hr t2) (Int.mul_ne_zero (Int.mul_ne_zero (Int.mul_ne_zero (by decide : Ne (16 : Int) 0) (Int.pow_ne_zero hr)) (Int.pow_ne_zero hs)) hh))

-- Cleared numerator of 9*f3^2 - 4*f2*f4 for the repeated-root
-- case, with w=z^2. The remaining factors are rational squares and 192.
theorem repeated_disc (w : Int) :
    3*(w^2-6*w-3)^2-(w-1)*(3*w+1)*(w^2-18*w-15) =
    4*(5*w^3+25*w^2+15*w+3) := by grind

#print axioms repeated_disc
#print axioms square_ratio_identity
#print axioms square_ratio_nonzero

#print axioms pair_cube
#print axioms cross_norm
#print axioms cross_orthogonal
#print axioms unipotent_norm
#print axioms hyperbolic_change
#print axioms ra_delta
#print axioms rb_delta
#print axioms rz_delta
#print axioms explicit_isometry
#print axioms explicit_bilinear
#print axioms osc_second
#print axioms osc_third
#print axioms osc_fourth
#print axioms exceptional_conic_residue
#print axioms exceptional_square_residue
end PairedCurve91
