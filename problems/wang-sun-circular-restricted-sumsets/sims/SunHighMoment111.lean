import Std
open Lean.Grind
set_option warningAsError true
namespace SunHighMoment111

variable {F : Type} [CommRing F]

def cubic (a b c d x : F) : F := a + b*x + c*x*x + d*x*x*x

def pairTrace (z x y a b c d : F) : F :=
    (x*z*y*z-y*(y-1)*z)*a + (y-x*z)*c +
    (x*(x-1)*z*y*z-x*y*(y-1)*z)*b + (x*y-x*(x-1)*z)*d

theorem pair_trace_cubic (z s x a b c d : F) :
    pairTrace z x (s-x) a b c d =
      cubic ((-s*s*z+s*z)*a+s*c)
        ((s*z*z+2*s*z-z)*a-(z+1)*c+(-s*s*z-s*z*z+s*z)*b+(s+z)*d)
        (-(z*z+z)*a+(s*z*z+2*s*z+z*z-z)*b-(z+1)*d)
        (-(z*z+z)*b) x := by
  simp [pairTrace, cubic]; grind

theorem fourth_diff_cubic (a b c d x : F) :
    cubic a b c d (x+4) - 4*cubic a b c d (x+3) +
      6*cubic a b c d (x+2) - 4*cubic a b c d (x+1) + cubic a b c d x = 0 := by
  simp [cubic]; grind

theorem diff_step_p0 (t r s a x : F) :
    (t+r-x)*a - (t-x-s)*a = (r+s)*a := by grind

theorem diff_step_p1 (t r s a b x : F) :
    (t+r-x)*(a+b*(x+1)) - (t-x-s)*(a+b*x) =
    ((r+s)*a+(t+r)*b)+(r+s-1)*b*x := by grind

theorem diff_step_p2 (t r s a b c x : F) :
    (t+r-x)*(a+b*(x+1)+c*(x+1)*(x+1)) - (t-x-s)*(a+b*x+c*x*x) =
    ((r+s)*a+(t+r)*(b+c))+((r+s-1)*b+(2*(t+r)-1)*c)*x+
      (r+s-2)*c*x*x := by grind

theorem diff_step_p3 (t r s a b c d x : F) :
    (t+r-x)*cubic a b c d (x+1) - (t-x-s)*cubic a b c d x =
    cubic ((r+s)*a+(t+r)*(b+c+d))
      ((r+s-1)*b+(2*(t+r)-1)*c+(3*(t+r)-1)*d)
      ((r+s-2)*c+(3*(t+r)-3)*d) ((r+s-3)*d) x := by
  simp [cubic]; grind

theorem diff_step_q0 (t r s a x : F) :
    (t-r+x+1)*a-(t+x+s+1)*a = -(r+s)*a := by grind

theorem diff_step_q1 (t r s a b x : F) :
    (t-r+x+1)*(a+b*(x+1))-(t+x+s+1)*(a+b*x) =
      (-(r+s)*a+(t-r+1)*b)+(1-r-s)*b*x := by grind

theorem diff_step_q2 (t r s a b c x : F) :
    (t-r+x+1)*(a+b*(x+1)+c*(x+1)*(x+1))-(t+x+s+1)*(a+b*x+c*x*x) =
      (-(r+s)*a+(t-r+1)*(b+c))+((1-r-s)*b+(2*(t-r+1)+1)*c)*x+
      (2-r-s)*c*x*x := by grind

theorem diff_step_q3 (t r s a b c d x : F) :
    (t-r+x+1)*cubic a b c d (x+1) - (t+x+s+1)*cubic a b c d x =
    cubic (-(r+s)*a+(t-r+1)*(b+c+d))
      ((1-r-s)*b+(2*(t-r+1)+1)*c+(3*(t-r+1)+1)*d)
      ((2-r-s)*c+(3*(t-r+1)+3)*d) ((3-r-s)*d) x := by
  simp [cubic]; grind

theorem eliminating_quadratics (t r x : F) :
    (t+r-x)*(t+x+5) = -x*x+(r-5)*x+(t+r)*(t+5) ∧
    (t-x-4)*(t-r+x+1) = -x*x+(r-5)*x+(t-4)*(t-r+1) := by
  constructor <;> grind

theorem cross_eliminate (X Y X' Y' alpha beta gamma delta p q p' q' : F)
    (hx : alpha*X' = beta*X) (hy : gamma*Y' = delta*Y)
    (h0 : X*p+Y*q=0) (h1 : X'*p'+Y'*q'=0) :
    X*Y*(beta*gamma*p'*q-alpha*delta*p*q')=0 := by grind

theorem annihilator_shape {K : Type} [Field K] (z s a b c d : K)
    (hz : z ≠ 0) (hz1 : z+1 ≠ 0) (hs : s ≠ 0)
    (h3 : -(z*z+z)*b=0)
    (h2 : -(z*z+z)*a+(s*z*z+2*s*z+z*z-z)*b-(z+1)*d=0)
    (h0 : (-s*s*z+s*z)*a+s*c=0) :
    b=0 ∧ c=z*(s-1)*a ∧ d= -z*a := by
  have hzz : z*z+z ≠ 0 := by grind
  have hb : b=0 := by grind
  have hd : d= -z*a := by grind
  have hc : c=z*(s-1)*a := by grind
  exact ⟨hb,hc,hd⟩

theorem adjacent_annihilators_impossible {K : Type} [Field K] (z u v : K)
    (hz1 : z ≠ 1) (hzn : z+1 ≠ 0) (hu : u ≠ 0)
    (htrace : u-z*u=v-z*v) (hentry : -u=z*v) : False := by grind

theorem high_r_threshold (t r q : Nat) (ht : 11 ≤ t) (hr : 11 ≤ r)
    (hrt : r ≤ t+1) (hq : 4*(t-1) < q)
    (hcases : r ≤ t ∨ 13 ≤ r) :
    7 ≤ r+4 ∧ 7 ≤ 2*t-r-3 ∧ 2*t+r+5 < q ∧
      (r≤t → 7≤r-4) ∧ (r=t+1 → 7≤r-6) := by omega

def det3 (a b c d e f g h i : F) : F := a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

theorem translated_minor_012 (t z s : F) :
  det3 (s*(t*t*z*z-t*(t-1)*z)) (t*(1-z)) (s*t*t*(t-1)*z*(z-1))
    (s*t*t*z*z-t*(t-1)*z) (t*(1-s*z)) (t*t*(t-1)*z*(s*z-1))
    (s*(t*t*z*z-t*(t-1)*z)) (s*t*(1-z)) (t*t*(t-1)*z*(z-1)) =
  t*t*t*t*z*z*(s-1)*(s-1)*(t-1)*(z-1)*
    (s*t*z*z-s*t*z+2*s*z-t*z+t+z-1) := by
  simp [det3]; grind

theorem translated_minor_013 (t z s : F) :
  det3 (s*(t*t*z*z-t*(t-1)*z)) (t*(1-z)) (t*t-t*(t-1)*z)
    (s*t*t*z*z-t*(t-1)*z) (t*(1-s*z)) (t*t-s*t*(t-1)*z)
    (s*(t*t*z*z-t*(t-1)*z)) (s*t*(1-z)) (t*t-t*(t-1)*z) =
  -t*t*t*z*(s-1)*(s-1)*(t-1)*(z-1)*
    (s*t*z*z-s*t*z+s*z-t*z+t+z) := by
  simp [det3]; grind

theorem translated_minors_nonzero {K : Type} [Field K] (t z s : K)
    (ht : t ≠ 0) (ht1 : t-1 ≠ 0) (hz : z ≠ 0) (hz1 : z-1 ≠ 0)
    (hs : s-1 ≠ 0) (hsz : s*z ≠ 1) :
    ¬ ((t*t*t*t*z*z*(s-1)*(s-1)*(t-1)*(z-1)*
       (s*t*z*z-s*t*z+2*s*z-t*z+t+z-1)=0) ∧
       (-t*t*t*z*(s-1)*(s-1)*(t-1)*(z-1)*
       (s*t*z*z-s*t*z+s*z-t*z+t+z)=0)) := by
  intro h
  have cancel (a b : K) (ha : a ≠ 0) (hab : a*b = 0) : b = 0 := by grind
  have nz (a b : K) (ha : a ≠ 0) (hb : b ≠ 0) : a*b ≠ 0 := by grind
  have ht2 := nz t t ht ht
  have ht3 := nz (t*t) t ht2 ht
  have ht4 := nz (t*t*t) t ht3 ht
  have hz2 := nz z z hz hz
  have hsa := nz (s-1) (s-1) hs hs
  have hneg : -t ≠ 0 := by grind
  have hA := nz (t*t*t*t) (z*z) ht4 hz2
  have hB := nz (-t) t hneg ht
  have hB := nz (-t*t) t hB ht
  have hB := nz (-t*t*t) z hB hz
  have hA := nz (t*t*t*t*(z*z)) (s-1) hA hs
  have hA := nz (t*t*t*t*(z*z)*(s-1)) (s-1) hA hs
  have hA := nz (t*t*t*t*(z*z)*(s-1)*(s-1)) (t-1) hA ht1
  have hA := nz (t*t*t*t*(z*z)*(s-1)*(s-1)*(t-1)) (z-1) hA hz1
  have hB := nz (-t*t*t*z) (s-1) hB hs
  have hB := nz (-t*t*t*z*(s-1)) (s-1) hB hs
  have hB := nz (-t*t*t*z*(s-1)*(s-1)) (t-1) hB ht1
  have hB := nz (-t*t*t*z*(s-1)*(s-1)*(t-1)) (z-1) hB hz1
  have hA' : t*t*t*t*z*z*(s-1)*(s-1)*(t-1)*(z-1) ≠ 0 := by
    have he : t*t*t*t*z*z*(s-1)*(s-1)*(t-1)*(z-1) = t*t*t*t*(z*z)*(s-1)*(s-1)*(t-1)*(z-1) := by grind
    rw [he]; exact hA
  have e1 := cancel _ _ hA' h.1
  have e2 := cancel _ _ hB h.2
  clear hA hB hA' h
  have he : (s*t*z*z-s*t*z+2*s*z-t*z+t+z-1) - (s*t*z*z-s*t*z+s*z-t*z+t+z) = s*z-1 := by grind
  rw [e1,e2] at he
  exact hsz (by grind)

theorem pair_wedge_quadratic (t z y : F) :
    ((t+y)*(t-y)-(t+y)*(t+y-1)*z)*t*(1-z) -
      (t*t-t*(t-1)*z)*((t-y)-(t+y)*z) =
      t*y*(t*(z-1)*(z-1)+2*z+y*(z*z-1)) := by grind

theorem high_quadratic_threshold (t r q : Nat) (hr : 9 ≤ r)
    (hrt : r ≤ t+1) (hq : 4*(t-1) < q)
    (hcases : r ≤ t ∨ 11 ≤ r) :
    5 ≤ r+4 ∧ 5 ≤ 2*t-r-3 ∧ 2*t+r+5 < q ∧
      (r≤t → 5≤r-4) ∧ (r=t+1 → 5≤r-6) := by omega

end SunHighMoment111
#print axioms SunHighMoment111.pair_trace_cubic
#print axioms SunHighMoment111.fourth_diff_cubic
#print axioms SunHighMoment111.diff_step_p0
#print axioms SunHighMoment111.diff_step_p1
#print axioms SunHighMoment111.diff_step_p2
#print axioms SunHighMoment111.diff_step_p3
#print axioms SunHighMoment111.diff_step_q0
#print axioms SunHighMoment111.diff_step_q1
#print axioms SunHighMoment111.diff_step_q2
#print axioms SunHighMoment111.diff_step_q3
#print axioms SunHighMoment111.eliminating_quadratics
#print axioms SunHighMoment111.cross_eliminate
#print axioms SunHighMoment111.annihilator_shape
#print axioms SunHighMoment111.adjacent_annihilators_impossible
#print axioms SunHighMoment111.high_r_threshold
#print axioms SunHighMoment111.translated_minor_012
#print axioms SunHighMoment111.translated_minor_013
#print axioms SunHighMoment111.translated_minors_nonzero
#print axioms SunHighMoment111.pair_wedge_quadratic
#print axioms SunHighMoment111.high_quadratic_threshold
