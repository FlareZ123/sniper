import BoundedRemainder68

namespace CappedStationary68
open BoundedRemainder68

/-- Minimum with one, made explicit for the Std rational order. -/
def cap (x : Rat) : Rat := if x <= 1 then x else 1

theorem capMono (x y : Rat) (h : x <= y) : cap x <= cap y := by
  unfold cap
  split <;> split <;> grind

theorem capLe (x : Rat) : cap x <= x ∧ cap x <= 1 := by
  unfold cap
  split <;> grind

def mono (f : Nat → Rat) : Prop := ∀ i j, i <= j → f i <= f j

def valid (f : Nat → Rat) : Prop := mono f ∧ f 0 = 0 ∧ ∀ i, f i <= 1

def scale (r : Rat) (f : Nat → Rat) : Nat → Rat := fun i => r*f i

def clipped (r : Rat) (f : Nat → Rat) : Nat → Rat := fun i => cap (r*f i)

theorem scaleMono (r : Rat) (f : Nat → Rat) (hr : 0 <= r) (hf : mono f) :
    mono (scale r f) := by
  intro i j hij
  exact Rat.mul_le_mul_of_nonneg_left (hf i j hij) hr

theorem clippedValid (r : Rat) (f : Nat → Rat) (hr : 0 <= r) (hf : valid f) :
    valid (clipped r f) := by
  rcases hf with ⟨hm,hz,hu⟩
  refine ⟨?_,?_,?_⟩
  · intro i j hij
    exact capMono _ _ (Rat.mul_le_mul_of_nonneg_left (hm i j hij) hr)
  · simp [clipped, cap, hz] <;> grind
  · intro i
    exact (capLe _).2

theorem diffSumCongr (f g w W : Nat → Rat) (n : Nat)
    (hf : ∀ i, i <= n → f i = g i)
    (hw : ∀ i, i < n → w i = W i) : diffSum f w n = diffSum g W n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hp := ih (fun i hi => hf i (by omega)) (fun i hi => hw i (by omega))
    simp only [diffSum, hp, hf n (by omega), hf (n+1) (by omega), hw n (by omega)]

theorem convCongr (f g : Nat → Rat) (n : Nat) (h : ∀ i, i <= n → f i = g i) :
    conv f n = conv g n := by
  unfold conv
  exact diffSumCongr _ _ _ _ _ h (fun i _ => h (n-i) (by omega))

theorem diffSumScale (f w : Nat → Rat) (r : Rat) (n : Nat) :
    diffSum (scale r f) (scale r w) n = r*r*diffSum f w n := by
  induction n with
  | zero => simp [diffSum]
  | succ n ih => simp only [diffSum, ih, scale]; grind

theorem convScale (r : Rat) (f : Nat → Rat) (n : Nat) :
    conv (scale r f) n = r*r*conv f n := by
  exact diffSumScale f (fun i => f (n-i)) r n

theorem diffSumConst (f : Nat → Rat) (w : Rat) (n : Nat) :
    diffSum f (fun _ => w) n = (f n-f 0)*w := by
  induction n with
  | zero => simp [diffSum] <;> grind
  | succ n ih => simp only [diffSum, ih]; grind

theorem convBound (f : Nat → Rat) (n : Nat) (hm : mono f) (hz : f 0 = 0) :
    conv f n <= f (n+1)*f (n+1) := by
  have h := diffSumMonoWeight f (fun i => f (n-i)) (fun _ => f (n+1)) n
    (fun i _ => hm i (i+1) (by omega)) (fun i _ => hm (n-i) (n+1) (by omega))
  have he := diffSumConst f (f (n+1)) n
  have hn := hm n (n+1) (by omega)
  have h0 := hm 0 (n+1) (by omega)
  have hp := Rat.mul_le_mul_of_nonneg_right hn (show 0 <= f (n+1) by grind)
  unfold conv
  grind

/-- The sum CDF can only decrease when the scaled cumulative prefix is capped. -/
theorem clippedConvBound (r : Rat) (f : Nat → Rat) (n : Nat) (hr : 0 <= r)
    (hf : valid f) : conv (clipped r f) n <= r*r*conv f n := by
  have hc := clippedValid r f hr hf
  have hm := scaleMono r f hr hf.1
  have hz : scale r f 0 = 0 := by simp [scale, hf.2.1]
  have hle : ∀ i, i <= n → clipped r f i <= scale r f i := fun i _ => (capLe _).1
  have h := convolutionMonotone (clipped r f) (scale r f) n hc.1 hm (by grind [hc.2.1]) (by grind) hle
  rw [convScale] at h
  exact h

/-- Literal min-plus CDF step at threshold n+1. -/
def step (b R : Rat) (f : Nat → Rat) (n : Nat) : Rat :=
    f (n+1)+R*(b*f (n+1)*(1-f (n+1))-(1-b)/2*(f (n+1)*f (n+1)-conv f n))

theorem stepMonotone (b R : Rat) (f g : Nat → Rat) (n : Nat)
    (hb : 0 <= b) (hb1 : b <= 1) (hR : 0 <= R) (hR1 : R <= 1)
    (hf : valid f) (hg : valid g) (hfg : ∀ i, f i <= g i) :
    step b R f n <= step b R g n := by
  have hconv := convolutionMonotone f g n hf.1 hg.1 (by grind [hf.2.1,hg.2.1]) (by grind [hg.2.1]) (fun i _ => hfg i)
  let x := f (n+1)
  let y := g (n+1)
  have hxy : x <= y := hfg _
  have hx1 : x <= 1 := hf.2.2 _
  have hy1 : y <= 1 := hg.2.2 _
  have hmin := Rat.mul_nonneg (show 0 <= y-x by grind) (show 0 <= 2-x-y by grind)
  have ha := Rat.mul_nonneg hR (show 0 <= (1+b)/2 by grind)
  have hc := Rat.mul_nonneg hR (show 0 <= (1-b)/2 by grind)
  have h1 := Rat.mul_nonneg (show 0 <= 1-R by grind) (show 0 <= y-x by grind)
  have h2 := Rat.mul_nonneg ha hmin
  have h3 := Rat.mul_nonneg hc (show 0 <= conv g n-conv f n by grind)
  unfold step
  change x+R*(b*x*(1-x)-(1-b)/2*(x*x-conv f n)) <= y+R*(b*y*(1-y)-(1-b)/2*(y*y-conv g n))
  grind

/-- Exact cap-corner reserve. This is quadratic, not an asymptotic estimate. -/
theorem cornerReserve (R q z M T : Rat)
    (hR : 0 <= R) (hR1 : R <= 1) (hq : 0 <= q) (hq1 : q <= 1)
    (hz : 0 <= z) (hM : 1 <= M) (hT : 0 <= T) (hT1 : T <= 1)
    (heq : (1+z)*T = M) :
    -(1-R)*(M-1)+q*R*(M-1)*(M-1) <= z*z*T := by
  have he : 0 <= M-1 := by grind
  have he1 : M-1 <= z*T := by grind
  have hzT := Rat.mul_le_mul_of_nonneg_left hT1 hz
  have he2 : M-1 <= z := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left he1 he
  have h2 := Rat.mul_le_mul_of_nonneg_right he2 (Rat.mul_nonneg hz hT)
  have hee := Rat.mul_nonneg he he
  have hqR := Rat.mul_le_mul_of_nonneg_right hq1 hR
  have hqR1 : q*R <= 1 := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_right hqR1 hee
  have h4 := Rat.mul_nonneg (show 0 <= 1-R by grind) he
  grind

/-- The scalar comparison in the clipped corner uses only a rigorous lower
    crossing bound, with no density or mesh approximation. -/
theorem cornerStep (b R r M T D : Rat)
    (hb : 0 <= b) (hb1 : b <= 1) (hR : 0 <= R) (hR1 : R <= 1)
    (hr : 1 <= r) (hM : 1 <= M) (hT : 0 <= T) (hT1 : T <= 1)
    (heq : (1+R*b*(r-1))*T = M)
    (hD : b*M*(r-M)-(1-b)/2*(M*M-1) <= (1-b)/2*D) :
    1-R*(1-b)/2*D <= T := by
  let z := R*b*(r-1)
  have hz : 0 <= z := Rat.mul_nonneg (Rat.mul_nonneg hR hb) (show 0 <= r-1 by grind)
  have hres := cornerReserve R ((1+b)/2) z M T hR hR1 (by grind) (by grind) hz hM hT hT1 (by grind)
  have hD' := Rat.mul_le_mul_of_nonneg_left hD hR
  have hh : z*z*T = z*(M-T) := by grind
  change -(1-R)*(M-1)+(1+b)/2*R*(M-1)*(M-1) <= z*z*T at hres
  grind

/-- Exact reciprocal logistic update, written without division. -/
theorem reciprocalStep (b R r rp v vp : Rat)
    (h : rp*(1+b*R*(r-1))=r)
    (hv : v*r=r-1) (hvp : vp*rp=rp-1) (hr : 0 < r) (hrp : 0 < rp) :
    vp=v*(1-b*R) := by
  have he : (vp-v*(1-b*R))*rp*r=0 := by grind
  grind

theorem uncappedReserve (z M T : Rat) (hz : 0 <= z) (hT : 0 <= T)
    (heq : (1+z)*T=M) : M-z*M <= T := by
  have h := Rat.mul_nonneg hz (Rat.mul_nonneg hz hT)
  calc
    M-z*M = T-z*(z*T) := by rw [←heq]; grind
    _ <= T := by grind

/-- Full literal capped stationary supersolution at every integer threshold. -/
theorem stationaryCappedStep (b R r rp : Rat) (g : Nat → Rat) (n : Nat)
    (hb : 0 <= b) (hb1 : b <= 1) (hR : 0 <= R) (hR1 : R <= 1)
    (hr : 1 <= r) (hrp : 1 <= rp) (hrr : rp <= r)
    (hrec : rp*(1+b*R*(r-1))=r)
    (hg : valid g)
    (hs : b*g (n+1)*(1-g (n+1))=(1-b)/2*(g (n+1)*g (n+1)-conv g n)) :
    step b R (clipped r g) n <= clipped rp g (n+1) := by
  let x := g (n+1)
  let M := r*x
  let T := rp*x
  let z := R*b*(r-1)
  have hx0 : 0 <= x := by have h := hg.1 0 (n+1) (by omega); grind [hg.2.1]
  have hM0 : 0 <= M := Rat.mul_nonneg (by grind) hx0
  have hT0 : 0 <= T := Rat.mul_nonneg (by grind) hx0
  have hTM : T <= M := Rat.mul_le_mul_of_nonneg_right hrr hx0
  have hz : 0 <= z := Rat.mul_nonneg (Rat.mul_nonneg hR hb) (show 0 <= r-1 by grind)
  have hMT : (1+z)*T=M := by grind
  have hstation : (1-b)/2*(M*M-r*r*conv g n)=b*M*(r-M) := by grind
  change step b R (clipped r g) n <= cap T
  by_cases hM : M <= 1
  · have hT1 : T <= 1 := by grind
    have hprefix : ∀ i, i <= n → clipped r g i = scale r g i := by
      intro i hi
      have h := Rat.mul_le_mul_of_nonneg_left (hg.1 i (n+1) (by omega)) (show 0 <= r by grind)
      have hc : r*g i <= 1 := by grind
      simp [clipped,scale,cap,hc]
    have hc := convCongr (clipped r g) (scale r g) n hprefix
    rw [convScale] at hc
    have hval : clipped r g (n+1) = M := by simp [clipped,cap,M,x,hM]
    unfold step
    rw [hval,hc]
    simp only [cap,hT1,ite_true]
    rw [hstation]
    have he : M+R*(b*M*(1-M)-b*M*(r-M))=M-z*M := by grind
    rw [he]
    exact uncappedReserve z M T hz hT0 hMT
  · have hval : clipped r g (n+1)=1 := by simp [clipped,cap,M,x,hM]
    have hconv := clippedConvBound r g n (show 0 <= r by grind) hg
    have hv := clippedValid r g (show 0 <= r by grind) hg
    have hD0 := convBound (clipped r g) n hv.1 hv.2.1
    rw [hval] at hD0
    unfold step
    rw [hval]
    by_cases hT1 : T <= 1
    · simp only [cap,hT1,ite_true]
      have hmul := Rat.mul_le_mul_of_nonneg_left hconv (show 0 <= (1-b)/2 by grind)
      have hD : b*M*(r-M)-(1-b)/2*(M*M-1) <= (1-b)/2*(1-conv (clipped r g) n) := by grind
      have hcorner := cornerStep b R r M T (1-conv (clipped r g) n) hb hb1 hR hR1 hr (by grind) hT0 hT1 (by grind) hD
      grind
    · simp only [cap,hT1,ite_false]
      have hp := Rat.mul_nonneg (Rat.mul_nonneg hR (show 0 <= (1-b)/2 by grind)) (show 0 <= 1-conv (clipped r g) n by grind)
      grind

/-- Arbitrary depth: the exact cumulative recurrence is below the clipped
    stationary profile whenever the initial cumulative is below it. -/
theorem scheduleBound (b : Rat) (R r : Nat → Rat) (g : Nat → Rat)
    (F : Nat → Nat → Rat)
    (hb : 0 <= b) (hb1 : b <= 1) (hR : ∀ j, 0 <= R j ∧ R j <= 1)
    (hr : ∀ j, 1 <= r j) (hrr : ∀ j, r (j+1) <= r j)
    (hrec : ∀ j, r (j+1)*(1+b*R j*(r j-1))=r j)
    (hg : valid g) (hF : ∀ j, valid (F j))
    (hs : ∀ n, b*g (n+1)*(1-g (n+1))=(1-b)/2*(g (n+1)*g (n+1)-conv g n))
    (hstep : ∀ j n, F (j+1) (n+1)=step b (R j) (F j) n)
    (hinit : ∀ i, F 0 i <= clipped (r 0) g i) :
    ∀ j i, F j i <= clipped (r j) g i := by
  intro j
  induction j with
  | zero => exact hinit
  | succ j ih =>
    intro i
    cases i with
    | zero => have h1 := (hF (j+1)).2.1; have h2 := (clippedValid (r (j+1)) g (by grind [hr (j+1)]) hg).2.1; grind
    | succ n =>
      rw [hstep j n]
      have h1 := stepMonotone b (R j) (F j) (clipped (r j) g) n hb hb1 (hR j).1 (hR j).2 (hF j) (clippedValid _ _ (by grind [hr j]) hg) ih
      have h2 := stationaryCappedStep b (R j) (r j) (r (j+1)) g n hb hb1 (hR j).1 (hR j).2 (hr j) (hr (j+1)) (hrr j) (hrec j) hg (hs n)
      exact Rat.le_trans h1 h2

/-- The reciprocal update stays in the permitted interval. -/
theorem ratioStepBounds (b R r rp : Rat) (hb : 0 <= b) (hb1 : b <= 1)
    (hR : 0 <= R) (hR1 : R <= 1) (hr : 1 <= r)
    (heq : rp*(1+b*R*(r-1))=r) : 1 <= rp ∧ rp <= r := by
  have hBR := Rat.mul_nonneg hb hR
  have hBR1 := Rat.mul_le_mul_of_nonneg_right hb1 hR
  have hz0 := Rat.mul_nonneg hBR (show 0 <= r-1 by grind)
  have hz1 := Rat.mul_le_mul_of_nonneg_right (show b*R <= 1 by grind) (show 0 <= r-1 by grind)
  let d := 1+b*R*(r-1)
  have hd : 0 < d := by grind
  constructor
  · apply Rat.le_of_mul_le_mul_right (c:=d) _ hd
    grind
  · apply Rat.le_of_mul_le_mul_right (c:=d) _ hd
    have h := Rat.mul_nonneg (show 0 <= r by grind) hz0
    grind

/-- The precise discrete multiplier for every depth and every activity mesh. -/
theorem exactGamma (b : Rat) (R r v gamma : Nat → Rat)
    (hr : ∀ j, 0 < r j)
    (hrec : ∀ j, r (j+1)*(1+b*R j*(r j-1))=r j)
    (hv : ∀ j, v j*r j=r j-1)
    (hg0 : gamma 0 = 1)
    (hg : ∀ j, gamma (j+1)=gamma j*(1-b*R j)) :
    ∀ j, v j=v 0*gamma j := by
  intro j
  induction j with
  | zero => grind
  | succ j ih =>
    have he := reciprocalStep b (R j) (r j) (r (j+1)) (v j) (v (j+1)) (hrec j) (hv j) (hv (j+1)) (hr j) (hr (j+1))
    rw [he,ih,hg j]
    grind

theorem scaledValid (c : Rat) (g : Nat → Rat) (hc : 0 <= c) (hc1 : c <= 1)
    (hg : valid g) : valid (scale c g) := by
  refine ⟨scaleMono c g hc hg.1,?_,?_⟩
  · simp [scale,hg.2.1]
  · intro i
    have h := Rat.mul_le_mul_of_nonneg_left (hg.2.2 i) hc
    change c*g i <= 1
    grind

/-- Defective mass is permitted: scaling a stationary CDF downward obeys
    the exact scalar logistic update at every finite threshold. -/
theorem lowerScaleStep (b R c : Rat) (g : Nat → Rat) (n : Nat)
    (hs : b*g (n+1)*(1-g (n+1))=(1-b)/2*(g (n+1)*g (n+1)-conv g n)) :
    step b R (scale c g) n = scale (c*(1+b*R*(1-c))) g (n+1) := by
  unfold step
  rw [convScale]
  simp only [scale]
  have he : (1-b)/2*(c*g (n+1)*(c*g (n+1))-c*c*conv g n)=b*c*c*g (n+1)*(1-g (n+1)) := by grind
  rw [he]
  grind

theorem lowerScheduleBound (b : Rat) (R c : Nat → Rat) (g : Nat → Rat)
    (F : Nat → Nat → Rat)
    (hb : 0 <= b) (hb1 : b <= 1) (hR : ∀ j, 0 <= R j ∧ R j <= 1)
    (hc : ∀ j, 0 <= c j ∧ c j <= 1)
    (hrec : ∀ j, c (j+1)=c j*(1+b*R j*(1-c j)))
    (hg : valid g) (hF : ∀ j, valid (F j))
    (hs : ∀ n, b*g (n+1)*(1-g (n+1))=(1-b)/2*(g (n+1)*g (n+1)-conv g n))
    (hstep : ∀ j n, F (j+1) (n+1)=step b (R j) (F j) n)
    (hinit : ∀ i, scale (c 0) g i <= F 0 i) :
    ∀ j i, scale (c j) g i <= F j i := by
  intro j
  induction j with
  | zero => exact hinit
  | succ j ih =>
    intro i
    cases i with
    | zero => have h1 := (hF (j+1)).2.1; simp [scale,hg.2.1,h1] <;> grind
    | succ n =>
      rw [hstep j n]
      have h := stepMonotone b (R j) (scale (c j) g) (F j) n hb hb1 (hR j).1 (hR j).2 (scaledValid _ _ (hc j).1 (hc j).2 hg) (hF j) ih
      rw [lowerScaleStep b (R j) (c j) g n (hs n), ←hrec j] at h
      exact h

#print axioms convScale
#print axioms convBound
#print axioms clippedConvBound
#print axioms stepMonotone
#print axioms cornerReserve
#print axioms cornerStep
#print axioms reciprocalStep
#print axioms stationaryCappedStep
#print axioms scheduleBound
#print axioms ratioStepBounds
#print axioms exactGamma
#print axioms scaledValid
#print axioms lowerScaleStep
#print axioms lowerScheduleBound
end CappedStationary68
