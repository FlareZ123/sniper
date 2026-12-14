import Std

/-!
Agent 143: exact weight criterion for open aligned radix-block translation.
The theorem applies to all natural weights, including zero weights.
Polynomial coefficients are functions Nat → Nat; equality means equality
at every coefficient, not equality at a finite collection of evaluations.
-/

namespace WeightedRadixTranslation143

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

theorem scale_padd (a : Nat) (p q : Poly) :
    scale a (padd p q) = padd (scale a p) (scale a q) := by
  funext k
  simp [scale, padd, Nat.mul_add]

theorem scale_mul (a b : Nat) (p : Poly) :
    scale (a * b) p = scale a (scale b p) := by
  funext k
  simp [scale, Nat.mul_assoc]

theorem psum_scale (n a : Nat) (f : Nat → Poly) :
    psum n (fun k => scale a (f k)) = scale a (psum n f) := by
  induction n generalizing f with
  | zero =>
    funext k
    simp [psum, scale, pzero]
  | succ n ih => simp only [psum, ih, scale_padd]

theorem psum_eval_zero {n j : Nat} {f : Nat → Poly}
    (h : ∀ k, k < n → f k j = 0) : psum n f j = 0 := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    change f 0 j + psum n (fun k => f (k + 1)) j = 0
    rw [h 0 (by omega)]
    simp only [Nat.zero_add]
    apply ih
    intro k hk
    exact h (k + 1) (by omega)

/-- Weighted recurrence. Positivity is not needed for the algebraic criterion. -/
def row (b : Nat) (hb : 2 ≤ b) (w : Nat → Nat) : Nat → Poly
  | 0 => pone
  | n + 1 => padd (row b hb w n)
      (scale (w (n + 1)) (shift (row b hb w ((n + 1) / b))))
termination_by n => n
decreasing_by
  all_goals first | omega | exact Nat.div_lt_self (by omega) (by omega)

@[simp] theorem row_zero (b : Nat) (hb : 2 ≤ b) (w : Nat → Nat) :
    row b hb w 0 = pone := by
  rw [row]

theorem row_succ (b : Nat) (hb : 2 ≤ b) (w : Nat → Nat) (n : Nat) :
    row b hb w (n + 1) = padd (row b hb w n)
      (scale (w (n + 1)) (shift (row b hb w ((n + 1) / b)))) := by
  rw [row]

theorem row_constant (b : Nat) (hb : 2 ≤ b) (w : Nat → Nat) (n : Nat) :
    row b hb w n 0 = 1 := by
  induction n with
  | zero => simp [row_zero, pone]
  | succ n ih =>
    rw [row_succ]
    simp only [padd, scale, shift, Nat.mul_zero, Nat.add_zero, ih]

theorem row_linear_succ (b : Nat) (hb : 2 ≤ b) (w : Nat → Nat) (n : Nat) :
    row b hb w (n + 1) 1 = row b hb w n 1 + w (n + 1) := by
  rw [row_succ]
  simp only [padd, scale, shift, row_constant, Nat.mul_one]

def PrefixInvariant (b : Nat) (w : Nat → Nat) : Prop :=
  ∀ a m r : Nat, 0 < r → r < b ^ m → w (a * b ^ m + r) = w r

def alignedTranslate (b : Nat) (hb : 2 ≤ b) (w : Nat → Nat)
    (a m r : Nat) : Poly :=
  psum (m + 1) (fun k => scale (row b hb w r k)
    (shifts k (row b hb w (a * b ^ (m - k)))))

def HasOpenTranslation (b : Nat) (hb : 2 ≤ b) (w : Nat → Nat) : Prop :=
  ∀ a m r : Nat, r < b ^ m →
    row b hb w (a * b ^ m + r) = alignedTranslate b hb w a m r

theorem aligned_translate_zero (b : Nat) (hb : 2 ≤ b) (w : Nat → Nat)
    (a m : Nat) :
    alignedTranslate b hb w a m 0 = row b hb w (a * b ^ m) := by
  unfold alignedTranslate
  simp only [psum, row_zero, pone, shifts, scale_one, Nat.sub_zero,
    scale_zero, psum_zero, padd_zero]

theorem aligned_translate_step (b : Nat) (hb : 2 ≤ b) (w : Nat → Nat)
    (a m r : Nat) :
    alignedTranslate b hb w a (m + 1) (r + 1) =
      padd (alignedTranslate b hb w a (m + 1) r)
        (scale (w (r + 1))
          (shift (alignedTranslate b hb w a m ((r + 1) / b)))) := by
  unfold alignedTranslate
  rw [row_succ b hb w r]
  simp only [padd, scale_add, psum_add]
  congr 1
  change padd (scale (w (r + 1) * 0) (row b hb w (a * b ^ (m + 1))))
    (psum (m + 1) (fun k =>
      scale (w (r + 1) * row b hb w ((r + 1) / b) k)
        (shifts (k + 1) (row b hb w (a * b ^ ((m + 1) - (k + 1))))))) =
    scale (w (r + 1))
      (shift (psum (m + 1) (fun k => scale (row b hb w ((r + 1) / b) k)
        (shifts k (row b hb w (a * b ^ (m - k)))))))
  simp only [Nat.mul_zero, scale_zero, zero_padd, shifts,
    Nat.add_sub_add_right, scale_mul, scale_shift, psum_shift, psum_scale]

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

/-- Prefix invariance suffices for the identity at every coefficient. -/
theorem aligned_radix_translation
    (b : Nat) (hb : 2 ≤ b) (w : Nat → Nat) (hw : PrefixInvariant b w)
    (a m r : Nat) (hr : r < b ^ m) :
    row b hb w (a * b ^ m + r) =
      psum (m + 1) (fun k => scale (row b hb w r k)
        (shifts k (row b hb w (a * b ^ (m - k))))) := by
  change row b hb w (a * b ^ m + r) = alignedTranslate b hb w a m r
  induction m generalizing r with
  | zero =>
    have h : r = 0 := by simp only [Nat.pow_zero] at hr; omega
    subst r
    exact (aligned_translate_zero b hb w a 0).symm
  | succ m ih =>
    induction r with
    | zero => exact (aligned_translate_zero b hb w a (m + 1)).symm
    | succ r ihr =>
      have hprev : r < b ^ (m + 1) := by omega
      have hhalf : (r + 1) / b < b ^ m := by
        apply (Nat.div_lt_iff_lt_mul (by omega : 0 < b)).2
        simpa only [Nat.pow_succ] using hr
      have hweight : w (a * b ^ (m + 1) + r + 1) = w (r + 1) := by
        simpa only [Nat.add_assoc] using hw a (m + 1) (r + 1) (by omega) hr
      rw [Nat.add_succ, row_succ b hb w, aligned_translate_step,
        ihr hprev, aligned_division b hb, ih _ hhalf, hweight]

theorem aligned_translate_linear
    (b : Nat) (hb : 2 ≤ b) (w : Nat → Nat) (a m r : Nat) :
    alignedTranslate b hb w a (m + 1) r 1 =
      row b hb w (a * b ^ (m + 1)) 1 + row b hb w r 1 := by
  have htail :
      psum m (fun k => scale (row b hb w r (k + 2))
        (shifts (k + 2) (row b hb w (a * b ^ ((m + 1) - (k + 2)))))) 1 = 0 := by
    apply psum_eval_zero
    intro k hk
    simp only [scale, shifts, shift, Nat.mul_zero]
  change row b hb w r 0 * row b hb w (a * b ^ (m + 1)) 1 +
    (row b hb w r 1 * row b hb w (a * b ^ m) 0 +
      psum m (fun k => scale (row b hb w r (k + 2))
        (shifts (k + 2) (row b hb w (a * b ^ ((m + 1) - (k + 2)))))) 1) =
    row b hb w (a * b ^ (m + 1)) 1 + row b hb w r 1
  simp only [htail, row_constant, Nat.one_mul, Nat.mul_one, Nat.add_zero]

/-- The degree-one coefficients force the exact prefix invariance condition. -/
theorem prefix_invariance_of_translation
    (b : Nat) (hb : 2 ≤ b) (w : Nat → Nat) (h : HasOpenTranslation b hb w) :
    PrefixInvariant b w := by
  intro a m r hrpos hr
  cases m with
  | zero => simp only [Nat.pow_zero] at hr; omega
  | succ m =>
    cases r with
    | zero => omega
    | succ r =>
      have hnext := congrFun (h a (m + 1) (r + 1) hr) 1
      have hprev := congrFun (h a (m + 1) r (by omega)) 1
      rw [aligned_translate_linear] at hnext hprev
      rw [Nat.add_succ, row_linear_succ, row_linear_succ] at hnext
      rw [Nat.add_succ]
      rw [hprev, Nat.add_assoc] at hnext
      exact Nat.add_left_cancel (Nat.add_left_cancel hnext)

/-- Exact characterization of every natural weight sequence admitting translation. -/
theorem open_translation_iff_prefix_invariant
    (b : Nat) (hb : 2 ≤ b) (w : Nat → Nat) :
    HasOpenTranslation b hb w ↔ PrefixInvariant b w := by
  constructor
  · exact prefix_invariance_of_translation b hb w
  · intro hw a m r hr
    exact aligned_radix_translation b hb w hw a m r hr

#print axioms aligned_radix_translation
#print axioms prefix_invariance_of_translation
#print axioms open_translation_iff_prefix_invariant

end WeightedRadixTranslation143


