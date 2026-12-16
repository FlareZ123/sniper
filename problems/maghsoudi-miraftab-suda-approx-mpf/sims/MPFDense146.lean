import Std

namespace MPFDense146

-- Exact nonnegative fractions, no normalization or floating-point arithmetic.
-- Comparisons are literal cross-multiplication of positive denominators.
abbrev F := Nat × Nat
def f (a b : Nat) : F := (a,b)
def add (a b : F) : F := (a.1*b.2+b.1*a.2,a.2*b.2)
def mul (a b : F) : F := (a.1*b.1,a.2*b.2)
def div (a b : F) : F := (a.1*b.2,a.2*b.1)
def lt (a b : F) : Bool := decide (a.1*b.2 < b.1*a.2)
def eq (a b : F) : Bool := decide (a.1*b.2 = b.1*a.2)
local infixl:65 " +f " => add
local infixl:70 " *f " => mul
local infixl:70 " /f " => div

def delta := f 1 4096
def tau := f 1 32
def r := f 1 32
def q := f 31 32
def bad := f 1 112
def h := f 13 64
def ball := f 27 16384
def sparse := f 13 2048 +f f 1 112
def pairPenalty := f 8 405 +f f 7 3888
def blockOverhead := f 23 8192
def coreOverhead := f 27 8192
def margin := f 1 1000
def half := f 1 2

theorem rectangle_budget : lt delta (f 3 8 *f tau *f tau) = true := by decide
theorem bad_budget : eq bad (delta /f (f 7 8 *f tau)) = true := by decide
theorem sparse_budget : eq sparse (h *f r +f bad) = true := by decide
theorem balanced_z : lt (f 2 1 *f h +f ball +f margin) half = true := by decide
theorem balanced_one : lt (q *f q /f f 2 1 +f f 2 1 *f h *f r +f bad *f q +f ball +f margin) half = true := by decide
theorem balanced_two : lt ((q *f q +f r *f r) /f f 2 1 +f bad +f ball +f margin) half = true := by decide
theorem packing_count : lt (f 1 18 *f f 8 9 +f f 1 648) (f 1 16) = true := by decide
theorem log_four_thirds : 4^5 > 4*3^5 := by decide
theorem log_sixteen_sevenths : 16^6 > 128*7^6 := by decide
theorem packing_budget : lt (sparse +f ball +f blockOverhead +f margin) pairPenalty = true := by decide
theorem small_core_budget : lt (f 23 48 +f sparse +f coreOverhead +f margin) half = true := by decide

-- The high-degree-neighbour lemma is the following integer implication.
-- Here k is the number of neighbours of C-degree >= n/32,
-- and m is the row error count.  The disjointness argument gives
-- k*n <= 32*n + 32*k*m.  If 256*m <= 7*n, multiply
-- and eliminate m to get k <= 256, for n>0.
theorem high_neighbor_cap (n k m : Nat) (hn : 0 < n)
    (hrow : 256*m <= 7*n) (hcap : k*n <= 32*n + 32*k*m) : k <= 256 := by
  have h1 : 256*(k*n) <= 256*(32*n + 32*k*m) := Nat.mul_le_mul_left 256 hcap
  have h2 : (32*k)*(256*m) <= (32*k)*(7*n) := Nat.mul_le_mul_left (32*k) hrow
  have h3 : 256*(32*k*m) <= 224*(k*n) := by
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h2
  have h4 : 32*(k*n) <= 8192*n := by omega
  have h5 : 32*(k*n) = n*(32*k) := by ac_rfl
  have h6 : 8192*n = n*(32*256) := by omega
  have h7 : n*(32*k) <= n*(32*256) := by omega
  have h8 : 32*k <= 32*256 := Nat.le_of_mul_le_mul_left h7 hn
  omega

#print axioms rectangle_budget
#print axioms bad_budget
#print axioms sparse_budget
#print axioms balanced_z
#print axioms balanced_one
#print axioms balanced_two
#print axioms packing_count
#print axioms log_four_thirds
#print axioms log_sixteen_sevenths
#print axioms packing_budget
#print axioms small_core_budget
#print axioms high_neighbor_cap

end MPFDense146
