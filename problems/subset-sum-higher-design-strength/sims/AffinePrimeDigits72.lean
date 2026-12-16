import Std
namespace AffinePrimeDigits72
def original (p u m l : Int) : Int :=
  u*(u-1)*(m-1)*(m-2)-(p-1)*l*((p+2*u)*m-4*u-2*p*l)
def centered (p u m w : Int) : Int :=
  2*(p-1)*w^2-(p-1)*(p+2*u)*m*w+p*u*(u-1)*m^2+
    (p+2)*u*(p-u)*m-2*u*(p-u)
theorem centered_identity (p u m l : Int) :
    p * original p u m l = centered p u m (p*l+u) := by
  simp [original, centered]; grind
theorem complement_identity (p u m w : Int) :
    centered p (p-u) m (p*m-w) = centered p u m w := by
  simp [centered]; grind
def A (a b x : Int) : Int := (3*a+b)*x+2*b
def C (a b x : Int) : Int := b*(a*x+b)
def F (a b x m t : Int) : Int :=
  2*t^2-2*C a b x + m*((x+2)*C a b x-A a b x*t) + x*a*(a*x+b)*m^2
theorem affine_identity (a b q m w : Int) :
    (a+b)^2 * centered ((a+b)*q+1) (a*q+1) m w =
      ((a+b)*q) * F a b ((a+b)*q+1) m ((a+b)*w) := by
  simp [centered,F,A,C]; grind
theorem expand_branch (a b x m s r : Int) :
    F a b x m (s+m*r) =
      2*(s^2-C a b x) + m*(4*s*r+(x+2)*C a b x-A a b x*s) +
        m^2*(2*r^2-A a b x*r+x*a*(a*x+b)) := by
  simp [F]; grind
theorem first_order_cancel (a b x s r : Int)
    (hr : 4*r=A a b x-(x+2)*s) :
    4*s*r+(x+2)*C a b x-A a b x*s = (x+2)*(C a b x-s^2) := by
  grind
theorem linear_R8 (a b x z : Int) :
    2*A a b x-(x+2)*(2*b+a*x+x^2*z) = 4*a*x+x^2*(-a-2*z-x*z) := by
  simp [A]; grind
theorem quadratic_residual (a b x z : Int) :
    2*(4*a*x+x^2*z)^2-8*A a b x*(4*a*x+x^2*z)+64*x*a*(a*x+b) =
      x^2*(-32*a*b-16*b*z-8*(a+b)*x*z+2*x^2*z^2) := by
  simp [A]; grind
theorem hensel_difference (a b x m t s : Int) :
    F a b x m t-F a b x m s = (t-s)*(2*(t+s)-m*A a b x) := by
  simp [F]; grind
theorem ratio23 (a b h : Int) :
    (h+3)*(b-a)+(2*h+3)*(a-2*b) = h*a-3*(h+1)*b := by grind
theorem ratio34 (a b h : Int) :
    (h+4)*(5*a-4*b)+4*(2*h+5)*(b-a) = -3*h*a+4*(h+1)*b := by grind
theorem ratios_impossible (a b h : Int) (hb : b>0) (hh : h>=3)
    (r23 : (h+3)*(b-a)+(2*h+3)*(a-2*b)=0)
    (r34 : (h+4)*(5*a-4*b)+4*(2*h+5)*(b-a)=0) : False := by
  rw [ratio23] at r23
  rw [ratio34] at r34
  have hn : (h+1)*b>0 := Int.mul_pos (by omega) hb
  have he : (h+1)*b=0 := by grind
  omega
theorem rank_three_exception (a b d : Int) (hb : b>0)
    (hr : 2*a=9*b) (hs : 8*d*b^2*(a-2*b)=5*a^3) : False := by
  have hh : (32*d-729)*b^3=0 := by grind
  have hb3 : b^3 ≠ 0 := by
    have hb2 : b*b>0 := Int.mul_pos hb hb
    have hb3' : b*b*b>0 := Int.mul_pos hb2 hb
    grind
  have hz : 32*d-729=0 := (Int.mul_eq_zero.mp hh).resolve_right hb3
  omega
theorem safe_h2_polynomial (p d j : Int) :
  32*(8*(j*p^3-p^2+4*p+8)^2 - 64*(2*p+1)*d*p^2*(j*p^3-p^2+4*p+8) +
    256*(p*(p+1)*(d*p^2)^2+(p+2)*(p+1)*d*p^2-2*(p+1))) =
  256*p^3*((j^2-16*d*j+32*d^2)*p^3+(32*d^2-8*d*j+16*d-2*j)*p^2+
    (8*j-24*d+1)*p+16*j-64*d-8) := by grind
#print axioms centered_identity
#print axioms complement_identity
#print axioms affine_identity
#print axioms expand_branch
#print axioms first_order_cancel
#print axioms linear_R8
#print axioms quadratic_residual
#print axioms hensel_difference
#print axioms ratio23
#print axioms ratio34
#print axioms ratios_impossible
#print axioms rank_three_exception
#print axioms safe_h2_polynomial
end AffinePrimeDigits72
