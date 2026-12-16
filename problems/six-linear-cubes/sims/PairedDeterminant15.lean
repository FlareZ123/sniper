import Lean
namespace PairedDeterminant15
set_option maxHeartbeats 3000000

def A (q r s g d e : Int) : Int := g^2*(q^3*(d^3+e^3)-(r*d+s*e)^3)
def B (q r s d e : Int) : Int := 3*q^2*d*e*(r*d+s*e)

theorem prime_chart (q r s g u d e p k : Int)
    (hL : q*u+r*d+s*e=0)
    (hN : p^2*g^2*(u^3+d^3+e^3)-3*u*d*e*k^2=4*g^2) :
    p^2*A q r s g d e+k^2*B q r s d e=4*g^2*q^3 := by
  have hu : q*u= -(r*d+s*e) := by omega
  have hc : q^3*u^3= -(r*d+s*e)^3 := by
    calc
      q^3*u^3=(q*u)^3 := by grind
      _ = _ := by rw [hu]; grind
  have hp : q^3*u= -(q^2*(r*d+s*e)) := by
    calc
      q^3*u=q^2*(q*u) := by grind
      _ = _ := by rw [hu]; grind
  calc
    p^2*A q r s g d e+k^2*B q r s d e
        = p^2*g^2*(q^3*u^3+q^3*(d^3+e^3))-3*(q^3*u)*d*e*k^2 := by
          rw [hc,hp]; unfold A B; grind
    _ = q^3*(p^2*g^2*(u^3+d^3+e^3)-3*u*d*e*k^2) := by grind
    _ = 4*g^2*q^3 := by rw [hN]; grind

theorem at_axis_d (q r s g : Int) : A q r s g 1 0=g^2*(q^3-r^3) ∧ B q r s 1 0=0 := by
  unfold A B; grind
theorem at_axis_e (q r s g : Int) : A q r s g 0 1=g^2*(q^3-s^3) ∧ B q r s 0 1=0 := by
  unfold A B; grind
theorem at_axis_l (q r s g : Int) : A q r s g s (-r)=g^2*q^3*(s^3-r^3) ∧ B q r s s (-r)=0 := by
  unfold A B; grind

-- Multiplying an exact auxiliary relation by the common evaluation gcd
-- leads to the binary form of degree 3+2m.
theorem auxiliary_elimination (a b p k P Q r C : Int)
    (hp : Q=r*p) (hk : P=r*k) (h : a*p^2+b*k^2=C) :
    a*Q^2+b*P^2=C*r^2 := by
  rw [hp,hk]
  calc
    a*(r*p)^2+b*(r*k)^2 = (a*p^2+b*k^2)*r^2 := by grind
    _ = _ := by rw [h]

-- Gauge reconstruction uses scaled differences and does not require the
-- reconstructed pair sums to have their original gcd away from the base point.
theorem gauge_linear (a b c u v w d j D E : Int)
    (hL : a^2*u+b^2*v+c^2*w=0)
    (hD : a*D=b*d+c*w*j) (hE : a*E=c*d-b*v*j) :
    a*(a*u*d+b*v*D+c*w*E)=0 := by
  calc
    a*(a*u*d+b*v*D+c*w*E)=a^2*u*d+b*v*(a*D)+c*w*(a*E) := by grind
    _ = (a^2*u+b^2*v+c^2*w)*d := by rw [hD,hE]; grind
    _ = _ := by rw [hL]; grind

theorem gauge_quadratic (a b c u v w d k g D E : Int)
    (hL : a^2*u+b^2*v+c^2*w=0)
    (hD : g*(a*D-b*d)=c*w*k) (hE : g*(a*E-c*d)= -(b*v*k))
    (hQ : a*u*d+b*v*D+c*w*E=0) :
    a^2*g^2*(u*d^2+v*D^2+w*E^2)= -a^2*u*v*w*k^2 := by
  have hh : g^2*(v*(a*D-b*d)^2+w*(a*E-c*d)^2) =
      -a^2*u*v*w*k^2 := by
    calc
      g^2*(v*(a*D-b*d)^2+w*(a*E-c*d)^2) =
          v*(g*(a*D-b*d))^2+w*(g*(a*E-c*d))^2 := by grind
      _ = v*w*(b^2*v+c^2*w)*k^2 := by rw [hD,hE]; grind
      _ = _ := by
        have he : b^2*v+c^2*w= -(a^2*u) := by omega
        rw [he]; grind
  have he : g^2*(v*(a*D-b*d)^2+w*(a*E-c*d)^2)=a^2*g^2*(u*d^2+v*D^2+w*E^2) := by
    calc
      _ = a^2*g^2*(u*d^2+v*D^2+w*E^2)+g^2*d^2*(a^2*u+b^2*v+c^2*w)-2*a*g^2*d*(a*u*d+b*v*D+c*w*E) := by grind
      _ = _ := by rw [hL,hQ]; grind
  rw [he] at hh
  exact hh

-- Exponents after dividing the four error terms by the integral determinant
-- lower bound, scaled by 10 to keep every quantity integral.
def powerX (i e : Int) := 60-20*i-4*e
def powerT (i e : Int) := 120-30*i-9*e

theorem exponents :
    powerX 0 15=0 ∧ powerX 1 10=0 ∧ powerX 2 7= -8 ∧ powerX 3 6= -24 ∧
    powerT 0 15= -15 ∧ powerT 1 10=0 ∧ powerT 2 7= -3 ∧ powerT 3 6= -24 := by decide

theorem chart_root_exponents (j i : Int) (hj : 1<=j ∧ j<=3) (hi : 0<=i ∧ i<=3) :
    12+3*j-2*i*j>=3 := by
  have hm : 0 <= (3-i)*j := Int.mul_nonneg (by omega) (by omega)
  grind

#print axioms prime_chart
#print axioms at_axis_d
#print axioms at_axis_e
#print axioms at_axis_l
#print axioms auxiliary_elimination
#print axioms gauge_linear
#print axioms gauge_quadratic
#print axioms exponents
#print axioms chart_root_exponents
end PairedDeterminant15
