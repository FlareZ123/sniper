
import Std
set_option autoImplicit false

namespace StageDepth96

structure Term where
  lo : Nat
  hi : Nat
  wt : Nat
  deriving Repr

def covers (t : Term) (i j : Nat) : Bool :=
  decide (t.lo ≤ i ∧ i ≤ t.hi ∧ t.lo ≤ j ∧ j ≤ t.hi)

def contrib (t : Term) (i j : Nat) : Nat :=
  if covers t i j then t.wt else 0

def pairWeight (ts : List Term) (i j : Nat) : Nat :=
  match ts with
  | [] => 0
  | t :: rest => contrib t i j + pairWeight rest i j

theorem extreme_implies_inner (t : Term) (n i j : Nat)
    (hi : 1 ≤ i ∧ i ≤ n) (hj : 1 ≤ j ∧ j ≤ n)
    (h : covers t 1 n = true) : covers t i j = true := by
  simp [covers] at h ⊢
  omega

theorem extreme_contrib_le (t : Term) (n i j : Nat)
    (hi : 1 ≤ i ∧ i ≤ n) (hj : 1 ≤ j ∧ j ≤ n) :
    contrib t 1 n ≤ contrib t i j := by
  unfold contrib
  cases h : covers t 1 n
  · simp
  · rw [extreme_implies_inner t n i j hi hj h]
    simp

theorem extreme_weight_le (ts : List Term) (n i j : Nat)
    (hi : 1 ≤ i ∧ i ≤ n) (hj : 1 ≤ j ∧ j ≤ n) :
    pairWeight ts 1 n ≤ pairWeight ts i j := by
  induction ts with
  | nil => simp [pairWeight]
  | cons t rest ih =>
    simp only [pairWeight]
    exact Nat.add_le_add (extreme_contrib_le t n i j hi hj) ih

theorem strict_if_proper (ts : List Term) (t : Term) (n i j : Nat)
    (ht : t ∈ ts) (hi : 1 ≤ i ∧ i ≤ n) (hj : 1 ≤ j ∧ j ≤ n)
    (hcover : covers t i j = true) (hproper : covers t 1 n = false)
    (hpos : 0 < t.wt) :
    pairWeight ts 1 n < pairWeight ts i j := by
  induction ts with
  | nil => simp at ht
  | cons u rest ih =>
    simp only [List.mem_cons] at ht
    rcases ht with heq | hmem
    · subst u
      simp only [pairWeight, contrib, hcover, hproper, Bool.false_eq_true, if_false, if_true]
      have h := extreme_weight_le rest n i j hi hj
      omega
    · simp only [pairWeight]
      have h := extreme_contrib_le u n i j hi hj
      have hh := ih hmem
      omega

-- Symmetric mixed monomial coefficients force each positive
-- interval of size at least two to span the whole selected chain.
theorem symmetric_pair_forces_whole
    (ts : List Term) (n : Nat)
    (hSym : ∀ i j, 1 ≤ i → i < j → j ≤ n →
      pairWeight ts i j = pairWeight ts 1 n)
    (t : Term) (ht : t ∈ ts)
    (hlo : 1 ≤ t.lo) (hhi : t.hi ≤ n)
    (hwide : t.lo < t.hi) (hpos : 0 < t.wt) :
    t.lo = 1 ∧ t.hi = n := by
  have hc : covers t t.lo t.hi = true := by simp [covers]; omega
  have hs := hSym t.lo t.hi hlo hwide hhi
  have h1 : 1 ≤ t.lo ∧ t.lo ≤ n := by omega
  have h2 : 1 ≤ t.hi ∧ t.hi ≤ n := by omega
  cases he : covers t 1 n
  · have hh := strict_if_proper ts t n t.lo t.hi ht h1 h2 hc he hpos
    omega
  · simp [covers] at he
    omega

end StageDepth96

#print axioms StageDepth96.extreme_implies_inner
#print axioms StageDepth96.extreme_contrib_le
#print axioms StageDepth96.extreme_weight_le
#print axioms StageDepth96.strict_if_proper
#print axioms StageDepth96.symmetric_pair_forces_whole
