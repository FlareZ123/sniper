import Std

/-! Literal signed-palette inclusion--exclusion, and exact leading-coefficient
    arithmetic for the dense complete-bipartite character expansion.
    The complex analysis, finite Abelian character theory and trigonometric
    estimates are proved in the accompanying manuscript, not asserted here. -/
namespace FourierDenseAgent37

inductive Choice where
  | left | right | unused
  deriving DecidableEq, Repr

def choices : List Choice := [.left, .right, .unused]

-- A required colour may not appear in the opposite palette or remain unused.
def localWeight (l r : Bool) : Choice → Int
  | .left => if r then 0 else 1
  | .right => if l then 0 else 1
  | .unused => if l || r then 0 else -1

def allowedAssignments : Nat → List (List Choice)
  | 0 => [[]]
  | n+1 => choices.flatMap (fun x => (allowedAssignments n).map (fun xs => x :: xs))

def assignmentWeight : List (Bool × Bool) → List Choice → Int
  | [], [] => 1
  | (l,r)::bs, x::xs => localWeight l r x * assignmentWeight bs xs
  | _, _ => 0

def literalSignedSum (bs : List (Bool × Bool)) : Int :=
  ((allowedAssignments bs.length).map (assignmentWeight bs)).sum

def compatible (bs : List (Bool × Bool)) : Bool :=
  bs.all (fun b => !(b.1 && b.2))

-- The three local states have total signed weight 1 except for a conflicting
-- pair of required palettes, for which it is 0.
theorem local_sum (l r : Bool) :
    (choices.map (localWeight l r)).sum = if l && r then 0 else 1 := by
  cases l <;> cases r <;> decide

theorem sum_map_int_mul (a : Int) (xs : List Int) :
    (xs.map (fun x => a*x)).sum = a*xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Int.mul_add]

theorem sum_flatMap (xs : List α) (f : α → List Int) :
    (xs.flatMap f).sum = (xs.map (fun x => (f x).sum)).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [ih]

theorem sum_map_int_neg (xs : List α) (f : α → Int) :
    (xs.map (fun x => -f x)).sum = -(xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Int.neg_add]

theorem sum_map_int_zero (xs : List α) :
    (xs.map (fun _ => (0 : Int))).sum = 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih]

-- Exact finite inclusion-exclusion over all 3^h palette assignments.
theorem signed_palette_indicator (bs : List (Bool × Bool)) :
    literalSignedSum bs = if compatible bs then 1 else 0 := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    obtain ⟨l,r⟩ := b
    cases l <;> cases r <;>
      simp [literalSignedSum, allowedAssignments, choices, assignmentWeight,
        List.map_map, Function.comp_def, localWeight,
        compatible, sum_map_int_neg, sum_map_int_zero] at *
    all_goals first
      | omega
      | change ((allowedAssignments bs.length).map (assignmentWeight bs)).sum +
          (((allowedAssignments bs.length).map (assignmentWeight bs)).sum -
            ((allowedAssignments bs.length).map (assignmentWeight bs)).sum) = _
        omega

-- The number of characters of order 2d is the product of those of order
-- d and 2 for odd d, by the primary decomposition. The following is
-- the arithmetic consequence when the two order-two counts coincide.
theorem order_two_tie (a b t : Int) :
    a*t-b*t = (a-b)*t := by rw [Int.sub_mul]

-- Exact leading factors for equal effective character order, after
-- removing the positive 2d*R^(2m) and common (-1)^m. The cosine c is
-- abstracted as a rational parameter in [-1,1].
theorem even_tie_positive (t : Int) (c : Int) (ht : 1 ≤ t)
    (hc : -1 ≤ c) : 1 ≤ t+1+c := by omega

theorem odd_lead_positive (a b : Int) (h : a < b) : 0 < b-a := by omega

-- Rational coefficients for a scaled cosine and its exact endpoint gap.
-- This avoids pretending that a real cosine is available in Lean Std.
theorem even_tie_scaled (t N C : Int) (ht : 1 ≤ t) (hN : 0 < N)
    (hC : -N ≤ C) : 0 < t*N+N+C := by
  have hmul : 0 < t*N := Int.mul_pos (by omega) hN
  omega

theorem odd_lead_scaled (N C : Int) (h : C < N) : 0 < N-C := by omega

#print axioms local_sum
#print axioms signed_palette_indicator
#print axioms order_two_tie
#print axioms even_tie_scaled
#print axioms odd_lead_scaled
end FourierDenseAgent37
