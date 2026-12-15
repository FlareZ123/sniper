import Std

/-! Arithmetic kernel for the exact nonuniform intersecting-measure hardness
reduction. The finite polynomial expansion is over Nat, not floating point.
No external counting-complexity theorem is encoded here. -/
namespace WuFengHardness12

def peval (m : Nat) : List Nat → Nat
  | [] => 0
  | c :: cs => c * m ^ cs.length + peval m cs

def addShift (a p : Nat) : List Nat → List Nat
  | [] => [p]
  | c :: cs => (c+p) :: addShift a (a*c) cs

@[simp] theorem addShift_length (a p : Nat) (cs : List Nat) :
    (addShift a p cs).length = cs.length + 1 := by
  induction cs generalizing p with
  | nil => rfl
  | cons c cs ih => simp [addShift, ih]

theorem eval_addShift (m a p : Nat) (cs : List Nat) :
    peval m (addShift a p cs) = m * peval m cs + a * peval m cs + p * m ^ cs.length := by
  induction cs generalizing p with
  | nil => simp [addShift, peval]
  | cons c cs ih =>
    simp only [addShift, peval, addShift_length, ih, List.length_cons, Nat.pow_succ,
      Nat.add_mul, Nat.mul_add]
    ac_rfl

def coeffs : List Nat → List Nat
  | [] => [1]
  | a :: as => addShift a 0 (coeffs as)

def shiftedProd (m : Nat) (as : List Nat) : Nat := (as.map (m+·)).prod

theorem eval_coeffs (m : Nat) (as : List Nat) :
    peval m (coeffs as) = shiftedProd m as := by
  induction as with
  | nil => simp [coeffs, peval, shiftedProd]
  | cons a as ih =>
    simp [coeffs, eval_addShift, ih, shiftedProd, Nat.add_mul]

@[simp] theorem coeffs_length (as : List Nat) : (coeffs as).length = as.length + 1 := by
  induction as with
  | nil => rfl
  | cons a as ih => simp [coeffs, ih]

theorem eval_one (cs : List Nat) : peval 1 cs = cs.sum := by
  induction cs with
  | nil => rfl
  | cons c cs ih => simp [peval, ih]

theorem coeffs_sum (as : List Nat) : (coeffs as).sum = shiftedProd 1 as := by
  rw [← eval_one, eval_coeffs]

theorem coeffs_head_two (a : Nat) (as : List Nat) :
    ∃ rest, coeffs (a::as) = 1::(a+as.sum)::rest ∧ rest.length = as.length := by
  induction as generalizing a with
  | nil => exact ⟨[], by simp [coeffs, addShift]⟩
  | cons b bs ih =>
    obtain ⟨rest, hrest, hl⟩ := ih b
    refine ⟨addShift a (a*(b+bs.sum)) rest, ?_, ?_⟩
    · change addShift a 0 (coeffs (b::bs)) = _
      rw [hrest]
      simp [addShift, Nat.add_comm, Nat.add_left_comm]
    · simp [hl]

/-- Bound a descending nonnegative coefficient list by its sum times
    its highest monomial, for integer evaluation point at least 1. -/
theorem eval_le_sum_pow (m : Nat) (hm : 0 < m) (cs : List Nat) :
    peval m cs ≤ cs.sum * m ^ (cs.length - 1) := by
  induction cs with
  | nil => simp [peval]
  | cons c cs ih =>
    simp only [peval, List.sum_cons, List.length_cons, Nat.add_sub_cancel]
    have hp : m ^ (cs.length - 1) ≤ m ^ cs.length := Nat.pow_le_pow_right hm (by omega)
    have hi := Nat.le_trans ih (Nat.mul_le_mul_left cs.sum hp)
    rw [Nat.add_mul]
    exact Nat.add_le_add_left hi _

/-- Leading two coefficients and a uniform remainder bound. This is the
integer expansion used in the reduction, valid also for zero entries. -/
theorem product_leading_terms (m a : Nat) (as : List Nat) (hm : 0 < m) :
    ∃ r : Nat, shiftedProd m (a::as) =
      m ^ (as.length+1) + (a+as.sum) * m ^ as.length + r ∧
      r ≤ shiftedProd 1 (a::as) * m ^ (as.length-1) := by
  obtain ⟨rest, hrest, hl⟩ := coeffs_head_two a as
  refine ⟨peval m rest, ?_, ?_⟩
  · rw [← eval_coeffs, hrest]
    simp [peval, hl, Nat.add_assoc]
  · have hs : rest.sum ≤ shiftedProd 1 (a::as) := by
      rw [← coeffs_sum, hrest]
      simp only [List.sum_cons]
      omega
    have hb := eval_le_sum_pow m hm rest
    rw [hl] at hb
    exact Nat.le_trans hb (Nat.mul_le_mul_right _ hs)

/-- If two atom weights have the same leading term and bounded
remainders, so does their maximum; its linear coefficient is the
maximum of the linear coefficients. -/
theorem max_leading_terms (base unit s t r v cap : Nat)
    (hr : r ≤ cap) (hv : v ≤ cap) :
    ∃ z, max (base+s*unit+r) (base+t*unit+v) =
      base+max s t*unit+z ∧ z ≤ cap := by
  let w := max (base+s*unit+r) (base+t*unit+v)
  let b := base+max s t*unit
  have hlow : b ≤ w := by
    rcases Nat.le_total s t with h|h
    · dsimp [b,w]; rw [Nat.max_eq_right h]
      exact Nat.le_trans (Nat.le_add_right _ _) (Nat.le_max_right _ _)
    · dsimp [b,w]; rw [Nat.max_eq_left h]
      exact Nat.le_trans (Nat.le_add_right _ _) (Nat.le_max_left _ _)
  have hhigh : w ≤ b+cap := by
    apply Nat.max_le.mpr
    constructor
    · have h := Nat.mul_le_mul_right unit (Nat.le_max_left s t)
      dsimp [b]; omega
    · have h := Nat.mul_le_mul_right unit (Nat.le_max_right s t)
      dsimp [b]; omega
  refine ⟨w-b, ?_, ?_⟩
  · change w = b+(w-b)
    omega
  · omega

/-- Integer quotient extracts the sum of linear coefficients once the
aggregate remainder is strictly smaller than the monomial unit. -/
theorem recover_coefficient (base unit c r : Nat) (hr : r < unit) :
    (base+c*unit+r-base)/unit = c := by
  have h₁ : c*unit ≤ c*unit+r := Nat.le_add_right _ _
  have h₂ : c*unit+r < (c+1)*unit := by
    rw [Nat.add_mul, Nat.one_mul]
    omega
  have hsub : base+c*unit+r-base = c*unit+r := by omega
  rw [hsub]
  exact Nat.div_eq_of_lt_le h₁ h₂

/-- Discrete second difference of max. The cases at zero and positive
integer threshold are separated in the reduction. -/
theorem max_second_difference (x b : Nat) (hb : 0 < b) :
    max x (b+1) + max x (b-1) =
      2 * max x b + (if x=b then 1 else 0) := by
  rcases Nat.lt_trichotomy x b with h|h|h
  · have h1 : x ≤ b-1 := by omega
    have h2 : x ≤ b+1 := by omega
    simp [Nat.max_eq_right (Nat.le_of_lt h), Nat.max_eq_right h1, Nat.max_eq_right h2, Nat.ne_of_lt h]
    omega
  · subst x
    rw [Nat.max_eq_right (by omega : b ≤ b+1), Nat.max_eq_left (by omega : b-1 ≤ b)]
    simp; omega
  · have h1 : b+1 ≤ x := by omega
    have h2 : b-1 ≤ x := by omega
    simp [Nat.max_eq_left (Nat.le_of_lt h), Nat.max_eq_left h1, Nat.max_eq_left h2, Nat.ne_of_gt h]; omega

theorem max_first_difference_zero (x : Nat) :
    max x 1 = max x 0 + (if x=0 then 1 else 0) := by
  cases x <;> simp [Nat.max_eq_left (by omega : 1 ≤ Nat.succ _)]

/-- Summing the pointwise second-difference identity over an actual
list of imbalances recovers exactly the multiplicity at b. -/
theorem sum_max_second_difference (xs : List Nat) (b : Nat) (hb : 0 < b) :
    (xs.map (fun x => max x (b+1))).sum + (xs.map (fun x => max x (b-1))).sum =
    2 * (xs.map (fun x => max x b)).sum + xs.countP (fun x => x == b) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := max_second_difference x b hb
    simp only [List.map_cons, List.sum_cons, List.countP_cons, beq_iff_eq]
    omega

theorem sum_max_first_difference_zero (xs : List Nat) :
    (xs.map (fun x => max x 1)).sum = (xs.map (fun x => max x 0)).sum +
      xs.countP (fun x => x == 0) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := max_first_difference_zero x
    simp only [List.map_cons, List.sum_cons, List.countP_cons, beq_iff_eq]
    omega

end WuFengHardness12

#print axioms WuFengHardness12.product_leading_terms
#print axioms WuFengHardness12.max_leading_terms
#print axioms WuFengHardness12.recover_coefficient
#print axioms WuFengHardness12.sum_max_second_difference
#print axioms WuFengHardness12.sum_max_first_difference_zero
