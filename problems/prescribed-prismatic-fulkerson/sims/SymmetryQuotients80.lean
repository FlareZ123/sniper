import Std

namespace SymmetryQuotients80

-- A gap is odd when its length is congruent to 1 mod 2.
def OddGap (d : Nat) : Prop := d % 2 = 1

-- Internal successor gaps repeat unchanged in all quotient periods.
theorem internal_gap_lift (h t a b : Nat) (hab : a ≤ b) :
    (t*h+b) - (t*h+a) = b-a := by omega

-- The gap across a period boundary is precisely the quotient wrap gap.
theorem wrap_gap_lift (h t a b : Nat) (hb : b ≤ h) :
    ((t+1)*h+a) - (t*h+b) = h+a-b := by
  rw [Nat.add_mul, Nat.one_mul]
  omega

-- Restriction to one orbit scales cyclic gaps by the odd orbit count.
theorem odd_gap_mul (h d : Nat) (hh : OddGap h) (hd : OddGap d) :
    OddGap (h*d) := by
  unfold OddGap at *
  rw [Nat.mul_mod, hh, hd]

theorem odd_gap_sum (xs : List Nat) (H : ∀ x ∈ xs, OddGap x) :
    xs.sum % 2 = xs.length % 2 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := H a (by simp)
    have ht : ∀ x ∈ xs, OddGap x := by
      intro x hx
      exact H x (by simp [hx])
    have he := ih ht
    simp only [List.sum_cons, List.length_cons]
    unfold OddGap at ha
    omega

-- An odd cyclic order has only odd-cardinality nonempty odd-gap sets.
theorem odd_cardinality (n : Nat) (gaps : List Nat)
    (hN : n % 2 = 1) (hs : gaps.sum = n) (hg : ∀ x ∈ gaps, OddGap x) :
    gaps.length % 2 = 1 := by
  have := odd_gap_sum gaps hg
  omega

-- If there are three classes on the quotient and a three-way refinement of
-- one class, replacing it produces exactly five classes.
theorem three_refines_to_five {α : Type} (x y : α) (ref : List α)
    (h : ref.length = 3) : (x :: y :: ref).length = 5 := by simp [h]

-- A reflection doubles an ordinary half-side gap, while its two fixed-axis
-- gaps have distinct parities.  The former are mirrored as equal gaps.
theorem reflection_wrap_even (i : Nat) : (2*i) % 2 = 0 := by omega

theorem reflection_center_odd (m i : Nat) (hi : i ≤ m) :
    OddGap (2*m+1-2*i) := by unfold OddGap; omega

-- If the invariant class contains the fixed point, the number of unselected
-- orbit pairs has even cardinality for any four nonfixed odd classes.
theorem free_count_even (a b : Nat) (ha : OddGap a) (hb : OddGap b) :
    (a+b) % 2 = 0 := by unfold OddGap at *; omega

end SymmetryQuotients80
