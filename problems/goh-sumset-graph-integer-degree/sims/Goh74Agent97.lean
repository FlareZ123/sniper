import Std
namespace Goh74Agent97

def V := List.range 74
def B (x : Nat) : Bool := x % 37 < 6
def C (x : Nat) : Bool := 12 ≤ x % 37 && x % 37 < 19
def S (z : Nat) : Bool := V.any fun x => B x && V.any fun y => (B y || C y) && (x+y)%74 == z
def degree (x : Nat) : Nat := (V.filter fun y => C y && x != y && !(S ((x+y)%74))).length
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness : (V.filter B).length = 12 ∧ (V.filter C).length = 14 ∧
  (V.filter S).length = 46 ∧ (V.filter fun x => B x && C x).length = 0 ∧
  (V.filter C).all (fun x => degree x == 13) = true := by decide

-- The complement union of the chosen B translates is disjoint from
-- both the entire final B and the entire C; this is the integer pruning step.
theorem neighborhood_capacity (p b c m : Nat) (h : m+b+c ≤ p) : m ≤ p-b-c := by omega

-- For nested forbidden sets, the weighted degree is monotone. If the
-- self sum is newly forbidden, it removes one rather than two neighbors.
theorem weighted_monotone (g g' e e' : Nat) (hg : g' ≤ g) (he : e' ≤ e) (h1 : e ≤ 1)
    (h2 : e-e' ≤ g-g') : 2*g'-e' ≤ 2*g-e := by omega

-- If a candidate-sum's preimages exceed the number of unselected slots,
-- at least one must be selected. Used for forced sums in the two searches.
theorem forced_sum_count (pool quota preimages : Nat) (hq : quota ≤ pool)
    (hs : preimages ≤ pool) (hp : preimages > pool-quota) : pool-preimages < quota := by omega
#print axioms witness
#print axioms neighborhood_capacity
#print axioms weighted_monotone
#print axioms forced_sum_count
end Goh74Agent97
