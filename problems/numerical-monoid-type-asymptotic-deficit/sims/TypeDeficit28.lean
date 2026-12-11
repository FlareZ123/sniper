import Std

/-! Finite rank-profile interpolation for a normal graded poset.
No external axioms. The graph of the poset and the use of Macaulay's theorem
are handled in the accompanying mathematical proof, not assumed as Lean theorems.
All finite aggregation and the optimal supporting-line choice are checked here. -/
namespace TypeDeficit28
open Lean.Grind

def rs (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => rs f n + f n

theorem rs_congr_le (f g : Nat → Rat) (n : Nat)
    (h : ∀ i, i < n → f i ≤ g i) : rs f n ≤ rs g n := by
  induction n with
  | zero => simp [rs] <;> grind (ematch := 0)
  | succ n ih =>
    rw [rs, rs]
    have hp := ih (fun i hi => h i (by omega))
    have hq := h n (by omega)
    grind (ematch := 0)

theorem rs_nonneg (f : Nat → Rat) (n : Nat)
    (h : ∀ i, i < n → 0 ≤ f i) : 0 ≤ rs f n := by
  induction n with
  | zero => simp [rs] <;> grind (ematch := 0)
  | succ n ih =>
    rw [rs]
    have hp := ih (fun i hi => h i (by omega))
    have hq := h n (by omega)
    grind (ematch := 0)

theorem rs_add (f g : Nat → Rat) (n : Nat) :
    rs (fun i => f i + g i) n = rs f n + rs g n := by
  induction n with
  | zero => simp [rs] <;> grind (ematch := 0)
  | succ n ih => rw [rs, rs, rs, ih]; grind (ematch := 0)

theorem rs_smul (c : Rat) (f : Nat → Rat) (n : Nat) :
    rs (fun i => c * f i) n = c * rs f n := by
  induction n with
  | zero => simp [rs] <;> grind (ematch := 0)
  | succ n ih => rw [rs, rs, ih]; grind (ematch := 0)

-- p is the fraction of a rank consisting of maximal elements;
-- q is the fraction belonging to the downset. Normality gives p+q' ≤ q.
theorem mass_flow (p q : Nat → Rat) (n : Nat)
    (h : ∀ i, i < n → p i + q (i+1) ≤ q i) :
    rs p n + q n ≤ q 0 := by
  induction n with
  | zero => simp [rs] <;> grind (ematch := 0)
  | succ n ih =>
    rw [rs]
    have hp := ih (fun i hi => h i (by omega))
    have hq := h n (by omega)
    grind (ematch := 0)

-- Summation by parts yields E cumulative rank size ≤ |O|.
theorem volume_flow (P p q : Nat → Rat) (n : Nat)
    (hP : ∀ i, i < n → 0 ≤ P i)
    (h : ∀ i, i < n → p i + q (i+1) ≤ q i) :
    rs (fun i => p i * rs P (i+1)) n + q n * rs P n ≤
      rs (fun i => q i * P i) n := by
  induction n with
  | zero => simp [rs] <;> grind (ematch := 0)
  | succ n ih =>
    change rs (fun i => p i * rs P (i+1)) n + p n * (rs P n + P n) + q (n+1) * (rs P n + P n) ≤ rs (fun i => q i * P i) n + q n * P n
    have hp := ih (fun i hi => hP i (by omega)) (fun i hi => h i (by omega))
    have hq := h n (by omega)
    have hz : 0 ≤ rs P (n+1) := rs_nonneg P (n+1) hP
    have hm := Rat.mul_le_mul_of_nonneg_right hq hz
    simp only [rs] at hm
    grind (ematch := 0)

-- A supporting line to the rank-size / cumulative-size curve supplies
-- an exact bound on the number of maximal elements. We use a scaled line
-- z*P_i ≤ b+d*C_i, avoiding division and any real-analytic premise.
theorem scaled_support_bound (P p q : Nat → Rat) (n : Nat) (z b d m : Rat)
    (hP : ∀ i, i < n → 0 ≤ P i)
    (hp : ∀ i, i < n → 0 ≤ p i)
    (hq0 : q 0 ≤ 1) (hqn : 0 ≤ q n)
    (hf : ∀ i, i < n → p i + q (i+1) ≤ q i)
    (hb : 0 ≤ b) (hd : 0 ≤ d)
    (hs : ∀ i, i < n → z * P i ≤ b + d * rs P (i+1))
    (hv : rs (fun i => q i * P i) n ≤ m) :
    z * rs (fun i => p i * P i) n ≤ b + d * m := by
  have hmass := mass_flow p q n hf
  have hvol := volume_flow P p q n hP hf
  have hsumP : 0 ≤ rs P n := rs_nonneg P n hP
  have H := rs_congr_le
    (fun i => z * (p i * P i))
    (fun i => b * p i + d * (p i * rs P (i+1))) n
    (fun i hi => by
      have H1 := hs i hi
      have H2 := hp i hi
      have H3 := Rat.mul_le_mul_of_nonneg_left H1 H2
      grind)
  rw [rs_smul, rs_add, rs_smul, rs_smul] at H
  have hmass' : rs p n ≤ 1 := by grind (ematch := 0)
  have hprod := Rat.mul_nonneg hqn hsumP
  have hvol' : rs (fun i => p i * rs P (i+1)) n ≤ m := by grind (ematch := 0)
  have h1 := Rat.mul_le_mul_of_nonneg_left hmass' hb
  have h2 := Rat.mul_le_mul_of_nonneg_left hvol' hd
  grind (ematch := 0)

-- Positive, log-concave rank sizes have increasing consecutive ratios P_i/P_(i+1).
-- This is formulated directly as a cross-product to avoid division.
theorem ratio_order (P : Nat → Rat) (hP : ∀ i, 0 < P i)
    (hL : ∀ i, P i * P (i+2) ≤ P (i+1) * P (i+1))
    (i j : Nat) (hij : i ≤ j) : P i * P (j+1) ≤ P (i+1) * P j := by
  induction j with
  | zero =>
    have : i = 0 := by omega
    subst i
    grind (ematch := 0)
  | succ j ih =>
    by_cases h : i = j+1
    · subst i; grind (ematch := 0)
    have h0 := ih (by omega)
    have h1 := hL j
    have H0 := hP (i+1)
    have H2 := hP (j+1)
    have H3 := hP (j+2)
    have H4 := Rat.mul_le_mul_of_nonneg_right h0 (Rat.le_of_lt H3)
    have H5 := Rat.mul_le_mul_of_nonneg_left h1 (Rat.le_of_lt H0)
    have H6 : (P i * P (j+2)) * P (j+1) ≤ (P (i+1) * P (j+1)) * P (j+1) := by grind (ematch := 0)
    exact Rat.le_of_mul_le_mul_right H6 H2

-- z=P_(k+1), d=P_(k+1)-P_k, b=z*P_k-d*C_k.
-- The scaled affine objective increases up to k and decreases afterwards.
def lineValue (P : Nat → Rat) (k j : Nat) : Rat :=
    P (k+1) * P j - (P (k+1) - P k) * rs P (j+1)

theorem line_step (P : Nat → Rat) (k j : Nat) :
    lineValue P k (j+1) - lineValue P k j = P k * P (j+1) - P (k+1) * P j := by
  unfold lineValue
  rw [rs]
  grind (ematch := 0)

theorem line_le_peak (P : Nat → Rat) (hP : ∀ i, 0 < P i)
    (hL : ∀ i, P i * P (i+2) ≤ P (i+1) * P (i+1))
    (k j : Nat) : lineValue P k j ≤ lineValue P k k := by
  have hr := ratio_order P hP hL
  by_cases hj : j ≤ k
  · have aux : ∀ t, t ≤ k → lineValue P k t ≤ lineValue P k k := by
      intro t ht
      -- Induct on the distance from the chosen peak.
      let dist := k-t
      have heq : t+dist=k := by dsimp [dist]; omega
      have H : ∀ u v : Nat, u+v=k → lineValue P k u ≤ lineValue P k k := by
        intro u v
        induction v generalizing u with
        | zero =>
          intro he
          have hu : u = k := by omega
          rw [hu]
          exact Rat.le_refl
        | succ v ih =>
          intro he
          have H1 := ih (u+1) (by omega)
          have H2 := hr u k (by omega)
          have H3 := line_step P k u
          grind (ematch := 0)
      exact H t dist heq
    exact aux j hj
  · induction j with
    | zero => omega
    | succ j ih =>
      by_cases hh : j=k
      · subst j
        have hs := line_step P k k
        grind (ematch := 0)
      have H0 : ¬ j ≤ k := by omega
      have H1 := ih H0
      have H2 := hr k j (by omega)
      have H3 := line_step P k j
      grind (ematch := 0)

-- The intercept is nonnegative, since the rank-zero point has C_0=P_0.
theorem peak_nonneg (P : Nat → Rat) (hP : ∀ i, 0 < P i)
    (hL : ∀ i, P i * P (i+2) ≤ P (i+1) * P (i+1)) (k : Nat) :
    0 ≤ lineValue P k k := by
  have H := line_le_peak P hP hL k 0
  have H0 := hP k
  have H1 := hP 0
  have H2 : lineValue P k 0 = P k * P 0 := by unfold lineValue; simp [rs]; grind (ematch := 0)
  have H3 := Rat.mul_nonneg (Rat.le_of_lt H0) (Rat.le_of_lt H1)
  grind (ematch := 0)

-- Exact interpolation bound, valid for arbitrary finite normalized profiles
-- of a positive, nondecreasing log-concave rank sequence.
theorem interpolation (P p q : Nat → Rat) (n k : Nat) (m : Rat)
    (hP : ∀ i, 0 < P i)
    (hL : ∀ i, P i * P (i+2) ≤ P (i+1) * P (i+1))
    (hinc : P k ≤ P (k+1))
    (hp : ∀ i, i < n → 0 ≤ p i)
    (hq0 : q 0 ≤ 1) (hqn : 0 ≤ q n)
    (hf : ∀ i, i < n → p i + q (i+1) ≤ q i)
    (hv : rs (fun i => q i * P i) n ≤ m) :
    P (k+1) * rs (fun i => p i * P i) n ≤
      P (k+1) * P k + (P (k+1) - P k) * (m - rs P (k+1)) := by
  have hb := peak_nonneg P hP hL k
  have hs : ∀ i, i < n → P (k+1) * P i ≤ lineValue P k k +
      (P (k+1) - P k) * rs P (i+1) := by
    intro i _
    have H := line_le_peak P hP hL k i
    change P (k+1) * P i - (P (k+1) - P k) * rs P (i+1) ≤ lineValue P k k at H
    grind (ematch := 0)
  have H := scaled_support_bound P p q n (P (k+1)) (lineValue P k k)
      (P (k+1) - P k) m (fun i _ => by have H0 := hP i; grind (ematch := 0)) hp hq0 hqn hf hb
      (by grind (ematch := 0)) hs hv
  unfold lineValue at H
  grind (ematch := 0)

-- Finite Cauchy--Binet positivity: a 2-row matrix and a 2-column
-- matrix with all oriented two-by-two minors nonnegative have a product
-- with nonnegative determinant. Specializing to Toeplitz matrices proves
-- log-concavity of the convolution of nonnegative log-concave sequences
-- with interval support (the elementary Toeplitz implication is in prose).
theorem cb_minor (u v x y : Nat → Rat) (n : Nat)
    (huv : ∀ i j, i < j → j < n → u i * v j - u j * v i ≥ 0)
    (hxy : ∀ i j, i < j → j < n → x i * y j - y i * x j ≥ 0) :
    rs (fun i => u i * y i) n * rs (fun i => v i * x i) n ≤
      rs (fun i => u i * x i) n * rs (fun i => v i * y i) n := by
  induction n with
  | zero => simp [rs] <;> grind (ematch := 0)
  | succ n ih =>
    have hp := ih (fun i j hij hj => huv i j hij (by omega))
                  (fun i j hij hj => hxy i j hij (by omega))
    let A := rs (fun i => u i * x i) n
    let B := rs (fun i => u i * y i) n
    let C := rs (fun i => v i * x i) n
    let D := rs (fun i => v i * y i) n
    change B*C ≤ A*D at hp
    change (B+u n*y n)*(C+v n*x n) ≤ (A+u n*x n)*(D+v n*y n)
    have hterm : ∀ i, i < n → 0 ≤
        u i*x i*(v n*y n) + v i*y i*(u n*x n) -
          u i*y i*(v n*x n) - v i*x i*(u n*y n) := by
      intro i hi
      have H1 := huv i n hi (by omega)
      have H2 := hxy i n hi (by omega)
      have H3 := Rat.mul_nonneg H1 H2
      grind (ematch := 0)
    have hsum : 0 ≤ rs (fun i =>
        u i*x i*(v n*y n) + v i*y i*(u n*x n) -
          u i*y i*(v n*x n) - v i*x i*(u n*y n)) n := rs_nonneg _ n hterm
    have Hsum : rs (fun i =>
        u i*x i*(v n*y n) + v i*y i*(u n*x n) -
          u i*y i*(v n*x n) - v i*x i*(u n*y n)) n =
        (v n*y n)*A + (u n*x n)*D - (v n*x n)*B - (u n*y n)*C := by
      have Hfn : (fun i => u i*x i*(v n*y n) + v i*y i*(u n*x n) -
          u i*y i*(v n*x n) - v i*x i*(u n*y n)) =
          (fun i => (v n*y n)*(u i*x i) + (u n*x n)*(v i*y i) +
                    (-(v n*x n))*(u i*y i) + (-(u n*y n))*(v i*x i)) := by
        funext i; grind (ematch := 0)
      rw [Hfn, rs_add, rs_add, rs_add, rs_smul, rs_smul, rs_smul, rs_smul]
      change (v n*y n)*A + (u n*x n)*D + (-(v n*x n))*B + (-(u n*y n))*C = _
      grind (ematch := 0)
    rw [Hsum] at hsum
    grind (ematch := 0)

-- Monotone-likelihood-ratio comparison of finite normalized CDFs.
-- f,g are finite unnormalised masses. If their cross-products are ordered
-- on every prefix/tail pair, then their CDFs are ordered after normalization.
theorem cdf_cross (f g : Nat → Rat) (k l : Nat)
    (h : ∀ i, i < k → ∀ j, j < l → g i * f (k+j) ≤ f i * g (k+j)) :
    rs g k * rs (fun j => f (k+j)) l ≤ rs f k * rs (fun j => g (k+j)) l := by
  have hrow : ∀ i, i < k → g i * rs (fun j => f (k+j)) l ≤
      f i * rs (fun j => g (k+j)) l := by
    intro i hi
    have H := rs_congr_le (fun j => g i * f (k+j)) (fun j => f i * g (k+j)) l
      (fun j hj => h i hi j hj)
    rw [rs_smul, rs_smul] at H
    exact H
  have hrow' : ∀ i, i < k → rs (fun j => f (k+j)) l * g i ≤
      rs (fun j => g (k+j)) l * f i := by
    intro i hi
    have H := hrow i hi
    grind (ematch := 0)
  have H := rs_congr_le (fun i => rs (fun j => f (k+j)) l * g i)
      (fun i => rs (fun j => g (k+j)) l * f i) k hrow'
  rw [rs_smul, rs_smul] at H
  grind (ematch := 0)

theorem cdf_total (f g : Nat → Rat) (k l : Nat)
    (h : ∀ i, i < k → ∀ j, j < l → g i * f (k+j) ≤ f i * g (k+j)) :
    rs g k * (rs f k + rs (fun j => f (k+j)) l) ≤
      rs f k * (rs g k + rs (fun j => g (k+j)) l) := by
  have H := cdf_cross f g k l h
  grind (ematch := 0)

#print axioms mass_flow
#print axioms volume_flow
#print axioms scaled_support_bound
#print axioms ratio_order
#print axioms line_le_peak
#print axioms interpolation
#print axioms cb_minor
#print axioms cdf_total
end TypeDeficit28
