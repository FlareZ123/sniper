import Std

namespace ImaginaryShiftCritic

-- Gaussian integers suffice for the entrywise cancellation; these identities
-- are polynomial identities and hence also hold for complex real coordinates.
abbrev GI := Int × Int

def add (a b : GI) : GI := (a.1+b.1, a.2+b.2)
def conj (a : GI) : GI := (a.1, -a.2)
def zero : GI := (0,0)

def shifted {ι : Type} [DecidableEq ι] (M : ι → ι → GI) (t : Int)
    (i j : ι) : GI :=
  if i=j then add (M i j) (0,t) else M i j

-- Matrix entry of D_M: T ↦ MT + TM*, on the input matrix unit E_kl.
def liftEntry {ι : Type} [DecidableEq ι] (M : ι → ι → GI)
    (i j k l : ι) : GI :=
  add (if j=l then M i k else zero) (if i=k then conj (M j l) else zero)

theorem imaginary_shift_entry {ι : Type} [DecidableEq ι]
    (M : ι → ι → GI) (t : Int) (i j k l : ι) :
    liftEntry (shifted M t) i j k l = liftEntry M i j k l := by
  by_cases h : i=k <;> by_cases g : j=l <;>
    simp [liftEntry, shifted, add, conj, zero, h, g]
  omega

theorem imaginary_shift_lift {ι : Type} [DecidableEq ι]
    (M : ι → ι → GI) (t : Int) :
    liftEntry (shifted M t) = liftEntry M := by
  funext i j k l
  exact imaginary_shift_entry M t i j k l

-- Scalar coefficient of the central quadratic shift, with factor 2 retained.
theorem quadratic_shift_real (a b c t : Int) :
    (a+c*(-t*t), b*t) = (a-c*t*t, t*b) := by
  congr 1 <;> grind

-- A hypothetical high-PBW term with one singleton is impossible through
-- tensor degree seven: each other Lie factor has tensor degree at least two,
-- and the shift bound requires twice their total degree <= D.
theorem low_degree_singleton (D w k : Nat)
    (hD : D ≤ 7) (hshift : 2*w ≤ D) (hweight : 2*k ≤ w) :
    1+k ≤ 2 := by omega

theorem low_degree_no_singleton (D k : Nat)
    (hD : D ≤ 5) (hweight : 2*k ≤ D) : k ≤ 2 := by omega

-- The top PBW symbol cannot contain a singleton if r>=3 and the derivative
-- has degree r-1: the PBW shift bound would require 2(r-1)<=r.
theorem top_symbol_singleton_impossible (r : Nat)
    (hr : 3 ≤ r) (h : 2*(r-1) ≤ r) : False := by omega

#print axioms imaginary_shift_entry
#print axioms imaginary_shift_lift
#print axioms quadratic_shift_real
#print axioms low_degree_singleton
#print axioms low_degree_no_singleton
#print axioms top_symbol_singleton_impossible

end ImaginaryShiftCritic
