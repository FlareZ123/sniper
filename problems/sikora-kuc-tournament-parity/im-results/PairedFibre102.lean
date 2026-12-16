import Std

namespace PairedFibre102

def bxor (a b : Bool) : Bool := Bool.xor a b

def bweight (a : Bool) : Nat := if a then 1 else 0

-- Ghost diagonal plus target equals its cross-block diagonal.
theorem ghost_diagonal (c q : Bool) : bxor (bxor c q) c = q := by
  cases c <;> cases q <;> decide

-- The actual row equation, after the ghost block enforces a+g=1.
-- av,hv are the row products A v and H v; q is the diagonal of Q.
theorem actual_row (c q d av hv v : Bool) :
  bxor (bxor (bxor c av) (bxor hv ((!q) && v)))
      ((bxor d c) && (!v)) = d ↔
  bxor (bxor av hv) ((bxor (bxor (!q) d) c) && v) = false := by
  cases c <;> cases q <;> cases d <;> cases av <;> cases hv <;> cases v <;> decide

-- Opposite cross-block entries, including the paired diagonal.
theorem cross_diagonal (q : Bool) : bxor q (!q) = true := by
  cases q <;> decide

theorem cross_offdiag (h k : Bool) (hc : bxor h k = true) :
    bxor h k = true := hc

-- Every codeword is a transversal, and pair differences have twice
-- the original Hamming distance.
theorem transversal (v : Bool) : bweight (!v) + bweight v = 1 := by
  cases v <;> decide

theorem distance_double (v w : Bool) :
    bweight (bxor (!v) (!w)) + bweight (bxor v w) =
      2 * bweight (bxor v w) := by
  cases v <;> cases w <;> decide

-- If a kernel word has zero coordinate, diagonal entries cannot help
-- cancel its exterior profile at that coordinate.
theorem exterior_necessary (sv e v : Bool) (hv : v = false)
    (h : bxor sv (e && v) = false) : sv = false := by
  subst v
  cases sv <;> cases e <;> simp_all [bxor]

-- Local symplectic form is alternating and symmetric.
def symp (a b c d : Bool) : Bool := bxor (a && d) (b && c)
theorem symp_alternating (a b : Bool) : symp a b a b = false := by
  cases a <;> cases b <;> decide
theorem symp_symmetric (a b c d : Bool) : symp a b c d = symp c d a b := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

#print axioms ghost_diagonal
#print axioms actual_row
#print axioms transversal
#print axioms distance_double
#print axioms exterior_necessary
#print axioms symp_alternating
#print axioms symp_symmetric
end PairedFibre102
