import Std
namespace ConvexFinitePlateau1

theorem sq_nonneg (x : Rat) : 0 <= x^2 := by
  rcases (Rat.le_total : (0:Rat) <= x ∨ x <= 0) with h | h
  · have h' := Rat.mul_nonneg h h
    grind
  · have h' := Rat.mul_nonneg (show 0 <= -x by grind) (show 0 <= -x by grind)
    grind

theorem curvature_budget (x u v s : Rat)
    (hs : 2*u^2+4*v^2-112*x^2-128*x*(u+v) <= s) :
    x^2+(u^2+v^2)/16384 <= 2*x^2+s/16384 := by
  have hu := sq_nonneg (u-64*x)
  have hv := sq_nonneg (v-64*x)
  have hx := sq_nonneg x
  have hv0 := sq_nonneg v
  grind

theorem first_derivative_budget (x u v : Rat) :
    (8*x+4*(u+v))^2 <= 192*x^2+48*(u^2+v^2) := by
  have h1 := sq_nonneg (8*x-4*u)
  have h2 := sq_nonneg (8*x-4*v)
  have h3 := sq_nonneg (4*u-4*v)
  grind

theorem second_derivative_budget (x u v : Rat) :
    56*x^2+64*x*(u+v)+12*(u^2+v^2)
      <= 120*x^2+44*(u^2+v^2) := by
  have h1 := sq_nonneg (x-u)
  have h2 := sq_nonneg (x-v)
  grind

theorem first_bound_from_curvature (x u v b : Rat)
    (hb : x^2+(u^2+v^2)/16384 <= b) :
    (8*x+4*(u+v))^2 <= 786432*b := by
  have h := first_derivative_budget x u v
  have hx := sq_nonneg x
  grind

theorem second_bound_from_curvature (x u v b : Rat)
    (hb : x^2+(u^2+v^2)/16384 <= b) :
    120*x^2+44*(u^2+v^2) <= 720896*b := by
  have hx := sq_nonneg x
  grind

theorem penalty_constants (b x a c : Rat)
    (hx : x^2 <= b) (ha : a <= 786432*b) (hc : c <= 720896*b) :
    5*x^2+29*a <= 22806533*b ∧
    4*x^2+4*a+18*c <= 16121860*b := by grind

theorem young_cross (a b : Rat) : 8*a*b <= a^2/2+32*b^2 := by
  have h := sq_nonneg (a-8*b)
  grind

theorem product_curvature (b p q q'' cross p'' : Rat)
    (hb : 0<=b) (hq : 0<=q) (hq1 : q<=1)
    (hp : -(16121860:Rat)*b <= p'')
    (hc : -(p*q'')/2-32*22806533*b <= cross) :
    (b/2)+(p*q'')/4294967296 <=
      b+(p''*q+cross+p*q'')/2147483648 := by
  have h1 := Rat.mul_nonneg (show 0 <= p''+16121860*b by grind) hq
  have h2 := Rat.mul_nonneg hb (show 0<=1-q by grind)
  grind

theorem compression_budget (d k h : Rat)
    (hd : 0<=d) (hh : k/2-1176*d <= h) :
    d/2+k/32768 <= d+h/16384 := by grind

theorem compression_observable (d k b : Rat)
    (hd : 0<=d) (hk : 0<=k) (hb : d/2+k/32768 <= b) :
    92*d+10*k <= 400000*b := by grind

theorem compression_score (b b' p p' q q' : Rat)
    (hb : b'<=b) (hp : -(7200024:Rat)*(b-b')<=p-p')
    (hq0 : 0<=q') (hq1 : q'<=1) :
    (b-b')/2+p*(q-q')/2147483648 <=
      (b+p*q/2147483648)-(b'+p'*q'/2147483648) := by
  have h1 := Rat.mul_nonneg (show 0<=p-p'+7200024*(b-b') by grind) hq0
  have h2 := Rat.mul_nonneg (show 0<=b-b' by grind) (show 0<=1-q' by grind)
  grind

theorem scaled_constants :
    (1:Rat)/4*(1/8-1/16)^2=1/1024 ∧
    (1:Rat)/4*(1/8)+(3/4)*(1/16)=5/64 ∧
    ((1:Rat)/16)^4/4^4=1/16777216 ∧
    (16121860:Rat)+32*22806533=745930916 ∧
    (745930916:Rat)/2147483648<1/2 ∧
    (7200024:Rat)/2147483648<1/2 := by decide +kernel

#print axioms curvature_budget
#print axioms first_derivative_budget
#print axioms second_derivative_budget
#print axioms first_bound_from_curvature
#print axioms second_bound_from_curvature
#print axioms penalty_constants
#print axioms young_cross
#print axioms product_curvature
#print axioms compression_budget
#print axioms compression_observable
#print axioms compression_score
#print axioms scaled_constants
end ConvexFinitePlateau1
