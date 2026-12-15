import Lean
open Lean
open Lean.Grind

namespace OddOverlapExactTrace29

def v (p : Rat) : Rat := p*(1-p)

private theorem sq_nonneg (x : Rat) : 0 <= x*x := by
  rcases (show Or (0 <= x) (0 <= -x) by grind) with h | h
  . exact Rat.mul_nonneg h h
  . have hh := Rat.mul_nonneg h h
    grind

theorem two_value_variance (s A B : Rat) :
    s*A*A+(1-s)*B*B-(s*A+(1-s)*B)*(s*A+(1-s)*B)
      = v s*(A-B)*(A-B) := by
  unfold v
  grind

theorem independent_variance (s t b x y ell : Rat) :
    (1-s)*(1-t)*(b-ell)*(b-ell)
      +s*(1-t)*(b+x-ell)*(b+x-ell)
      +(1-s)*t*(b+y-ell)*(b+y-ell)
      +s*t*(b+x+y-ell)*(b+x+y-ell)
    = x*x*v s+y*y*v t+(b+x*s+y*t-ell)*(b+x*s+y*t-ell) := by
  unfold v
  grind

theorem total_variance (p s t : Rat) :
    v (p*s+(1-p)*t)=p*v s+(1-p)*v t+p*(1-p)*(s-t)*(s-t) := by
  unfold v
  grind

theorem variance_range (p : Rat) (h0 : 0 <= p) (h1 : p <= 1) :
    And (0 <= v p) (4*v p <= 1) := by
  unfold v
  have h := Rat.mul_nonneg h0 (show 0 <= 1-p by grind)
  have hs := sq_nonneg (2*p-1)
  grind

theorem nonsep_ge_variance (p q : Rat)
    (hp0 : 0 <= p) (hp1 : p <= 1) (hq0 : 0 <= q) (hq1 : q <= 1) :
    v p <= p*q+(1-p)*(1-q) := by
  unfold v
  rcases (show Or (2*p <= 1) (1 <= 2*p) by grind) with h | h
  . have h2 := Rat.mul_nonneg (show 0 <= 1-2*p by grind) (show 0 <= 1-q by grind)
    have h3 := sq_nonneg p
    grind
  . have h2 := Rat.mul_nonneg (show 0 <= 2*p-1 by grind) hq0
    have h3 := sq_nonneg (1-p)
    grind

theorem conditioning_loss (p q s t : Rat)
    (hp0 : 0 <= p) (hp1 : p <= 1) (hq0 : 0 <= q) (hq1 : q <= 1)
    (hs0 : 0 <= s) (hs1 : s <= 1) (ht0 : 0 <= t) (ht1 : t <= 1) :
    4*(v (p*s+(1-p)*t)-(p*(1-q)*v s+(1-p)*q*v t))
      <= 5*(p*q+(1-p)*(1-q)) := by
  have hv := total_variance p s t
  have hvs := (variance_range s hs0 hs1).2
  have hvt := (variance_range t ht0 ht1).2
  have hpp := (variance_range p hp0 hp1).1
  have hn := nonsep_ge_variance p q hp0 hp1 hq0 hq1
  have hpq := Rat.mul_nonneg hp0 hq0
  have hpcqc := Rat.mul_nonneg (show 0 <= 1-p by grind) (show 0 <= 1-q by grind)
  have hA := Rat.mul_nonneg hpq (show 0 <= 1-4*v s by grind)
  have hB := Rat.mul_nonneg hpcqc (show 0 <= 1-4*v t by grind)
  have hC := Rat.mul_nonneg (show 0 <= 1-(s-t) by grind) (show 0 <= 1+(s-t) by grind)
  have hD := Rat.mul_nonneg hpp (show 0 <= 1-(s-t)*(s-t) by grind)
  unfold v at hpp hn hD
  grind

theorem nonsep_three_margin (x g : Rat) (hx : 1 < x) (hx' : 2*x < 3)
    (hg : g=2*(x-1)*(x-1)) : 3*g < 2*x*(x-1) := by
  have h := Rat.mul_pos (show 0 < x-1 by grind) (show 0 < 3-2*x by grind)
  grind

theorem separated_capacity (c n g w : Rat)
    (hc : n <= c) (hg0 : 0 <= g) (hg1 : g <= 1)
    (hw0 : 0 <= w) (hw1 : w <= 1) :
    c*g*w <= n*g*w+2*(c-n) := by
  have h0 := Rat.mul_nonneg hg0 (show 0 <= 1-w by grind)
  have h1 := Rat.mul_nonneg (show 0 <= c-n by grind) (show 0 <= 2-g*w by grind)
  grind

theorem separated_right (c m g s : Rat)
    (hc : m <= c) (hg0 : 0 <= g) (hg1 : g <= 1)
    (hs0 : 0 <= s) (hs1 : s <= 1) :
    c*g*v s <= m*g*v s+2*(1-s)*(c-m) := by
  unfold v
  have h0 := Rat.mul_nonneg hg0 (show 0 <= 1-s by grind)
  have h1 := Rat.mul_nonneg (show 0 <= 1-s by grind) (show 0 <= c-m by grind)
  have h2 := Rat.mul_nonneg h1 (show 0 <= 2-g*s by grind)
  grind

theorem paid_variance (c g G N vp vq sp sq : Rat)
    (hc : 0 <= c) (hg : 0 <= g) (hG : g <= G) (hN : 0 <= N)
    (hp : 4*(vp-sp) <= 5*N) (hq : 4*(vq-sq) <= 5*N) :
    c*g*(vp+vq) <= c*g*(sp+sq)+3*c*G*N := by
  have h0 := Rat.mul_nonneg hc hg
  have h1 := Rat.mul_nonneg h0 (show 0 <= 10*N-4*(vp+vq-sp-sq) by grind)
  have h2 := Rat.mul_nonneg hc hN
  have h3 := Rat.mul_nonneg h2 (show 0 <= G-g by grind)
  have h4 := Rat.mul_nonneg h2 hg
  grind

theorem cross_probability (s t : Rat) :
    v s+v t <= s*(1-t)+(1-s)*t := by
  unfold v
  have h := sq_nonneg (s-t)
  grind

theorem harmonic_row (A B x y z : Rat)
    (hx : 0 <= x) (hy : 0 <= y) (hA : z <= A*x) (hB : z <= B*y) :
    z*(x+y) <= (A+B)*x*y := by
  have h1 := Rat.mul_nonneg hx (show 0 <= B*y-z by grind)
  have h2 := Rat.mul_nonneg hy (show 0 <= A*x-z by grind)
  grind

theorem harmonic_monotone (x y X Y : Rat)
    (hx : 0 <= x) (hy : 0 <= y) (hX : x <= X) (hY : y <= Y) :
    x*y*(X+Y) <= X*Y*(x+y) := by
  have h1 := Rat.mul_nonneg hx (show 0 <= X by grind)
  have h2 := Rat.mul_nonneg hy (show 0 <= Y by grind)
  have h3 := Rat.mul_nonneg h1 (show 0 <= Y-y by grind)
  have h4 := Rat.mul_nonneg h2 (show 0 <= X-x by grind)
  grind

theorem harmonic_superadditive_identity (a b c d : Rat) :
    (a+b)*(c+d)*(a+c)*(b+d)
       -(a+b+c+d)*(a*b*(c+d)+c*d*(a+b))
    = (a*d-b*c)*(a*d-b*c) := by
  grind

#print axioms two_value_variance
#print axioms independent_variance
#print axioms total_variance
#print axioms variance_range
#print axioms nonsep_ge_variance
#print axioms conditioning_loss
#print axioms nonsep_three_margin
#print axioms separated_capacity
#print axioms separated_right
#print axioms paid_variance
#print axioms cross_probability
#print axioms harmonic_row
#print axioms harmonic_monotone
#print axioms harmonic_superadditive_identity

end OddOverlapExactTrace29
