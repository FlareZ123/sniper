import Std

namespace SparseStocks26

/-- Prefix sums including index zero. -/
def cum (f : Nat → Nat) : Nat → Nat
  | 0 => f 0
  | k+1 => cum f k + f (k+1)

/-- Positive initial stock interval, possibly infinite. -/
def Initial (f : Nat → Nat) : Prop :=
  0 < f 0 ∧ ∀ i j, i ≤ j → f i = 0 → f j = 0

/-- The nonnegative version of the row-inventory update. -/
def step (u v : Nat → Nat) (k : Nat) : Nat := cum u k - cum v k

 theorem cumMono (f : Nat → Nat) (i j : Nat) (h : i ≤ j) : cum f i ≤ cum f j := by
  induction j with
  | zero =>
    have he : i = 0 := by omega
    subst i
    exact Nat.le_refl _
  | succ j ih =>
    by_cases hij : i ≤ j
    · have h' := ih hij
      simp [cum]; omega
    · have : i = j+1 := by omega
      subst i; exact Nat.le_refl _

 theorem cumEqAfterZero (u : Nat → Nat) (hu : Initial u) (i j : Nat)
    (hij : i ≤ j) (hi : u i = 0) : cum u j = cum u i := by
  induction j with
  | zero =>
    have he : i = 0 := by omega
    subst i
    rfl
  | succ j ih =>
    by_cases h : i ≤ j
    · have hz := hu.2 i (j+1) (by omega) hi
      have he := ih h
      simp [cum, hz, he]
    · have : i = j+1 := by omega
      subst i; rfl

 theorem positiveBefore (u : Nat → Nat) (hu : Initial u) (i j : Nat)
    (hij : i ≤ j) (hj : 0 < u j) : 0 < u i := by
  by_cases hz : u i = 0
  · have := hu.2 i j hij hz
    omega
  · omega

 theorem cumPositive (u : Nat → Nat) (hu : Initial u) (k : Nat)
    (hk : 0 < u k) : k+1 ≤ cum u k := by
  induction k with
  | zero => simp [cum]; omega
  | succ k ih =>
    have hp := positiveBefore u hu k (k+1) (by omega) hk
    have hb := ih hp
    simp [cum]; omega

/-- A row has no new gaps if it has positive margin at every active old slot
    and does not overdraw the total stock when the old support has ended. -/
theorem initialStep (u v : Nat → Nat) (hu : Initial u)
    (hm : ∀ k, 0 < u k → cum v k < cum u k)
    (hc : ∀ k, u k = 0 → cum v k ≤ cum u k) :
    Initial (step u v) ∧ (∀ k, cum v k ≤ cum u k) := by
  have hle : ∀ k, cum v k ≤ cum u k := by
    intro k
    by_cases hp : 0 < u k
    · exact Nat.le_of_lt (hm k hp)
    · exact hc k (by omega)
  constructor
  · constructor
    · have h := hm 0 hu.1
      simp [step]; omega
    · intro i j hij hi
      have hz : u i = 0 := by
        by_cases hn : u i = 0
        · exact hn
        · have hp : 0 < u i := by omega
          have h := hm i hp
          simp [step] at hi
          omega
      have he := cumEqAfterZero u hu i j hij hz
      have hm' := cumMono v i j hij
      have hi' := hle i
      have hj' := hle j
      simp [step] at hi ⊢
      omega
  · exact hle

/-- Cumulative sparsity suffices; pointwise multiplicity one is unnecessary. -/
theorem sparseStep (u v : Nat → Nat) (hu : Initial u)
    (hs : ∀ k, cum v k ≤ k)
    (hc : ∀ k, u k = 0 → cum v k ≤ cum u k) :
    Initial (step u v) ∧ (∀ k, cum v k ≤ cum u k) := by
  apply initialStep u v hu _ hc
  intro k hk
  have h1 := cumPositive u hu k hk
  have h2 := hs k
  omega

 theorem sparseCum (v : Nat → Nat) (h0 : v 0 = 0)
    (hs : ∀ k, 0 < k → v k ≤ 1) : ∀ k, cum v k ≤ k := by
  intro k
  induction k with
  | zero => simp [cum, h0]
  | succ k ih =>
    have := hs (k+1) (by omega)
    simp [cum]; omega

/-- Extra first-positive-column capacity pays arbitrary multiplicity there. -/
theorem heavyMargin (u v : Nat → Nat) (hu : Initial u)
    (h0 : v 0 = 0) (h1 : v 1 ≤ u 1)
    (ht : ∀ k, 2 ≤ k → v k ≤ 1) :
    ∀ k, 0 < u k → cum v k < cum u k := by
  intro k
  induction k with
  | zero => intro hk; simp [cum, h0]; exact hk
  | succ k ih =>
    intro hk
    cases k with
    | zero => simp [cum, h0]; have := hu.1; omega
    | succ k =>
      have hp := positiveBefore u hu (k+1) (k+2) (by omega) hk
      have hm := ih hp
      have hv := ht (k+2) (by omega)
      have hk' : 0 < u (k+2) := hk
      change cum v (k+1) + v (k+2) < cum u (k+1) + u (k+2)
      omega

 theorem heavyStep (u v : Nat → Nat) (hu : Initial u)
    (h0 : v 0 = 0) (h1 : v 1 ≤ u 1)
    (ht : ∀ k, 2 ≤ k → v k ≤ 1)
    (hc : ∀ k, u k = 0 → cum v k ≤ cum u k) :
    Initial (step u v) ∧ (∀ k, cum v k ≤ cum u k) :=
  initialStep u v hu (heavyMargin u v hu h0 h1 ht) hc

/-- Binary carries reduce the biased mass at a nonnegative bias numerator p,
    common denominator d, when 3*p <= 2*d. The remaining monomial factor
    is nonnegative, so the scalar comparison is enough. -/
theorem carryScalar (p d : Nat) (h : 3*p ≤ 2*d) : p ≤ 2*(d-p) := by omega

#print axioms cumMono
#print axioms cumEqAfterZero
#print axioms positiveBefore
#print axioms cumPositive
#print axioms initialStep
#print axioms sparseStep
#print axioms sparseCum
#print axioms heavyMargin
#print axioms heavyStep
#print axioms carryScalar

end SparseStocks26
