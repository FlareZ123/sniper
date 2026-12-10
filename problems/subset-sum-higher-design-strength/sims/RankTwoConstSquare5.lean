import Std

namespace RankTwoConstSquare5

def A (d p : Int) := (2*d^2-2*d+1)*p-4*d+3
def B (d j p : Int) := (-2*d*j-d+2*j)*p^2+(-2*d^2+2*d*j+3*d+2*j-2)*p+4*d-4*j-2
def C (d j p : Int) := -(p-1)*(j*p-1)*((d-j)*p+1)
def D4 (d k : Int) := d^2*(4*d^2-8*d+5-4*k^2)
def D3 (d k : Int) := -2*d*(6*d^2-9*d+4-4*k^2)
def D2 (d k : Int) := -d*(4*d^2-(4*k^2+21)*d+16-8*k^2)
def D1 (d k : Int) := 8*(d^2-(2*k^2+3)*d-2*k^2+2)
def Disc (d k p : Int) := D4 d k*p^4+D3 d k*p^3+D2 d k*p^2+D1 d k*p+16*k^2

theorem discriminant_expansion (d s k p : Int) :
    B d (d-s) p ^ 2 - 4*A d p*C d (d-s) p - Disc d k p =
      (s^2-s+1-d-k^2)*(-4*d^2*p^4+8*d*p^3+(4*d^2+8*d)*p^2-16*(d+1)*p+16) := by
  simp only [A,B,C,Disc,D4,D3,D2,D1]
  grind

theorem derivative_square (a b c u : Int) (h : a*u^2+b*u+c=0) :
    (2*a*u+b)^2=b^2-4*a*c := by grind

theorem zero_constant (d : Int) : D1 d 0=8*(d-1)*(d-2) := by grind [D1]

theorem lift_second_digit (p S k D1 D2 D3 D4 : Int) (hp : p ≠ 0)
    (hs : S^2 = 16*k^2+D1*p+D2*p^2+D3*p^3+D4*p^4)
    (h : p ∣ S-4*k) : p^2 ∣ 8*k*S-32*k^2-D1*p := by
  obtain ⟨z,hz⟩:=h
  have hh : S=4*k+p*z := by omega
  have he : p*(8*k*z-D1)=p*(p*(D2-z^2+D3*p+D4*p^2)) := by grind
  have hc := Int.eq_of_mul_eq_mul_left hp he
  refine ⟨D2-z^2+D3*p+D4*p^2,?_⟩
  calc
    8*k*S-32*k^2-D1*p=p*(8*k*z-D1) := by grind
    _ = p*(p*(D2-z^2+D3*p+D4*p^2)) := by rw [hc]
    _ = p^2*(D2-z^2+D3*p+D4*p^2) := by grind

theorem H0_square_gap (d k : Int) :
    (16*k*d*(d-1)-2*k*(4*k^2-1))^2-64*k^2*D4 d k =
      4*k^2*(4*k^2-1)*(16*d+4*k^2-1) := by grind [D4]

theorem derivative_direct (d s p u : Int) :
    2*A d p*u+B d (d-s) p-4*s =
      2*A d p*u-2*(p+1)*(s*p+1)+d*p*(-2*d*p+2*p*s+p-2*s+5) := by grind [A,B]

theorem derivative_flip (d s p u : Int) :
    2*A d p*u+B d (d-s) p-4*(s-1) =
      2*A d p*(u-p)-2*(p+1)*((s-1)*p-1)+d*p*(2*d*p+2*p*s-3*p-2*s-3) := by grind [A,B]

theorem cubic_reduction (d x k sig r : Int) (h : d=x^2-x-(k^2-1)) :
    32*sig*k*x^3-32*k^2*x^2-16*(k^2-1)*x+(8*k^3-2*k+r) =
      (32*sig*k^3-48*k^2+16)*x+32*k*(sig-k)*(k^2-1)+(8*k^3-2*k+r)+
        d*(32*sig*k*(x+1)-32*k^2) := by grind

theorem replace_d_terms (A d x z1 zH D H L M J : Int)
    (hD : D=M+d*z1) (hH : H= -L+d*zH)
    (h : A+D*x-H+d*J=0) : A+M*x+L+d*(z1*x-zH+J)=0 := by
  rw [hD,hH] at h
  grind only

theorem combine_d_terms (d a b c e : Int) (h1 : a=b+d*c)
    (h2 : a+d*e=0) : b=d*(-(c+e)) := by
  rw [h1] at h2
  grind only

theorem linear_congruence (d x p S k sig r q zS : Int)
    (hd : d=x^2-x-(k^2-1)) (hpx : p*x+1=d*q) (hS : S=4*sig*x+d*zS)
    (hlift : 8*k*S=32*k^2+D1 d k*p+(16*k*d*(d-1)-2*k*(4*k^2-1)-r)*p^2) :
    d ∣ (32*sig*k^3-48*k^2+16)*x+32*k*(sig-k)*(k^2-1)+(8*k^3-2*k+r) := by
  let H := 16*k*d*(d-1)-2*k*(4*k^2-1)-r
  let L := 8*k^3-2*k+r
  let z1 := 8*(d-2*k^2-3)
  let zH := 16*k*(d-1)
  have hd1 : D1 d k = -16*(k^2-1)+d*z1 := by grind [D1]
  have hH : H = -L+d*zH := by grind only
  have h0 : 8*k*S-32*k^2-D1 d k*p-H*p^2=0 := by grind only
  have h1 : p*x=d*q-1 := by omega
  have h2 : (p*x)^2=(d*q-1)^2 := by rw [h1]
  have h3 : 8*k*x^2*S-32*k^2*x^2-D1 d k*(p*x)*x-H*(p*x)^2=0 := by
    have hh := congrArg (fun t : Int => x^2*t) h0
    simp only [Int.mul_zero] at hh
    grind only
  rw [h1,hS] at h3
  let J := 8*k*x^2*zS-D1 d k*q*x+H*(2*q-d*q^2)
  have h4 : 32*sig*k*x^3-32*k^2*x^2+D1 d k*x-H + d*J=0 := by grind only
  have h5 : 32*sig*k*x^3-32*k^2*x^2-16*(k^2-1)*x+L + d*(z1*x-zH+J)=0 := by
    simpa only [Int.sub_eq_add_neg, Int.neg_mul] using
      replace_d_terms (32*sig*k*x^3-32*k^2*x^2) d x z1 zH (D1 d k) H L (-16*(k^2-1)) J hd1 hH h4
  have h6 := cubic_reduction d x k sig r hd
  change 32*sig*k*x^3-32*k^2*x^2-16*(k^2-1)*x+L = _ at h6
  refine ⟨-(32*sig*k*(x+1)-32*k^2+(z1*x-zH+J)),?_⟩
  exact combine_d_terms d _ _ _ _ h6 h5

theorem resultant_divides (d x z a b : Int) (hd : d=x^2-x-z)
    (h : d ∣ a*x+b) : d ∣ b^2+a*b-z*a^2 := by
  obtain ⟨q,hq⟩ := h
  refine ⟨q*(a*(1-x)+b)+a^2,?_⟩
  have hh : (a*x+b)*(a*(1-x)+b)=d*q*(a*(1-x)+b) := by rw [hq]
  grind only

#print axioms discriminant_expansion
#print axioms derivative_square
#print axioms zero_constant
#print axioms lift_second_digit
#print axioms H0_square_gap
#print axioms derivative_direct
#print axioms derivative_flip
#print axioms cubic_reduction
#print axioms replace_d_terms
#print axioms combine_d_terms
#print axioms linear_congruence
#print axioms resultant_divides
end RankTwoConstSquare5
