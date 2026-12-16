import Std
namespace TwoRowReview93

def deficit (P : Rat → Rat) (a b c : Rat) : Rat := P (a+b+c) - P a - P b - P c

def Nonneg (P : Rat → Rat) : Prop := ∀ a b c, 0 ≤ a → 0 ≤ b → 0 ≤ c → 0 ≤ deficit P a b c

def Mono (P : Rat → Rat) : Prop := ∀ a b c d e f, 0 ≤ a → 0 ≤ b → 0 ≤ c → a ≤ d → b ≤ e → c ≤ f → deficit P a b c ≤ deficit P d e f

def Mul (P : Rat → Rat) : Prop := ∀ a b, 0 ≤ a → 0 ≤ b → P (a*b) = P a * P b

theorem swap12 (P : Rat → Rat) (a b c : Rat) : deficit P a b c = deficit P b a c := by
  unfold deficit; rw [Rat.add_comm a b]; grind

theorem swap23 (P : Rat → Rat) (a b c : Rat) : deficit P a b c = deficit P a c b := by
  unfold deficit
  have h : a+b+c = a+c+b := by grind
  rw [h]; grind

theorem scale (P : Rat → Rat) (hm : Mul P) (r a b c : Rat) (hr : 0 ≤ r) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) :
  deficit P (r*a) (r*b) (r*c) = P r * deficit P a b c := by
  unfold deficit
  have h : r*a+r*b+r*c = r*(a+b+c) := by grind
  rw [h,hm r (a+b+c) hr (by grind),hm r a hr ha,hm r b hr hb,hm r c hr hc]; grind

theorem product_lower {a b d e f : Rat} (hd : 0 ≤ d) (he : 0 ≤ e) (hf : 0 ≤ f) (ha : d*e ≤ a) (hb : d*f ≤ b) (h : e*f=1) : d*d ≤ a*b := by
  have h1 := Rat.mul_nonneg hd he
  have h2 := Rat.mul_nonneg hd hf
  have h3 : 0 ≤ b := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_right ha h3
  have h5 := Rat.mul_le_mul_of_nonneg_left hb h1
  have h6 : (d*e)*(d*f) = d*d := by grind
  grind

theorem mixed (P : Rat → Rat) (hn : Nonneg P) (hm : Mono P) (s t u v U V : Rat)
    (hs : 0 ≤ s) (ht : 0 ≤ t) (hst : s+t=1) (hu : 1 ≤ u) (hv : 1 ≤ V) (hu0 : 0 ≤ U) (hv0 : 0 ≤ v) :
    deficit P s t 0 * deficit P s t 0 ≤ deficit P (s*u) (t*v) 1 * deficit P (s*U) (t*V) 1 := by
  have hd := hn s t 0 hs ht (by decide)
  have hsu : s ≤ s*u := by
    have := Rat.mul_le_mul_of_nonneg_left hu hs
    grind
  have htv : t ≤ t*V := by
    have := Rat.mul_le_mul_of_nonneg_left hv ht
    grind
  have ha := hm s t 0 (s*u) 1 (t*v) hs ht (by decide) hsu (by grind) (Rat.mul_nonneg ht hv0)
  rw [swap23 P (s*u) 1 (t*v)] at ha
  have hb := hm s t 0 1 (t*V) (s*U) hs ht (by decide) (by grind) htv (Rat.mul_nonneg hs hu0)
  rw [swap12 P 1 (t*V) (s*U), swap23 P (t*V) 1 (s*U), swap12 P (t*V) (s*U) 1] at hb
  have hb' := hb
  have hbn : 0 ≤ deficit P (s*U) (t*V) 1 := Rat.le_trans hd hb'
  have h1 := Rat.mul_le_mul_of_nonneg_left hb' hd
  have h2 := Rat.mul_le_mul_of_nonneg_right ha hbn
  grind

theorem ordered (P : Rat → Rat) (hn : Nonneg P) (hm : Mono P) (hp : Mul P)
    (hp1 : P 1 = 1) (hp0 : ∀ a, 0 ≤ a → 0 ≤ P a)
    (s t u v U V : Rat) (hs : 0 ≤ s) (ht : 0 ≤ t) (hst : s+t=1)
    (hu : 1 ≤ u) (huv : u ≤ v) (hu0 : 0 ≤ U) (hv0 : 0 ≤ V) (huU : u*U=1) :
    deficit P s t 0 * deficit P s t 0 ≤ deficit P (s*u) (t*v) 1 * deficit P (s*U) (t*V) 1 := by
  have hu' : 0 ≤ u := by grind
  have hU1 : U ≤ 1 := by
    have := Rat.mul_le_mul_of_nonneg_right hu hu0
    grind
  have htu : t*U ≤ 1 := by
    have ht1 : t ≤ 1 := by grind
    have := Rat.mul_le_mul_of_nonneg_right ht1 hu0
    grind
  have htv : t*u ≤ t*v := Rat.mul_le_mul_of_nonneg_left huv ht
  have ha := hm (u*s) (u*t) (u*0) (s*u) (t*v) 1
    (Rat.mul_nonneg hu' hs) (Rat.mul_nonneg hu' ht) (by grind)
    (by grind) (by grind) (by grind)
  rw [scale P hp u s t 0 hu' hs ht (by decide)] at ha
  have hb := hm (U*s) (U*t) (U*0) (s*U) 1 (t*V)
    (Rat.mul_nonneg hu0 hs) (Rat.mul_nonneg hu0 ht) (by grind)
    (by grind) (by grind) (by have := Rat.mul_nonneg ht hv0; grind)
  rw [scale P hp U s t 0 hu0 hs ht (by decide), swap23 P (s*U) 1 (t*V)] at hb
  have hprod := hp u U hu' hu0
  rw [huU,hp1] at hprod
  apply product_lower (hn s t 0 hs ht (by decide)) (hp0 u hu') (hp0 U hu0)
  · rwa [Rat.mul_comm]
  · rwa [Rat.mul_comm]
  · exact hprod.symm

theorem main_inequality (P : Rat → Rat) (hn : Nonneg P) (hm : Mono P) (hp : Mul P)
    (hp1 : P 1 = 1) (hp0 : ∀ a, 0 ≤ a → 0 ≤ P a)
    (s t u v U V : Rat) (hs : 0 ≤ s) (ht : 0 ≤ t) (hst : s+t=1)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hU : 0 ≤ U) (hV : 0 ≤ V) (huU : u*U=1) (hvV : v*V=1) :
    deficit P s t 0 * deficit P s t 0 ≤ deficit P (s*u) (t*v) 1 * deficit P (s*U) (t*V) 1 := by
  have inv_ge (a b : Rat) (ha : a ≤ 1) (hb : 0 ≤ b) (h : a*b=1) : 1 ≤ b := by
    have := Rat.mul_le_mul_of_nonneg_right ha hb
    grind
  by_cases hu1 : 1 ≤ u
  · by_cases hv1 : 1 ≤ v
    · by_cases huv : u ≤ v
      · exact ordered P hn hm hp hp1 hp0 s t u v U V hs ht hst hu1 huv hU hV huU
      · have hvu : v ≤ u := by grind
        have h := ordered P hn hm hp hp1 hp0 t s v u V U ht hs (by grind) hv1 hvu hV hU hvV
        rw [swap12 P t s 0, swap12 P (t*v) (s*u) 1, swap12 P (t*V) (s*U) 1] at h
        exact h
    · have hV1 := inv_ge v V (by grind) hV hvV
      exact mixed P hn hm s t u v U V hs ht hst hu1 hV1 hU hv
  · by_cases hv1 : 1 ≤ v
    · have hU1 := inv_ge u U (by grind) hU huU
      have h := mixed P hn hm t s v u V U ht hs (by grind) hv1 hU1 hV hu
      rw [swap12 P t s 0, swap12 P (t*v) (s*u) 1, swap12 P (t*V) (s*U) 1] at h
      exact h
    · have hU1 := inv_ge u U (by grind) hU huU
      have hV1 := inv_ge v V (by grind) hV hvV
      by_cases hUV : U ≤ V
      · have h := ordered P hn hm hp hp1 hp0 s t U V u v hs ht hst hU1 hUV hu hv (by grind)
        rwa [Rat.mul_comm (deficit P (s*U) (t*V) 1)] at h
      · have hVU : V ≤ U := by grind
        have h := ordered P hn hm hp hp1 hp0 t s V U v u ht hs (by grind) hV1 hVU hv hu (by grind)
        rw [swap12 P t s 0, swap12 P (t*V) (s*U) 1, swap12 P (t*v) (s*u) 1, Rat.mul_comm (deficit P (s*U) (t*V) 1)] at h
        exact h

theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Rat.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by grind
    have h := Rat.mul_nonneg hn hn
    grind

theorem sq_pos (x : Rat) (hx : x ≠ 0) : 0 < x*x := by
  by_cases h : 0 < x
  · exact Rat.mul_pos h h
  · have hn : 0 < -x := by grind
    have h := Rat.mul_pos hn hn
    grind

-- Pure quadratic-form bridge for a real symmetric 2-by-2 matrix:
-- if d,e>=0 and c^2<=d*e then all quadratic forms are nonnegative.
theorem psd2 (d e c x y : Rat) (hd : 0 ≤ d) (he : 0 ≤ e) (hdet : c*c ≤ d*e) :
    0 ≤ d*x*x+2*c*x*y+e*y*y := by
  by_cases hdz : d=0
  · have hc : c=0 := by
      rw [hdz] at hdet
      by_cases hc : c = 0
      · exact hc
      · exfalso
        have h := sq_pos c hc
        grind
    rw [hdz,hc]
    have h := Rat.mul_nonneg he (sq_nonneg y)
    grind
  · have hdp : 0 < d := by grind
    have h1 := sq_nonneg (d*x+c*y)
    have h2 : 0 ≤ (d*e-c*c)*(y*y) := Rat.mul_nonneg (by grind) (sq_nonneg y)
    have h3 : 0 ≤ d*(d*x*x+2*c*x*y+e*y*y) := by grind
    exact Rat.le_of_mul_le_mul_left (by simpa using h3) hdp

#print axioms swap12
#print axioms swap23
#print axioms scale
#print axioms product_lower
#print axioms mixed
#print axioms ordered
#print axioms main_inequality
#print axioms sq_nonneg
#print axioms sq_pos
#print axioms psd2
end TwoRowReview93
