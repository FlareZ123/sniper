import Lean

namespace NecklacePairedReserve106

/-- In a sorted/reversed pair, the signed differences add without
    increasing the maximum single-round range. -/
theorem opposite_sum (a b C : Rat)
    (ha : 0 <= a) (ha' : a <= C) (hb : -C <= b) (hb' : b <= 0) :
    -C <= a+b ∧ a+b <= C := by grind

/-- Each rank of a reversed pair hits one designated low (or high)
    segment if the two segment sizes cover all non-key slots. -/
theorem opposite_coverage (m h r : Nat)
    (hm : m <= 2*h) (hr : r < m) : r < h ∨ m-h <= r := by omega

/-- The non-key slots from one of the two ends of a round contain
    at least half of the t-1 other beads (pigeonhole). -/
theorem half_slots (t l h : Nat) (hs : t <= l+h) :
    t-1 <= 2*l ∨ t-1 <= 2*h := by omega

/-- Across a block, an ordered load difference can increase by 2C
    only when its unique increasing key is processed. All other
    steps either decrease it or reset its upper bound to C. -/
theorem block_difference (d : Nat -> Rat) (u : Nat -> Nat) (C : Rat)
    (hC : 0 <= C) (hd : d 0 = 0) (hu : u 0 = 0)
    (hcap : ∀ n, u n <= 1)
    (hstep : ∀ n,
      (u (n+1) = u n ∧ d (n+1) <= max (d n) C) ∨
      (u (n+1) = u n+1 ∧ d (n+1) <= d n+2*C)) :
    ∀ n, d n <= 3*C := by
  have hstrong : ∀ n, d n <= C + 2*(u n : Rat)*C := by
    intro n
    induction n with
    | zero => rw [hd, hu]; grind
    | succ n ih =>
      rcases hstep n with ⟨he, h⟩ | ⟨he, h⟩
      · rw [he]
        have hprod : 0 <= (u n : Rat)*C := Rat.mul_nonneg (by grind) hC
        have hc : C <= C+2*(u n : Rat)*C := by grind
        have hh : max (d n) C <= C+2*(u n : Rat)*C := by
          simp only [Rat.max_def]; split <;> grind
        grind
      · rw [he]
        grind
  intro n
  have h := hstrong n
  have hn : (u n : Rat) <= 1 := by exact_mod_cast hcap n
  have hm := Rat.mul_le_mul_of_nonneg_right hn hC
  grind

/-- Per-key receipt budget: a recipient starts at the old minimum,
    never donates after the first receipt, and each receipt gains D/2.
    The fixed mean and maximum gain bound its last post-swap load. -/
theorem receipt_budget (s0 before after D : Rat) (B n : Nat)
    (hD : 0 < D) (hbefore : s0 <= before)
    (hgains : before + (n : Rat)*D/2 <= after)
    (hmax : after <= s0+4*(B : Rat)*D) : n <= 8*B := by
  apply Nat.le_of_not_gt
  intro hn
  have hn' : 8*(B : Rat) < (n : Rat) := by exact_mod_cast hn
  have hp := Rat.mul_lt_mul_of_pos_right hn' hD
  grind

/-- Two types of comparable rounds, each key needs 2 rounds per
    block, with 8B+1 blocks. -/
theorem enough_medium (t B a b : Nat)
    (h : 4*t*(8*B+1) <= a+b) :
    2*t*(8*B+1) <= a ∨ 2*t*(8*B+1) <= b := by
  have he : 4*t*(8*B+1) = 2*(2*t*(8*B+1)) := by grind
  rw [he] at h
  omega

/-- Literal additive-cut count for the sharpened reserve strategy. -/
theorem cut_count (t B M : Nat)
    (hM : M+2 = (32*B+5)*t) :
    2*t*M+4*t = (64*B+10)*t*t := by grind

#print axioms opposite_sum
#print axioms opposite_coverage
#print axioms half_slots
#print axioms block_difference
#print axioms receipt_budget
#print axioms enough_medium
#print axioms cut_count
end NecklacePairedReserve106
