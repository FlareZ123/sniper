import Lean
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace PentResultant1
-- Abstract cubic/quad elimination over rationals; the same ring identity
-- holds over the reals.  No numerical assumption enters this identity.
def cpoly (d w m : Rat) : Rat := m^3-3*m^2+(4*d-d^2-w)*m-(d^2+w)
def fpoly (d p m : Rat) : Rat := 2*m^3-(2*d+p)*m^2+p
def a (d p : Rat) := 6-2*d-p
def b (d w : Rat) := -2*(4*d-d^2-w)
def c (d w p : Rat) := 2*(d^2+w)+p
def linA (d w p : Rat) := a d p * (a d p*(4*d-d^2-w)-c d w p) - (-3*a d p-b d w)*b d w
def linB (d w p : Rat) := -(a d p)^2*(d^2+w)-(-3*a d p-b d w)*c d w p

theorem quadratic (d w p m : Rat) (hc : cpoly d w m = 0) (hf : fpoly d p m = 0) : a d p*m^2+b d w*m+c d w p=0 := by
  unfold cpoly at hc
  unfold fpoly at hf
  unfold a b c
  grind

theorem linear (d w p m : Rat) (hc : cpoly d w m=0) (hg : a d p*m^2+b d w*m+c d w p=0) : linA d w p*m+linB d w p=0 := by
  have he : a d p*(a d p*cpoly d w m - m*(a d p*m^2+b d w*m+c d w p))-(-3*a d p-b d w)*(a d p*m^2+b d w*m+c d w p)=0 := by rw [hc,hg]; grind
  unfold cpoly at he
  unfold linA linB
  grind

theorem elimination_identity (aa bb cc A B m : Rat) (hg : aa*m^2+bb*m+cc=0) (hl : A*m+B=0) : aa*B^2-bb*A*B+cc*A^2=0 := by
  have hs : B = -(A*m) := by grind
  rw [hs]
  have h := congrArg (fun t : Rat => A^2*t) hg
  grind

def res (d w p : Rat) : Rat :=
  4*p^3*((1-d)^2+w) + p^2*(w^2+2*w*d^2+16*w*d-30*w+d^4+16*d^3-62*d^2+72*d-27) + p*((4*d-24)*w^2+(8*d^3-32*d^2+36*d)*w+4*d^3*(1-d)^2)-4*w*(w+d^2)^2

theorem factorization (d w p : Rat) : a d p*(linB d w p)^2-b d w*(linA d w p)*(linB d w p)+c d w p*(linA d w p)^2 = -2*(d+1)*(a d p)^2*res d w p := by
  unfold linA linB a b c res
  grind

theorem resultant_zero (d w p m : Rat) (hd : d+1 ≠ 0) (ha : a d p ≠ 0) (hc : cpoly d w m=0) (hf : fpoly d p m=0) : res d w p=0 := by
  have hq := quadratic d w p m hc hf
  have hl := linear d w p m hc hq
  have hr := elimination_identity (a d p) (b d w) (c d w p) (linA d w p) (linB d w p) m hq hl
  rw [factorization] at hr
  grind

def normalized (d B A : Rat) : Rat :=
  4*A^3*d^3*((1-d)^2+B*d^2)+A^2*((B+1)^2*d^4+(16*d-30)*B*d^2+16*d^3-62*d^2+72*d-27)+A*((4*d-24)*B^2*d+(8*d^2-32*d+36)*B+4*(1-d)^2)-4*B*(1+B)^2

theorem scaling (d B A : Rat) : res d (B*d^2) (A*d^3) = d^6*normalized d B A := by
  unfold res normalized
  grind

-- A second exact obstruction: skew^2 is bounded by the stationary cubic.
theorem skew_bound (d B r : Rat) (hd : 0<d) (hB : 0<=B) (hr : 0<r) (hr1 : r<1)
    (h : 1+B-4*r+3*r^2+d*r*(1+B-r^2)=0) : B < 1/3 := by
  have hp : 0 < (1-r)*(1+r) := Rat.mul_pos (by grind) (by grind)
  have hpos : 0 < 1+B-r^2 := by grind
  have hterm : 0 < d*r*(1+B-r^2) := Rat.mul_pos (Rat.mul_pos hd hr) hpos
  have hs : 0<= (3*r-2)^2 := by
    by_cases h0 : 0 <= 3*r-2
    · have h1 := Rat.mul_nonneg h0 h0
      grind
    · have h1 : 0 <= -(3*r-2) := by grind
      have h2 := Rat.mul_nonneg h1 h1
      grind
  grind

-- Direct use of the normalized stationary equations, including the
-- nondegeneracy needed to divide by a^2, (d+1), and d^6.
theorem normalized_zero (d B A r : Rat) (hd : 0<d) (hd1 : d<1)
    (hp : A*d^3 < 1)
    (hq : 1+B-4*r+3*r^2+d*r*(1+B-r^2)=0)
    (hf : A*(1-d^2*r^2)=2*r^2*(1-r)) : normalized d B A=0 := by
  have hc : cpoly d (B*d^2) (d*r)=0 := by unfold cpoly; grind
  have hff : fpoly d (A*d^3) (d*r)=0 := by unfold fpoly; grind
  have ha : a d (A*d^3) ≠ 0 := by unfold a; grind
  have hr := resultant_zero d (B*d^2) (A*d^3) (d*r) (by grind) ha hc hff
  rw [scaling] at hr
  have hn : d^6 ≠ 0 := by
    have ht := Rat.pow_pos (n := 6) hd
    grind
  grind

theorem global_product_bound (d A r : Rat) (hd : 0<d) (_hd1 : d<1)
    (hA : 0<=A) (hr : 0<r) (hr1 : r<1)
    (hf : A*(1-d^2*r^2)=2*r^2*(1-r)) : A*(1-d^2)<=8/27 := by
  have h0 := Rat.mul_nonneg (by grind : 0 <= 1-r) (by grind : 0 <= 1+r)
  have h1 : 0 <= 1-r^2 := by grind
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg (Rat.le_of_lt hd) (Rat.le_of_lt hd)) h1
  have h3 := Rat.mul_nonneg hA h2
  have hsq : 0 <= (3*r-2)^2 := by
    by_cases h : 0 <= 3*r-2
    · have h4 := Rat.mul_nonneg h h
      grind
    · have h4 : 0 <= -(3*r-2) := by grind
      have h5 := Rat.mul_nonneg h4 h4
      grind
  have h4 := Rat.mul_nonneg hsq (by grind : 0<=3*r+1)
  grind

-- A negative value of a convex stationary cubic lies to the right of
-- the stable root.  This exact factorization avoids calculus.
def qpoly (d B x : Rat) := 1+B-4*x+3*x^2+d*x*(1+B-x^2)
def qderiv (d B x : Rat) := -4+6*x+d*(1+B-3*x^2)
theorem stable_root_upper (d B r t : Rat) (hd : 0<d) (hd1 : d<1)
    (_hr : 0<=r) (hr1 : r<=1) (_ht : 0<=t) (_ht1 : t<=1)
    (hq : qpoly d B r=0) (hder : qderiv d B r<0) (hqt : qpoly d B t<0) : r<t := by
  by_cases hn : r<t
  · exact hn
  · exfalso
    have htr : t<=r := by grind
    have hid : qpoly d B t = qpoly d B r+(t-r)*qderiv d B r+(t-r)^2*(3-d*(t+2*r)) := by unfold qpoly qderiv; grind
    have h1 : 0<= (r-t)*(-qderiv d B r) := Rat.mul_nonneg (by grind) (by grind)
    have h2 : 0<= (r-t)^2 := by
      have h3 := Rat.mul_nonneg (by grind : 0<=r-t) (by grind : 0<=r-t)
      grind
    have h3 := Rat.mul_nonneg (by grind : 0<=d) (by grind : 0<=3-t-2*r)
    have h4 := Rat.mul_nonneg (by grind : 0<=1-d) (by grind : (0 : Rat)<=3)
    have h5 : 0<=3-d*(t+2*r) := by grind
    have h6 := Rat.mul_nonneg h2 h5
    grind

theorem bounded_product (d A r t : Rat) (hd : 0<d) (hA : 0<=A)
    (hr : 0<=r) (hrt : r<=t) (ht : t<=2/3)
    (hf : A*(1-d^2*r^2)=2*r^2*(1-r)) : A*(1-d^2*t^2)<=2*t^2*(1-t) := by
  have ht0 : 0<=t := by grind
  have h1 := Rat.mul_nonneg (by grind : 0<=t-r) (by grind : 0<=t+r)
  have h2 : 0<=t^2-r^2 := by grind
  have hd2 := Rat.mul_nonneg (by grind : 0<=d) (by grind : 0<=d)
  have h3 := Rat.mul_nonneg hA (Rat.mul_nonneg (by grind : 0<=d^2) h2)
  have h4 := Rat.mul_nonneg (by grind : 0<=t-r) (by grind : 0<=t+2*r)
  have h5 := Rat.mul_nonneg (by grind : 0<=2-3*t) (by grind : 0<=t+r)
  have h6 : 0<=t+r-t^2-t*r-r^2 := by grind
  have h7 := Rat.mul_nonneg (by grind : 0<=t-r) h6
  grind

#print axioms quadratic
#print axioms linear
#print axioms elimination_identity
#print axioms factorization
#print axioms resultant_zero
#print axioms scaling
#print axioms skew_bound
#print axioms normalized_zero
#print axioms global_product_bound
#print axioms stable_root_upper
#print axioms bounded_product
end PentResultant1
