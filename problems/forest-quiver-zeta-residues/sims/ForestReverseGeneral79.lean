import Std
namespace ForestReverseGeneral79
variable {R : Type} [Lean.Grind.CommRing R]
def endpointProduct : List R → R
  | [] => 1
  | u :: xs => (u - 1) * endpointProduct xs
def shiftedProduct (d : R) : List R → R
  | [] => 1
  | u :: xs => (u - d) * shiftedProduct d xs
def endpointQuotient (C d : R) : List R → R
  | [] => C
  | u :: xs => (u - 1) * endpointQuotient C d xs + (C - 1) * shiftedProduct d xs
theorem arbitrary_prefix_factor (C d : R) (xs : List R) :
    (C*d - 1) * endpointProduct xs - (C - 1) * shiftedProduct d xs
      = (d - 1) * endpointQuotient C d xs := by
  induction xs with
  | nil => simp [endpointProduct, shiftedProduct, endpointQuotient]; grind
  | cons u xs ih =>
      simp only [endpointProduct, shiftedProduct, endpointQuotient]
      calc
        (C*d - 1) * ((u - 1) * endpointProduct xs) - (C - 1) * ((u - d) * shiftedProduct d xs)
            = (u - 1) * ((C*d - 1) * endpointProduct xs - (C - 1) * shiftedProduct d xs)
                + (C - 1) * (d - 1) * shiftedProduct d xs := by grind
        _ = (d - 1) * ((u - 1) * endpointQuotient C d xs + (C - 1) * shiftedProduct d xs) := by
              rw [ih]
              grind
-- This factorization is valid in every commutative ring, including rings
-- where d-1 is a zero divisor or nonunit; no cancellation is performed.
theorem arbitrary_prefix_factor_no_division (C d : R) (xs : List R) :
    (C*d - 1) * endpointProduct xs - (C - 1) * shiftedProduct d xs
      = (d - 1) * endpointQuotient C d xs :=
  arbitrary_prefix_factor C d xs
end ForestReverseGeneral79
#print axioms ForestReverseGeneral79.arbitrary_prefix_factor
