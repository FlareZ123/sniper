/-- Rooted binary trees and their shifted independence-polynomial ratios. -/
inductive RootedBinTree where
  | leaf
  | node (left right : RootedBinTree)
  deriving Repr, DecidableEq

/-- The shifted ratio x_T = rho_T - 1, defined by the exact binary recursion. -/
def kValue : RootedBinTree → Rat → Rat
  | .leaf, z => z
  | .node left right, z =>
      z / ((1 + kValue left z) * (1 + kValue right z))

/-- The rooted ratio rho_T = 1 + x_T. -/
def rho (T : RootedBinTree) (z : Rat) : Rat := 1 + kValue T z

theorem rho_node (left right : RootedBinTree) (z : Rat) :
    rho (.node left right) z =
      1 + z / (rho left z * rho right z) := by
  rfl

/-- A zero parent ratio forces the product of its child ratios to be -z. -/
theorem parent_zero_requires_child_product (left right : RootedBinTree) (z : Rat)
    (hden : rho left z * rho right z ≠ 0)
    (hzero : rho (.node left right) z = 0) :
    rho left z * rho right z = -z := by
  change 1 + z / (rho left z * rho right z) = 0 at hzero
  have hdiv : z / (rho left z * rho right z) = -1 := by
    have h' := congrArg (fun q : Rat => q - 1) hzero
    calc
      z / (rho left z * rho right z) =
          (z / (rho left z * rho right z) + 1) - 1 := by
            symm
            exact Rat.add_sub_cancel
      _ = (1 + z / (rho left z * rho right z)) - 1 := by
            rw [Rat.add_comm]
      _ = 0 - 1 := h'
      _ = -1 := by rw [Rat.sub_eq_add_neg, Rat.zero_add]
  have hcancel := Rat.div_mul_cancel (a := z) (b := rho left z * rho right z) hden
  have hneg : (-1 : Rat) * (rho left z * rho right z) =
      -(rho left z * rho right z) := by
    rw [Rat.neg_mul, Rat.one_mul]
  calc
    rho left z * rho right z =
        -(-(rho left z * rho right z)) := by simp
    _ = -(((-1 : Rat) * (rho left z * rho right z))) := by rw [hneg]
    _ = -((z / (rho left z * rho right z)) * (rho left z * rho right z)) := by
      rw [hdiv]
    _ = -z := by rw [hcancel]

/-- The adjacent-pair relation is exactly a shifted-product-one identity. -/
theorem adjacent_relation_iff_shifted_product_one (a b : Int) :
    a + b + a*b = 0 ↔ (1+a)*(1+b) = 1 := by
  constructor
  · intro h
    calc
      (1+a)*(1+b) = 1 + a + b + a*b := by
        simp [Int.mul_add, Int.add_mul, Int.add_assoc, Int.add_comm, Int.add_left_comm]
      _ = 1 := by omega
  · intro h
    have h' : 1 + a + b + a*b = 1 := by
      calc
        1 + a + b + a*b = (1+a)*(1+b) := by
          simp [Int.mul_add, Int.add_mul, Int.add_assoc, Int.add_comm, Int.add_left_comm]
        _ = 1 := h
    omega

/-- The adjacent-pair relation alone does not force the trace-zero sum. -/
theorem adjacent_relation_not_trace_zero :
    ∃ a b : Int, a + b + a*b = 0 ∧ a + b ≠ 1 := by
  refine ⟨0, 0, ?_, ?_⟩ <;> decide

/-- The fixed points of the allowed unary ratio map satisfy its quadratic. -/
def unaryMap (A b : Rat) : Rat := 1 + A / b

theorem unary_fixed_point_satisfies_polynomial (A b : Rat) (hb : b ≠ 0)
    (h : unaryMap A b = b) : b*b - b - A = 0 := by
  have hdiv : A / b = b - 1 := by
    change 1 + A / b = b at h
    have h' := congrArg (fun x : Rat => x - 1) h
    calc
      A / b = (A / b + 1) - 1 := by
        symm
        exact Rat.add_sub_cancel
      _ = (1 + A / b) - 1 := by rw [Rat.add_comm]
      _ = b - 1 := h'
  have hcancel := Rat.div_mul_cancel (a := A) (b := b) hb
  have hA : A = (b - 1) * b := by
    calc
      A = (A / b) * b := hcancel.symm
      _ = (b - 1) * b := by rw [hdiv]
  have hmul : (b - 1) * b = b*b - b := by
    rw [Rat.sub_eq_add_neg, Rat.add_mul, Rat.neg_mul, Rat.one_mul]
    rw [← Rat.sub_eq_add_neg]
  calc
    b*b - b - A = b*b - b - ((b - 1) * b) := by rw [hA]
    _ = b*b - b - (b*b - b) := by rw [hmul]
    _ = 0 := Rat.sub_self
