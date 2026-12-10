import Lean

/- Rational scalar identities for the bounded-core reduction. The PSD,
   entropy, graph surgery, Huffman and asymptotic arguments are analytic. -/
namespace NBUnrestrictedCore24

private theorem sq_nonneg (x : Rat) : 0 <= x*x := by
  by_cases h : 0 <= x
  · exact Rat.mul_nonneg h h
  · have hn := Rat.mul_nonneg (show 0 <= -x by grind) (show 0 <= -x by grind)
    grind

def f (x : Rat) := 2*x*(1-x)
def rho (d : Rat) := 1/2-1/d

theorem variance_two (p a b : Rat) (h0 : 0 <= p) (h1 : p <= 1) :
    p*a*a+(1-p)*b*b-(p*a+(1-p)*b)^2 >= 0 := by
  have h := Rat.mul_nonneg (Rat.mul_nonneg h0 (show 0 <= 1-p by grind)) (sq_nonneg (a-b))
  grind

theorem variance_identity (p a b : Rat) :
    p*a*a+(1-p)*b*b-(p*a+(1-p)*b)^2=p*(1-p)*(a-b)^2 := by grind

theorem transfer_lower (m a c : Rat) (hm : 8 <= m) (ha : 0 <= a)
    (_hc : 0 <= c) (hca : 2*c <= a) (ham : 2*a+2 <= m) :
    a*m <= 16*(a-c)*(m-a-c-2) := by
  have h1 : a/2 <= a-c := by grind
  have h2 : m/8 <= m-a-c-2 := by grind
  have h3 := Rat.mul_nonneg (show 0 <= a-c-a/2 by grind) (show 0 <= m-a-c-2 by grind)
  have h4 := Rat.mul_nonneg (show 0 <= a/2 by grind) (show 0 <= m-a-c-2-m/8 by grind)
  grind

theorem batch_transfer (q C : Rat) (hq : 0 < q) (h : 16*C+1 < q) :
    16*q*C-q*(q-1) < 0 := by
  have hp := Rat.mul_pos hq (show 0 < q-1-16*C by grind)
  grind

theorem midpoint_pair (m a : Rat) :
    (a+1/2)^2+(m-a+1/2)^2=m*m-2*a*(m-a)+m+1/2 := by grind

theorem cut_lipschitz_identity (x y : Rat) :
    f x-f y=2*(x-y)*(1-x-y) := by grind [f]

theorem cubic_entropy_impurity (t a b : Rat) (ha : 0 <= a) (hb : 0 <= b)
    (ht : t <= 1/2) (hab : a+b=t) :
    2*t-t*t-a*a-b*b >= t := by
  have h1 := Rat.mul_nonneg ha hb
  have h2 := Rat.mul_nonneg (show 0 <= t by grind) (show 0 <= 1-2*t by grind)
  have he : t*t-a*a-b*b=2*a*b := by rw [←hab]; grind
  grind

theorem cubic_entropy_reserve (t h J : Rat) (ht : 0 <= t) (hh : h <= 3/8)
    (hJ : t <= J) : t/4 <= J-2*t*h := by
  have h1 := Rat.mul_nonneg ht (show 0 <= 3/8-h by grind)
  grind

theorem square_gap_leading (k k0 : Rat) :
    2*k*k/3+2*k0*k0/3-4*k*k0/3=2*(k-k0)^2/3 := by grind

theorem binary_square_correction (b r : Rat) :
    2*(b+3*r)-4*r=2*(b+r) := by grind

theorem penalty_baseline (k dsum : Rat) (h : dsum=k-2) :
    5*k/6-dsum/6=2*k/3+1/3 := by grind

theorem balanced_arm_constant : (1:Rat)/3-1-1-4/9+1 = -10/9 := by grind

theorem small_port_star (t : Nat) (h : t=2 ∨ t=3) : (t-2)*(t-3)=0 := by
  rcases h with h | h <;> subst t <;> decide

#print axioms variance_two
#print axioms variance_identity
#print axioms transfer_lower
#print axioms batch_transfer
#print axioms midpoint_pair
#print axioms cut_lipschitz_identity
#print axioms cubic_entropy_impurity
#print axioms cubic_entropy_reserve
#print axioms square_gap_leading
#print axioms binary_square_correction
#print axioms penalty_baseline
#print axioms balanced_arm_constant
#print axioms small_port_star
end NBUnrestrictedCore24
