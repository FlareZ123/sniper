import Std

/-! Discrete certificates for the phase-space budget in the mixed-width
    Gaussian estimate. No Fourier or Hardy-space claims are encoded here. -/
namespace PolynomialMixed12

def geomSum (b : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => geomSum b k + b^k

/-- The sum of reciprocal volumes of distinct dyadic scales up to one
    largest reciprocal volume is bounded by twice that volume. -/
theorem geomSum_bound (b k : Nat) (hb : 2 ≤ b) : geomSum b k ≤ b^k := by
  induction k with
  | zero => simp [geomSum]
  | succ k ih =>
    rw [geomSum, Nat.pow_succ]
    have h := Nat.mul_le_mul_left (b^k) hb
    omega

inductive MergeTree where
  | leaf
  | merge (left right : MergeTree)
  deriving Repr

def leaves : MergeTree → Nat
  | .leaf => 1
  | .merge l r => leaves l + leaves r

def nodes : MergeTree → Nat
  | .leaf => 1
  | .merge l r => 1 + nodes l + nodes r

/-- Binary refinement of the activation forest: each merge has at least
    two children, so at most 2n-1 distinct clusters per tree. -/
theorem merge_node_budget (t : MergeTree) : nodes t + 1 = 2 * leaves t := by
  induction t with
  | leaf => decide
  | merge l r hl hr => simp only [nodes, leaves]; omega

/-- Each component's single geometric-good interval can be cut into at
    most B+1 intervals by B bad temporal windows. The resulting product
    count is bounded by 2n(B+1). -/
theorem interval_budget (n B components : Nat) (h : components ≤ 2*n) :
    components * (B+1) ≤ 2*n*(B+1) := Nat.mul_le_mul_right _ h

/-- At most one extra dyadic endpoint is charged per bad width window. -/
theorem window_union_budget (windows : List (List Nat)) (B K : Nat)
    (hc : windows.length ≤ B) (h : ∀ w ∈ windows, w.length ≤ K) :
    windows.flatten.length ≤ B*K := by
  suffices hh : windows.flatten.length ≤ windows.length*K from
    Nat.le_trans hh (Nat.mul_le_mul_right K hc)
  clear hc
  induction windows with
  | nil => simp
  | cons w ws ih =>
    have hw : w.length ≤ K := h w (by simp)
    have hws : ∀ z ∈ ws, z.length ≤ K := fun z hz => h z (by simp [hz])
    have hsum := ih hws
    simp only [List.flatten_cons, List.length_append, List.length_cons, Nat.succ_mul]
    omega

/-- For dimension d>=1, a factor L in the gap ratio more than pays for
    L^d in the union-volume mask, even after charging all n atoms. -/
theorem mask_budget (n L Q d : Nat) (hL : 1 ≤ L) (hd : 1 ≤ d)
    (hQ : L*(n+1) ≤ Q) : n * L^d ≤ Q^d := by
  have hn : n ≤ (n+1)^d := by
    have hpow : (n+1)^1 ≤ (n+1)^d := Nat.pow_le_pow_right (by omega) hd
    simpa using Nat.le_trans (show n ≤ (n+1)^1 by simp) hpow
  calc
    n * L^d ≤ (n+1)^d * L^d := Nat.mul_le_mul_right _ hn
    _ = (L*(n+1))^d := by rw [Nat.mul_pow, Nat.mul_comm]
    _ ≤ Q^d := Nat.pow_le_pow_left hQ d

/-- Polynomial fine/transition budget, valid whenever L>=B. -/
theorem transition_budget (n L B K d : Nat) (hB : B ≤ L) :
    n * L^d * B * K ≤ n * L^(d+1) * K := by
  rw [Nat.pow_succ, ← Nat.mul_assoc]
  exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hB)

/-- The number of retained moment entries multiplies the number of good
    intervals only by the chosen number D of endpoints. -/
theorem retained_budget (n B D intervals : Nat)
    (h : intervals ≤ 2*n*(B+1)) :
    intervals * D ≤ 2*n*(B+1)*D := Nat.mul_le_mul_right _ h

#print axioms geomSum_bound
#print axioms merge_node_budget
#print axioms interval_budget
#print axioms window_union_budget
#print axioms mask_budget
#print axioms transition_budget
#print axioms retained_budget
end PolynomialMixed12
