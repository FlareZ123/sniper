import Std

def poly (n p u a : Int) : Int :=
  let b:=p-a
  (n-2*p)*(a*(a-1)*(n-u-b)+b*(b-1)*(u-a))-2*p*(p-1)*(u-a)*(n-u-b)

def Lin (n p u a : Int) : Int :=
  (a*a-a)*n+2*a*(u-a)+p*(-a*a+a*p-2*a*u+2*a-p*u+u)

theorem poly_expand (n p u a : Int) :
  poly n p u a = n*Lin n p u a + 2*p*(a*a-a*p+(p-1)*u*u) := by
  unfold poly Lin
  grind

theorem scalar_five_r1 (h s : Int) :
  (5*h)^2-18*(5*h)*(5*s+2)+21*(5*h)+20*(5*s+2)^2-30 =
  25*(h*h-18*h*s-3*h+20*s*s+16*s+2) := by grind

theorem scalar_five_r2 (h s : Int) :
  3*(5*h)^2-22*(5*h)*(5*s+3)+21*(5*h)+20*(5*s+3)^2-30 =
  -25*(-3*h*h+22*h*s+9*h-20*s*s-24*s-6) := by grind

theorem Lin_factor (m p v a : Int) :
  Lin (p*m) p (a+p*v) a = p*((a*a-a)*m+2*a*v+(-a*a+a*p-2*a*(a+p*v)+2*a-p*(a+p*v)+(a+p*v))) := by
  unfold Lin
  grind

theorem gap_positive_edge (p : Int) (hp : 5<p) : 0<2-2*p+3*p-3 := by omega

theorem gap_negative_interior (p a : Int) (hp : 5<p) (ha : 2<=a) (hb : a<=p-2) :
  2*a*a-2*a*p+3*p-3<0 := by
  have hn : 0 <= (a-2)*(p-a-2) := Int.mul_nonneg (by omega) (by omega)
  have he : (a-2)*(p-a-2)=a*(p-a)-2*(p-2) := by grind
  rw [he] at hn
  grind

theorem gap_lower (p a : Int) (hp : 5<p) : -(p*p)<2*a*a-2*a*p+3*p-3 := by
  have h : 0 <= (2*a-p)*(2*a-p) := by
    by_cases hz : 0<=2*a-p
    · exact Int.mul_nonneg hz hz
    · have h2 : 0<=(p-2*a)*(p-2*a) := Int.mul_nonneg (by omega) (by omega)
      have he : (p-2*a)*(p-2*a)=(2*a-p)*(2*a-p) := by grind
      rw [he] at h2
      exact h2
  have h1 : 0<=p*p := Int.mul_nonneg (by omega) (by omega)
  have he : 2*(2*a*a-2*a*p+3*p-3+p*p)=(2*a-p)*(2*a-p)+p*p+6*p-6 := by grind
  omega

theorem gap_upper (p a : Int) (hp : 5<p) (ha : 1<=a) (hb : a<=p-1) : 2*a*a-2*a*p+3*p-3<p*p := by
  have h1 : 0<=a*(p-a) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0< p*(p-3) := Int.mul_pos (by omega) (by omega)
  grind

theorem endpoint_avg_low (p r z : Int) :
  p*(z*r+2*r-2*p+2)-((z+1)*r*(r+1)-(p*(p+1)-2*r-2)) =
  (p-r-1)*(-p+r*z+r+2) := by grind

theorem endpoint_avg_high (p r z : Int) :
  p*(-p+r)-((z+1)*r*(r+1)-(p*(p+1)-2*r-2)) =
  -(r+1)*(-p+r*z+r+2) := by grind

theorem even_exception (p r : Int) (h : (p-2)*(r-2)=2*r*(r-1)) :
  (p-2-(2*r+2))*(r-2)=4 := by grind

theorem odd_expression (r d e : Int) :
  (2*r+d-2)*(r-d+4-e)-2*r*(r+1) =
  r*(4-d-2*e)-(d-2)*(d-4)-e*(d-2) := by grind

def P17 (e : Nat) : Nat := ((List.range 6).map (fun i => i+1)).countP (fun i => (3+17-(i*e)%17)%17 <= 6-i)
theorem p17_exception : P17 2=1 ∧ P17 7=0 := by decide

theorem dominance (m : Nat) (hm : 300<=m) : 2^10*3628800 < 25*m^4 := by
  have h1 : 300*300 <= m*m := Nat.mul_le_mul hm hm
  have h2 := Nat.mul_le_mul h1 h1
  have h3 : m^4=(m*m)*(m*m) := by grind
  rw [h3]
  omega

theorem vandermonde_indices (m l : Nat) (hm : 300<=m) (hl : 14<=l) (hr : 2*l+1<=m) :
  10<=l-1-l/5 ∧ 10<=m-3-m/5-(l-1-l/5) ∧ m/2<=m-3-m/5-9 := by omega

#print axioms poly_expand
#print axioms scalar_five_r1
#print axioms scalar_five_r2
#print axioms Lin_factor
#print axioms gap_positive_edge
#print axioms gap_negative_interior
#print axioms gap_lower
#print axioms gap_upper
#print axioms endpoint_avg_low
#print axioms endpoint_avg_high
#print axioms even_exception
#print axioms odd_expression
#print axioms p17_exception
#print axioms dominance
#print axioms vandermonde_indices
