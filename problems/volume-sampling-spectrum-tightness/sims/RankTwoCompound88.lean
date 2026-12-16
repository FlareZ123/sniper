import Lean

-- Algebraic shadows of the analytic rank/inertia and compound arguments.
theorem pair_minor_eq (t c w z d : Rat)
    (h : t*t+t*(w+z)+d=c*(2*t+w+z)) :
    d=(c-t)*(w+z)+2*t*c-t*t := by grind

theorem w0_x_positive_numerator (t c x b : Rat)
    (hx : x=t-c) (hb : b=2*t*c-t*t) :
    b+2*x*x=c*c+x*x := by grind

theorem planar_gram_pair (u v a b : Rat) :
    2*(u*b-v*a)^2=(u*u+v*v)*(a*a+b*b)-(u*u-v*v)*(a*a-b*b)-(2*u*v)*(2*a*b) := by grind

theorem zero_row_pair_product (u v a b h C : Rat)
    (hu : u*u=h-C*v*v) (ha : a*a=h-C*b*b)
    (hd : (u*b-v*a)^2=h*(v*v+b*b)) :
    2*v*b*(u*a+C*v*b)=0 := by grind

theorem two_outliers (u v a b h C : Rat)
    (hu : u*u=h-C*v*v) (ha : a*a=h-C*b*b)
    (hd : u*a= -C*v*b) :
    h*(h-C*(v*v+b*b))=0 := by grind

theorem three_pairwise_negative_impossible (a b c : Rat)
    (h1 : a*b<0) (h2 : b*c<0) (h3 : c*a<0) : False := by
  rcases (Rat.le_total : (0:Rat) ≤ a ∨ a ≤ 0) with ha | ha
  · have hb : b < 0 := by
      by_cases hb : b < 0
      · exact hb
      · have hh := Rat.mul_nonneg ha (Rat.not_lt.mp hb)
        grind
    have hc : c < 0 := by
      by_cases hc : c < 0
      · exact hc
      · have hh := Rat.mul_nonneg (Rat.not_lt.mp hc) ha
        grind
    have hh := Rat.mul_nonneg (show 0 ≤ -b by grind) (show 0 ≤ -c by grind)
    have he : (-b)*(-c)=b*c := by grind
    grind
  · have hb : 0 < b := by
      by_cases hb : 0 < b
      · exact hb
      · have hh := Rat.mul_nonneg (show 0 ≤ -a by grind) (show 0 ≤ -b by grind)
        have he : (-a)*(-b)=a*b := by grind
        grind
    have hc : 0 < c := by
      by_cases hc : 0 < c
      · exact hc
      · have hh := Rat.mul_nonneg (show 0 ≤ -c by grind) (show 0 ≤ -a by grind)
        have he : (-c)*(-a)=c*a := by grind
        grind
    have hh := Rat.mul_pos hb hc
    grind

theorem block_factor (m w p s : Rat) :
    m*w*(p+s-m*w)-p*s=(m*w-s)*(p-m*w) := by grind

theorem negative_discriminant (u v : Rat)
    (hv : 0<v) (hv2 : v<=2/3) : u*u-3*v*u+2*v>0 := by
  have h : (u-3*v/2)*(u-3*v/2)>=0 := by
    rcases (Rat.le_total : (0:Rat) ≤ u-3*v/2 ∨ u-3*v/2 ≤ 0) with h | h
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -(u-3*v/2) := by grind
      have hh := Rat.mul_nonneg h' h'
      have he : (-(u-3*v/2))*(-(u-3*v/2))=(u-3*v/2)*(u-3*v/2) := by grind
      grind
  have h2 := Rat.mul_pos hv (show 0 < 2-9*v/4 by grind)
  have he : (u-3*v/2)*(u-3*v/2)+v*(2-9*v/4)=u*u-3*v*u+2*v := by grind
  grind

theorem pluecker_pair_sum (x y M : Rat)
    (hx : x<=M) (hy : y<=M) :
    M*(x+y)<=M*M+x*y := by
  have h := Rat.mul_nonneg (show 0 ≤ M-x by grind) (show 0 ≤ M-y by grind)
  have he : (M-x)*(M-y)=M*M+x*y-M*(x+y) := by grind
  grind

theorem pluecker_three_products (A B C M : Rat)
    (hA : A=B+C) (hB : 0<=B) (hC : 0<=C) (hM : A<=M) :
    A*A+B*B+C*C<=2*M*M := by
  have h0 : 0<=A := by grind
  have h1 := Rat.mul_nonneg hB hC
  have h2 := Rat.mul_nonneg (show 0 ≤ M-A by grind) (show 0 ≤ M+A by grind)
  have he : (M-A)*(M+A)=M*M-A*A := by grind
  have he2 : A*A+B*B+C*C=2*A*A-2*B*C := by grind
  grind

theorem positive_threshold_cross (n p s t d q : Rat)
    (hd : n*(n-1)*d=2*p*s) (hq : n*q=p+s) :
    n*(p*(t*t-d)-(n-1)*t*(t*q+d)) =
      (p-(n-1)*s)*t*t-2*p*s*t-n*p*d := by grind

theorem negative_threshold_cross (n p s t d q : Rat)
    (hd : n*(n-1)*d=2*p*s) (hq : n*q=p+s) :
    n*(p*(t*t-d)-(n-1)*t*(t*q-d)) =
      (p-(n-1)*s)*t*t+2*p*s*t-n*p*d := by grind

#print axioms pair_minor_eq
#print axioms w0_x_positive_numerator
#print axioms planar_gram_pair
#print axioms zero_row_pair_product
#print axioms two_outliers
#print axioms three_pairwise_negative_impossible
#print axioms block_factor
#print axioms negative_discriminant
#print axioms pluecker_pair_sum
#print axioms pluecker_three_products
#print axioms positive_threshold_cross
#print axioms negative_threshold_cross
