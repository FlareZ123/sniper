import Std

/-! Core discrete inequalities in the Gaussian-minor path proof.
Indices j are zero-based, r is the east-step index counted from the right.
The geometric path interpretation, LGV determinant identity, asymptotics
and rational-operator continuation are proved separately in the manuscript. -/
namespace RootFreeRank79

def gapIncreasing (v : Nat → Nat) : Prop :=
  ∀ i j, i ≤ j → v i + (j-i) ≤ v j

def greedy (k v : Nat → Nat) (j r : Nat) : Nat :=
  if 1 ≤ r ∧ r ≤ j then max (k j) (v (j-r) + r) else k j

theorem gap_of_strict (v : Nat → Nat) (h : ∀ i, v i < v (i+1)) :
    gapIncreasing v := by
  intro i j hij
  have aux : ∀ d, v i + d ≤ v (i+d) := by
    intro d
    induction d with
    | zero => simp
    | succ d ih =>
      have hs := h (i+d)
      rw [show i+(d+1)=i+d+1 by omega]
      omega
  have := aux (j-i)
  have he : i+(j-i)=j := by omega
  rw [he] at this
  exact this

theorem greedy_ge_source (k v : Nat → Nat) (j r : Nat) :
    k j ≤ greedy k v j r := by
  unfold greedy
  split <;> omega

theorem greedy_le_sink (k v : Nat → Nat) (j r : Nat)
    (hv : gapIncreasing v) (hkv : k j ≤ v j) :
    greedy k v j r ≤ v j := by
  unfold greedy
  split
  next h =>
    have hb := hv (j-r) j (by omega)
    have : j-(j-r)=r := by omega
    rw [this] at hb
    omega
  next => exact hkv

theorem greedy_nondecreasing_to_right (k v : Nat → Nat) (j r : Nat)
    (hv : gapIncreasing v) (hr : 1 ≤ r) :
    greedy k v j (r+1) ≤ greedy k v j r := by
  unfold greedy
  by_cases h : r+1 ≤ j
  · have hb := hv (j-(r+1)) (j-r) (by omega)
    have he : (j-r)-(j-(r+1))=1 := by omega
    rw [he] at hb
    simp only [ite_eq_left (show 1 ≤ r+1 ∧ r+1 ≤ j by omega),
      ite_eq_left (show 1 ≤ r ∧ r ≤ j by omega)]
    omega
  · rw [ite_eq_right (by omega : ¬(1 ≤ r+1 ∧ r+1 ≤ j))]
    split <;> omega

theorem greedy_at_sink_separated (k v : Nat → Nat) (j : Nat) (hj : 1 ≤ j) :
    v (j-1)+1 ≤ greedy k v j 1 := by
  simp only [greedy, ite_eq_left (show 1 ≤ 1 ∧ 1 ≤ j by omega)]
  omega

theorem greedy_adjacent_separated (k v : Nat → Nat) (j r : Nat)
    (hj : 1 ≤ j) (hr : 1 ≤ r) (hk : k (j-1)+1 ≤ k j) :
    greedy k v (j-1) r + 1 ≤ greedy k v j (r+1) := by
  unfold greedy
  by_cases h : r+1 ≤ j
  · have he : j-(r+1)=j-1-r := by omega
    simp only [ite_eq_left (show 1 ≤ r ∧ r ≤ j-1 by omega),
      ite_eq_left (show 1 ≤ r+1 ∧ r+1 ≤ j by omega), he]
    omega
  · rw [ite_eq_right (by omega : ¬(1 ≤ r ∧ r ≤ j-1)),
        ite_eq_right (by omega : ¬(1 ≤ r+1 ∧ r+1 ≤ j))]
    exact hk

-- The actual path height is defined at least for 1 <= r <= k_j.
-- The inequalities are precisely the vertical disjointness constraints
-- at the sink column and each common intermediate column.
theorem forced_height_lower_bound (v Hk : Nat → Nat) (H : Nat → Nat → Nat)
    (_hk : ∀ j, j ≤ Hk j)
    (hs : ∀ j, 1 ≤ j → v (j-1)+1 ≤ H j 1)
    (ha : ∀ j r, 1 ≤ j → 1 ≤ r → r < j →
      H (j-1) r+1 ≤ H j (r+1)) :
    ∀ j r, 1 ≤ r → r ≤ j → v (j-r)+r ≤ H j r := by
  intro j r
  induction r generalizing j with
  | zero => omega
  | succ r ih =>
    intro _ hrj
    by_cases h : r=0
    · subst r
      exact hs j (by omega)
    · have h1 := ih (j-1) (by omega) (by omega)
      have h2 := ha j r (by omega) (by omega) (by omega)
      have he : j-1-r=j-(r+1) := by omega
      rw [he] at h1
      omega

theorem greedy_pointwise_minimal (k v : Nat → Nat) (H : Nat → Nat → Nat)
    (hk : ∀ j, j ≤ k j)
    (hb : ∀ j r, 1 ≤ r → r ≤ k j → k j ≤ H j r)
    (hs : ∀ j, 1 ≤ j → v (j-1)+1 ≤ H j 1)
    (ha : ∀ j r, 1 ≤ j → 1 ≤ r → r < j →
      H (j-1) r+1 ≤ H j (r+1))
    (j r : Nat) (hr : 1 ≤ r) (hrk : r ≤ k j) :
    greedy k v j r ≤ H j r := by
  have hbase := hb j r hr hrk
  unfold greedy
  split
  next h =>
    have hbound := forced_height_lower_bound v k H hk hs ha j r h.1 h.2
    omega
  next => exact hbase

def slope (M : Nat) (h : Nat → Nat) (t : Nat) : Nat :=
  2*t+M-h t

theorem slope_separation (M : Nat) (h : Nat → Nat)
    (hm : ∀ t, h t ≤ M) (hh : ∀ i j, i ≤ j → h j ≤ h i)
    (i j : Nat) (hij : i < j) :
    slope M h i + 2 ≤ slope M h j := by
  have h1 := hm i
  have h2 := hm j
  have h3 := hh i j (by omega)
  unfold slope
  omega

theorem no_unit_slope_difference (M : Nat) (h : Nat → Nat)
    (hm : ∀ t, h t ≤ M) (hh : ∀ i j, i ≤ j → h j ≤ h i)
    (i j : Nat) : slope M h j ≠ slope M h i + 1 := by
  intro he
  rcases Nat.lt_trichotomy i j with hij | hij | hij
  · have := slope_separation M h hm hh i j hij
    omega
  · subst j
    omega
  · have := slope_separation M h hm hh j i hij
    omega

-- Adjacent cost difference in the box-sum valuation formula.  The integer
-- statement allows negative baseline exponents (Laurent coefficients).
theorem valuation_marginal (b j lower : Int) :
    (b+1)*(b+1+j-2)-lower - b*(b+j-2) = 2*b+j-1-lower := by
  grind

#print axioms gap_of_strict
#print axioms greedy_ge_source
#print axioms greedy_le_sink
#print axioms greedy_nondecreasing_to_right
#print axioms greedy_at_sink_separated
#print axioms greedy_adjacent_separated
#print axioms forced_height_lower_bound
#print axioms greedy_pointwise_minimal
#print axioms slope_separation
#print axioms no_unit_slope_difference
#print axioms valuation_marginal

end RootFreeRank79
