import Std

/-!
Agent 143: all-index translation in arbitrary aligned radix blocks.
This generalizes the dyadic row-polynomial identity in MathOverflow 509248.
Polynomial coefficients are functions Nat → Nat; equality means equality
at every coefficient, not equality at a finite collection of evaluations.
-/

namespace RadixTranslation143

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


/-- The non-squashing recurrence for an arbitrary integer radix at least two. -/
def row (b : Nat) (hb : 2 ≤ b) : Nat → Poly
  | 0 => pone
  | n + 1 => padd (row b hb n) (shift (row b hb ((n + 1) / b)))
termination_by n => n
decreasing_by
  all_goals first | omega | exact Nat.div_lt_self (by omega) (by omega)

@[simp] theorem row_zero (b : Nat) (hb : 2 ≤ b) : row b hb 0 = pone := by
  rw [row]

theorem row_succ (b : Nat) (hb : 2 ≤ b) (n : Nat) :
    row b hb (n + 1) = padd (row b hb n) (shift (row b hb ((n + 1) / b))) := by
  rw [row]

theorem row_one (b : Nat) (hb : 2 ≤ b) :
    row b hb 1 = padd pone (shift pone) := by
  rw [row_succ b hb 0]
  have hdiv : 1 / b = 0 := Nat.div_eq_of_lt (by omega)
  simp only [Nat.zero_add, hdiv, row_zero]

def alignedTranslate (b : Nat) (hb : 2 ≤ b) (a m r : Nat) : Poly :=
  psum (m + 1) (fun k =>
    scale (row b hb r k) (shifts k (row b hb (a * b ^ (m - k)))))

theorem aligned_translate_zero (b : Nat) (hb : 2 ≤ b) (a m : Nat) :
    alignedTranslate b hb a m 0 = row b hb (a * b ^ m) := by
  unfold alignedTranslate
  simp only [psum, row_zero, pone, shifts, scale_one, Nat.sub_zero,
    scale_zero, psum_zero, padd_zero]

theorem aligned_translate_step (b : Nat) (hb : 2 ≤ b) (a m r : Nat) :
    alignedTranslate b hb a (m + 1) (r + 1) =
      padd (alignedTranslate b hb a (m + 1) r)
        (shift (alignedTranslate b hb a m ((r + 1) / b))) := by
  unfold alignedTranslate
  rw [row_succ b hb r]
  simp only [padd, scale_add, psum_add]
  congr 1
  change padd (scale 0 (row b hb (a * b ^ (m + 1))))
    (psum (m + 1) (fun k => scale (row b hb ((r + 1) / b) k)
      (shifts (k + 1) (row b hb (a * b ^ ((m + 1) - (k + 1))))))) =
    shift (psum (m + 1) (fun k => scale (row b hb ((r + 1) / b) k)
      (shifts k (row b hb (a * b ^ (m - k))))))
  simp only [scale_zero, zero_padd]
  simp only [shifts, Nat.add_sub_add_right, scale_shift]
  exact psum_shift _ _

theorem aligned_division (b : Nat) (hb : 2 ≤ b) (a m r : Nat) :
    (a * b ^ (m + 1) + r + 1) / b = a * b ^ m + (r + 1) / b := by
  calc
    (a * b ^ (m + 1) + r + 1) / b =
        ((r + 1) + (a * b ^ m) * b) / b := by
      congr 1
      simp only [Nat.pow_succ, Nat.mul_assoc, Nat.add_assoc,
        Nat.add_comm, Nat.add_left_comm]
    _ = (r + 1) / b + a * b ^ m :=
      Nat.add_mul_div_right _ _ (by omega)
    _ = a * b ^ m + (r + 1) / b := Nat.add_comm _ _

/-- All-index translation in every aligned radix block, coefficient by coefficient. -/
theorem aligned_radix_translation
    (b : Nat) (hb : 2 ≤ b) (a m r : Nat) (hr : r < b ^ m) :
    row b hb (a * b ^ m + r) =
      psum (m + 1) (fun k =>
        scale (row b hb r k) (shifts k (row b hb (a * b ^ (m - k))))) := by
  change row b hb (a * b ^ m + r) = alignedTranslate b hb a m r
  induction m generalizing r with
  | zero =>
    have h : r = 0 := by simp only [Nat.pow_zero] at hr; omega
    subst r
    exact (aligned_translate_zero b hb a 0).symm
  | succ m ih =>
    induction r with
    | zero => exact (aligned_translate_zero b hb a (m + 1)).symm
    | succ r ihr =>
      have hprev : r < b ^ (m + 1) := by omega
      have hhalf : (r + 1) / b < b ^ m := by
        apply (Nat.div_lt_iff_lt_mul (by omega : 0 < b)).2
        simpa only [Nat.pow_succ] using hr
      rw [Nat.add_succ, row_succ b hb, aligned_translate_step,
        ihr hprev, aligned_division b hb, ih _ hhalf]

theorem coefficient_support
    (b : Nat) (hb : 2 ≤ b) (k n : Nat) (hn : n < b ^ k) :
    row b hb n (k + 1) = 0 := by
  induction k generalizing n with
  | zero =>
    have : n = 0 := by simp only [Nat.pow_zero] at hn; omega
    subst n
    simp [row_zero, pone]
  | succ k ih =>
    induction n with
    | zero => simp [row_zero, pone]
    | succ n ihn =>
      have hprev : n < b ^ (k + 1) := by omega
      have hhalf : (n + 1) / b < b ^ k := by
        apply (Nat.div_lt_iff_lt_mul (by omega : 0 < b)).2
        simpa only [Nat.pow_succ] using hn
      rw [row_succ b hb]
      simp only [padd, shift]
      rw [ihn hprev, ih _ hhalf]

#print axioms aligned_radix_translation
#print axioms coefficient_support


/-- The extra endpoint kernel occurs only when the remainder reaches b^m. -/
def fullTranslate (b : Nat) (hb : 2 ≤ b) (a m r : Nat) : Poly :=
  padd (alignedTranslate b hb a m r)
    (scale (row b hb r (m + 1))
      (shifts (m + 1) (row b hb ((a + 1) / b))))

theorem full_translate_zero (b : Nat) (hb : 2 ≤ b) (a m : Nat) :
    fullTranslate b hb a m 0 = row b hb (a * b ^ m) := by
  unfold fullTranslate
  simp only [row_zero, pone, scale_zero, padd_zero]
  exact aligned_translate_zero b hb a m

theorem full_translate_step (b : Nat) (hb : 2 ≤ b) (a m r : Nat) :
    fullTranslate b hb a (m + 1) (r + 1) =
      padd (fullTranslate b hb a (m + 1) r)
        (shift (fullTranslate b hb a m ((r + 1) / b))) := by
  have hedge :
      scale (row b hb (r + 1) (m + 2))
          (shifts (m + 2) (row b hb ((a + 1) / b))) =
        padd
          (scale (row b hb r (m + 2))
            (shifts (m + 2) (row b hb ((a + 1) / b))))
          (shift
            (scale (row b hb ((r + 1) / b) (m + 1))
              (shifts (m + 1) (row b hb ((a + 1) / b))))) := by
    rw [row_succ b hb r]
    change scale (row b hb r (m + 2) + row b hb ((r + 1) / b) (m + 1))
        (shifts (m + 2) (row b hb ((a + 1) / b))) = _
    rw [scale_add]
    congr 1
    exact scale_shift _ _
  unfold fullTranslate
  rw [aligned_translate_step, hedge]
  rw [padd_swap, ← shift_add]

/-- Inclusive translation, with the correct final kernel for arbitrary a,b. -/
theorem aligned_radix_translation_inclusive
    (b : Nat) (hb : 2 ≤ b) (a m r : Nat) (hr : r ≤ b ^ m) :
    row b hb (a * b ^ m + r) = fullTranslate b hb a m r := by
  induction m generalizing r with
  | zero =>
    have h : r = 0 ∨ r = 1 := by simp only [Nat.pow_zero] at hr; omega
    rcases h with rfl | rfl
    · exact (full_translate_zero b hb a 0).symm
    · simp only [Nat.pow_zero, Nat.mul_one]
      rw [row_succ b hb a]
      funext j
      cases j <;>
        simp [fullTranslate, alignedTranslate, psum, row_one, scale, padd,
          shifts, shift, pone, pzero]
  | succ m ih =>
    induction r with
    | zero => exact (full_translate_zero b hb a (m + 1)).symm
    | succ r ihr =>
      have hprev : r ≤ b ^ (m + 1) := by omega
      have hhalf : (r + 1) / b ≤ b ^ m := by
        apply Nat.div_le_of_le_mul
        simpa only [Nat.pow_succ, Nat.mul_comm] using hr
      rw [Nat.add_succ, row_succ b hb, full_translate_step,
        ihr hprev, aligned_division b hb, ih _ hhalf]

theorem row_power_top (b : Nat) (hb : 2 ≤ b) (m : Nat) :
    row b hb (b ^ m) (m + 1) = 1 := by
  induction m with
  | zero =>
    simp [row_one, padd, pone, shift]
  | succ m ih =>
    have hpos : 0 < b ^ (m + 1) := Nat.pow_pos (by omega)
    have hprev : b ^ (m + 1) - 1 < b ^ (m + 1) := by omega
    have hsum : (b ^ (m + 1) - 1) + 1 = b ^ (m + 1) := by omega
    have hdiv : b ^ (m + 1) / b = b ^ m := by
      rw [Nat.pow_succ, Nat.mul_div_cancel _ (by omega)]
    have he := congrFun (row_succ b hb (b ^ (m + 1) - 1)) (m + 2)
    simp only [padd, shift, hsum, hdiv] at he
    rw [he, coefficient_support b hb (m + 1) _ hprev, ih]
    rfl

/-- At the next block boundary the final factor is row((a+1)/b). -/
theorem aligned_radix_endpoint (b : Nat) (hb : 2 ≤ b) (a m : Nat) :
    row b hb (a * b ^ m + b ^ m) =
      padd
        (psum (m + 1) (fun k =>
          scale (row b hb (b ^ m) k)
            (shifts k (row b hb (a * b ^ (m - k))))))
        (shifts (m + 1) (row b hb ((a + 1) / b))) := by
  rw [aligned_radix_translation_inclusive b hb a m (b ^ m) (by omega)]
  unfold fullTranslate alignedTranslate
  rw [row_power_top, scale_one]

#print axioms aligned_radix_translation_inclusive
#print axioms row_power_top
#print axioms aligned_radix_endpoint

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


/-- Arbitrary-grade reversal of the full aligned-block formula.
With a>0, d=floor(log_b a) gives the ordinary reversed source rows. -/
theorem aligned_reversed_radix_translation
    (b : Nat) (hb : 2 ≤ b) (a d m r : Nat) (hr : r < b ^ m) :
    reverse (d + m + 1) (row b hb (a * b ^ m + r)) =
      psum (m + 1) (fun k =>
        scale (row b hb r k)
          (reverse (d + (m - k) + 1) (row b hb (a * b ^ (m - k))))) := by
  rw [aligned_radix_translation b hb a m r hr, reverse_psum]
  apply psum_congr
  intro k hk
  rw [reverse_scale, reverse_shifts (d + m + 1) k (by omega)]
  have heq : d + m + 1 - k = d + (m - k) + 1 := by omega
  rw [heq]

#print axioms aligned_reversed_radix_translation

end RadixTranslation143

