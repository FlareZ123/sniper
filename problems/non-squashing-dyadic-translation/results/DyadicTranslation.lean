import Std

/-!
An all-index coefficient formalization of the dyadic row-polynomial
translation in MathOverflow question 509248. Polynomial coefficients are
represented as functions Nat → Nat; equality below is equality at every
coefficient, not equality at a finite collection of evaluations.
-/

namespace NonSquashing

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

def translate (m r : Nat) : Poly :=
  psum (m + 2) (fun k => scale (row r k) (shifts k (row (2 ^ (m - k)))))

theorem translate_zero (m : Nat) : translate m 0 = row (2 ^ m) := by
  unfold translate
  simp only [psum, row_zero, pone, shifts, scale_one, Nat.sub_zero, scale_zero,
    psum_zero, padd_zero]

theorem translate_step (m r : Nat) :
    translate (m + 1) (r + 1) =
      padd (translate (m + 1) r) (shift (translate m ((r + 1) / 2))) := by
  unfold translate
  rw [row_succ]
  simp only [padd, scale_add, psum_add]
  congr 1
  change padd (scale 0 (row (2 ^ (m + 1))))
    (psum (m + 2) (fun k => scale (row ((r + 1) / 2) k)
      (shifts (k + 1) (row (2 ^ ((m + 1) - (k + 1))))))) =
    shift (psum (m + 2) (fun k => scale (row ((r + 1) / 2) k)
      (shifts k (row (2 ^ (m - k))))))
  simp only [scale_zero, zero_padd]
  simp only [shifts, Nat.add_sub_add_right, scale_shift]
  exact psum_shift _ _

theorem dyadic_translation (m r : Nat) (hr : r ≤ 2 ^ m) :
    row (2 ^ m + r) = translate m r := by
  induction m generalizing r with
  | zero =>
    have h : r = 0 ∨ r = 1 := by simp only [Nat.pow_zero] at hr; omega
    rcases h with rfl | rfl
    · exact (translate_zero 0).symm
    · funext k
      cases k with
      | zero => simp [translate, psum, row, scale, padd, shifts, shift, pone, pzero]
      | succ k =>
        cases k with
        | zero => simp [translate, psum, row, scale, padd, shifts, shift, pone, pzero]
        | succ k => simp [translate, psum, row, scale, padd, shifts, shift, pone, pzero]
  | succ m ih =>
    induction r with
    | zero => exact (translate_zero (m + 1)).symm
    | succ r ihr =>
      have hprev : r ≤ 2 ^ (m + 1) := by omega
      have hhalf : (r + 1) / 2 ≤ 2 ^ m := by
        rw [Nat.pow_succ] at hr
        omega
      have hdiv : (2 ^ (m + 1) + r + 1) / 2 = 2 ^ m + (r + 1) / 2 := by
        rw [Nat.pow_succ]
        omega
      rw [Nat.add_succ, row_succ, translate_step, ihr hprev, hdiv, ih _ hhalf]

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

theorem dyadic_translation_open (m r : Nat) (hr : r < 2 ^ m) :
    row (2 ^ m + r) =
      psum (m + 1) (fun k => scale (row r k) (shifts k (row (2 ^ (m - k))))) := by
  rw [dyadic_translation m r (by omega)]
  unfold translate
  rw [psum_snoc (m + 1)]
  rw [coefficient_support m r hr, scale_zero, padd_zero]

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

/-- The source's second identity, as equality of every polynomial coefficient.
The source upper bound ell r + 1 is equivalently extended to m, since
the additional coefficients vanish by coefficient_support. -/
theorem reversed_row_translation (m r : Nat) (hr : r < 2 ^ m) :
    reverse (m + 1) (row (2 ^ m + r)) =
      psum (m + 1) (fun k =>
        scale (row r k) (reverse (m - k + 1) (row (2 ^ (m - k))))) := by
  rw [dyadic_translation_open m r hr, reverse_psum]
  apply psum_congr
  intro k hk
  rw [reverse_scale, reverse_shifts (m + 1) k (by omega)]
  have heq : m + 1 - k = m - k + 1 := by omega
  rw [heq]

#print axioms dyadic_translation
#print axioms coefficient_support
#print axioms reversed_row_translation

end NonSquashing
