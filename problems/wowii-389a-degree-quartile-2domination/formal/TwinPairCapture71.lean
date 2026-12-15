import Std

namespace TwinPairCapture71

-- In a pair of low twins, the probability of choosing the high-pair mode
-- is l*p/2. A fixed high leaf is selected with marginal p, and if the
-- high-pair mode occurs but that leaf is absent its joint probability
-- is (l-2)*p/2. The following clears the denominators at p=19/100.
theorem mode_partition (l : Nat) (hl : 3 <= l) (hu : l <= 6) :
    200-19*l + 38 + 19*(l-2) = 200 := by omega

theorem mode_prob_nonnegative (l : Nat) (hu : l <= 6) : 19*l <= 200 := by omega

-- Given pair mode and absence of one leaf, another leaf has probability
-- 2/(l-1), at least the external marginal 19/100.
theorem conditional_leaf (l : Nat) (hl : 3 <= l) (hu : l <= 6) :
    19*(l-1) <= 200 := by omega

-- Deterministic domination bridge: every omitted low vertex has two
-- distinct initial high neighbors; omitted high vertices are repaired.
theorem alteration {V : Type} (adj : V -> V -> Prop) (low initial : V -> Prop)
    (hl : forall v, low v -> Not (initial v) ->
      Exists fun x => Exists fun y => Not (x = y) /\ adj v x /\ adj v y /\ initial x /\ initial y) :
    let good := fun v => Exists fun x => Exists fun y =>
      Not (x = y) /\ adj v x /\ adj v y /\ initial x /\ initial y
    let chosen := fun v => initial v \/ (Not (low v) /\ Not (good v))
    forall v, Not (chosen v) -> Exists fun x => Exists fun y =>
      Not (x = y) /\ adj v x /\ adj v y /\ chosen x /\ chosen y := by
  classical
  dsimp
  intro v hv
  have hi : Not (initial v) := fun h => hv (Or.inl h)
  have hg : Exists fun x => Exists fun y =>
    Not (x = y) /\ adj v x /\ adj v y /\ initial x /\ initial y := by
    by_cases h : low v
    · exact hl v h hi
    · by_cases hg : Exists fun x => Exists fun y =>
        Not (x = y) /\ adj v x /\ adj v y /\ initial x /\ initial y
      · exact hg
      · exact False.elim (hv (Or.inr ⟨h,hg⟩))
  obtain ⟨x,y,hxy,hvx,hvy,hx,hy⟩ := hg
  exact ⟨x,y,hxy,hvx,hvy,Or.inl hx,Or.inl hy⟩

-- Common scaling: denom = 4*100^31. One unit of w(d) is half the
-- denominator times the exposed-high repair coefficient per (l-2).
def denom : Nat := 4*100^31
def w (d : Nat) : Nat := 19*81^(d-3)*(81+19*(d-2))*100^(32-d)
def f (d : Nat) : Nat := 4*81^d*(81+19*d)*100^(30-d)
def rangeSum (a n : Nat) (g : Nat -> Nat) : Nat := ((List.range n).map fun i => g (a+i)).sum

def expectedNumerator : Nat :=
    4*685*100^30 + 2*rangeSum 7 9 w + 2*rangeSum 7 7 w + w 14 +
    2*rangeSum 7 5 w + w 12 + 2*rangeSum 7 3 w + rangeSum 16 15 f

-- Exact monotonicity on all adjacent degree bins needed for the sorting bound.
theorem weights_decrease : forall i : Fin 8, w (8+i.val) <= w (7+i.val) := by decide

theorem exact_margin : 100*expectedNumerator < 893*denom := by decide

-- A charge of 0.81 for each exceptional high vertex still gives strict
-- margin when at most M/12 such vertices occur.
-- Direct rational comparison, avoiding the integer division in the display.
theorem clean_budget (M K : Nat) (hM : 0 < M) (hK : 12*K <= M) :
    893*M+81*K < 900*M := by omega

-- The high block cardinalities in the saturated histogram: each pair
-- of degree-l lows uses l high vertices. The top-level weights are
-- the counts with l>=4, l>=5, l>=6, respectively.
theorem exposed_counts (M a3 a4 a5 a6 : Nat)
    (h3 : 2*a3=3*M) (h4 : 2*a4=4*M) (h5 : 2*a5=5*M) (h6 : 2*a6=6*M) :
    a3+a4+a5+a6=9*M /\ 2*(a4+a5+a6)=15*M /\
    2*(a5+a6)=11*M /\ a6=3*M := by omega

#print axioms mode_partition
#print axioms mode_prob_nonnegative
#print axioms conditional_leaf
#print axioms alteration
#print axioms weights_decrease
#print axioms exact_margin
#print axioms clean_budget
#print axioms exposed_counts
end TwinPairCapture71
