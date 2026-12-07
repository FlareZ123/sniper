import Std

namespace MultipartiteDouble18

-- Elementary binomial counts via Pascal, sufficient for the marginal bound.
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n (k+1) + choose n k

theorem chooseStep (n k : Nat) : choose n k ≤ choose (n+1) k := by
  cases k with
  | zero => simp [choose]
  | succ k => simp only [choose]; omega

theorem chooseMono (n m k : Nat) (h : n ≤ m) : choose n k ≤ choose m k := by
  induction m with
  | zero =>
    have hz : n = 0 := by omega
    subst n
    exact Nat.le_refl _
  | succ m ih =>
    by_cases hn : n ≤ m
    · exact Nat.le_trans (ih hn) (chooseStep m k)
    · have : n = m+1 := by omega
      subst n
      exact Nat.le_refl _

theorem chooseMarginal (B w k : Nat) :
    choose B (k+1) + w * choose B k ≤ choose (B+w) (k+1) := by
  induction w with
  | zero => simp
  | succ w ih =>
    have hm : choose B k ≤ choose (B+w) k := chooseMono B (B+w) k (by omega)
    have hs : choose (B+(w+1)) (k+1) = choose (B+w) (k+1) + choose (B+w) k := by
      rw [← Nat.add_assoc]
      rfl
    rw [hs, Nat.add_mul, Nat.one_mul]
    omega

-- Both sides of a complete bipartite block contribute distinct internal
-- predecessors; the two representative external budgets are separate.
theorem twoSideQuota (L c pA pB : Nat) (hA : L ≤ c+pA) (hB : L ≤ c+pB) :
    2*(L-c) ≤ pA+pB := by omega

-- Additional witness vertices on either side pay the original binomial
-- marginal; the mixed increment is nonnegative.
theorem bicliqueMarginal (B wA wB s t : Nat) :
    choose B (s+1) * choose B (t+1) +
      wA * (choose B s * choose B (t+1)) +
      wB * (choose B (s+1) * choose B t) ≤
    choose (B+wA) (s+1) * choose (B+wB) (t+1) := by
  have ha := chooseMarginal B wA s
  have hb := chooseMarginal B wB t
  have hh := Nat.mul_le_mul ha hb
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc] at hh
  -- commute the two factors in the term paid by the B-side vertices.
  rw [← Nat.mul_assoc (choose B (s+1)) wB (choose B t),
      Nat.mul_comm (choose B (s+1)) wB,
      Nat.mul_assoc wB (choose B (s+1)) (choose B t)] at hh
  omega

theorem minMarginal (B wA wB s t : Nat) :
    choose B (s+1) * choose B (t+1) +
      (wA+wB)*min (choose B s * choose B (t+1)) (choose B (s+1) * choose B t) ≤
    choose (B+wA) (s+1) * choose (B+wB) (t+1) := by
  let x := choose B s * choose B (t+1)
  let y := choose B (s+1) * choose B t
  have hx : wA*min x y ≤ wA*x := Nat.mul_le_mul_left _ (Nat.min_le_left _ _)
  have hy : wB*min x y ≤ wB*y := Nat.mul_le_mul_left _ (Nat.min_le_right _ _)
  have h := bicliqueMarginal B wA wB s t
  change choose B (s+1)*choose B (t+1)+wA*x+wB*y ≤ _ at h
  rw [Nat.add_mul]
  change choose B (s+1)*choose B (t+1)+ (wA*min x y+wB*min x y) ≤ _
  omega

-- A witness's degree is consumed by earlier deletions. The number of
-- already-deleted internal neighbors is independent of its final class.
theorem earlierNeighbors (t c internal external : Nat)
    (h : t-1 ≤ internal+external) (hc : external≤c) : t-1-c≤internal := by omega

-- An independent residual witness needs an external predecessor, so its
-- fanout for event vertices is at most c-1.
theorem collapsedFanout (c n : Nat) (h : n+1≤c) : n≤c-1 := by omega

-- A bounded number of forbidden candidates reduces each greedy factor by
-- at most that number; no subtraction hypothesis needed at zero.
theorem factorLoss (x d : Nat) : x-(x-d)≤d := by omega

-- A two-factor version of the telescoping product error, including zero
-- cutoffs; the general product bound follows by induction.
theorem productLoss (x a b : Nat) :
    x*x - (x-a)*(x-b) ≤ (a+b)*x := by
  have ha : x-a≤x := Nat.sub_le _ _
  have hb : x-b≤x := Nat.sub_le _ _
  have h := Nat.mul_le_mul_right b ha
  have h1 := Nat.mul_le_mul_right x (factorLoss x a)
  have h2 := Nat.mul_le_mul_left (x-a) (factorLoss x b)
  rw [Nat.mul_sub_right_distrib] at h1
  rw [Nat.mul_sub_left_distrib] at h2
  rw [Nat.add_mul, Nat.mul_comm b x]
  have ht := Nat.mul_le_mul_right x ha
  have hp := Nat.mul_le_mul_left (x-a) hb
  -- sum the two telescoping differences.
  omega

#print axioms chooseMarginal
#print axioms twoSideQuota
#print axioms bicliqueMarginal
#print axioms minMarginal
#print axioms earlierNeighbors
#print axioms collapsedFanout
#print axioms factorLoss
#print axioms productLoss
end MultipartiteDouble18
