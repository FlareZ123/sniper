import ScalarGap44

namespace TwoCenter44

open ScalarGap44

/-- Lower bound parameters after symmetrization/scaling of a vector cover:
    E is the unnormalized radius, g=n-3E, T=n-E. -/
theorem lowerOdd (n E g T : Rat) (_hn : 0 < n)
    (hg : g = n-3*E) (hT : T = n-E)
    (hpiv : T ≤ n*(1-g)) : n*n ≤ (3*n+1)*E := by
  have h : n*g ≤ n-T := by grind
  have eq : n*g = n*n-3*n*E := by rw [hg]; grind
  grind

/-- At least one irrelevant coordinate gives the stronger even bound. -/
theorem lowerNonpiv (n E g T : Rat) (_hn : 1 ≤ n)
    (hg : g = n-3*E) (hT : T = n-E)
    (hpiv : T ≤ (n-1)*(1-g)+1-2*g) : n*(n+1) ≤ (3*n+4)*E := by
  have h : (n+1)*g ≤ n-T := by grind
  have eq : (n+1)*g = n*(n+1)-3*(n+1)*E := by rw [hg]; grind
  grind

/-- Even dimension with all coordinates pivotal: a half-subset must be
    in the forbidden gap if the proposed stronger lower bound fails. -/
theorem halfGap (n E g T D d W : Rat) (_hn : 0 < n)
    (hg : g = n-3*E) (hT : T = n-E)
    (hD : D = n*(1-g)-T) (hd0 : 0 ≤ d) (hdD : d ≤ D)
    (hW : W = n*(1-g)/2-d)
    (hfail : (3*n+4)*E < n*(n+1)) : E < W ∧ W < T-E := by
  have eq : (3*n+4)*E-n*(n+1) = D-g := by rw [hD,hg,hT]; grind
  have hdg : D < g := by grind
  have e : W = T/2+D/2-d := by grind
  grind

/-- Scaled mass of a rectangle with a,b ordinary row/column indices
    and e,f in {0,1} indicating the exceptional row/column. n=2m. -/
def mass (m a b e f : Rat) : Rat :=
  (4*m+5)*(a+e)*(b+f)-2*m*(e*(b+f)+f*(a+e))

/-- Scaled overlap lower bound for two rectangles, assuming each side
    has at least m ordinary indices among the 2m-1 ordinary indices. -/
def over (m a b c d e f g h : Rat) : Rat :=
  (a+c-(2*m-1)+e*g)*(b+d-(2*m-1)+f*h)

/-- Positive values certify the mixed-cut upper bound, after scaling by
    D=6m+4. The matrix radius E has scaled value (2m+1)*(2m)^2. -/
def gap (m a b c d e f g h : Rat) : Rat :=
  2*(2*m+1)*(2*m)*(2*m)-mass m a b e f-mass m c d g h+
    (6*m+4)*over m a b c d e f g h

/-- At corners a=m or 2m-1 etc, use indicator bits u,v,w,x. -/
def cornerGap (m u v w x e f g h : Rat) : Rat :=
  gap m (m+(m-1)*u) (m+(m-1)*v) (m+(m-1)*w) (m+(m-1)*x) e f g h

/-- Interpolation coefficients for the cubic in m-3, determined by
    evaluations at 3,4,5,6. The third coefficient is the third difference /6. -/
def c3 (u v w x e f g h : Rat) : Rat :=
  (cornerGap 6 u v w x e f g h - 3*cornerGap 5 u v w x e f g h +
   3*cornerGap 4 u v w x e f g h - cornerGap 3 u v w x e f g h)/6

def c2 (u v w x e f g h : Rat) : Rat :=
  (cornerGap 5 u v w x e f g h - 2*cornerGap 4 u v w x e f g h +
   cornerGap 3 u v w x e f g h - 6*c3 u v w x e f g h)/2

def c1 (u v w x e f g h : Rat) : Rat :=
  cornerGap 4 u v w x e f g h-cornerGap 3 u v w x e f g h-c2 u v w x e f g h-c3 u v w x e f g h

set_option maxHeartbeats 2000000 in
theorem cubic (m u v w x e f g h : Rat) :
    cornerGap m u v w x e f g h =
      cornerGap 3 u v w x e f g h + c1 u v w x e f g h*(m-3) +
      c2 u v w x e f g h*(m-3)*(m-3) +
      c3 u v w x e f g h*(m-3)*(m-3)*(m-3) := by
  unfold c1 c2 c3 cornerGap gap mass over
  grind

def br (b : Bool) : Rat := if b then 1 else 0

set_option maxRecDepth 10000
set_option maxHeartbeats 3000000
/-- The complete 256 finite corner coefficient checks. -/
theorem coeffs : ∀ u v w x e f g h : Bool,
    0 ≤ cornerGap 3 (br u) (br v) (br w) (br x) (br e) (br f) (br g) (br h) ∧
    0 ≤ c1 (br u) (br v) (br w) (br x) (br e) (br f) (br g) (br h) ∧
    0 ≤ c2 (br u) (br v) (br w) (br x) (br e) (br f) (br g) (br h) ∧
    0 ≤ c3 (br u) (br v) (br w) (br x) (br e) (br f) (br g) (br h) := by decide +kernel

/-- Symbolic all-m corner theorem from finite coefficients, not a bounded n check. -/
theorem cornerNonneg (m : Rat) (hm : 3 ≤ m) (u v w x e f g h : Bool) :
    0 ≤ cornerGap m (br u) (br v) (br w) (br x) (br e) (br f) (br g) (br h) := by
  obtain ⟨h0,h1,h2,h3⟩ := coeffs u v w x e f g h
  have ht : 0 ≤ m-3 := by grind
  have ha := Rat.mul_nonneg h1 ht
  have hb := Rat.mul_nonneg (Rat.mul_nonneg h2 ht) ht
  have hc := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg h3 ht) ht) ht
  rw [cubic]
  grind

/-- Each ordinary-side count enters affinely with the other counts fixed. -/
theorem affineGapA (m b c d e f g h z : Rat) :
    gap m z b c d e f g h =
      (gap m 1 b c d e f g h-gap m 0 b c d e f g h)*z+
      gap m 0 b c d e f g h := by
  unfold gap mass over
  grind

theorem affineGapB (m a c d e f g h z : Rat) :
    gap m a z c d e f g h =
      (gap m a 1 c d e f g h-gap m a 0 c d e f g h)*z+
      gap m a 0 c d e f g h := by
  unfold gap mass over
  grind

theorem affineGapC (m a b d e f g h z : Rat) :
    gap m a b z d e f g h =
      (gap m a b 1 d e f g h-gap m a b 0 d e f g h)*z+
      gap m a b 0 d e f g h := by
  unfold gap mass over
  grind

theorem affineGapD (m a b c e f g h z : Rat) :
    gap m a b c z e f g h =
      (gap m a b c 1 e f g h-gap m a b c 0 e f g h)*z+
      gap m a b c 0 e f g h := by
  unfold gap mass over
  grind

/-- The universal all-n even-construction bound for four ordinary-side
    counts and four exceptional-index flags. The only finite check is
    the 256 coefficient table, followed by symbolic affine interpolation. -/
theorem evenGap (m a b c d : Rat) (hm : 3 ≤ m)
    (ha : m ≤ a) (ha' : a ≤ 2*m-1)
    (hb : m ≤ b) (hb' : b ≤ 2*m-1)
    (hc : m ≤ c) (hc' : c ≤ 2*m-1)
    (hd : m ≤ d) (hd' : d ≤ 2*m-1)
    (e f g h : Bool) :
    0 ≤ gap m a b c d (br e) (br f) (br g) (br h) := by
  let E := br e
  let F := br f
  let G := br g
  let H := br h
  let p := fun u : Bool => m+(m-1)*br u
  have p0 : p false = m := by simp [p,br]; grind
  have p1 : p true = 2*m-1 := by simp [p,br]; grind
  have corners (u v w x : Bool) : 0 ≤ gap m (p u) (p v) (p w) (p x) E F G H :=
    cornerNonneg m hm u v w x e f g h
  have extD (u v w : Bool) : 0 ≤ gap m (p u) (p v) (p w) d E F G H := by
    have h0 := corners u v w false
    have h1 := corners u v w true
    rw [p0] at h0
    rw [p1] at h1
    rw [affineGapD] at h0 h1 ⊢
    exact affineEnds _ _ m d (2*m-1) 0 hd hd' h0 h1
  have extC (u v : Bool) : 0 ≤ gap m (p u) (p v) c d E F G H := by
    have h0 := extD u v false
    have h1 := extD u v true
    rw [p0] at h0
    rw [p1] at h1
    rw [affineGapC] at h0 h1 ⊢
    exact affineEnds _ _ m c (2*m-1) 0 hc hc' h0 h1
  have extB (u : Bool) : 0 ≤ gap m (p u) b c d E F G H := by
    have h0 := extC u false
    have h1 := extC u true
    rw [p0] at h0
    rw [p1] at h1
    rw [affineGapB] at h0 h1 ⊢
    exact affineEnds _ _ m b (2*m-1) 0 hb hb' h0 h1
  have h0 := extB false
  have h1 := extB true
  rw [p0] at h0
  rw [p1] at h1
  rw [affineGapA] at h0 h1 ⊢
  exact affineEnds _ _ m a (2*m-1) 0 ha ha' h0 h1

/-- The two small even sizes (m=1,2). Since ordinary side counts are
    integers in [m,2m-1], they are precisely the available corner values.
    Some light rectangle pairs at m=2 fail the unconditional gap inequality,
    so both strict heavy assumptions are retained. -/
theorem smallEven : ∀ M u v w x e f g h : Bool,
    let m : Rat := 1+br M
    let a := m+(m-1)*br u
    let b := m+(m-1)*br v
    let c := m+(m-1)*br w
    let d := m+(m-1)*br x
    (2*m+1)*(2*m)*(2*m) < mass m a b (br e) (br f) →
    (2*m+1)*(2*m)*(2*m) < mass m c d (br g) (br h) →
    0 ≤ gap m a b c d (br e) (br f) (br g) (br h) := by decide +kernel

/-- If a side has at most m-1 ordinary rows, its whole-strip mass
    cannot be heavy. Exceptional-row flag is at most 1. -/
theorem lightSide (m a e : Rat) (hm : 1 ≤ m) (ha : a ≤ m-1) (he : e ≤ 1) :
    (2*m)*(2*(2*m+2)*a+(2*m+4)*e) ≤ (2*m+1)*(2*m)*(2*m) := by
  have h1 := Rat.mul_le_mul_of_nonneg_left ha (c := 2*(2*m+2)) (by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left he (c := 2*m+4) (by grind)
  have h3 : 2*(2*m+2)*a+(2*m+4)*e ≤ (2*m+1)*(2*m) := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_left h3 (c := 2*m) (by grind)
  grind

end TwoCenter44
#print axioms TwoCenter44.lowerOdd
#print axioms TwoCenter44.lowerNonpiv
#print axioms TwoCenter44.halfGap
#print axioms TwoCenter44.cubic
#print axioms TwoCenter44.coeffs
#print axioms TwoCenter44.cornerNonneg

#print axioms TwoCenter44.evenGap
#print axioms TwoCenter44.smallEven
#print axioms TwoCenter44.lightSide
