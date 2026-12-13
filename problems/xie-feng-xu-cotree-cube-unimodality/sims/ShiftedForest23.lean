import Std

namespace ShiftedForest23

-- Pascal definition, including zero outside the triangle.
def C : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => C n k + C n (k+1)

@[simp] theorem choose_zero (n : Nat) : C n 0 = 1 := by cases n <;> rfl

theorem choose_adjacent (n j : Nat) : (j+1)*C (n+1) (j+1) = (n+1)*C n j := by
  induction n generalizing j with
  | zero => cases j <;> simp [C]
  | succ n ih =>
    cases j with
    | zero =>
      have h := ih 0
      simp [C, choose_zero] at h ⊢
      omega
    | succ j =>
      have h1 := ih j
      have h2 := ih (j+1)
      simp only [C] at ⊢
      -- Do not expand the two adjacent lower-row binomial coefficients.
      grind [Nat.mul_add, Nat.add_mul, C]

-- A second binomial identity without subtraction of natural numbers.
theorem choose_rank (j l : Nat) :
    (l+1)*C (j+l+1) j = (j+1)*C (j+l+1) (j+1) := by
  induction j generalizing l with
  | zero =>
    have h := choose_adjacent l 0
    simpa [C, choose_zero] using h.symm
  | succ j ih =>
    have h := choose_adjacent (j+l+1) (j+1)
    have h' := choose_adjacent (j+l) j
    have hl := ih l
    -- Pascal in the row j+l+2, with j+1 chosen.
    have hp : C (j+1+l+1) (j+1) = C (j+l+1) j + C (j+l+1) (j+1) := by
      have he : j+1+l+1 = j+l+1+1 := by omega
      rw [he]
      rfl
    have h0 : (j+2)*C (j+1+l+1) (j+2) = (j+l+2)*C (j+l+1) (j+1) := by
      have he : j+1+l+1 = j+l+1+1 := by omega
      rw [he]
      exact h
    rw [hp, h0]
    grind [Nat.mul_add, Nat.add_mul]

-- Finite sum with an explicit range; no support or sign hypotheses hidden.
def sumN (f : Nat → Int) : Nat → Int
  | 0 => 0
  | m+1 => sumN f m + f m

theorem sumN_congr (f g : Nat → Int) (m : Nat) (h : ∀ i, i < m → f i = g i) :
    sumN f m = sumN g m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    simp only [sumN]
    rw [ih (fun i hi => h i (by omega)), h m (by omega)]

theorem sumN_add (f g : Nat → Int) (m : Nat) :
    sumN (fun i => f i + g i) m = sumN f m + sumN g m := by
  induction m with
  | zero => rfl
  | succ m ih => simp only [sumN, ih]; omega

theorem sumN_mul (c : Int) (f : Nat → Int) (m : Nat) :
    sumN (fun i => c * f i) m = c * sumN f m := by
  induction m with
  | zero => simp [sumN]
  | succ m ih => simp only [sumN, ih, Int.mul_add]

theorem sumN_le (f g : Nat → Int) (m : Nat) (h : ∀ i, i < m → f i ≤ g i) :
    sumN f m ≤ sumN g m := by
  induction m with
  | zero => simp [sumN]
  | succ m ih =>
    simp only [sumN]
    have h1 := ih (fun i hi => h i (by omega))
    have h2 := h m (by omega)
    omega

theorem sumN_head (f : Nat → Int) (m : Nat) :
    sumN f (m+1) = f 0 + sumN (fun i => f (i+1)) m := by
  induction m with
  | zero => simp [sumN]
  | succ m ih =>
    rw [show sumN f (m+1+1) = sumN f (m+1) + f (m+1) from rfl, ih]
    rw [show sumN (fun i => f (i+1)) (m+1) = sumN (fun i => f (i+1)) m + f (m+1) from rfl]
    omega

-- An explicit finite translated coefficient. With a supported on 0..alpha,
-- m=alpha-j+1 includes every term of [x^j] sum_k a(k)(x+t)^k.
def weight (j i : Nat) (t : Int) : Int := (C (j+i) j : Int)*t^i

def B (a : Nat → Int) (t : Int) (j m : Nat) : Int :=
  sumN (fun i => a (j+i)*weight j i t) m

theorem weight_nonneg (j i : Nat) (t : Int) (ht : 0 ≤ t) : 0 ≤ weight j i t := by
  unfold weight
  exact Int.mul_nonneg (by omega) (Int.pow_nonneg ht)

-- The first derivative sum: the last input a(j+m+1) is zero.
theorem derivative_sum (a : Nat → Int) (t : Int) (j m : Nat)
    (hz : a (j+m+1) = 0) :
    sumN (fun i => ((j+i+1 : Nat) : Int)*a (j+i+1)*weight j i t) (m+1) =
      ((j+1 : Nat) : Int)*B a t (j+1) m := by
  unfold B
  rw [← sumN_mul]
  simp only [sumN, hz, Int.mul_zero, Int.zero_mul, Int.add_zero]
  apply sumN_congr
  intro i hi
  have h := choose_adjacent (j+i) j
  have hc : ((j+1 : Nat) : Int)*(C (j+i+1) (j+1) : Int) =
      ((j+i+1 : Nat) : Int)*(C (j+i) j : Int) := by exact_mod_cast h
  have he : j+1+i = j+i+1 := by omega
  unfold weight
  rw [he]
  grind

-- Multiplying by the excess input rank i translates into a derivative.
theorem excess_sum (a : Nat → Int) (t : Int) (j m : Nat) :
    sumN (fun i => (i : Int)*a (j+i)*weight j i t) (m+1) =
      t*((j+1 : Nat) : Int)*B a t (j+1) m := by
  rw [sumN_head]
  simp only [Int.natCast_zero, Int.zero_mul, Int.zero_add]
  unfold B
  rw [← sumN_mul]
  apply sumN_congr
  intro i hi
  have h := choose_rank j i
  have hc : ((i+1 : Nat) : Int)*(C (j+i+1) j : Int) =
      ((j+1 : Nat) : Int)*(C (j+i+1) (j+1) : Int) := by exact_mod_cast h
  have he : j+1+i = j+(i+1) := by omega
  unfold weight
  rw [he]
  simp only [Int.pow_succ]
  grind

-- Generic transfer of a linear extension inequality, in either direction.
-- The graph-theoretic inputs are (k+1)a(k+1) >= (n-3k)a(k) and
-- (k+1)a(k+1) <= 2(alpha-k)a(k).  Here q is the intercept, s the slope.
theorem affine_sum (a : Nat → Int) (t q s : Int) (j m : Nat) :
    sumN (fun i => (q-s*((j+i : Nat) : Int))*a (j+i)*weight j i t) (m+1) =
      (q-s*(j : Int))*B a t j (m+1)-
      s*t*((j+1 : Nat) : Int)*B a t (j+1) m := by
  have h : sumN (fun i => (q-s*((j+i : Nat) : Int))*a (j+i)*weight j i t) (m+1) =
      sumN (fun i => (q-s*(j : Int))*(a (j+i)*weight j i t)+
        (-s)*((i : Int)*a (j+i)*weight j i t)) (m+1) := by
    apply sumN_congr
    intro i hi
    simp only [Int.natCast_add]
    grind
  rw [h, sumN_add, sumN_mul, sumN_mul, excess_sum]
  change (q-s*(j : Int))*B a t j (m+1)+(-s)*(t*((j+1 : Nat) : Int)*B a t (j+1) m) = _
  grind

theorem lower_transfer (a : Nat → Int) (t n : Int) (j m : Nat)
    (ht : 0 ≤ t) (hz : a (j+m+1) = 0)
    (h : ∀ k, ((k+1 : Nat) : Int)*a (k+1) ≥ (n-3*(k : Int))*a k) :
    (1+3*t)*((j+1 : Nat) : Int)*B a t (j+1) m ≥
      (n-3*(j : Int))*B a t j (m+1) := by
  have hh := sumN_le
    (fun i => (n-3*((j+i : Nat) : Int))*a (j+i)*weight j i t)
    (fun i => ((j+i+1 : Nat) : Int)*a (j+i+1)*weight j i t)
    (m+1) (fun i hi => Int.mul_le_mul_of_nonneg_right (h (j+i)) (weight_nonneg j i t ht))
  rw [affine_sum, derivative_sum a t j m hz] at hh
  grind

theorem upper_transfer (a : Nat → Int) (t alpha : Int) (j m : Nat)
    (ht : 0 ≤ t) (hz : a (j+m+1) = 0)
    (h : ∀ k, ((k+1 : Nat) : Int)*a (k+1) ≤ (2*alpha-2*(k : Int))*a k) :
    (1+2*t)*((j+1 : Nat) : Int)*B a t (j+1) m ≤
      (2*alpha-2*(j : Int))*B a t j (m+1) := by
  have hh := sumN_le
    (fun i => ((j+i+1 : Nat) : Int)*a (j+i+1)*weight j i t)
    (fun i => (2*alpha-2*((j+i : Nat) : Int))*a (j+i)*weight j i t)
    (m+1) (fun i hi => Int.mul_le_mul_of_nonneg_right (h (j+i)) (weight_nonneg j i t ht))
  rw [derivative_sum a t j m hz, affine_sum] at hh
  grind

-- For 0 <= t <= 21/2, the large-activity mean endpoint is strictly
-- beyond the translated upper-tail cutoff.  Use u=2t.
theorem upper_overlap (u : Int) (hu : 0 ≤ u) (hu' : u ≤ 21) :
    17*(24-u)*(3+u) ≥ 1224 := by
  have h := Int.mul_nonneg hu (show 0 ≤ 21-u by omega)
  grind

-- The small-activity mean endpoint is strictly inside the initial ascent
-- interval for n>=200 and a half-integral shift u/2 in [0,21/2].
theorem lower_overlap (u n j : Int) (hu : 0 ≤ u) (hu' : u ≤ 21)
    (hn : 200 ≤ n) (hj : 0 ≤ j) (hm : (5+2*u)*j ≤ n) :
    (8+3*u)*j+2+3*u < 2*n := by
  have h := Int.mul_nonneg hu hj
  have h' : 5*((8+3*u)*j) ≤ 8*n := by grind
  omega

-- Unimodality follows if no descent is followed by a strict ascent.
-- A strict local log-concavity determinant precludes a weak descent
-- followed immediately by a strict ascent.
theorem lc_no_valley (a b c : Int) (hb : 0 < b) (h1 : a ≥ b) (h2 : c > b) :
    b*b < a*c := by
  have h := Int.mul_le_mul_of_nonneg_right h1 (show 0 ≤ c by omega)
  have h' := Int.mul_lt_mul_of_pos_left h2 hb
  omega

def Unimodal (a : Nat → Int) (d : Nat) : Prop :=
  ∃ m, m ≤ d ∧ (∀ i, i < m → a i ≤ a (i+1)) ∧
    (∀ i, m ≤ i → i < d → a (i+1) ≤ a i)

theorem no_valley_unimodal (a : Nat → Int) (d : Nat)
    (h : ∀ i, i+1 < d → a (i+1) ≤ a i → a (i+2) ≤ a (i+1)) :
    Unimodal a d := by
  induction d with
  | zero => exact ⟨0, by omega, by omega, by omega⟩
  | succ d ih =>
    obtain ⟨m,hm,hup,hdown⟩ := ih (fun i hi => h i (by omega))
    by_cases hd : a (d+1) ≤ a d
    · refine ⟨m, by omega, hup, ?_⟩
      intro i hi hlt
      by_cases he : i=d
      · subst i; exact hd
      · exact hdown i hi (by omega)
    · have he : m=d := by
        by_cases hn : m=d
        · exact hn
        · exfalso
          have hmd : m ≤ d-1 := by omega
          have hd0 : 0 < d := by omega
          have hdec := hdown (d-1) hmd (by omega)
          have hnext := h (d-1) (by omega) hdec
          have h1 : d-1+1=d := by omega
          have h2 : d-1+2=d+1 := by omega
          rw [h1,h2] at hnext
          exact hd hnext
      refine ⟨d+1, by omega, ?_, by omega⟩
      intro i hi
      by_cases h0 : i=d
      · subst i; omega
      · exact hup i (by omega)

#print axioms choose_adjacent
#print axioms choose_rank
#print axioms derivative_sum
#print axioms excess_sum
#print axioms lower_transfer
#print axioms upper_transfer
#print axioms upper_overlap
#print axioms lower_overlap
#print axioms lc_no_valley
#print axioms no_valley_unimodal
end ShiftedForest23
