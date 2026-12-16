import Std
namespace NBRefinement85

-- All declarations below are exact rational scalar/finite sum lemmas.
-- The graph/electrical interpretation is proved in the manuscript.
set_option maxHeartbeats 1500000
set_option linter.unusedVariables false

-- Exact balance penalty in the two-star Foster loss.
theorem balance_identity (s t f g loss : Rat)
    (hf : f*(1+s)=s*s) (hg : g*(1+t)=t*t)
    (hl : loss*(1-s*t)=s*t*(2-s-t)) :
    (f+g-loss)*((1+s)*(1+t)*(1-s*t))=(s-t)*(s-t) := by
  calc
    (f+g-loss)*((1+s)*(1+t)*(1-s*t)) =
      (f*(1+s))*(1+t)*(1-s*t) +
      (g*(1+t))*(1+s)*(1-s*t) -
      (loss*(1-s*t))*(1+s)*(1+t) := by grind
    _ = (s-t)*(s-t) := by rw [hf,hg,hl]; grind

-- A second exact identity yields the pointwise improved loss cap.
theorem balance_harmonic (s t : Rat) :
    (s+t)*(s+t)*(1-s*t)-s*t*(2-s-t)*(2+s+t)=(s-t)*(s-t) := by grind

theorem loss_cap (s t a loss cap : Rat)
    (hs : 0 <= s) (ht : 0 <= t) (ha : 0 <= a) (ha1 : a < 1)
    (hsa : s <= a) (hta : t <= a)
    (hl : loss*(1-s*t)=s*t*(2-s-t))
    (hc : cap*(1+a)=a) : loss <= cap*(s+t) := by
  have hst := Rat.mul_le_mul_of_nonneg_right (by grind : s <= 1) ht
  have hst1 : s*t < 1 := by grind
  have hp : 0 < 1-s*t := by grind
  have hq : 0 < 2+s+t := by grind
  have hr : 0 < 1+a := by grind
  have he := balance_harmonic s t
  have hA : loss*(2+s+t) <= (s+t)*(s+t) := by
    apply Rat.le_of_mul_le_mul_right (c := 1-s*t) _ hp
    have hx : (loss*(2+s+t))*(1-s*t) = s*t*(2-s-t)*(2+s+t) := by grind
    have hy : 0 <= (s-t)*(s-t) := by
      by_cases h : s-t >= 0
      · exact Rat.mul_nonneg h h
      · have hk := Rat.mul_nonneg (by grind : 0 <= t-s) (by grind : 0 <= t-s)
        grind
    grind
  have hB : (s+t)*(1+a) <= a*(2+s+t) := by grind
  have hC := Rat.mul_le_mul_of_nonneg_right hB (by grind : 0 <= s+t)
  have hD : (s+t)*(s+t) <= (cap*(s+t))*(2+s+t) := by
    apply Rat.le_of_mul_le_mul_right (c := 1+a) _ hr
    have hh : (cap*(s+t))*(2+s+t)*(1+a) = a*(2+s+t)*(s+t) := by grind
    grind
  exact Rat.le_of_mul_le_mul_right (Rat.le_trans hA hD) hq

-- Exact second-order expansion of s^2/(1+s), with denominators cleared.
theorem taylor_identity (s x f g deriv : Rat)
    (hf : f*(1+s)=s*s) (hg : g*(1+x)=x*x)
    (hd : deriv*(1+x)*(1+x)=x*(2+x)) :
    (f-g-deriv*(s-x))*((1+s)*(1+x)*(1+x))=(s-x)*(s-x) := by
  calc
    (f-g-deriv*(s-x))*((1+s)*(1+x)*(1+x)) =
      (f*(1+s))*(1+x)*(1+x) - (g*(1+x))*(1+s)*(1+x) -
      (deriv*(1+x)*(1+x))*(s-x)*(1+s) := by grind
    _ = (s-x)*(s-x) := by rw [hf,hg,hd]; grind

-- Sharp coefficient-of-variation inequality for a bounded positive range.
theorem bounded_variance (m M mu V : Rat)
    (hm : 0 < m) (hM : m <= M) (hV : V <= (M-mu)*(mu-m)) :
    4*m*M*V <= (M-m)*(M-m)*mu*mu := by
  have hpos : 0 <= 4*m*M := by
    have h := Rat.mul_nonneg (by grind : 0 <= 4*m) (by grind : 0 <= M)
    grind
  have h0 := Rat.mul_le_mul_of_nonneg_left hV hpos
  have h1 : 0 <= ((M+m)*mu-2*m*M)*((M+m)*mu-2*m*M) := by
    by_cases h : (M+m)*mu-2*m*M >= 0
    · exact Rat.mul_nonneg h h
    · have hp : 0 <= 2*m*M-(M+m)*mu := by grind
      have hh := Rat.mul_nonneg hp hp
      grind
  have h2 : (M-m)*(M-m)*mu*mu-4*m*M*((M-mu)*(mu-m)) =
      ((M+m)*mu-2*m*M)*((M+m)*mu-2*m*M) := by grind
  grind

theorem variance_ratio_monotone (r k : Rat) (hr : 1 <= r) (hk : r <= k) :
    (r-1)*(r-1)*k <= (k-1)*(k-1)*r := by
  have h1 : 0 <= k-r := by grind
  have h2 : 1 <= k*r := by
    have h := Rat.mul_le_mul_of_nonneg_right hk (by grind : 0 <= r)
    have h' := Rat.mul_le_mul_of_nonneg_right hr (by grind : 0 <= r)
    grind
  have h3 := Rat.mul_nonneg h1 (by grind : 0 <= k*r-1)
  have h4 : (k-1)*(k-1)*r-(r-1)*(r-1)*k=(k-r)*(k*r-1) := by grind
  grind

-- The two-star baseline spike, specialized to resistances 1-x-y.
theorem spike_local (x y z s t b : Rat)
    (hx : 0 <= x) (hy : 0 <= y) (hz : 0 <= z)
    (hxz : x <= z) (hyz : y <= z) (hz3 : 3*z <= 1)
    (hs : 0 <= s) (hs1 : s < 1) (ht : 0 <= t) (ht1 : t < 1)
    (hT : t*(1-x) <= y)
    (hS : (1-s)*x*(1-x-z) <= s*(1-x)*(1-x-y))
    (hb : b*(1-s*t)=t*(1-s)) :
    b*(1-x-x*z) <= y*(1-x) := by
  have hp : 0 < 1-s*t := by
    have h := Rat.mul_le_mul_of_nonneg_right (by grind : s <= 1) ht
    grind
  have hA : 0 <= 1-x := by grind
  have hbracket : (1-x-x*z)*(1-s)+y*(1-x)*s <= (1-x)*(1-x) := by
    have he : (1-x)*(1-x)-((1-x-x*z)*(1-s)+y*(1-x)*s) =
        s*(1-x)*(1-x-y)-(1-s)*x*(1-x-z) := by grind
    grind
  have hm := Rat.mul_le_mul_of_nonneg_left hbracket ht
  have hn := Rat.mul_le_mul_of_nonneg_right hT hA
  have hgoal : (b*(1-x-x*z))*(1-s*t) <= (y*(1-x))*(1-s*t) := by
    have he : (b*(1-x-x*z))*(1-s*t)=t*(1-s)*(1-x-x*z) := by grind
    grind
  exact Rat.le_of_mul_le_mul_right hgoal hp

theorem spike_uniform (x y z b beta : Rat)
    (hx : 0 <= x) (hy : 0 <= y) (hz : 0 <= z) (hxz : x <= z) (hyz : y <= z)
    (hz3 : 3*z <= 1) (hb : b*(1-x-x*z) <= y*(1-x))
    (hbeta : beta*(1-z-z*z)=z*(1-z)) : b <= beta := by
  have h1 : 0 <= z*z := Rat.mul_nonneg hz hz
  have h2 := Rat.mul_le_mul_of_nonneg_right (by grind : z <= 1) hz
  have hp : 0 < 1-z-z*z := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_right hxz hz
  have h4 : 0 < 1-x-x*z := by grind
  have h5 := Rat.mul_le_mul_of_nonneg_right hyz (by grind : 0 <= 1-x)
  have h6 : (1-x)*(1-z-z*z) <= (1-z)*(1-x-x*z) := by
    have he : (1-z)*(1-x-x*z)-(1-x)*(1-z-z*z)=z*(z-x) := by grind
    have hh := Rat.mul_nonneg hz (by grind : 0 <= z-x)
    grind
  have h7 := Rat.mul_le_mul_of_nonneg_right (Rat.le_trans hb h5) (by grind : 0 <= 1-z-z*z)
  have h8 := Rat.mul_le_mul_of_nonneg_left h6 hz
  have h9 : (b*(1-x-x*z))*(1-z-z*z) <= (beta*(1-x-x*z))*(1-z-z*z) := by
    have he : (beta*(1-x-x*z))*(1-z-z*z)=z*(1-z)*(1-x-x*z) := by grind
    grind
  exact Rat.le_of_mul_le_mul_right (Rat.le_of_mul_le_mul_right h9 hp) h4

-- The regular residual improvement is monotone in the charged excess S.
theorem regular_charge_monotone (B b n d S F hS hF : Rat)
    (hB : 0 <= B) (hb : 0 <= b) (hn : 0 < n) (hd : 3 <= d)
    (h0 : 0 <= S) (hSF : S <= F) (hFn : F <= n*B)
    (hSdef : hS*(d-1)*n=B*(1+2*b)*S*(d-1)*n-S*S)
    (hFdef : hF*(d-1)*n=B*(1+2*b)*F*(d-1)*n-F*F) : hS <= hF := by
  have hp : 0 < (d-1)*n := Rat.mul_pos (by grind) hn
  have hA : 0 <= B*(1+2*b)*(d-1)*n-F-S := by
    have h1 : 2 <= (1+2*b)*(d-1) := by
      have hh := Rat.mul_le_mul_of_nonneg_right (by grind : 1 <= 1+2*b) (by grind : 0 <= d-1)
      grind
    have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.mul_nonneg hB (by grind : 0 <= n))
    grind
  have h3 := Rat.mul_nonneg (by grind : 0 <= F-S) hA
  have h4 : (hF-hS)*(d-1)*n=(F-S)*(B*(1+2*b)*(d-1)*n-F-S) := by grind
  have h5 : hS*((d-1)*n) <= hF*((d-1)*n) := by grind
  exact Rat.le_of_mul_le_mul_right h5 hp

-- Correlation of the conversion factor and baseline spike.
theorem correlated_spike (z y A B : Rat)
    (hz : 0 <= z) (hy : 0 <= y) (hyz : y <= z) (h6 : 6*z <= 1)
    (hB : 1 <= B) (hA : A = 1-z) :
    (A-y)*(1+2*B*y) <= (A-z)*(1+2*B*z) := by
  have h1 : 0 <= A-z-y := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_right hB h1
  have h3 : 0 <= 2*B*(A-z-y)-1 := by grind
  have h4 := Rat.mul_nonneg (by grind : 0 <= z-y) h3
  have he : (A-z)*(1+2*B*z)-(A-y)*(1+2*B*y) =
      (z-y)*(2*B*(A-z-y)-1) := by grind
  grind

theorem baseline_correlated (z y A : Rat)
    (hz : 0 <= z) (hy : 0 <= y) (hyz : y <= z) (hA : 2*z <= A) :
    (A-y)*y*y <= (A-z)*z*z := by
  have h1 := Rat.mul_nonneg hz hy
  have hzz := Rat.mul_nonneg hz hz
  have h2 := Rat.mul_le_mul_of_nonneg_left hyz hy
  have h3 := Rat.mul_le_mul_of_nonneg_right hA (by grind : 0 <= z+y)
  have h4 : 0 <= A*(z+y)-(z*z+z*y+y*y) := by grind
  have h5 := Rat.mul_nonneg (by grind : 0 <= z-y) h4
  have he : (A-z)*z*z-(A-y)*y*y =
      (z-y)*(A*(z+y)-(z*z+z*y+y*y)) := by grind
  grind

theorem parabola_cap (y A B : Rat) :
    (1+2*B*A)*(1+2*B*A)-8*B*((A-y)*(1+2*B*y)) =
    (4*B*y-(2*B*A-1))*(4*B*y-(2*B*A-1)) := by grind

-- The variance compensation avoids an O(D^-1) loss from triangle inequality.
theorem variance_compensation (p q c X : Rat)
    (hc : 0 < c) (h : p*p+c*q*q <= X) :
    c*(p+q)*(p+q) <= (c+1)*X := by
  have h0 := Rat.mul_le_mul_of_nonneg_left h (by grind : 0 <= c+1)
  have h1 : 0 <= (p-c*q)*(p-c*q) := by
    by_cases hp : p-c*q >= 0
    · exact Rat.mul_nonneg hp hp
    · have hq : 0 <= c*q-p := by grind
      have hh := Rat.mul_nonneg hq hq
      grind
  have he : (c+1)*(p*p+c*q*q)-c*(p+q)*(p+q) =
      (p-c*q)*(p-c*q) := by grind
  grind

-- Algebra behind the absorption of the degree imbalance in the share penalty.
theorem variance_absorb (D r w : Rat)
    (hD : 4 <= D) (hr : 0 <= r) (hw : 0 <= w)
    (h : (D-4)*r <= w+w) :
    (D-4)*(D-4)*r*r <= 4*w*w := by
  have h0 := Rat.mul_nonneg (by grind : 0 <= D-4) hr
  have h1 := Rat.mul_le_mul_of_nonneg_right h h0
  have h2 := Rat.mul_le_mul_of_nonneg_left h (by grind : 0 <= w+w)
  grind

#print axioms balance_identity
#print axioms balance_harmonic
#print axioms loss_cap
#print axioms taylor_identity
#print axioms bounded_variance
#print axioms variance_ratio_monotone
#print axioms spike_local
#print axioms spike_uniform
#print axioms regular_charge_monotone
#print axioms correlated_spike
#print axioms baseline_correlated
#print axioms parabola_cap
#print axioms variance_compensation
#print axioms variance_absorb
end NBRefinement85
