import Std

namespace GroupedBandsAgent14

/-- Three distinct parents cannot all partially meet an interval. -/
theorem middle_parent_full (l u s i j k : Nat)
    (hij : i < j) (hjk : j < k)
    (hi : l < (i+1)*s) (hk : k*s < u) :
    l <= j*s /\ (j+1)*s <= u := by
  have h1 := Nat.mul_le_mul_right s (show i+1 <= j by omega)
  have h2 := Nat.mul_le_mul_right s (show j+1 <= k by omega)
  omega

/-- Whole children of a parent contained in an interval are consecutive. -/
theorem between_contained (l u t i j k : Nat)
    (hij : i <= j) (hjk : j <= k)
    (hl : l <= i*t) (hu : (k+1)*t <= u) :
    l <= j*t /\ (j+1)*t <= u := by
  have h1 := Nat.mul_le_mul_right t hij
  have h2 := Nat.mul_le_mul_right t (show j+1 <= k+1 by omega)
  omega

/-- Aligned child interval is in its unique aligned parent. -/
theorem child_in_parent (t b i j : Nat)
    (hlo : i*b <= j) (hhi : j < (i+1)*b) :
    i*(b*t) <= j*t /\ (j+1)*t <= (i+1)*(b*t) := by
  have h1 := Nat.mul_le_mul_right t hlo
  have h2 := Nat.mul_le_mul_right t (show j+1 <= (i+1)*b by omega)
  simpa only [Nat.mul_assoc] using And.intro h1 h2

/-- Exact containment of the half-open cell between two child boundaries. -/
theorem group_containment (l u t first last j : Nat)
    (hf : l <= first*t) (he : last*t <= u)
    (hj1 : first*t <= j) (hj2 : j < last*t) : l <= j /\ j < u := by
  omega

/-- Every distinct consecutive range has a start child and a length at most b;
    encoding by (start, length) is injective. -/
theorem range_encoding_injective (a b c d : Nat) (hab : a <= b) (hcd : c <= d)
    (ha : a = c) (hsize : b-a = d-c) : a = c /\ b = d := by omega

/-- Counting products by available children remains valid for partial parents. -/
theorem available_child_budget (d b : Nat) (h : d <= b) : d*d <= b*d := by
  exact Nat.mul_le_mul_right d h

/-- Product lengths between T and S from a consecutive group of children. -/
theorem group_length_bounds (t b first last : Nat)
    (h1 : first < last) (h2 : last-first <= b) :
    t <= (last-first)*t /\ (last-first)*t <= b*t := by
  exact ⟨by simpa using Nat.mul_le_mul_right t (show 1 <= last-first by omega),
    Nat.mul_le_mul_right t h2⟩

/-- Low-scale exponents: the schedule allows a uniform geometric mixed bound. -/
theorem mixed_exponent (a delta : Nat) (h : 8*delta <= a+8) :
    8*delta+ a*3 <= 4*a+8 := by omega

/-- Equivalent usable form: 2 delta <= a/4 + 2. -/
theorem mixed_decay (a delta : Nat) (h : 8*delta <= a+8) :
    4*(2*delta) + 3*a <= 4*a+8 := by omega

/-- Maximum branching at a true accelerated step, including final clipping. -/
theorem max_branching (a delta m : Nat)
    (h1 : 8*delta <= a) (h2 : a+delta <= m) : 9*delta <= m := by omega

/-- Growth of the exponent away from its bounded initial segment. -/
theorem step_growth (a : Nat) (ha : 16 <= a) : a <= 16*(a/8) := by omega

/-- The selected exponent increment always satisfies the decay bound. -/
theorem actual_increment (a m : Nat) (h : a < m) :
    let delta := min (m-a) (max 1 (a/8))
    0 < delta /\ a+delta <= m /\ 8*delta <= a+8 := by
  dsimp
  omega

#print axioms middle_parent_full
#print axioms between_contained
#print axioms child_in_parent
#print axioms group_containment
#print axioms range_encoding_injective
#print axioms available_child_budget
#print axioms group_length_bounds
#print axioms mixed_decay
#print axioms max_branching
#print axioms step_growth
#print axioms actual_increment

end GroupedBandsAgent14
