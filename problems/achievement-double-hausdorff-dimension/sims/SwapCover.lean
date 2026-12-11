import Std

/-! Finite combinatorial cores of the two-scale and multiscale
achievement-set cover transfers. The analytic/noise proof is in the manuscript. -/
namespace SwapCover

theorem true_false_edge (f : Nat → Bool) (n : Nat)
    (h0 : f 0 = true) (hn : f n = false) :
    ∃ i, i < n ∧ f i = true ∧ f (i+1) = false := by
  induction n with
  | zero => simp_all
  | succ n ih =>
    cases h : f n with
    | false =>
      obtain ⟨i, hi, h1, h2⟩ := ih h
      exact ⟨i, by omega, h1, h2⟩
    | true => exact ⟨n, by omega, h, hn⟩

-- If every split is mixed, a path to the swapped split must cross
-- from heavy/light to light/heavy. One atom translates the two heavy
-- sums at that edge to the original doubled sum.
theorem mixed_path (x y : Nat → Int) (heavy : Int → Bool)
    (z : Int) (n : Nat)
    (hs : heavy (x 0) = true) (he : heavy (x n) = false)
    (hpair : ∀ i, i ≤ n → x i + y i = z)
    (hmixed : ∀ i, i ≤ n → heavy (y i) = !(heavy (x i))) :
    ∃ i, i < n ∧ heavy (x i) = true ∧ heavy (y (i+1)) = true ∧
      z = x i + y (i+1) + (x (i+1) - x i) := by
  obtain ⟨i, hi, h1, h2⟩ := true_false_edge (fun i => heavy (x i)) n hs he
  have hy := hmixed (i+1) (by omega)
  rw [h2] at hy
  have hp := hpair (i+1) (by omega)
  exact ⟨i, hi, h1, by simpa using hy, by omega⟩

def bit : Bool → Int
  | true => 1
  | false => 0

-- A near-antipodal pair of binary coordinates has no discrepancy
-- outside the sampled mask; inside it the discrepancy is a sign.
theorem masked_digit (x m : Bool) :
    bit x + bit (!(xor x m)) - 1 =
      if m then 2 * bit x - 1 else 0 := by
  cases x <;> cases m <;> decide

def discrepancy : List (Int × Bool × Bool) → Int
  | [] => 0
  | (a,x,m) :: xs => a * (bit x + bit (!(xor x m)) - 1) + discrepancy xs

def maskedSum : List (Int × Bool × Bool) → Int
  | [] => 0
  | (a,x,m) :: xs => (if m then a * (2 * bit x - 1) else 0) + maskedSum xs

theorem masked_sum_eq (xs : List (Int × Bool × Bool)) :
    discrepancy xs = maskedSum xs := by
  induction xs with
  | nil => rfl
  | cons h t ih =>
    obtain ⟨a,x,m⟩ := h
    cases x <;> cases m <;> simp [discrepancy, maskedSum, bit, ih] <;> omega

-- Repeated equal weights can all be split evenly, with at most
-- one outstanding binary coordinate, irrespective of multiplicity.
theorem equal_group_split (m : Nat) :
    m = 2*(m/2) + m%2 ∧ m%2 ≤ 1 := by omega

theorem equal_group_error (a : Int) (m : Nat) (x y : Bool) :
    (Int.ofNat (m/2) * a + Int.ofNat (m%2) * bit x * a) +
    (Int.ofNat (m/2) * a + Int.ofNat (m%2) * bit y * a) - Int.ofNat m * a =
      Int.ofNat (m%2) * (bit x + bit y - 1) * a := by
  have h : Int.ofNat m = 2*Int.ofNat (m/2) + Int.ofNat (m%2) := by
    have hh := congrArg (fun k : Nat => (k : Int)) (equal_group_split m).1
    simpa [Int.natCast_add, Int.natCast_mul, Int.ofNat_eq_natCast] using hh
  grind

-- Arithmetic after the combinatorial cover: heavy coarse labels
-- contribute at most c H^2, light fine points at most S^2.
-- Here H includes the fine-scale normalization of one coarse cell.
theorem cover_cost (c H S B : Nat) (hc : 1 ≤ c)
    (hB : B ≤ c*H*H + S*S) : B ≤ c*(H+S)*(H+S) := by
  have h1 : S*S ≤ c*S*S := by
    have h := Nat.mul_le_mul_right S hc
    simp at h
    exact Nat.mul_le_mul_right S h
  have h2 : c*H*H + c*S*S ≤ c*(H+S)*(H+S) := by
    simp [Nat.mul_add, Nat.add_mul]
    omega
  omega

end SwapCover

#print axioms SwapCover.true_false_edge
#print axioms SwapCover.mixed_path
#print axioms SwapCover.masked_digit
#print axioms SwapCover.masked_sum_eq
#print axioms SwapCover.equal_group_split
#print axioms SwapCover.equal_group_error
#print axioms SwapCover.cover_cost
