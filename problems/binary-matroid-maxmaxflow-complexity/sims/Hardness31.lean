import Std

namespace Hardness31

def bit (b : Bool) : Nat := if b then 1 else 0

def eqCost (x y : Bool) : Nat := bit (xor x y)

def gadget (a u v : Bool) : Nat :=
  bit u + bit v + bit (xor u v) + bit a + bit (xor a u) + bit (xor a v)

-- The six columns of a K4 gadget over a skeleton triangle.
theorem gadget_lower (a u v : Bool) : 3 * bit a <= gadget a u v := by
  cases a <;> cases u <;> cases v <;> decide

theorem gadget_zero (a : Bool) : gadget a false false = 3 * bit a := by
  cases a <;> decide

theorem gadget_unit_u : gadget false true false = 3 := by decide

theorem gadget_unit_v : gadget false false true = 3 := by decide

abbrev Triple := Bool × Bool × Bool

def oldWeight : List Triple → Nat
  | [] => 0
  | q :: qs => bit q.1 + oldWeight qs

def localWeight : List Triple → Nat
  | [] => 0
  | q :: qs => gadget q.1 q.2.1 q.2.2 + localWeight qs

theorem local_lower (L : List Triple) : 3 * oldWeight L <= localWeight L := by
  induction L with
  | nil => decide
  | cons q L ih =>
    have h := gadget_lower q.1 q.2.1 q.2.2
    simp only [oldWeight, localWeight]
    omega

theorem total_lower (L : List Triple) (rim : Nat) :
    3 * oldWeight L <= localWeight L + rim := by
  have h := local_lower L
  omega

theorem local_zero (L : List Bool) :
    localWeight (L.map fun b => (b, false, false)) =
      3 * oldWeight (L.map fun b => (b, false, false)) := by
  induction L with
  | nil => rfl
  | cons b L ih =>
    simp only [List.map_cons, oldWeight, localWeight, gadget_zero, ih]
    omega

-- A pair of equality equations on a length-two path costs at least
-- its endpoint disagreement; choosing the intermediate equal to x is optimal.
theorem subdivide_lower (x z y : Bool) :
    eqCost x y <= eqCost x z + eqCost z y := by
  cases x <;> cases z <;> cases y <;> decide

theorem subdivide_exact (x y : Bool) :
    eqCost x x + eqCost x y = eqCost x y := by
  cases x <;> cases y <;> decide

-- A ternary parity-chain realization consists of a sequence of state bits.
def parityFrom (s : Bool) : List Bool → Bool
  | [] => s
  | x :: xs => parityFrom (xor s x) xs

inductive Chain : Bool → List Bool → Bool → Nat → Prop where
  | nil (s b : Bool) : Chain s [] b (eqCost s b)
  | cons (s x z b : Bool) (xs : List Bool) (k : Nat) :
      Chain z xs b k → Chain s (x :: xs) b (eqCost (xor s x) z + k)

theorem chain_lower {s : Bool} {xs : List Bool} {b : Bool} {k : Nat}
    (h : Chain s xs b k) : eqCost (parityFrom s xs) b <= k := by
  induction h with
  | nil s b => exact Nat.le_refl _
  | cons s x z b xs k _ ih =>
    by_cases hz : xor s x = z
    · simp [parityFrom, hz, eqCost, bit] at ih ⊢
      exact ih
    · have hp : xor (xor s x) z = true := by
        cases s <;> cases x <;> cases z <;> simp_all
      have hb : eqCost (parityFrom s (x :: xs)) b <= 1 := by
        unfold eqCost bit
        split <;> omega
      have hc : eqCost (xor s x) z = 1 := by simp [eqCost, hp, bit]
      rw [hc]
      exact Nat.le_trans hb (by omega)

theorem chain_attains (s : Bool) (xs : List Bool) (b : Bool) :
    Chain s xs b (eqCost (parityFrom s xs) b) := by
  induction xs generalizing s with
  | nil => exact Chain.nil s b
  | cons x xs ih =>
    have h := Chain.cons s x (xor s x) b xs _ (ih (xor s x))
    have hz : eqCost (xor s x) (xor s x) = 0 := by
      cases s <;> cases x <;> decide
    simpa [hz, parityFrom] using h

-- Rounding arithmetic: each changed occurrence can affect at most one
-- original-chain equation, while equality-boundary failures pay for them.
theorem rounding_budget (old new flips broken : Nat)
    (hnew : new <= old + flips) (hflip : flips <= broken) :
    new <= old + broken := by omega

theorem triple_expansion_budget (boundary minority : Nat)
    (spectral : 3 * minority <= 8 * boundary) : minority <= 3 * boundary := by omega

-- If both sides have at least two old elements and at least one new
-- column is independent of the old span, the old separation bound survives.
theorem separation_both (r rx ry nx ny : Nat)
    (old : r + 2 <= rx + ry)
    (growth : rx + ry + 1 <= nx + ny) : r + 1 + 2 <= nx + ny := by omega

-- If the side with <=1 old element contains all three new columns,
-- their rank-three span excludes a two-separation.
theorem separation_all_new (r nx ny : Nat)
    (newrank : 3 <= nx) (oldspan : r <= ny) :
    r + 1 + 2 <= nx + ny := by omega

-- If the other side spans the full new matroid, two distinct columns
-- on the small-old side suffice.
theorem separation_spanning (r nx ny : Nat)
    (smallrank : 2 <= nx) (span : r + 1 <= ny) :
    r + 1 + 2 <= nx + ny := by omega

-- Explicit affine shift and scaling preserve both threshold and a gap.
theorem shift_threshold (d k p : Nat) : p + d <= p + k ↔ d <= k := by omega

theorem triple_threshold (d k p : Nat) : 3 * (p + d) <= 3 * (p + k) ↔ d <= k := by omega

theorem sparse_kernel_bound (p d oldrow : Nat) (h : oldrow <= p) :
    3 * oldrow <= 3 * (p + d) := by omega

#print axioms gadget_lower
#print axioms gadget_zero
#print axioms local_lower
#print axioms total_lower
#print axioms local_zero
#print axioms subdivide_lower
#print axioms subdivide_exact
#print axioms chain_lower
#print axioms chain_attains
#print axioms rounding_budget
#print axioms triple_expansion_budget
#print axioms separation_both
#print axioms separation_all_new
#print axioms separation_spanning
#print axioms shift_threshold
#print axioms triple_threshold
#print axioms sparse_kernel_bound

end Hardness31
