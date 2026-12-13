import PrismConcentration6

namespace PrismSparse22
open PrismConcentration6

-- Arbitrary (not necessarily identical) finite box convolutions.
def heteroCoefficient : List Nat → Int → Int
  | [] => indicator 0
  | l :: ls => boxConv l (heteroCoefficient ls)

theorem heteroCoefficient_tp2 (ls : List Nat) : TP2 (heteroCoefficient ls) := by
  induction ls with
  | nil => exact indicator_tp2 0
  | cons l ls ih => exact boxConv_tp2 l _ ih

theorem heteroCoefficient_logconcave (ls : List Nat) (r : Int) :
    heteroCoefficient ls (r+1) * heteroCoefficient ls (r-1) ≤
      heteroCoefficient ls r * heteroCoefficient ls r := by
  have hh := heteroCoefficient_tp2 ls 0 1 r (r+1) (by omega) (by omega)
  simpa using hh

-- In the scaled-capacity regime, every selected item costs at least one unit
-- of scaled total sum. This is the exact reciprocal-exponent condition.
theorem scaled_subset (n k : Nat) (cs : List Nat)
    (h : ∀ c ∈ cs, k ≤ n*c) : k*cs.length ≤ n*cs.sum := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    have hc := h c (by simp)
    have ht := ih (fun d hd => h d (by simp [hd]))
    simp only [List.length_cons, List.sum_cons, Nat.mul_add, Nat.mul_one]
    omega

-- The integer upper interval sum condition follows from the lower one
-- once the total capacity is at least twice the slice sum.
theorem complement_interior_budget (n k total m : Nat)
    (h1 : 2*k ≤ total) (h2 : n ≤ m*k) : m*k+n ≤ m*total := by
  have h := Nat.mul_le_mul_left m h1
  rw [← Nat.mul_assoc, Nat.mul_comm m 2, Nat.mul_assoc, Nat.two_mul] at h
  omega

-- If the minimal individual bound is at least two at dilation m,
-- the two total-sum inequalities are necessary. This lemma isolates
-- the arithmetic used for the codegree reduction, not Ehrhart reciprocity.
theorem codegree_bound (n k total m : Nat)
    (h1 : 2*k ≤ total) (h2 : n ≤ m*k) : n ≤ m*(total-k) := by
  have h := complement_interior_budget n k total m h1 h2
  have he : m*(total-k)+m*k = m*total := by
    rw [← Nat.mul_add]
    congr 1
    omega
  omega

-- Half-power transfer: for a nonnegative real-like rational weight,
-- small full amplitude is its square-root factor times a smaller weight.
theorem half_power_tail (a e : Rat) (ha : 0 ≤ a) (he : a ≤ e) :
    a*a ≤ e*a := by
  exact Rat.mul_le_mul_of_nonneg_right he ha

#print axioms heteroCoefficient_tp2
#print axioms heteroCoefficient_logconcave
#print axioms scaled_subset
#print axioms complement_interior_budget
#print axioms codegree_bound
#print axioms half_power_tail
end PrismSparse22
