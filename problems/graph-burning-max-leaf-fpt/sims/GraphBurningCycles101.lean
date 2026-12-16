import Std

/-! Independent finite color-exchange core for the shifted-spectrum graph-burning
certificate. A swap records its two original colors and positions. The list model
below represents disjoint swaps as a list of pairs plus untouched items; the
index list is unchanged, so any original index uniqueness is preserved. -/
namespace GraphBurningCycles101

abbrev Item := Int × Nat

structure Exchange where
  x : Int
  y : Int
  left : Nat
  right : Nat
  deriving Repr, DecidableEq

def indicator (c d : Nat) : Int := if c = d then 1 else 0

def before : List Exchange → List Item
  | [] => []
  | e :: es => (e.x,e.left) :: (e.y,e.right) :: before es

def after : List Exchange → List Item
  | [] => []
  | e :: es => (e.x,e.right) :: (e.y,e.left) :: after es

def count (c : Nat) : List Item → Int
  | [] => 0
  | (_,d) :: xs => indicator c d + count c xs

def moment (c : Nat) : List Item → Int
  | [] => 0
  | (x,d) :: xs => x * indicator c d + moment c xs

def objective (w : Nat → Int) : List Item → Int
  | [] => 0
  | (x,d) :: xs => w d * (x*x) + objective w xs

-- A path lists exchanges in directed-cycle order, not necessarily spatial order.
inductive DirectedPath : Nat → Nat → List Exchange → Prop where
  | nil (a : Nat) : DirectedPath a a []
  | cons {a b : Nat} {e : Exchange} {es : List Exchange}
      (ha : e.left = a) (h : DirectedPath e.right b es) :
      DirectedPath a b (e :: es)

theorem indices_unchanged (es : List Exchange) :
    (before es).map Prod.fst = (after es).map Prod.fst := by
  induction es with
  | nil => rfl
  | cons e es ih => simp [before, after, ih]

theorem count_unchanged (c : Nat) (es : List Exchange) :
    count c (before es) = count c (after es) := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    simp [before, after, count, ih]
    omega

theorem moment_append (c : Nat) (xs ys : List Item) :
    moment c (xs ++ ys) = moment c xs + moment c ys := by
  induction xs with
  | nil => simp [moment]
  | cons x xs ih =>
    rcases x with ⟨p,d⟩
    simp [moment, ih]
    omega

theorem count_append (c : Nat) (xs ys : List Item) :
    count c (xs ++ ys) = count c xs + count c ys := by
  induction xs with
  | nil => simp [count]
  | cons x xs ih =>
    rcases x with ⟨p,d⟩
    simp [count, ih]
    omega

theorem objective_append (w : Nat → Int) (xs ys : List Item) :
    objective w (xs ++ ys) = objective w xs + objective w ys := by
  induction xs with
  | nil => simp [objective]
  | cons x xs ih =>
    rcases x with ⟨p,d⟩
    simp [objective, ih]
    omega

-- Exact local change for an arbitrary equal-distance exchange.
theorem local_moment_delta (c : Nat) (e : Exchange) :
    moment c (after [e]) - moment c (before [e]) =
      (e.y - e.x) * (indicator c e.left - indicator c e.right) := by
  simp [after, before, moment, Int.mul_sub, Int.sub_mul]
  omega

-- Every directed path of equal-distance swaps telescopes, for each color.
theorem path_moment_delta (c : Nat) (D : Int) {a b : Nat}
    {es : List Exchange} (hp : DirectedPath a b es)
    (hd : ∀ e ∈ es, e.y - e.x = D) :
    moment c (after es) - moment c (before es) =
      D * (indicator c a - indicator c b) := by
  induction hp with
  | nil a => simp [after,before,moment]
  | @cons a b e es ha h ih =>
    have he := local_moment_delta c e
    have ht := ih (fun z hz => hd z (List.mem_cons_of_mem e hz))
    have hD := hd e (by simp)
    rw [hD, ha] at he
    simp [after,before,moment] at he ⊢
    rw [Int.mul_sub] at he ht ⊢
    omega

theorem cycle_preserves_moments (c : Nat) (D : Int) {a : Nat}
    {es : List Exchange} (hp : DirectedPath a a es)
    (hd : ∀ e ∈ es, e.y - e.x = D) (rest : List Item) :
    moment c (after es ++ rest) = moment c (before es ++ rest) := by
  have h := path_moment_delta c D hp hd
  simp at h
  rw [moment_append, moment_append]
  omega

theorem cycle_preserves_counts (c : Nat) (es : List Exchange) (rest : List Item) :
    count c (after es ++ rest) = count c (before es ++ rest) := by
  simp [count_append, count_unchanged]

-- A unit exchange transfers one unit of first moment from the right color to
-- the left color, while preserving all counts. This is the repair gadget.
theorem adjacent_transfer (c : Nat) (e : Exchange) (h : e.y = e.x + 1) :
    moment c (after [e]) - moment c (before [e]) =
      indicator c e.left - indicator c e.right := by
  rw [local_moment_delta,h]
  have he : e.x + 1 - e.x = 1 := by omega
  rw [he, Int.one_mul]

-- Weighted second-moment change at an adjacent color transition.
def coeff (w : Nat → Int) (e : Exchange) : Int := w e.left - w e.right

theorem local_objective_delta (w : Nat → Int) (e : Exchange)
    (h : e.y = e.x + 1) :
    objective w (after [e]) - objective w (before [e]) =
      coeff w e * (2 * e.x + 1) := by
  have h2 : 2 * e.x + 1 = e.x + e.x + 1 := by omega
  rw [h2]
  simp [before, after, objective, coeff, h, Int.add_mul, Int.mul_add,
    Int.sub_mul]
  omega

def coefficientSum (w : Nat → Int) : List Exchange → Int
  | [] => 0
  | e :: es => coeff w e + coefficientSum w es

def centeredGain (w : Nat → Int) (B : Int) : List Exchange → Int
  | [] => 0
  | e :: es => coeff w e * (2 * e.x + 1 - B) + centeredGain w B es

theorem path_coefficient_sum (w : Nat → Int) {a b : Nat}
    {es : List Exchange} (hp : DirectedPath a b es) :
    coefficientSum w es = w a - w b := by
  induction hp with
  | nil a => simp [coefficientSum]
  | @cons a b e es ha h ih =>
    simp [coefficientSum, coeff, ha, ih]
    omega

theorem objective_delta (w : Nat → Int) (B : Int) (es : List Exchange)
    (h : ∀ e ∈ es, e.y = e.x + 1) :
    objective w (after es) - objective w (before es) =
      centeredGain w B es + coefficientSum w es * B := by
  induction es with
  | nil => simp [objective, after, before, centeredGain, coefficientSum]
  | cons e es ih =>
    have he := local_objective_delta w e (h e (by simp))
    have ht := ih (fun z hz => h z (List.mem_cons_of_mem e hz))
    simp [before, after, objective, centeredGain, coefficientSum,
      Int.add_mul, Int.mul_sub] at he ht ⊢
    omega

-- The strict sign separation is exactly what is obtained by assigning negative
-- transition coefficients to earlier blocks and positive ones to later blocks.
def Separated (w : Nat → Int) (B : Int) (e : Exchange) : Prop :=
  (coeff w e < 0 ∧ 2*e.x+1 < B) ∨ (0 < coeff w e ∧ B < 2*e.x+1)

theorem local_centered_pos (w : Nat → Int) (B : Int) (e : Exchange)
    (hs : Separated w B e) : 0 < coeff w e * (2*e.x+1-B) := by
  rcases hs with ⟨hc,hx⟩ | ⟨hc,hx⟩
  · exact Int.mul_pos_of_neg_of_neg hc (by omega)
  · exact Int.mul_pos hc (by omega)

theorem centeredGain_nonnegative (w : Nat → Int) (B : Int) (es : List Exchange)
    (hs : ∀ e ∈ es, Separated w B e) : 0 ≤ centeredGain w B es := by
  induction es with
  | nil => simp [centeredGain]
  | cons e es ih =>
    have h1 := local_centered_pos w B e (hs e (by simp))
    have h2 := ih (fun z hz => hs z (List.mem_cons_of_mem e hz))
    simp only [centeredGain]
    omega

theorem centeredGain_positive (w : Nat → Int) (B : Int) (es : List Exchange)
    (hne : es ≠ []) (hs : ∀ e ∈ es, Separated w B e) :
    0 < centeredGain w B es := by
  cases es with
  | nil => exact False.elim (hne rfl)
  | cons e es =>
    have h1 := local_centered_pos w B e (hs e (by simp))
    have h2 := centeredGain_nonnegative w B es (fun z hz => hs z (List.mem_cons_of_mem e hz))
    simp only [centeredGain]
    omega

-- Main independent kernel theorem: an actual coloring partition is transformed
-- into a coloring with the same indices and every count and first moment, and a
-- strictly greater weighted second moment. Spatial order need not coincide
-- with cycle order. The pair-partition model makes simultaneity explicit.
theorem separated_adjacent_cycle_improves (w : Nat → Int) (B : Int)
    {a : Nat} {es : List Exchange} (hp : DirectedPath a a es)
    (hne : es ≠ []) (hadj : ∀ e ∈ es, e.y = e.x + 1)
    (hs : ∀ e ∈ es, Separated w B e) (rest : List Item) :
    (before es ++ rest).map Prod.fst = (after es ++ rest).map Prod.fst ∧
    (∀ c, count c (before es ++ rest) = count c (after es ++ rest)) ∧
    (∀ c, moment c (before es ++ rest) = moment c (after es ++ rest)) ∧
    objective w (before es ++ rest) < objective w (after es ++ rest) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp [indices_unchanged]
  · intro c
    exact (cycle_preserves_counts c es rest).symm
  · intro c
    exact (cycle_preserves_moments c 1 hp (fun e he => by have h := hadj e he; omega) rest).symm
  · have h1 := objective_delta w B es hadj
    have h2 := path_coefficient_sum w hp
    have h3 := centeredGain_positive w B es hne hs
    simp at h2
    rw [h2, Int.zero_mul, Int.add_zero] at h1
    rw [objective_append, objective_append]
    omega

end GraphBurningCycles101

#print axioms GraphBurningCycles101.indices_unchanged
#print axioms GraphBurningCycles101.cycle_preserves_counts
#print axioms GraphBurningCycles101.cycle_preserves_moments
#print axioms GraphBurningCycles101.adjacent_transfer
#print axioms GraphBurningCycles101.separated_adjacent_cycle_improves
