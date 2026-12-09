import Std

/- Scalar algebra behind the scaled pointwise shape certificate, the
   exact source-cell kernel primitive, and the compactified exterior.
   No real-function integration or floating-point execution is claimed. -/
namespace EllipseScaledShape23

def X (e z : Rat) : Rat := 1+(2-e)*z^2
def Y (e z : Rat) : Rat := z*(2-e+e^2*z^2)
def A (e z : Rat) : Rat := 1+e^2*z^2
def C (e z : Rat) : Rat := (e-1)*z
def D (e z : Rat) : Rat := 1+z^2
def As (e z : Rat) : Rat := e^2*(1+z^2)
def Cs (e z : Rat) : Rat := e*(1-e)*z
def Ds (e z : Rat) : Rat := 1+e^2*z^2
def den (e z : Rat) : Rat := (1+e*z^2)^2

def B1 (e z w : Rat) : Rat := (1+e*z*w)^2+(z-w)^2
def B2 (e z w : Rat) : Rat := (1-e*z*w)^2+(z+w)^2
def B3 (e z w : Rat) : Rat := (1+e*z*w)^2+(e*(z-w))^2
def B4 (e z w : Rat) : Rat := (1-e*z*w)^2+(e*(z+w))^2

theorem scaled_shift (e z w : Rat) :
    B2 e z w-B1 e z w=4*z*w*(1-e) ∧
    B4 e z w-B3 e z w= -4*e*z*w*(1-e) := by
  unfold B1 B2 B3 B4
  constructor <;> grind

theorem scaled_source_factor (e z w f1 f2 f3 f4 d12 d34 : Rat)
    (h12 : f1-f2=4*z*w*(1-e)*d12)
    (h34 : f3-f4= -4*e*z*w*(1-e)*d34) :
    (z+w)*f1-(z-w)*f2+e*(1-e*z*w)*f3-e*(1+e*z*w)*f4 =
      w*(f1+f2+4*z^2*(1-e)*d12-e^2*z*(f3+f4+4*(1-e)*d34)) := by grind

-- All four radicands in the source coordinate are quadratics.
theorem quadratic_radical_forms (e z w : Rat) :
    B1 e z w=A e z*w^2+2*C e z*w+D e z ∧
    B2 e z w=A e z*w^2-2*C e z*w+D e z ∧
    B3 e z w=As e z*w^2+2*Cs e z*w+Ds e z ∧
    B4 e z w=As e z*w^2-2*Cs e z*w+Ds e z := by
  unfold B1 B2 B3 B4 A C D As Cs Ds
  constructor
  · grind
  constructor
  · grind
  constructor <;> grind

-- Differentiating (L*w+M)/sqrt(A*w^2+2*C*w+D)
-- gives ((L*C-M*A)*w+(L*D-M*C))/radicand^(3/2).
theorem primitive_derivative_numerator (L M a c d w : Rat) :
    L*(a*w^2+2*c*w+d)-(L*w+M)*(a*w+c) =
      (L*c-M*a)*w+(L*d-M*c) := by grind

theorem primitive1 (e z w : Rat) :
    (Y e z*C e z+X e z*A e z)*w+
    (Y e z*D e z+X e z*C e z) = den e z*(z+w) := by
  unfold X Y A C D den
  grind

theorem primitive2 (e z w : Rat) :
    ((-Y e z)*(-C e z)+X e z*A e z)*w+
    ((-Y e z)*D e z-X e z*C e z) = den e z*(w-z) := by
  unfold X Y A C D den
  grind

theorem primitive3 (e z w : Rat) :
    (e*X e z*Cs e z-Y e z*As e z)*w+
    (e*X e z*Ds e z-Y e z*Cs e z) = den e z*e*(1-e*z*w) := by
  unfold X Y As Cs Ds den
  grind

theorem primitive4 (e z w : Rat) :
    ((-e*X e z)*(-Cs e z)-Y e z*As e z)*w+
    ((-e*X e z)*Ds e z+Y e z*Cs e z) = -den e z*e*(1+e*z*w) := by
  unfold X Y As Cs Ds den
  grind

-- Exact centered divided-difference formula for the primitive mean.
theorem quad_difference (a c d l r : Rat) :
    (a*r^2+2*c*r+d)-(a*l^2+2*c*l+d)=(r-l)*(a*(l+r)+2*c) := by grind

theorem primitive_product_difference (L M l r u v : Rat) :
    (L*r+M)*v-(L*l+M)*u =
      L*(r-l)*(u+v)/2+(L*(l+r)/2+M)*(v-u) := by grind

theorem primitive_root_difference (l r a c d R0 R1 u v s : Rat)
    (h0 : R0^2=a*l^2+2*c*l+d)
    (h1 : R1^2=a*r^2+2*c*r+d)
    (hu : R0*u=1) (hv : R1*v=1) (hs : (R0+R1)*s=1) :
    v-u= -(r-l)*(a*(l+r)+2*c)*u*v*s := by grind

-- Compactification r=1/z, theta=e*z^2, u=w*r.
def Am (r t u : Rat) : Rat := (1-u)^2+r^2*(1+t*u)^2
def Ap (r t u : Rat) : Rat := (1+u)^2+r^2*(1-t*u)^2
def E (r t u : Rat) : Rat := (1-t*u)^2+t^2*r^2*(1+u)^2
def F (r t u : Rat) : Rat := (1+t*u)^2+t^2*r^2*(1-u)^2
def c0 (r t : Rat) : Rat := 1-t*r^2
def dm (r t u : Rat) : Rat := u*(2-(1+t)*u)-r^2*(1+t+2*t*u)
def dp (r t u : Rat) : Rat := -u*(2+(1+t)*u)-r^2*(1+t-2*t*u)

theorem exterior_pair_shift (r t u : Rat) :
    Ap r t u-Am r t u=4*u*c0 r t ∧
    F r t u-E r t u=4*t*u*c0 r t := by
  unfold Am Ap E F c0
  constructor <;> grind

theorem exterior_target_shift (r t u : Rat) :
    E r t u-Am r t u=(1-t)*dm r t u ∧
    F r t u-Ap r t u=(1-t)*dp r t u := by
  unfold Am Ap E F dm dp
  constructor <;> grind

-- Product divided difference: f(x)=x^-1*x^-1/2.
-- First differences use (f(x)-f(y))/(y-x), second differences
-- use the usual positive second divided differences.
theorem second_product_factor (x y z ax ay az bx by_ bz axy ayz axz bxy byz bxz axyz bxyz : Rat)
    (ha1 : (y-x)*axy=ax-ay) (ha2 : (z-y)*ayz=ay-az)
    (ha3 : (z-x)*axz=ax-az)
    (hb1 : (y-x)*bxy=bx-by_) (hb2 : (z-y)*byz=by_-bz)
    (hb3 : (z-x)*bxz=bx-bz)
    (ha : (z-x)*axyz=axy-ayz)
    (hb : (z-x)*bxyz=bxy-byz) :
    (z-x)*(ax*bxyz+axy*byz+axyz*bz) =
      (ax*bxy+axy*by_)-(ay*byz+ayz*bz) := by grind

-- Exterior factor after splitting the two shifted divided differences.
theorem exterior_factor (t cA cE dm dp dAE dAF : Rat)
    (h : cA-cE=(1-t)*(dm*dAE+dp*dAF)) :
    cA-t^2*cE=(1-t)*((1+t)*cE+dm*dAE+dp*dAF) := by grind

-- Order enclosure on one source cell. The full integral is the
-- monotone integral of k>=0 times these endpoint bounds.
theorem nonnegative_product_bounds (kl kh fl fh k f : Rat)
    (hk0 : 0<=kl) (hf0 : 0<=fl) (hk : kl<=k) (hk' : k<=kh)
    (hf : fl<=f) (hf' : f<=fh) : kl*fl<=k*f ∧ k*f<=kh*fh := by
  have hkpos : 0<=k := Rat.le_trans hk0 hk
  have hfpos : 0<=f := Rat.le_trans hf0 hf
  have khpos : 0<=kh := Rat.le_trans hkpos hk'
  constructor
  · exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hk hf0) (Rat.mul_le_mul_of_nonneg_left hf hkpos)
  · exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hk' hfpos) (Rat.mul_le_mul_of_nonneg_left hf' khpos)

theorem positive_part_interval (l x h : Rat) (hl : l<=x) (hh : x<=h) :
    max 0 l<=max 0 x ∧ max 0 x<=max 0 h := by grind

-- Exact coverage/geometry: the scaled and angular aspect ranges overlap.
theorem coverage_overlap : (1:Rat)/9 <= 114/1024 := by decide +kernel

theorem inner_physical : (114:Rat)/1024*(17/8)^2 < 1 := by decide +kernel

theorem old_inner_physical : (33:Rat)/256*(5/2)^2 < 1 := by decide +kernel

theorem edge_cover_lower : (452:Rat)/4096 <= 1/9 := by decide +kernel

theorem edge_cover_upper : (528:Rat)/4096 = 33/256 := by decide +kernel

#print axioms scaled_shift
#print axioms scaled_source_factor
#print axioms quadratic_radical_forms
#print axioms primitive_derivative_numerator
#print axioms primitive1
#print axioms primitive2
#print axioms primitive3
#print axioms primitive4
#print axioms quad_difference
#print axioms primitive_product_difference
#print axioms primitive_root_difference
#print axioms exterior_pair_shift
#print axioms exterior_target_shift
#print axioms second_product_factor
#print axioms exterior_factor
#print axioms nonnegative_product_bounds
#print axioms positive_part_interval
#print axioms coverage_overlap
#print axioms inner_physical
#print axioms old_inner_physical
#print axioms edge_cover_lower
#print axioms edge_cover_upper
end EllipseScaledShape23
