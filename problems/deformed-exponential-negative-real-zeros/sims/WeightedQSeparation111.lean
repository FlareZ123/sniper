import Std

/- Kernel checks for the coefficient recurrence and the sign induction in the
   weighted real-q separation argument. No analytic IVT is asserted here. -/
namespace WeightedQSeparation111

def tri : Nat → Nat
  | 0 => 0
  | k+1 => tri k + k

def elem : List Rat → Nat → Rat
  | [], 0 => 1
  | [], _+1 => 0
  | _::_, 0 => 1
  | b::bs, k+1 => elem bs (k+1) + b * elem bs k

def coeff (q : Rat) (bs : List Rat) (k : Nat) : Rat := q ^ tri k * elem bs k

theorem power_add (q : Rat) (m k : Nat) : q^(m+k) = q^m*q^k := by
  induction k with
  | zero => simp [Rat.pow_zero, Rat.mul_one]
  | succ k ih => rw [Nat.add_succ, Rat.pow_succ, ih, Rat.pow_succ q k, Rat.mul_assoc]

theorem coeff_zero (q : Rat) (bs : List Rat) : coeff q bs 0 = 1 := by
  cases bs <;> simp [coeff, tri, elem, Rat.pow_zero]

theorem coeff_step (q b : Rat) (bs : List Rat) (k : Nat) :
    coeff q (b::bs) (k+1) = coeff q bs (k+1) + b * q^k * coeff q bs k := by
  simp only [coeff, elem, tri, Rat.mul_add, power_add]
  congr 1
  rw [← Rat.mul_assoc, Rat.mul_comm (q ^ tri k * q ^ k) b, Rat.mul_assoc]
  rw [Rat.mul_comm (q^tri k) (q^k)]
  simp only [Rat.mul_assoc]

theorem elem_support (bs : List Rat) (k : Nat) (h : bs.length < k) : elem bs k = 0 := by
  induction bs generalizing k with
  | nil => cases k <;> simp_all [elem]
  | cons b bs ih =>
    cases k with
    | zero => simp at h
    | succ k =>
      simp only [List.length_cons] at h
      rw [elem, ih (k+1) (by omega), ih k (by omega), Rat.mul_zero, Rat.add_zero]

def negRoot (negativeQ : Bool) (i : Nat) : Bool :=
  if negativeQ then decide (i % 2 = 0) else true

def flipSign (negativeQ s : Bool) : Bool := if negativeQ then !s else s

def sameCount (negativeQ s : Bool) : Nat → Nat
  | 0 => 0
  | n+1 => sameCount negativeQ s n + if negRoot negativeQ n = s then 1 else 0

theorem sameCount_range (negativeQ s : Bool) (n : Nat) :
    sameCount negativeQ s n = (List.range n).countP (fun i => negRoot negativeQ i == s) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sameCount, ih, List.range_succ, List.countP_append]
    cases h : negRoot negativeQ n <;> cases s <;> simp [h]

theorem count_posQ (s : Bool) (n : Nat) :
    sameCount false s n = if s then n else 0 := by
  induction n with
  | zero => cases s <;> rfl
  | succ n ih => cases s <;> simp [sameCount, negRoot, ih]

theorem count_negQ (s : Bool) (n : Nat) :
    sameCount true s n = if s then (n+1)/2 else n/2 := by
  induction n with
  | zero => cases s <;> decide
  | succ n ih =>
    cases s <;> simp only [sameCount, ih, negRoot, ite_true, Bool.false_eq_true, ite_false] <;>
      by_cases h : n % 2 = 0 <;> simp [h] <;> omega

theorem next_sign (negativeQ : Bool) (i : Nat) :
    negRoot negativeQ (i+1) = flipSign negativeQ (negRoot negativeQ i) := by
  cases negativeQ <;> simp [negRoot, flipSign]
  by_cases h : i % 2 = 0
  · have h' : (i+1)%2 ≠ 0 := by omega
    simp [h,h']
  · have h' : (i+1)%2 = 0 := by omega
    simp [h,h']

-- If the sign of a product is encoded by the parity of the number of
-- negative factors, the two endpoints of every new radial interval have
-- opposite signs. The same identity handles the final ray.
theorem opposite_endpoint_signs (negativeQ : Bool) (n : Nat) :
    (sameCount negativeQ (negRoot negativeQ n) n + 1) % 2 =
      (sameCount negativeQ (flipSign negativeQ (negRoot negativeQ n)) n +
        (if negRoot negativeQ n then 1 else 0)) % 2 := by
  cases negativeQ
  · simp [negRoot, flipSign, count_posQ]
  · simp only [negRoot, flipSign, ite_true, count_negQ]
    by_cases h : n % 2 = 0 <;> simp [h] <;> omega

def signed (negative : Bool) (r : Rat) : Rat := if negative then -r else r

def factor (rootNegative argNegative : Bool) (r x : Rat) : Rat :=
  r - signed (rootNegative != argNegative) x

def HasSign (negative : Bool) (x : Rat) : Prop := if negative then x < 0 else 0 < x

private theorem lt_trans_rat {a b c : Rat} (h1 : a < b) (h2 : b < c) : a < c := by
  apply Rat.lt_iff_le_and_ne.mpr
  refine ⟨Rat.le_trans (Rat.le_of_lt h1) (Rat.le_of_lt h2), ?_⟩
  intro e
  subst c
  have he := Rat.le_antisymm (Rat.le_of_lt h1) (Rat.le_of_lt h2)
  exact (Rat.lt_iff_le_and_ne.mp h1).2 he

private theorem neg_of_pos {a : Rat} (ha : 0 < a) : -a < 0 := by
  simpa only [Rat.neg_zero] using Rat.neg_lt_neg ha

private theorem sub_neg_of_lt {a b : Rat} (h : a < b) : a-b < 0 := by
  rw [Rat.sub_eq_add_neg]
  have t := (Rat.add_lt_add_right (c := -b)).mpr h
  simpa only [Rat.add_neg_cancel] using t

private theorem sub_pos_of_lt {a b : Rat} (h : b < a) : 0 < a-b :=
  (Rat.lt_iff_sub_pos b a).mp h

private theorem add_pos_rat {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a+b := by
  apply lt_trans_rat ha
  simpa only [Rat.add_zero] using (Rat.add_lt_add_left (c := a)).mpr hb

-- Numerator of 1-x/root, multiplied by the positive root modulus.
-- Thus this sign check is also valid for the normalized root factor.
theorem factor_sign (sr sx : Bool) (r x : Rat) (hr : 0 < r) (hx : 0 < x)
    (hne : r ≠ x) : HasSign (sr == sx && decide (r < x)) (factor sr sx r x) := by
  have hl : r < x ∨ x < r := by
    by_cases h : r < x
    · exact Or.inl h
    · apply Or.inr
      exact Rat.lt_iff_le_and_ne.mpr ⟨Rat.not_lt.mp h, Ne.symm hne⟩
  have hp : 0 < r - -x := by
    rw [Rat.sub_eq_add_neg, Rat.neg_neg]
    exact add_pos_rat hr hx
  have hsame : HasSign (decide (r < x)) (r-x) := by
    rcases hl with h|h
    · simp [HasSign,h]
      exact sub_neg_of_lt h
    · have hd : ¬ r < x := by
        intro hh
        exact (Rat.lt_irrefl (a := r)) (lt_trans_rat hh h)
      simp [HasSign,hd]
      exact sub_pos_of_lt h
  cases sr <;> cases sx <;> simp [factor,signed,HasSign] at *
  · exact hsame
  · exact hp
  · exact hp
  · exact hsame

-- Multiplying two nonzero numbers adds their sign bits modulo two.
theorem sign_mul (s t : Bool) (x y : Rat) (hx : HasSign s x) (hy : HasSign t y) :
    HasSign (s != t) (x*y) := by
  cases s <;> cases t <;> simp [HasSign] at *
  · exact Rat.mul_pos hx hy
  · exact (Rat.mul_neg_iff_of_pos_left hx).mpr hy
  · exact (Rat.mul_neg_iff_of_pos_right hy).mpr hx
  · have h1 : 0 < -x := by simpa only [Rat.neg_zero] using Rat.neg_lt_neg hx
    have h2 : 0 < -y := by simpa only [Rat.neg_zero] using Rat.neg_lt_neg hy
    have h := Rat.mul_pos h1 h2
    rw [Rat.neg_mul, Rat.mul_neg, Rat.neg_neg] at h
    exact h

-- Sign of the complete product from individual nonzero signs.
theorem product_sign (xs : List (Bool × Rat))
    (h : ∀ p ∈ xs, HasSign p.1 p.2) :
    HasSign ((xs.countP Prod.fst) % 2 == 1) (xs.map Prod.snd).prod := by
  induction xs with
  | nil => simp [HasSign]; decide
  | cons p xs ih =>
    have hp := h p (by simp)
    have ht := ih (fun p hp => h p (by simp [hp]))
    have hm := sign_mul p.1 (((xs.countP Prod.fst) % 2) == 1) p.2 (xs.map Prod.snd).prod hp ht
    have hs : ((p.1 != ((xs.countP Prod.fst % 2) == 1))) =
        (((p::xs).countP Prod.fst % 2) == 1) := by
      cases e : p.1 <;> simp [e]
      by_cases h : xs.countP Prod.fst % 2 = 1
      · have hh : (xs.countP Prod.fst + 1)%2 = 0 := by omega
        simp [h,hh]
      · have hh : (xs.countP Prod.fst + 1)%2 = 1 := by omega
        simp [h,hh]
    simpa only [List.map_cons, List.prod_cons, hs] using hm

#print axioms coeff_step
#print axioms elem_support
#print axioms sameCount_range
#print axioms count_posQ
#print axioms count_negQ
#print axioms next_sign
#print axioms opposite_endpoint_signs
#print axioms factor_sign
#print axioms sign_mul
#print axioms product_sign
end WeightedQSeparation111
