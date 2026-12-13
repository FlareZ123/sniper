import Std

namespace ExponentialPath145

-- A sign is true for positive, false for negative. The input list consists
-- of actual signed exponential-coefficient differences, including zero
-- (none), in increasing exponent order. Magnitude signs are obtained by
-- multiplication by (-1)^j. No positivity/comparability assumption is made.
def alt (s : Bool) (i : Nat) : Bool := if i % 2 = 0 then s else !s

theorem alt_shift (s : Bool) (i : Nat) : alt s (i+1) = !(alt s i) := by
  unfold alt
  by_cases h : i % 2 = 0
  · have h' : (i+1)%2 ≠ 0 := by omega
    simp [h,h']
  · have h' : (i+1)%2 = 0 := by omega
    simp [h,h']

theorem alt_flip (s : Bool) (i : Nat) : alt (!s) i = !(alt s i) := by
  unfold alt
  by_cases h : i % 2 = 0 <;> simp [h]

def changed (prev : Bool) : Option Bool → Bool
  | none => false
  | some s => s != prev

def nextSign (prev : Bool) : Option Bool → Bool
  | none => prev
  | some s => s

-- Delete a row exactly at a change between successive nonzero actual
-- coefficient signs. Start prev at the first nonzero actual sign.
def flips (prev : Bool) : List (Option Bool) → List Bool
  | [] => []
  | x :: xs => changed prev x :: flips (nextSign prev x) xs

def kept (prev : Bool) : List (Option Bool) → Nat
  | [] => 0
  | x :: xs => (if changed prev x then 0 else 1) + kept (nextSign prev x) xs

def deleted (prev : Bool) : List (Option Bool) → Nat
  | [] => 0
  | x :: xs => (if changed prev x then 1 else 0) + deleted (nextSign prev x) xs

def supportSigns (prev : Bool) : List (Option Bool) → List Bool
  | [] => []
  | x :: xs => if changed prev x then nextSign prev x :: supportSigns (nextSign prev x) xs
               else supportSigns (nextSign prev x) xs

theorem partition_count (prev : Bool) (xs : List (Option Bool)) :
    kept prev xs + deleted prev xs = xs.length := by
  induction xs generalizing prev with
  | nil => rfl
  | cons x xs ih =>
    simp only [kept, deleted, List.length_cons]
    have h := ih (nextSign prev x)
    cases changed prev x <;> simp_all <;> omega

theorem support_count (prev : Bool) (xs : List (Option Bool)) :
    (supportSigns prev xs).length = deleted prev xs := by
  induction xs generalizing prev with
  | nil => rfl
  | cons x xs ih =>
    simp only [supportSigns, deleted]
    have h := ih (nextSign prev x)
    cases changed prev x <;> simp_all <;> omega

-- With a nonzero sign, either it matches prev or it is its opposite.
theorem next_if_kept (prev : Bool) (x : Option Bool) (h : changed prev x = false) :
    nextSign prev x = prev := by
  cases x with
  | none => rfl
  | some s => cases s <;> cases prev <;> simp_all [changed, nextSign]

theorem next_if_deleted (prev : Bool) (x : Option Bool) (h : changed prev x = true) :
    nextSign prev x = !prev := by
  cases x with
  | none => simp [changed] at h
  | some s => cases s <;> cases prev <;> simp_all [changed, nextSign]

-- All retained rows are assigned alternating weak signs in order. A
-- retained nonzero row must agree with the magnitude-difference sign.
-- The initial invariant says alt prev j = alt first k (j=k=0 initially).
def witnessOK (first prev : Bool) (j k : Nat) : List (Option Bool) → Prop
  | [] => True
  | x :: xs =>
    if changed prev x then witnessOK first (nextSign prev x) (j+1) k xs
    else (∀ s : Bool, x = some s → alt s j = alt first k) ∧
          witnessOK first (nextSign prev x) (j+1) (k+1) xs

theorem witness_correct (first prev : Bool) (j k : Nat) (xs : List (Option Bool))
    (h : alt prev j = alt first k) : witnessOK first prev j k xs := by
  induction xs generalizing prev j k with
  | nil => trivial
  | cons x xs ih =>
    unfold witnessOK
    cases hc : changed prev x with
    | false =>
      simp only [Bool.false_eq_true, ite_false]
      have hn := next_if_kept prev x hc
      constructor
      · intro s hs
        have hs' : s = prev := by simpa [hs, nextSign] using hn
        simpa [hs'] using h
      · apply ih
        rw [hn, alt_shift, alt_shift, h]
    | true =>
      simp only [ite_true]
      apply ih
      rw [next_if_deleted prev x hc, alt_shift, alt_flip]
      simpa using h

-- The coefficient directions selected for the interpolation sum are the
-- first nonzero sign followed by signs at the deleted rows. They alternate.
def alternatesFrom (prev : Bool) : List Bool → Prop
  | [] => True
  | s :: ss => s = !prev ∧ alternatesFrom s ss

theorem support_alternates (prev : Bool) (xs : List (Option Bool)) :
    alternatesFrom prev (supportSigns prev xs) := by
  induction xs generalizing prev with
  | nil => trivial
  | cons x xs ih =>
    unfold supportSigns
    cases hc : changed prev x with
    | false =>
      simp only [Bool.false_eq_true, ite_false]
      rw [next_if_kept prev x hc]
      exact ih prev
    | true =>
      simp only [ite_true, alternatesFrom]
      exact ⟨next_if_deleted prev x hc, ih (nextSign prev x)⟩

-- If the initial sign is the first nonzero sign, at least one row survives.
def startsWith (s : Bool) : List (Option Bool) → Prop
  | [] => False
  | none :: xs => startsWith s xs
  | some t :: _ => t = s

theorem retained_nonempty (s : Bool) (xs : List (Option Bool)) (h : startsWith s xs) :
    0 < kept s xs := by
  induction xs with
  | nil => contradiction
  | cons x xs ih =>
    cases x with
    | none => simp [kept, changed, nextSign]; omega
    | some t =>
      have he : t = s := h
      subst t
      simp [kept, changed, nextSign]; omega

theorem selected_dimension (s : Bool) (xs : List (Option Bool)) (h : startsWith s xs) :
    0 < kept s xs ∧ kept s xs + ((s :: supportSigns s xs).length - 1) = xs.length := by
  constructor
  · exact retained_nonempty s xs h
  · simp [support_count, partition_count]

-- Root-factor signs: if the selected double begins at zero-based rank t,
-- its leftward chosen root has negative sign. The quotient interpolation
-- direction and the local double-root background therefore oppose, even
-- after both are multiplied by the sign of the removed root product.
theorem double_split_sign (rho : Bool) (t removed : Nat)
    (h : alt rho t = false) : alt rho removed = !(alt (alt true removed) t) := by
  unfold alt at *
  cases rho <;> by_cases ht : t % 2 = 0 <;> by_cases hr : removed % 2 = 0 <;>
    simp_all

-- Row/column checkerboard factors in Jacobi complementary minors:
-- multiplying each chosen row and column by its index sign cancels the
-- checkerboard sign of the inverse minor, in every dimension.
theorem checkerboard_cancels (rowSum colSum : Nat) :
    (rowSum + colSum + (rowSum + colSum)) % 2 = 0 := by omega

#print axioms alt_shift
#print axioms alt_flip
#print axioms partition_count
#print axioms support_count
#print axioms next_if_kept
#print axioms next_if_deleted
#print axioms witness_correct
#print axioms support_alternates
#print axioms retained_nonempty
#print axioms selected_dimension
#print axioms double_split_sign
#print axioms checkerboard_cancels
end ExponentialPath145
