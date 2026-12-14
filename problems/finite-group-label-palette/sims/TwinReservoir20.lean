import Std
import Std.Tactic

namespace TwinReservoir20

-- X counts first-column bits in the even rows; Y in the odd rows.
theorem even_group_full : ∀ b r s : Fin 4,
    (r.val+s.val+b.val)%2=0 →
    ∃ X : Fin 4, ∃ Y : Fin 2,
      (X.val+Y.val)%4=r.val ∧ (X.val+b.val+4-Y.val)%4=s.val := by decide
theorem odd_group_full : ∀ b r s : Fin 4,
    (r.val+s.val+b.val)%2=0 →
    ∃ X : Fin 2, ∃ Y : Fin 4,
      (X.val+Y.val)%4=r.val ∧ (X.val+b.val+4-Y.val)%4=s.val := by decide

-- A center from a uniform even group is flipped to odd row parity.
theorem uniform_even : ∀ a U V : Fin 4,
    a.val%2=0 → (U.val+V.val)%2=1 →
    ∃ z : Fin 2, ∃ X : Fin 4,
      (U.val+z.val+X.val)%4=(a.val+3)%4 ∧
      (V.val+1-z.val+X.val)%4=(a.val+3)%4 := by decide

-- A center from a uniform odd group is flipped to even row parity.
theorem uniform_odd : ∀ a U V b : Fin 4,
    a.val%2=1 → (U.val+V.val+b.val)%2=0 →
    ∃ z : Fin 2, ∃ Y : Fin 4,
      (U.val+z.val+Y.val)%4=(a.val+2*z.val+2)%4 ∧
      (V.val+z.val+b.val+4-Y.val)%4=(a.val+2*z.val+2)%4 := by decide

-- The only mixed case not covered by a group of size at least three.
def w (a : Fin 4) (z : Fin 2) : Nat := if a.val%2=0 then 1-z.val else z.val

theorem split_two_two : ∀ a U V : Fin 4,
    (a.val+U.val+V.val)%2=1 →
    ∃ z : Fin 2, ∃ X Y : Fin 3,
      (U.val+z.val+X.val+Y.val)%4=(a.val+z.val+w a z+2)%4 ∧
      (V.val+w a z+X.val+2-Y.val)%4=(a.val+z.val+w a z+2)%4 := by decide

-- Sharp four-row profile. If the two columns are each residue 1 then
-- each has count 1. If each is residue 3 then each has count 3.
theorem small_counts : ∀ x : Fin 5,
    (x.val%4=1 → x.val=1) ∧ (x.val%4=3 → x.val=3) := by decide

-- The three offset-one rows must have count >=1 against hub residue 1,
-- or count <=1 against hub residue 3. Either contradicts the total.
theorem four_row_obstruction : ∀ x y z t : Fin 3,
    (1+x.val)%4 ≠ 1 → (1+y.val)%4 ≠ 1 → (1+z.val)%4 ≠ 1 →
      x.val+y.val+z.val+t.val ≠ 2 := by decide
theorem four_row_obstruction_other : ∀ x y z t : Fin 3,
    (1+x.val)%4 ≠ 3 → (1+y.val)%4 ≠ 3 → (1+z.val)%4 ≠ 3 →
      x.val+y.val+z.val+t.val ≠ 6 := by decide

#print axioms even_group_full
#print axioms odd_group_full
#print axioms uniform_even
#print axioms uniform_odd
#print axioms split_two_two
#print axioms small_counts
#print axioms four_row_obstruction
#print axioms four_row_obstruction_other
end TwinReservoir20
