import Std

namespace Antineighborhood18

-- Closed-neighborhood directed difference, indexed by a finite list.
def diff (xs : List α) (a b : α → Bool) : Nat :=
  (xs.filter fun x => a x && !b x).length

theorem diffTriangle (xs : List α) (a b c : α → Bool) :
    diff xs a c ≤ diff xs a b + diff xs b c := by
  induction xs with
  | nil => simp [diff]
  | cons x xs ih =>
    cases ha : a x <;> cases hb : b x <;> cases hc : c x <;>
      simp [diff, ha, hb, hc] at * <;> omega

theorem diffThree (xs : List α) (a b c e : α → Bool) (d : Nat)
    (h1 : diff xs a b ≤ d) (h2 : diff xs b c ≤ d)
    (h3 : diff xs c e ≤ d) : diff xs a e ≤ 3*d := by
  have h4 := diffTriangle xs a b c
  have h5 := diffTriangle xs a c e
  omega

-- Closed neighborhoods with disjoint supports have directed difference
-- exactly the cardinality of the first neighborhood.
theorem disjointDiff (xs : List α) (a b : α → Bool)
    (h : ∀ x ∈ xs, a x = true → b x = false) :
    diff xs a b = (xs.filter a).length := by
  induction xs with
  | nil => simp [diff]
  | cons x xs ih =>
    have ht : ∀ y ∈ xs, a y = true → b y = false := by
      intro y hy ha
      exact h y (by simp [hy]) ha
    have he := ih ht
    cases ha : a x with
    | false => simp [diff, ha] at *; exact he
    | true =>
      have hb := h x (by simp) ha
      simp [diff, ha, hb] at *
      omega

-- Large-degree component: a vertex with at most d outgoing difference
-- per adjacent port, and at least deg+1-2d neighbors in common with each
-- nonneighbor, has at most 2d nonneighbors. This is the double count.
theorem denseComplementBound (n degree d : Nat)
    (hd : 4*d < degree)
    (h : n*(degree+1-2*d) ≤ d*degree) : n ≤ 2*d := by
  let k := degree+1-2*d
  have hk : 0 < k := by dsimp [k]; omega
  have hkd : degree ≤ 2*k := by dsimp [k]; omega
  have hm := Nat.mul_le_mul_left d hkd
  have hr : d*degree ≤ (2*d)*k := by
    rw [Nat.mul_comm 2 d, Nat.mul_assoc]
    exact hm
  by_cases hn : n ≤ 2*d
  · exact hn
  · have hlt : 2*d < n := by omega
    have hcontra := Nat.mul_lt_mul_of_pos_right hlt hk
    change n*k ≤ d*degree at h
    omega

-- Load covering by two eligible root vertices, when each of the two
-- sides has at most j ports.
theorem pairCoverage (a b j D x y : Nat)
    (ha : a ≤ j) (hb : b ≤ j)
    (h : D ≤ a*x+b*y) : D ≤ j*(x+y) := by
  rw [Nat.mul_add]
  have h1 := Nat.mul_le_mul_right x ha
  have h2 := Nat.mul_le_mul_right y hb
  omega

-- In a sphere descent, an already dead block has only c+d residual
-- neighbors per surviving vertex. A witness still needs two neighbors.
theorem witnessWindow (u first c d deg : Nat)
    (h1 : first < u) (h2 : deg + (u-first-1) ≤ c+d)
    (hd : 2 ≤ deg) : u ≤ first+c+d := by omega

-- After C steps only initially live blocks can be witnesses. The
-- repeat charge is at most c times the total number of residual vertices.
theorem repeatCharge (events newPairs extra c cap q : Nat)
    (h : events ≤ newPairs+extra) (he : extra≤c*(cap*q)) :
    events ≤ newPairs+c*(cap*q) := by omega

#print axioms diffTriangle
#print axioms diffThree
#print axioms disjointDiff
#print axioms denseComplementBound
#print axioms pairCoverage
#print axioms witnessWindow
#print axioms repeatCharge
end Antineighborhood18
