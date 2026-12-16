import Std

namespace Agent4GapChain

/-- A strictly increasing finite index embedding has gaps at least one. -/
theorem index_distance (idx : Nat → Nat) (L : Nat)
    (inc : ∀ i j, i < j → j < L → idx i < idx j)
    (i j : Nat) (hij : i ≤ j) (hj : j < L) :
    idx i + (j-i) ≤ idx j := by
  induction j with
  | zero =>
    have he : i = 0 := by omega
    subst i
    simp
  | succ j ih =>
    by_cases h : i = j+1
    · subst i; simp
    · have hle : i ≤ j := by omega
      have hb : j < L := by omega
      have hs := inc j (j+1) (by omega) hj
      have hp := ih hle hb
      omega

/-- A chain of L distinct predecessor exponents in k available support slots
    has length at most k; if L=k, its ordered index embedding is the identity. -/
theorem chain_bound (idx : Nat → Nat) (L k : Nat)
    (bounded : ∀ i, i < L → idx i < k)
    (inc : ∀ i j, i < j → j < L → idx i < idx j) : L ≤ k := by
  by_cases h : L = 0
  · omega
  · have hb := bounded (L-1) (by omega)
    have hp := index_distance idx L inc 0 (L-1) (by omega) (by omega)
    omega

theorem saturated_chain (idx : Nat → Nat) (k : Nat)
    (bounded : ∀ i, i < k → idx i < k)
    (inc : ∀ i j, i < j → j < k → idx i < idx j) :
    ∀ i, i < k → idx i = i := by
  intro i hi
  have hlo := index_distance idx k inc 0 i (by omega) hi
  have hhi := index_distance idx k inc i (k-1) (by omega) (by omega)
  have hb := bounded (k-1) (by omega)
  omega

/-- Saturation at the last step forces *every* support gap to equal g.
    Therefore a window with unequal gaps cannot have maximal parameter degree. -/
theorem saturated_forces_arithmetic (s idx : Nat → Nat) (k g a : Nat)
    (hk : 0 < k)
    (bounded : ∀ i, i < k → idx i < k)
    (inc : ∀ i j, i < j → j < k → idx i < idx j)
    (chain : ∀ i, i < k → s (idx i) = a + i*g)
    (lastGap : s k = s (k-1) + g) :
    ∀ i, i < k → s (i+1) = s i + g := by
  intro i hi
  have hs := saturated_chain idx k bounded inc
  have he := chain i hi
  rw [hs i hi] at he
  by_cases h : i+1 = k
  · have h' : i = k-1 := by omega
    rw [h, h', lastGap]
  · have hj : i+1 < k := by omega
    have he' := chain (i+1) hj
    rw [hs (i+1) hj] at he'
    rw [he, he', Nat.add_mul]
    omega

/-- The arithmetic obstruction in the proof: all earlier parameter chain
    degrees are <=k<d, and at k=d equality is excluded by a gap defect. -/
theorem unequal_gap_degree_lt (s idx : Nat → Nat) (d L g a : Nat)
    (hd : 0 < d)
    (bounded : ∀ i, i < L → idx i < d)
    (inc : ∀ i j, i < j → j < L → idx i < idx j)
    (chain : ∀ i, i < L → s (idx i) = a+i*g)
    (lastGap : s d = s (d-1)+g)
    (defect : ∃ i, i < d ∧ s (i+1) ≠ s i + g) : L < d := by
  have hle := chain_bound idx L d bounded inc
  by_cases h : L < d
  · exact h
  · have he : L = d := by omega
    subst L
    obtain ⟨i, hi, hbad⟩ := defect
    exact False.elim (hbad (saturated_forces_arithmetic s idx d g a hd bounded inc chain lastGap i hi))

/-- Abstract triangular predecessor-chain recurrence. No field or polynomial
    axioms are added; the coefficient law is a hypothesis from ring algebra.
    Iterating c_{j+1}=z_{j+1}-a*c_j yields a polynomial evaluation in a. -/
def horner {R : Type} [Add R] [Mul R] [Neg R] [OfNat R 0]
    (a : R) (z : Nat → R) : Nat → R
  | 0 => 0
  | n+1 => z n + (-a) * horner a z n

theorem horner_unique {R : Type} [Add R] [Mul R] [Neg R] [OfNat R 0]
    (a : R) (z c : Nat → R) (h0 : c 0 = 0)
    (step : ∀ n, c (n+1) = z n + (-a)*c n) :
    ∀ n, c n = horner a z n := by
  intro n
  induction n with
  | zero => simpa [horner] using h0
  | succ n ih => rw [step n, ih, horner]

#print axioms index_distance
#print axioms chain_bound
#print axioms saturated_chain
#print axioms saturated_forces_arithmetic
#print axioms unequal_gap_degree_lt
#print axioms horner_unique
end Agent4GapChain
