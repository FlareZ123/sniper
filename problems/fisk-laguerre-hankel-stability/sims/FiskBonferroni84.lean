import Std
namespace FiskBonferroni84
set_option maxHeartbeats 0

def elementary : List Rat → Nat → Rat
  | [], 0 => 1
  | [], _+1 => 0
  | _::_, 0 => 1
  | x::xs, k+1 => elementary xs (k+1) + x * elementary xs k

def signed (k : Nat) (a : Rat) : Rat :=
  match k with
  | 0 => a
  | k+1 => - signed k a

def trunc (xs : List Rat) : Nat → Rat
  | 0 => 1
  | k+1 => trunc xs k + signed (k+1) (elementary xs (k+1))

def product : List Rat → Rat
  | [] => 1
  | x::xs => (1-x) * product xs

def Nonneg (xs : List Rat) : Prop := ∀ x ∈ xs, 0 ≤ x
def UnitInterval (xs : List Rat) : Prop := ∀ x ∈ xs, 0 ≤ x ∧ x ≤ 1

theorem signed_add (k : Nat) (a b : Rat) :
    signed k (a+b) = signed k a + signed k b := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [signed, ih]; grind

theorem signed_sub (k : Nat) (a b : Rat) :
    signed k (a-b) = signed k a - signed k b := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [signed, ih]; grind

theorem signed_mul (k : Nat) (x a : Rat) :
    signed k (x*a) = x*signed k a := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [signed, ih]; grind

theorem signed_involutive (k : Nat) (a : Rat) :
    signed k (signed k a) = a := by
  induction k with
  | zero => rfl
  | succ k ih =>
    change - signed k (- signed k a) = a
    have h : (- signed k a) = (-1 : Rat)*signed k a := by grind
    rw [h, signed_mul, ih]
    grind

theorem elem_nonneg (xs : List Rat) (k : Nat) (h : Nonneg xs) :
    0 ≤ elementary xs k := by
  induction xs generalizing k with
  | nil => cases k <;> simp [elementary] <;> decide
  | cons x xs ih =>
    have hx : 0 ≤ x := h x (by simp)
    have ht : Nonneg xs := fun y hy => h y (by simp [hy])
    cases k with
    | zero => change (0 : Rat) ≤ 1; decide
    | succ k =>
      exact Rat.add_nonneg (ih (k+1) ht) (Rat.mul_nonneg hx (ih k ht))

theorem trunc_cons (x : Rat) (xs : List Rat) (k : Nat) :
    trunc (x::xs) (k+1) = trunc xs (k+1) - x*trunc xs k := by
  have h0 : elementary xs 0 = 1 := by cases xs <;> rfl
  induction k with
  | zero => simp [trunc, elementary, signed, h0]; grind
  | succ k ih =>
    have h1 : trunc (x::xs) (k+2) =
        trunc (x::xs) (k+1) + signed (k+2) (elementary (x::xs) (k+2)) := rfl
    have h2 : trunc xs (k+2) = trunc xs (k+1) + signed (k+2) (elementary xs (k+2)) := rfl
    have h3 : trunc xs (k+1) = trunc xs k + signed (k+1) (elementary xs (k+1)) := rfl
    rw [h1, ih, h2]
    simp only [elementary, signed_add, signed_mul]
    have h4 : signed (k+2) (elementary xs (k+1)) = -signed (k+1) (elementary xs (k+1)) := rfl
    rw [h4]
    grind

theorem prod_unit (xs : List Rat) (h : UnitInterval xs) :
    0 ≤ product xs ∧ product xs ≤ 1 := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : UnitInterval xs := fun y hy => h y (by simp [hy])
    have hp := ih ht
    constructor
    · exact Rat.mul_nonneg (by grind) hp.1
    · calc
        product (x::xs) = (1-x)*product xs := rfl
        _ ≤ 1*product xs := Rat.mul_le_mul_of_nonneg_right (by grind) hp.1
        _ = product xs := Rat.one_mul _
        _ ≤ 1 := hp.2

-- The two signed remainders add with a nonnegative weight.
theorem error_cons (x : Rat) (xs : List Rat) (k : Nat) :
    signed (k+1) (trunc (x::xs) (k+1)-product (x::xs))
    = signed (k+1) (trunc xs (k+1)-product xs)
       + x*signed k (trunc xs k-product xs) := by
  rw [trunc_cons]
  change signed (k+1) (trunc xs (k+1)-x*trunc xs k-(1-x)*product xs) = _
  have hh : trunc xs (k+1)-x*trunc xs k-(1-x)*product xs
      = (trunc xs (k+1)-product xs)-x*(trunc xs k-product xs) := by grind
  rw [hh, signed_sub, signed_mul]
  simp only [signed]
  grind

theorem signed_zero (k : Nat) : signed k 0 = 0 := by
  induction k with
  | zero => rfl
  | succ k ih => simp [signed, ih]

theorem trunc_nil (k : Nat) : trunc [] k = 1 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [trunc, ih]
    simp only [elementary, signed_zero, Rat.add_zero]

-- Bonferroni: arbitrary length and truncation degree, no finite search.
theorem unit_bonferroni (xs : List Rat) (k : Nat) (h : UnitInterval xs) :
    0 ≤ signed k (trunc xs k-product xs) := by
  induction xs generalizing k with
  | nil => simp [trunc_nil, product, signed_zero, Rat.sub_self]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : UnitInterval xs := fun y hy => h y (by simp [hy])
    cases k with
    | zero =>
      have hp := prod_unit (x::xs) h
      change 0 ≤ 1-product (x::xs)
      grind
    | succ k =>
      rw [error_cons]
      exact Rat.add_nonneg (ih (k+1) ht) (Rat.mul_nonneg hx.1 (ih k ht))

-- A unit factor makes the exact product vanish, even when later variables exceed 1.
theorem one_factor_identity (xs : List Rat) (k : Nat) :
    signed k (trunc (1::xs) k) = elementary xs k := by
  cases k with
  | zero => cases xs <;> rfl
  | succ k =>
    rw [trunc_cons, Rat.one_mul]
    have h : trunc xs (k+1)-trunc xs k = signed (k+1) (elementary xs (k+1)) := by
      rw [trunc]; grind
    rw [h, signed_involutive]

theorem with_unit_bonferroni (xs : List Rat) (k : Nat)
    (h : Nonneg xs) (h1 : (1 : Rat) ∈ xs) :
    product xs = 0 ∧ 0 ≤ signed k (trunc xs k-product xs) := by
  induction xs generalizing k with
  | nil => simp at h1
  | cons x xs ih =>
    have hx : 0 ≤ x := h x (by simp)
    have ht : Nonneg xs := fun y hy => h y (by simp [hy])
    rcases List.mem_cons.mp h1 with hx1|hm
    · subst x
      have hp : product (1::xs) = 0 := by simp [product]; grind
      refine ⟨hp, ?_⟩
      rw [hp]
      have hz : trunc (1::xs) k - 0 = trunc (1::xs) k := by grind
      rw [hz, one_factor_identity]
      exact elem_nonneg xs k ht
    · have hp : product (x::xs) = 0 := by
        change (1-x)*product xs = 0
        rw [(ih k ht hm).1, Rat.mul_zero]
      refine ⟨hp, ?_⟩
      cases k with
      | zero => rw [hp]; change (0 : Rat) ≤ 1-0; grind
      | succ k =>
        rw [error_cons]
        exact Rat.add_nonneg (ih (k+1) ht hm).2 (Rat.mul_nonneg hx (ih k ht hm).2)

theorem exact_degree_six_seven (xs : List Rat)
    (h : UnitInterval xs ∨ (Nonneg xs ∧ (1 : Rat) ∈ xs)) :
    trunc xs 7 ≤ product xs ∧ product xs ≤ trunc xs 6 := by
  have hh (k : Nat) : 0 ≤ signed k (trunc xs k-product xs) := by
    rcases h with hu|⟨hn,hm⟩
    · exact unit_bonferroni xs k hu
    · exact (with_unit_bonferroni xs k hn hm).2
  have h6 := hh 6
  have h7 := hh 7
  simp only [signed, Rat.neg_neg] at h6 h7
  constructor <;> grind

#print axioms unit_bonferroni
#print axioms one_factor_identity
#print axioms with_unit_bonferroni
#print axioms exact_degree_six_seven
end FiskBonferroni84
