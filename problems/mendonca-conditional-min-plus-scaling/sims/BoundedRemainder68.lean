import Std

/-! Finite algebra and cumulative-order comparison for the bounded-remainder
min-plus theorem. The analytic kernel, logistic estimates and asymptotics
remain conventional proofs. -/
namespace BoundedRemainder68

/-- The factor occurring in the exact stationary residual of r(x). -/
theorem residualFactor (r s h : Rat) (hh : h*2*(1+s)=r*s*(2+s))
    (hr : 0 <= r) (hs : 0 <= s) : h <= r*s := by
  have h1 := Rat.mul_nonneg hr (Rat.mul_nonneg hs hs)
  apply Rat.le_of_mul_le_mul_left (c:=2*(1+s)) _ (by grind)
  grind

/-- Lower stationary reserve from a bounded spatial correction. -/
theorem lowerReserve (kap v h d : Rat)
    (hh : h <= kap*(1-v)+kap*v/4)
    (hd : kap-kap*v/4 <= d) : kap*v/2 <= d-h := by
  grind

/-- Keep half the logistic cutoff margin instead of throwing it away. -/
theorem retainedCutoff (K c m M B Ld delta : Rat)
    (hK : K <= 1)
    (hreserve : M*B*((1-delta)+K*(1+Ld)) <= c*m/2) :
    M*B*(1-delta) + c*(1-K)*m/2 <=
      c*(1-K)*m + K*M*B*(1-delta-(1+Ld)*(1-K)) := by
  have h := Rat.mul_le_mul_of_nonneg_left hreserve (show 0 <= 1-K by grind)
  grind

/-- If the lower bound is weakened by the exceptional event, keeping its
nonnegative complement yields the full first-moment coefficient. -/
theorem goodEventReserve (m v p good bad delta change : Rat)
    (hm : 0 <= m) (hbad : bad <= v*p) (hs : good+bad=delta)
    (hgood : m*good <= change) : m*(delta-v*p) <= change := by
  have hle : delta-v*p <= good := by grind
  exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hle hm) hgood

/-- Discrete integration by parts with varying nonnegative cumulative weights. -/
def diffSum (f w : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => diffSum f w n + (f (n+1)-f n)*w n

/-- This stronger boundary form makes the cumulative comparison inductive.
Only the prefix through n is assumed ordered. -/
theorem diffSumBoundary (f g w : Nat → Rat) (n : Nat)
    (hzero : f 0 = g 0) (hfg : ∀ i, i <= n → f i <= g i)
    (hw : ∀ i, i < n → w i <= w (i-1)) :
    (g n-f n)*w (n-1) <= diffSum g w n-diffSum f w n := by
  induction n with
  | zero => simp [diffSum,hzero] <;> grind
  | succ n ih =>
    have hp := ih (fun i hi => hfg i (by omega)) (fun i hi => hw i (by omega))
    have hdn : 0 <= g n-f n := by
      have := hfg n (by omega)
      grind
    have hb := Rat.mul_le_mul_of_nonneg_left (hw n (by omega)) hdn
    simp only [diffSum, Nat.succ_sub_one]
    grind

/-- A nondecreasing cumulative function has nonnegative difference weights. -/
theorem diffSumMonoWeight (f w W : Nat → Rat) (n : Nat)
    (hf : ∀ i, i < n → f i <= f (i+1))
    (hw : ∀ i, i < n → w i <= W i) :
    diffSum f w n <= diffSum f W n := by
  induction n with
  | zero => simp [diffSum]
  | succ n ih =>
    have hp := ih (fun i hi => hf i (by omega)) (fun i hi => hw i (by omega))
    have hfn : 0 <= f (n+1)-f n := by
      have := hf n (by omega)
      grind
    have h := Rat.mul_le_mul_of_nonneg_left (hw n (by omega)) hfn
    simp only [diffSum]
    grind

/-- For threshold n+1, the literal convolution depends only on the prefix n. -/
def conv (f : Nat → Rat) (n : Nat) : Rat :=
  diffSum f (fun i => f (n-i)) n

theorem convolutionMonotone (f g : Nat → Rat) (n : Nat)
    (hf : ∀ i j, i <= j → f i <= f j)
    (hg : ∀ i j, i <= j → g i <= g j)
    (hzero : f 0 = g 0) (hnonneg : 0 <= g 0)
    (hfg : ∀ i, i <= n → f i <= g i) : conv f n <= conv g n := by
  unfold conv
  let w : Nat → Rat := fun i => f (n-i)
  let W : Nat → Rat := fun i => g (n-i)
  have h1 := diffSumMonoWeight f w W n (fun i _ => hf i (i+1) (by omega))
    (fun i _ => hfg (n-i) (by omega))
  have h2 := diffSumBoundary f g W n hzero hfg (fun i _ => hg (n-i) (n-(i-1)) (by omega))
  have hgn : 0 <= g n-f n := by
    have := hfg n (by omega)
    grind
  have hW : 0 <= W (n-1) := by
    unfold W
    exact Rat.le_trans hnonneg (hg 0 _ (by omega))
  have h3 := Rat.mul_nonneg hgn hW
  change diffSum f w n <= diffSum g W n
  grind

/-- Positive-root ordering without introducing an irrational sqrt into Rat. -/
theorem positiveRootComparison (x y K L : Rat)
    (hy : 2 <= y) (hKL : K <= L)
    (hx : x*x-2*x <= K) (hyq : L <= y*y-2*y) : x <= y := by
  by_cases h : x <= y
  · exact h
  · have hp : 0 < (x-y)*(x+y-2) := Rat.mul_pos (by grind) (by grind)
    grind

/-- Full all-order comparison between stationary sub- and supersolutions.
The supersolution must use the positive root branch. -/
theorem stationarySequenceComparison (f g : Nat → Rat)
    (hf : ∀ i j, i <= j → f i <= f j)
    (hg : ∀ i j, i <= j → g i <= g j)
    (hzero : f 0 = 0 ∧ g 0 = 0)
    (hfq : ∀ n, f (n+1)*f (n+1)-2*f (n+1) <= conv f n)
    (hgq : ∀ n, conv g n <= g (n+1)*g (n+1)-2*g (n+1))
    (hpos : ∀ n, 2 <= g (n+1)) : ∀ n, f n <= g n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    cases n with
    | zero => grind
    | succ n =>
      have hfg : ∀ i, i <= n → f i <= g i := fun i hi => ih i (by omega)
      have hconv := convolutionMonotone f g n hf hg (by grind) (by grind) hfg
      exact positiveRootComparison _ _ _ _ (hpos n) hconv (hfq n) (hgq n)

#print axioms residualFactor
#print axioms lowerReserve
#print axioms retainedCutoff
#print axioms goodEventReserve
#print axioms diffSumBoundary
#print axioms diffSumMonoWeight
#print axioms convolutionMonotone
#print axioms positiveRootComparison
#print axioms stationarySequenceComparison
end BoundedRemainder68
