import Std

/-!
An all-index coefficient formalization of the dyadic row-polynomial
translation in MathOverflow question 509248. Polynomial coefficients are
represented as functions Nat → Nat; equality below is equality at every
coefficient, not equality at a finite collection of evaluations.
-/

namespace AlignedDyadic80

abbrev Poly := Nat → Nat

def pzero : Poly := fun _ => 0
def pone : Poly
  | 0 => 1
  | _ + 1 => 0

def padd (p q : Poly) : Poly := fun k => p k + q k
def scale (a : Nat) (p : Poly) : Poly := fun k => a * p k
def shift (p : Poly) : Poly
  | 0 => 0
  | k + 1 => p k

def shifts : Nat → Poly → Poly
  | 0, p => p
  | k + 1, p => shift (shifts k p)

def psum : Nat → (Nat → Poly) → Poly
  | 0, _ => pzero
  | n + 1, f => padd (f 0) (psum n (fun k => f (k + 1)))

@[simp] theorem padd_zero (p : Poly) : padd p pzero = p := by
  funext k
  simp [padd, pzero]

@[simp] theorem zero_padd (p : Poly) : padd pzero p = p := by
  funext k
  simp [padd, pzero]

theorem padd_assoc (p q r : Poly) : padd (padd p q) r = padd p (padd q r) := by
  funext k
  simp [padd, Nat.add_assoc]

theorem padd_swap (a b c d : Poly) :
    padd (padd a b) (padd c d) = padd (padd a c) (padd b d) := by
  funext k
  simp [padd]
  omega

@[simp] theorem scale_zero (p : Poly) : scale 0 p = pzero := by
  funext k
  simp [scale, pzero]

@[simp] theorem scale_one (p : Poly) : scale 1 p = p := by
  funext k
  simp [scale]

theorem scale_add (a b : Nat) (p : Poly) :
    scale (a + b) p = padd (scale a p) (scale b p) := by
  funext k
  simp [scale, padd, Nat.add_mul]

@[simp] theorem shift_zero : shift pzero = pzero := by
  funext k
  cases k <;> rfl

theorem shift_add (p q : Poly) : shift (padd p q) = padd (shift p) (shift q) := by
  funext k
  cases k <;> simp [shift, padd]

theorem scale_shift (a : Nat) (p : Poly) : scale a (shift p) = shift (scale a p) := by
  funext k
  cases k <;> simp [scale, shift]

@[simp] theorem psum_zero (n : Nat) : psum n (fun _ => pzero) = pzero := by
  induction n with
  | zero => rfl
  | succ n ih => simpa [psum] using ih

theorem psum_add (n : Nat) (f g : Nat → Poly) :
    psum n (fun k => padd (f k) (g k)) = padd (psum n f) (psum n g) := by
  induction n generalizing f g with
  | zero => simp [psum]
  | succ n ih =>
    simp only [psum, ih]
    exact padd_swap _ _ _ _

theorem psum_shift (n : Nat) (f : Nat → Poly) :
    psum n (fun k => shift (f k)) = shift (psum n f) := by
  induction n generalizing f with
  | zero => simp [psum]
  | succ n ih => simp only [psum, ih, shift_add]

theorem psum_congr {n : Nat} {f g : Nat → Poly}
    (h : ∀ k, k < n → f k = g k) : psum n f = psum n g := by
  induction n generalizing f g with
  | zero => rfl
  | succ n ih =>
    simp only [psum]
    rw [h 0 (by omega)]
    congr 1
    apply ih
    intro k hk
    exact h (k + 1) (by omega)

theorem psum_snoc (n : Nat) (f : Nat → Poly) :
    psum (n + 1) f = padd (psum n f) (f n) := by
  induction n generalizing f with
  | zero => simp [psum]
  | succ n ih =>
    change padd (f 0) (psum (n + 1) (fun k => f (k + 1))) =
      padd (padd (f 0) (psum n (fun k => f (k + 1)))) (f (n + 1))
    rw [ih]
    exact (padd_assoc _ _ _).symm

def row : Nat → Poly
  | 0 => pone
  | n + 1 => padd (row n) (shift (row ((n + 1) / 2)))
termination_by n => n
decreasing_by all_goals omega

@[simp] theorem row_zero : row 0 = pone := by rw [row]

theorem row_succ (n : Nat) :
    row (n + 1) = padd (row n) (shift (row ((n + 1) / 2))) := by
  rw [row]

theorem coefficient_support (k n : Nat) (hn : n < 2 ^ k) : row n (k + 1) = 0 := by
  induction k generalizing n with
  | zero =>
    have : n = 0 := by simp only [Nat.pow_zero] at hn; omega
    subst n
    simp [row_zero, pone]
  | succ k ih =>
    induction n with
    | zero => simp [row_zero, pone]
    | succ n ihn =>
      have hprev : n < 2 ^ (k + 1) := by omega
      have hhalf : (n + 1) / 2 < 2 ^ k := by
        rw [Nat.pow_succ] at hn
        omega
      rw [row_succ]
      simp only [padd, shift]
      rw [ihn hprev, ih _ hhalf]

def reverse (d : Nat) (p : Poly) : Poly :=
  fun k => if k ≤ d then p (d - k) else 0

@[simp] theorem reverse_zero (d : Nat) : reverse d pzero = pzero := by
  funext k
  simp [reverse, pzero]

theorem reverse_add (d : Nat) (p q : Poly) :
    reverse d (padd p q) = padd (reverse d p) (reverse d q) := by
  funext k
  simp only [reverse, padd]
  split <;> simp

theorem reverse_scale (d a : Nat) (p : Poly) :
    reverse d (scale a p) = scale a (reverse d p) := by
  funext k
  simp only [reverse, scale]
  split <;> simp

theorem reverse_psum (d n : Nat) (f : Nat → Poly) :
    reverse d (psum n f) = psum n (fun k => reverse d (f k)) := by
  induction n generalizing f with
  | zero => simp [psum]
  | succ n ih => simp only [psum, reverse_add, ih]

theorem shifts_coeff (a j : Nat) (p : Poly) :
    shifts a p j = if a ≤ j then p (j - a) else 0 := by
  induction a generalizing j with
  | zero => simp [shifts]
  | succ a ih =>
    cases j with
    | zero => simp [shifts, shift]
    | succ j => simpa [shifts, shift] using ih j

theorem reverse_shifts (d a : Nat) (ha : a ≤ d) (p : Poly) :
    reverse d (shifts a p) = reverse (d - a) p := by
  funext j
  simp only [reverse, shifts_coeff]
  by_cases hj : j ≤ d - a
  · have hjd : j ≤ d := by omega
    have haj : a ≤ d - j := by omega
    have heq : d - j - a = d - a - j := by omega
    simp [hj, hjd, haj, heq]
  · by_cases hjd : j ≤ d
    · have haj : ¬ a ≤ d - j := by omega
      simp [hj, hjd, haj]
    · simp [hj, hjd]


/- The coefficient representation and elementary polynomial identities above
   follow Agent 41's source.  The all-b argument below is independent of
   dyadic_translation and reversed_row_translation: neither is imported. -/

def kernel (b m k : Nat) : Poly :=
  row (if k ≤ m then b * 2 ^ (m - k) else (b + 1) / 2)

def aligned (b m r : Nat) : Poly :=
  psum (m + 2) (fun k => scale (row r k) (shifts k (kernel b m k)))

theorem kernel_zero (b m : Nat) : kernel b m 0 = row (b * 2 ^ m) := by
  simp [kernel]

theorem kernel_step (b m k : Nat) : kernel b (m + 1) (k + 1) = kernel b m k := by
  simp [kernel, Nat.add_sub_add_right]

theorem aligned_zero (b m : Nat) : aligned b m 0 = row (b * 2 ^ m) := by
  unfold aligned
  simp only [psum, row_zero, pone, shifts, scale_one, scale_zero,
    psum_zero, padd_zero]
  exact kernel_zero b m

theorem aligned_step (b m r : Nat) :
    aligned b (m + 1) (r + 1) =
      padd (aligned b (m + 1) r) (shift (aligned b m ((r + 1) / 2))) := by
  unfold aligned
  rw [row_succ]
  simp only [padd, scale_add, psum_add]
  congr 1
  change padd (scale 0 (kernel b (m + 1) 0))
    (psum (m + 2) (fun k => scale (row ((r + 1) / 2) k)
      (shifts (k + 1) (kernel b (m + 1) (k + 1))))) =
    shift (psum (m + 2) (fun k => scale (row ((r + 1) / 2) k)
      (shifts k (kernel b m k))))
  simp only [scale_zero, zero_padd, kernel_step, shifts, scale_shift]
  exact psum_shift _ _

/-- Inclusive translation at every dyadically aligned base, including b=0.
    At the last k=m+1 term the kernel is row ((b+1)/2), not row (b/2). -/
theorem aligned_translation (b m r : Nat) (hr : r ≤ 2 ^ m) :
    row (b * 2 ^ m + r) = aligned b m r := by
  induction m generalizing r with
  | zero =>
    have h : r = 0 ∨ r = 1 := by simp only [Nat.pow_zero] at hr; omega
    rcases h with rfl | rfl
    · exact (aligned_zero b 0).symm
    · simp only [Nat.pow_zero, Nat.mul_one]
      rw [row_succ]
      funext j
      cases j with
      | zero => simp [aligned, psum, kernel, row, scale, padd, shifts, shift, pone, pzero]
      | succ j =>
        simp [aligned, psum, kernel, row, scale, padd, shifts, shift, pone, pzero]
  | succ m ih =>
    induction r with
    | zero => exact (aligned_zero b (m + 1)).symm
    | succ r ihr =>
      have hprev : r ≤ 2 ^ (m + 1) := by omega
      have hhalf : (r + 1) / 2 ≤ 2 ^ m := by
        rw [Nat.pow_succ] at hr
        omega
      have hdiv :
          (b * 2 ^ (m + 1) + r + 1) / 2 = b * 2 ^ m + (r + 1) / 2 := by
        simp only [Nat.pow_succ, ← Nat.mul_assoc]
        omega
      rw [Nat.add_succ, row_succ, aligned_step, ihr hprev, hdiv, ih _ hhalf]

theorem aligned_translation_inclusive (b m r : Nat) (hr : r ≤ 2 ^ m) :
    row (b * 2 ^ m + r) =
      padd
        (psum (m + 1) (fun k =>
          scale (row r k) (shifts k (row (b * 2 ^ (m - k))))))
        (scale (row r (m + 1))
          (shifts (m + 1) (row ((b + 1) / 2)))) := by
  rw [aligned_translation b m r hr]
  unfold aligned
  rw [psum_snoc (m + 1)]
  have hlast : kernel b m (m + 1) = row ((b + 1) / 2) := by
    have hnot : ¬ m + 1 ≤ m := by omega
    simp [kernel, hnot]
  rw [hlast]
  congr 1
  apply psum_congr
  intro k hk
  have hkm : k ≤ m := by omega
  simp [kernel, hkm]

theorem aligned_translation_open (b m r : Nat) (hr : r < 2 ^ m) :
    row (b * 2 ^ m + r) =
      psum (m + 1) (fun k =>
        scale (row r k) (shifts k (row (b * 2 ^ (m - k))))) := by
  rw [aligned_translation_inclusive b m r (by omega)]
  rw [coefficient_support m r hr, scale_zero, padd_zero]

theorem pow_two_pos (m : Nat) : 0 < 2 ^ m := by
  induction m with
  | zero => decide
  | succ m ih => rw [Nat.pow_succ]; omega

theorem pow_two_mono {a b : Nat} (h : a ≤ b) : 2 ^ a ≤ 2 ^ b := by
  induction b generalizing a with
  | zero =>
    have : a = 0 := by omega
    subst a
    exact Nat.le_refl _
  | succ b ih =>
    by_cases hab : a ≤ b
    · have hp := ih hab
      rw [Nat.pow_succ]
      omega
    · have : a = b + 1 := by omega
      subst a
      exact Nat.le_refl _

/-- Actual floor-log2 on every dyadic interval; no floor-log bridge is assumed. -/
theorem log2_dyadic_interval (m r : Nat) (hr : r < 2 ^ m) :
    (2 ^ m + r).log2 = m := by
  induction m generalizing r with
  | zero =>
    have : r = 0 := by simp only [Nat.pow_zero] at hr; omega
    subst r
    rfl
  | succ m ih =>
    have hp := pow_two_pos m
    have htwo : 2 ≤ 2 ^ (m + 1) + r := by rw [Nat.pow_succ]; omega
    rw [Nat.log2_def, if_pos htwo]
    have hdiv : (2 ^ (m + 1) + r) / 2 = 2 ^ m + r / 2 := by
      rw [Nat.pow_succ]
      omega
    have hhalf : r / 2 < 2 ^ m := by rw [Nat.pow_succ] at hr; omega
    rw [hdiv, ih _ hhalf]

theorem log2_bounds (n : Nat) (hn : 0 < n) :
    2 ^ n.log2 ≤ n ∧ n < 2 ^ (n.log2 + 1) := by
  revert hn
  refine Nat.strongRecOn
    (motive := fun n => 0 < n →
      2 ^ n.log2 ≤ n ∧ n < 2 ^ (n.log2 + 1)) n ?_
  intro n ih hn
  by_cases htwo : 2 ≤ n
  · have hsmall : n / 2 < n := by omega
    have hpos : 0 < n / 2 := by omega
    have hb := ih (n / 2) hsmall hpos
    rw [Nat.log2_def, if_pos htwo]
    simp only [Nat.pow_succ] at hb ⊢
    omega
  · have : n = 1 := by omega
    subst n
    decide

/-- Source grade ell(n)+1, including ell(0)=-1. -/
def grade (n : Nat) : Nat := if n = 0 then 0 else n.log2 + 1

def Q (n : Nat) : Poly := reverse (grade n) (row n)

theorem grade_dyadic_interval (m r : Nat) (hr : r < 2 ^ m) :
    grade (2 ^ m + r) = m + 1 := by
  have hp := pow_two_pos m
  have hn : 2 ^ m + r ≠ 0 := by omega
  simp only [grade, if_neg hn, log2_dyadic_interval m r hr]

theorem grade_pow_two (m : Nat) : grade (2 ^ m) = m + 1 := by
  simpa using grade_dyadic_interval m 0 (pow_two_pos m)

theorem grade_le (m r : Nat) (hr : r < 2 ^ m) : grade r ≤ m := by
  by_cases hz : r = 0
  · simp [grade, hz]
  · have hb := log2_bounds r (by omega)
    simp only [grade, if_neg hz]
    by_cases h : r.log2 + 1 ≤ m
    · exact h
    · have hml : m ≤ r.log2 := by omega
      have hp := pow_two_mono hml
      omega

/-- Every coefficient above the actual source grade vanishes. -/
theorem coefficient_support_grade (n k : Nat) (hk : grade n < k) : row n k = 0 := by
  by_cases hz : n = 0
  · subst n
    have hkpos : 0 < k := by simpa [grade] using hk
    cases k with
    | zero => omega
    | succ k => simp [row_zero, pone]
  · have hn : 0 < n := by omega
    have hb := log2_bounds n hn
    cases k with
    | zero => omega
    | succ k =>
      have hgrade : n.log2 + 1 ≤ k := by
        simp only [grade, if_neg hz] at hk
        omega
      have hp := pow_two_mono hgrade
      exact coefficient_support k n (by omega)

theorem psum_truncate (a b : Nat) (hab : a ≤ b) (f : Nat → Poly)
    (hz : ∀ k, a ≤ k → k < b → f k = pzero) :
    psum b f = psum a f := by
  induction b generalizing a f with
  | zero =>
    have : a = 0 := by omega
    subst a
    rfl
  | succ b ih =>
    by_cases hab' : a ≤ b
    · rw [psum_snoc b, ih a hab' f (by
        intro k hk hkb
        exact hz k hk (by omega)), hz b hab' (by omega), padd_zero]
    · have : a = b + 1 := by omega
      subst a
      rfl


theorem grade_halving (n : Nat) (hn : 2 ≤ n) : grade n = grade (n / 2) + 1 := by
  have hnz : n ≠ 0 := by omega
  have hhz : n / 2 ≠ 0 := by omega
  unfold grade
  simp only [if_neg hnz, if_neg hhz]
  rw [Nat.log2_def, if_pos hn]

theorem grade_aligned (b m r : Nat) (hb : 0 < b) (hr : r < 2 ^ m) :
    grade (b * 2 ^ m + r) = grade b + m := by
  induction m generalizing r with
  | zero =>
    have : r = 0 := by simp only [Nat.pow_zero] at hr; omega
    subst r
    simp
  | succ m ih =>
    have hbp : 0 < b * 2 ^ m := Nat.mul_pos hb (pow_two_pos m)
    have htwo : 2 ≤ b * 2 ^ (m + 1) + r := by
      simp only [Nat.pow_succ, ← Nat.mul_assoc]
      omega
    rw [grade_halving _ htwo]
    have hdiv : (b * 2 ^ (m + 1) + r) / 2 = b * 2 ^ m + r / 2 := by
      simp only [Nat.pow_succ, ← Nat.mul_assoc]
      omega
    have hhalf : r / 2 < 2 ^ m := by rw [Nat.pow_succ] at hr; omega
    rw [hdiv, ih _ hhalf]
    omega

theorem Q_aligned_translation (b m r : Nat) (hb : 0 < b) (hr : r < 2 ^ m) :
    Q (b * 2 ^ m + r) =
      psum (m + 1) (fun k => scale (row r k) (Q (b * 2 ^ (m - k)))) := by
  unfold Q
  rw [grade_aligned b m r hb hr, aligned_translation_open b m r hr, reverse_psum]
  apply psum_congr
  intro k hk
  have hg : grade (b * 2 ^ (m - k)) = grade b + (m - k) := by
    simpa using grade_aligned b (m - k) 0 hb (pow_two_pos (m - k))
  rw [hg, reverse_scale, reverse_shifts (grade b + m) k (by omega)]
  have heq : grade b + m - k = grade b + (m - k) := by omega
  rw [heq]

/-- Every positive multiplier b has the same source-grade translation law. -/
theorem Q_aligned_translation_exact_cutoff (b m r : Nat)
    (hb : 0 < b) (hr : r < 2 ^ m) :
    Q (b * 2 ^ m + r) =
      psum (grade r + 1) (fun k => scale (row r k) (Q (b * 2 ^ (m - k)))) := by
  rw [Q_aligned_translation b m r hb hr]
  apply psum_truncate
  · have hg := grade_le m r hr
    omega
  · intro k hk hkm
    rw [coefficient_support_grade r k (by omega), scale_zero]


theorem Q_dyadic_translation (m r : Nat) (hr : r < 2 ^ m) :
    Q (2 ^ m + r) =
      psum (m + 1) (fun k => scale (row r k) (Q (2 ^ (m - k)))) := by
  unfold Q
  rw [grade_dyadic_interval m r hr]
  have halign := aligned_translation_open 1 m r hr
  simp only [Nat.one_mul] at halign
  rw [halign, reverse_psum]
  apply psum_congr
  intro k hk
  rw [grade_pow_two, reverse_scale, reverse_shifts (m + 1) k (by omega)]
  have heq : m + 1 - k = m - k + 1 := by omega
  rw [heq]

/-- Exactly the source cutoff ell(r)+1, rather than an extended sum. -/
theorem Q_dyadic_translation_exact_cutoff (m r : Nat) (hr : r < 2 ^ m) :
    Q (2 ^ m + r) =
      psum (grade r + 1) (fun k => scale (row r k) (Q (2 ^ (m - k)))) := by
  rw [Q_dyadic_translation m r hr]
  apply psum_truncate
  · have hg := grade_le m r hr
    omega
  · intro k hk hkm
    rw [coefficient_support_grade r k (by omega), scale_zero]

/-- Literal original identity at every positive n, with actual Nat.log2,
    actual remainder n-2^floor(log2 n), and the source summation cutoff. -/
theorem source_identity (n : Nat) (hn : 0 < n) :
    Q n =
      psum (grade (n - 2 ^ n.log2) + 1)
        (fun k => scale (row (n - 2 ^ n.log2) k)
          (Q (2 ^ (n.log2 - k)))) := by
  have hb := log2_bounds n hn
  have hr : n - 2 ^ n.log2 < 2 ^ n.log2 := by
    rw [Nat.pow_succ] at hb
    omega
  have heq : 2 ^ n.log2 + (n - 2 ^ n.log2) = n := by omega
  have h := Q_dyadic_translation_exact_cutoff n.log2 (n - 2 ^ n.log2) hr
  rw [heq] at h
  exact h

#print axioms aligned_translation
#print axioms aligned_translation_inclusive
#print axioms aligned_translation_open
#print axioms log2_dyadic_interval
#print axioms log2_bounds
#print axioms coefficient_support_grade
#print axioms grade_aligned
#print axioms Q_aligned_translation_exact_cutoff
#print axioms Q_dyadic_translation_exact_cutoff
#print axioms source_identity

end AlignedDyadic80

