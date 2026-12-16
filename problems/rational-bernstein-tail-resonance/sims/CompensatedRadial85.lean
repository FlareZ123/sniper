import Std

namespace CompensatedRadial85

-- Exact low-mode subtraction. The rational algebra is independent of
-- the analytic setting: apply the same identity pointwise in x.
def sumN (f : Nat -> Rat) : Nat -> Rat
  | 0 => 0
  | n+1 => sumN f n + f n

theorem sumN_sub (f g : Nat -> Rat) (n : Nat) :
    sumN (fun i => f i - g i) n = sumN f n - sumN g n := by
  induction n with
  | zero => simp only [sumN]; grind
  | succ n ih => simp only [sumN, ih]; grind

theorem exactCompensation (f g : Nat -> Rat) (n : Nat)
    (h : sumN g n = 0) :
    sumN (fun i => f i - g i) n = sumN f n := by
  rw [sumN_sub, h]; grind

-- Lower triangular coefficient equations, abstracted from the
-- homogeneous moment blocks (order each block by monomials).
def dotAt (a : Nat -> Rat) (i : Nat) : List Rat -> Rat
  | [] => 0
  | x :: xs => a i * x + dotAt a (i+1) xs

theorem dotAt_append_one (a : Nat -> Rat) (i : Nat) (xs : List Rat) (x : Rat) :
    dotAt a i (xs ++ [x]) = dotAt a i xs + a (i+xs.length) * x := by
  induction xs generalizing i with
  | nil => simp only [List.nil_append, dotAt, List.length_nil, Nat.add_zero]; grind
  | cons y ys ih =>
    simp only [List.cons_append, dotAt, List.length_cons]
    rw [ih]
    have he : i+1+ys.length = i+(ys.length+1) := by omega
    rw [he]; grind

def solvePrefix (a : Nat -> Nat -> Rat) (b : Nat -> Rat) : Nat -> List Rat
  | 0 => []
  | n+1 => let xs := solvePrefix a b n
           xs ++ [(b n - dotAt (a n) 0 xs) / a n n]

theorem solveLength (a : Nat -> Nat -> Rat) (b : Nat -> Rat) (n : Nat) :
    (solvePrefix a b n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [solvePrefix, ih]

theorem solveNewRow (a : Nat -> Nat -> Rat) (b : Nat -> Rat) (n : Nat)
    (h : a n n ≠ 0) : dotAt (a n) 0 (solvePrefix a b (n+1)) = b n := by
  change dotAt (a n) 0 (solvePrefix a b n ++
    [(b n - dotAt (a n) 0 (solvePrefix a b n)) / a n n]) = b n
  rw [dotAt_append_one, solveLength, Nat.zero_add]
  have he := Rat.div_mul_cancel (a := b n - dotAt (a n) 0 (solvePrefix a b n)) h
  rw [Rat.mul_comm (a n n), he]; grind

theorem solveAllRows (a : Nat -> Nat -> Rat) (b : Nat -> Rat)
    (hdiag : ∀ n, a n n ≠ 0) (n : Nat) :
    ∀ l, l < n -> dotAt (a l) 0 ((solvePrefix a b n).take (l+1)) = b l := by
  induction n with
  | zero => intro l hl; omega
  | succ n ih =>
    intro l hl
    by_cases h : l = n
    · subst l
      have he : (solvePrefix a b (n+1)).length = n+1 := solveLength a b (n+1)
      rw [List.take_of_length_le (by omega : (solvePrefix a b (n+1)).length ≤ n+1)]
      exact solveNewRow a b n (hdiag n)
    · have hlt : l < n := by omega
      change dotAt (a l) 0 ((solvePrefix a b n ++
        [(b n - dotAt (a n) 0 (solvePrefix a b n)) / a n n]).take (l+1)) = b l
      rw [List.take_append_of_le_length (by rw [solveLength]; omega)]
      exact ih l hlt

-- Strict nonresonance is exactly the two-sided integrability gap.
theorem tailGap (alpha beta : Rat) (k : Nat)
    (hl : alpha + (k : Rat) < beta)
    (hr : beta < alpha + (k : Rat) + 1) :
    0 < beta - alpha - (k : Rat) ∧ 0 < alpha + (k : Rat) + 1 - beta ∧
    (beta-alpha-(k : Rat)) + (alpha+(k : Rat)+1-beta) = 1 := by grind

theorem lowerModes (alpha beta : Rat) (k l : Nat)
    (hk : alpha + (k : Rat) < beta) (hl : l ≤ k) :
    0 < beta - (alpha + (l : Rat)) := by
  have hlr : (l : Rat) ≤ (k : Rat) := by exact_mod_cast hl
  grind

-- Error integrals of the positive-width moment surrogate scale with
-- the same strictly positive exponent at the origin and infinity.
theorem surrogateExponents (alpha beta p d : Rat) (k : Nat)
    (hd : beta * p = d) :
    d - p * (alpha + (k : Rat)) = p * (beta-alpha-(k : Rat)) ∧
    p + d - p * (alpha + (k : Rat) + 1) = p * (beta-alpha-(k : Rat)) := by grind

-- The core ratio a_next/(b_prev m_prev m_next) supplies separated
-- linear cores; this is the cleared-denominator identity.
theorem coreScaleIdentity (a b m mNext c C : Rat) :
    c * a - 16 * (C * m * b) * mNext =
      c * a - 16 * C * (m * mNext * b) := by grind

#print axioms sumN_sub
#print axioms exactCompensation
#print axioms dotAt_append_one
#print axioms solveLength
#print axioms solveNewRow
#print axioms solveAllRows
#print axioms tailGap
#print axioms lowerModes
#print axioms surrogateExponents
#print axioms coreScaleIdentity
end CompensatedRadial85
