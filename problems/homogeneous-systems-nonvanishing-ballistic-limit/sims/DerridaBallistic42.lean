import Std

namespace DerridaBallistic42

-- Survival probability of the biased OR/AND comparison.
def phi (d q : Rat) : Rat := q+d*q*(1-q)

theorem phi_increases (d q : Rat) (hd : 0 ≤ d) (hq0 : 0 ≤ q) (hq1 : q ≤ 1) : q ≤ phi d q := by
  have h := Rat.mul_nonneg (Rat.mul_nonneg hd hq0) (show 0 ≤ 1-q by grind)
  unfold phi
  grind

theorem phi_bounds (d q : Rat) (hd0 : 0 ≤ d) (hd1 : d ≤ 1) (hq0 : 0 ≤ q) (hq1 : q ≤ 1) :
    0 ≤ phi d q ∧ phi d q ≤ 1 := by
  have h := phi_increases d q hd0 hq0 hq1
  have hprod := Rat.mul_le_mul_of_nonneg_right hd1 hq0
  have hprod' : 0 ≤ 1-d*q := by grind
  have hh := Rat.mul_nonneg (show 0 ≤ 1-q by grind) hprod'
  unfold phi at *
  grind

theorem phi_mono (d a b : Rat) (hd0 : 0 ≤ d) (hd1 : d ≤ 1)
    (_ha0 : 0 ≤ a) (hab : a ≤ b) (hb1 : b ≤ 1) : phi d a ≤ phi d b := by
  have h1 : 0 ≤ b-a := by grind
  have h2 : 0 ≤ 2-a-b := by grind
  have h3 := Rat.mul_nonneg hd0 h2
  have h4 : 0 ≤ 1+d-d*(a+b) := by grind
  have h5 := Rat.mul_nonneg h1 h4
  unfold phi
  grind

theorem phi_low (d q : Rat) (hd : 0 ≤ d) (hq0 : 0 ≤ q) (hq1 : q ≤ 1/2) :
    (1+d/2)*q ≤ phi d q := by
  have h := Rat.mul_nonneg (Rat.mul_nonneg hd hq0) (show 0 ≤ 1/2-q by grind)
  unfold phi
  grind

theorem phi_high (d q : Rat) (hd : 0 ≤ d) (hq0 : 1/2 ≤ q) (hq1 : q ≤ 1) :
    1-phi d q ≤ (1-d/2)*(1-q) := by
  have h := Rat.mul_nonneg (Rat.mul_nonneg hd (show 0 ≤ q-1/2 by grind)) (show 0 ≤ 1-q by grind)
  unfold phi
  grind

def amp (d : Rat) : Nat → Rat → Rat
  | 0, q => q
  | n+1, q => phi d (amp d n q)

theorem amp_bounds (d q : Rat) (hd0 : 0 ≤ d) (hd1 : d ≤ 1) (hq0 : 0 ≤ q) (hq1 : q ≤ 1) (n : Nat) :
    0 ≤ amp d n q ∧ amp d n q ≤ 1 := by
  induction n with
  | zero => exact ⟨hq0,hq1⟩
  | succ n ih => exact phi_bounds d (amp d n q) hd0 hd1 ih.1 ih.2

theorem amp_increases (d q : Rat) (hd0 : 0 ≤ d) (hd1 : d ≤ 1) (hq0 : 0 ≤ q) (hq1 : q ≤ 1) (n : Nat) :
    q ≤ amp d n q := by
  induction n with
  | zero => exact Rat.le_refl
  | succ n ih =>
    have hb := amp_bounds d q hd0 hd1 hq0 hq1 n
    exact Rat.le_trans ih (phi_increases d (amp d n q) hd0 hb.1 hb.2)

theorem amp_low (d q : Rat) (hd0 : 0 ≤ d) (hd1 : d ≤ 1) (hq0 : 0 ≤ q) (hq1 : q ≤ 1)
    (n : Nat) (hf : amp d n q ≤ 1/2) : (1+d/2)^n*q ≤ amp d n q := by
  induction n with
  | zero => simp [amp]
  | succ n ih =>
    have hb := amp_bounds d q hd0 hd1 hq0 hq1 n
    have hi := phi_increases d (amp d n q) hd0 hb.1 hb.2
    have hf' : amp d n q ≤ 1/2 := Rat.le_trans hi hf
    have hr := ih hf'
    have hmul := Rat.mul_le_mul_of_nonneg_left hr (show 0 ≤ 1+d/2 by grind)
    have hs := phi_low d (amp d n q) hd0 hb.1 hf'
    change (1+d/2)^(n+1)*q ≤ phi d (amp d n q)
    rw [Rat.pow_succ]
    grind

theorem amp_high (d q : Rat) (hd0 : 0 ≤ d) (hd1 : d ≤ 1) (hq0 : 1/2 ≤ q) (hq1 : q ≤ 1)
    (n : Nat) : 1-amp d n q ≤ (1-d/2)^n*(1-q) := by
  have hq0' : 0 ≤ q := by grind
  induction n with
  | zero => simp [amp]
  | succ n ih =>
    have hb := amp_bounds d q hd0 hd1 hq0' hq1 n
    have hi := amp_increases d q hd0 hd1 hq0' hq1 n
    have hhalf : 1/2 ≤ amp d n q := Rat.le_trans hq0 hi
    have hs := phi_high d (amp d n q) hd0 hhalf hb.2
    have hmul := Rat.mul_le_mul_of_nonneg_left ih (show 0 ≤ 1-d/2 by grind)
    change 1-phi d (amp d n q) ≤ (1-d/2)^(n+1)*(1-q)
    rw [Rat.pow_succ]
    grind

-- Exact abstract grid version of the survival comparison. The temporal
-- hypothesis is a stochastic shift from bounded depth-k initial values.
structure Survival (d : Rat) where
  u : Nat → Int → Rat
  bounds : ∀ n i, 0 ≤ u n i ∧ u n i ≤ 1
  step : ∀ n i, phi d (u n i) ≤ u (n+1) (i-1)
  shift : ∀ n k i, u (n+k) i ≤ u n (i-(k : Int))

theorem iterated_shift (d : Rat) (hd0 : 0 ≤ d) (hd1 : d ≤ 1) (S : Survival d)
    (n k : Nat) (i : Int) : amp d k (S.u n i) ≤ S.u (n+k) (i-(k:Int)) := by
  induction k with
  | zero => simp [amp]
  | succ k ih =>
    have hb := amp_bounds d (S.u n i) hd0 hd1 (S.bounds n i).1 (S.bounds n i).2 k
    have h1 := phi_mono d (amp d k (S.u n i)) (S.u (n+k) (i-(k:Int))) hd0 hd1 hb.1 ih
      (S.bounds (n+k) (i-(k:Int))).2
    have h2 := S.step (n+k) (i-(k:Int))
    have h3 := Rat.le_trans h1 h2
    have htime : n+(k+1) = n+k+1 := by omega
    have hspace : i-((k+1:Nat):Int) = i-(k:Int)-1 := by omega
    change phi d (amp d k (S.u n i)) ≤ S.u (n+(k+1)) (i-((k+1:Nat):Int))
    rw [htime, hspace]
    exact h3

theorem spatial_amplification (d : Rat) (hd0 : 0 ≤ d) (hd1 : d ≤ 1) (S : Survival d)
    (n k : Nat) (i : Int) : amp d k (S.u n i) ≤ S.u n (i-2*(k:Int)) := by
  have h := Rat.le_trans (iterated_shift d hd0 hd1 S n k i) (S.shift n k (i-(k:Int)))
  have he : i-(k:Int)-(k:Int) = i-2*(k:Int) := by omega
  simpa [he] using h

-- Strict survival U(m)<=1/2 gives the upper tail bound.
theorem median_upper (d : Rat) (hd0 : 0 ≤ d) (hd1 : d ≤ 1) (S : Survival d)
    (n k : Nat) (m : Int) (hm : S.u n m ≤ 1/2) :
    (1+d/2)^k * S.u n (m+2*(k:Int)) ≤ 1/2 := by
  have h := spatial_amplification d hd0 hd1 S n k (m+2*(k:Int))
  have he : m+2*(k:Int)-2*(k:Int) = m := by omega
  rw [he] at h
  have hhalf := Rat.le_trans h hm
  have hb := S.bounds n (m+2*(k:Int))
  exact Rat.le_trans (amp_low d _ hd0 hd1 hb.1 hb.2 k hhalf) hhalf

-- Inclusive survival V(m)>=1/2 gives the lower tail bound.
theorem median_lower (d : Rat) (hd0 : 0 ≤ d) (hd1 : d ≤ 1) (S : Survival d)
    (n k : Nat) (m : Int) (hm : 1/2 ≤ S.u n m) :
    1-S.u n (m-2*(k:Int)) ≤ (1-d/2)^k*(1/2) := by
  have h := spatial_amplification d hd0 hd1 S n k m
  have h1 := amp_high d _ hd0 hd1 hm (S.bounds n m).2 k
  have h2 := Rat.mul_le_mul_of_nonneg_left (show 1-S.u n m ≤ 1/2 by grind)
    (Rat.pow_nonneg (show 0 ≤ 1-d/2 by grind) (n:=k))
  grind

-- Finite-block change of bias: relative bounds on BOTH an event and its
-- complement are absorbed by one logistic amplification, including endpoints.
theorem relative_absorption (d a b c : Rat) (hd0 : 0 ≤ d) (hd1 : d ≤ 1)
    (ha0 : 0 ≤ a) (ha1 : a ≤ 1) (hc0 : 1 ≤ c) (hc1 : c ≤ 1+d/2)
    (he : b ≤ c*a) (hec : 1-a ≤ c*(1-b)) : b ≤ phi d a := by
  by_cases h : a ≤ 1/2
  · have h1 := Rat.mul_le_mul_of_nonneg_right hc1 ha0
    exact Rat.le_trans he (Rat.le_trans h1 (phi_low d a hd0 ha0 h))
  · have ha : 1/2 ≤ a := by grind
    have hc : 0 ≤ c := by grind
    have hcpos : 0 < c := by grind
    have hm : 0 ≤ 1-d/2 := by grind
    have hsq := Rat.mul_nonneg hd0 hd0
    have h1 := Rat.mul_le_mul_of_nonneg_right hc1 hm
    have h2 : c*(1-d/2) ≤ 1 := by grind
    have h3 := Rat.mul_le_mul_of_nonneg_right h2 (show 0 ≤ 1-a by grind)
    have h4 := Rat.mul_le_mul_of_nonneg_left (phi_high d a hd0 ha ha1) hc
    have h5 : c*(1-phi d a) ≤ c*(1-b) := by grind
    have h6 := Rat.le_of_mul_le_mul_left h5 hcpos
    grind

-- A second trajectory sampled in k-step blocks. At each block, a stochastic
-- comparison at shift s supplies relative likelihood inequalities against
-- the first trajectory at the same shift. The latter is a Survival above.
theorem block_comparison (d c : Rat) (hd0 : 0 ≤ d) (hd1 : d ≤ 1)
    (hc0 : 1 ≤ c) (hc1 : c ≤ 1+d/2) (S : Survival d) (k : Nat)
    (w : Nat → Int → Rat) (hinit : ∀ i, w 0 i ≤ S.u 0 i)
    (hblock : ∀ j (s : Int), (∀ i, w j i ≤ S.u (j*k) (i-s)) →
       ∀ i, w (j+1) i ≤ c*S.u ((j+1)*k) (i-s) ∧
          1-S.u ((j+1)*k) (i-s) ≤ c*(1-w (j+1) i)) :
    ∀ j i, w j i ≤ S.u (j*k) (i-2*(j:Int)) := by
  intro j
  induction j with
  | zero => simpa using hinit
  | succ j ih =>
    intro i
    let s : Int := 2*(j:Int)
    have hb := hblock j s ih i
    have hbnd := S.bounds ((j+1)*k) (i-s)
    have ha := relative_absorption d _ _ c hd0 hd1 hbnd.1 hbnd.2 hc0 hc1 hb.1 hb.2
    have hs := spatial_amplification d hd0 hd1 S ((j+1)*k) 1 (i-s)
    change phi d (S.u ((j+1)*k) (i-s)) ≤ S.u ((j+1)*k) (i-s-2) at hs
    have he : i-s-2 = i-2*((j+1:Nat):Int) := by dsimp [s]; omega
    rw [he] at hs
    exact Rat.le_trans ha hs

-- Fekete's finite-block lower bound; a real superadditive sequence has the
-- identical algebraic proof. No asymptotic or probabilistic premise hidden.
theorem superadditive_blocks (b : Nat → Rat)
    (h : ∀ m n, b m+b n ≤ b (m+n)) (k q r : Nat) :
    (q:Rat)*b k+b r ≤ b (q*k+r) := by
  induction q with
  | zero => simp; grind
  | succ q ih =>
    have h1 : (q:Rat)*b k+b r+b k ≤ b (q*k+r)+b k := by grind
    have h2 := h (q*k+r) k
    have h3 := Rat.le_trans h1 h2
    have hn : (q+1)*k+r = q*k+r+k := by simp [Nat.succ_mul, Nat.add_comm, Nat.add_left_comm]
    rw [hn]
    have hc : ((q+1:Nat):Rat) = (q:Rat)+1 := by simp
    rw [hc]
    grind

-- Conditional finite-law plus weight for a defective leaf model is
-- p*r^2/phi(2*p-1,r). It eventually dominates every smaller bias p'.
theorem effective_plus_weight (p p' r : Rat) (hr0 : 0 ≤ r)
    (h : (p+p'*(2*p-1))*(1-r) ≤ p-p') :
    p'*phi (2*p-1) r ≤ p*r*r := by
  have h1 := Rat.mul_le_mul_of_nonneg_right h hr0
  unfold phi
  grind

-- Exact polynomial Taylor upper bound for the balanced-sign CDF update.
-- x and y are CDFs at the favorable and adverse shifted thresholds.
-- Error e bounds the one-sided linearization relative to the local density
-- f; R bounds the quadratic plus increment. The negative quadratic min
-- term is genuinely nonpositive. This is the critical barrier calculation.
theorem critical_taylor (u f x y s t e R : Rat)
    (hu0 : 0 ≤ u) (hu1 : u ≤ 1)
    (hx : x-u ≤ f*(s+e)) (hy : y-u ≤ f*(t+e))
    (hsq : (x-u)*(x-u) ≤ R) :
    (x*x+2*y-y*y)/2 ≤ u+f*(u*s+(1-u)*t+e)+R/2 := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hx hu0
  have h2 := Rat.mul_le_mul_of_nonneg_left hy (show 0 ≤ 1-u by grind)
  have h3 : 0 ≤ (y-u)*(y-u) := by
    by_cases h : 0 ≤ y-u
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ u-y := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  grind

-- Averaging the two shifts replaces their random sizes by their means a,b.
-- The averaged Taylor/crossing errors are additive; this lemma proves that
-- the lower quantile velocity v really gives a supersolution CDF.
theorem critical_barrier_margin (u f v a b e r t : Rat)
    (hf : 0 ≤ f) (hmargin : v+e ≤ a*u-b*(1-u)) (herr : r ≤ f*e)
    (hstep : t ≤ u+f*(v-a*u+b*(1-u))+r) : t ≤ u := by
  have h := Rat.mul_le_mul_of_nonneg_left hmargin hf
  grind

end DerridaBallistic42

#print axioms DerridaBallistic42.phi_increases
#print axioms DerridaBallistic42.phi_bounds
#print axioms DerridaBallistic42.phi_mono
#print axioms DerridaBallistic42.phi_low
#print axioms DerridaBallistic42.phi_high
#print axioms DerridaBallistic42.amp_bounds
#print axioms DerridaBallistic42.amp_increases
#print axioms DerridaBallistic42.amp_low
#print axioms DerridaBallistic42.amp_high
#print axioms DerridaBallistic42.iterated_shift
#print axioms DerridaBallistic42.spatial_amplification
#print axioms DerridaBallistic42.median_upper
#print axioms DerridaBallistic42.median_lower

#print axioms DerridaBallistic42.relative_absorption
#print axioms DerridaBallistic42.block_comparison
#print axioms DerridaBallistic42.superadditive_blocks
#print axioms DerridaBallistic42.effective_plus_weight
#print axioms DerridaBallistic42.critical_taylor
#print axioms DerridaBallistic42.critical_barrier_margin
