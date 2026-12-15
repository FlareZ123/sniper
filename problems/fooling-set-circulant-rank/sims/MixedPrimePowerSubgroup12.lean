import Lean

-- Arithmetic kernels of the subgroup-conductor proof.
-- Fourier decomposition, rational Galois invariance and coset restriction
-- are analytic arguments in the accompanying manuscript, not formalized here.

theorem exactTightBudget (c d arank excess : Nat)
    (hd : 2 <= d) (hdc : d <= c)
    (ha : c-d+1 <= arank) (he : d-2 <= excess)
    (hbudget : arank-1+excess <= c-2) :
    arank = c-d+1 ∧ excess = d-2 := by omega

theorem oneConductorImpossible (c arank excess : Nat)
    (hc : 2 <= c) (ha : c <= arank)
    (hbudget : arank-1+excess <= c-2) : False := by omega

theorem exactOrbitEquality (d half orbit weight : Nat)
    (hd : 4 <= d) (hh : 2*half = d)
    (ho : 2 <= orbit) (hw : half <= weight)
    (hbudget : (weight-1)*orbit <= d-2) :
    orbit = 2 ∧ weight = half := by
  have htwo : (weight-1)*2 <= (weight-1)*orbit := Nat.mul_le_mul_left _ ho
  have hwEq : weight = half := by omega
  have hnot : ¬ 3 <= orbit := by
    intro hthree
    have hmul : (weight-1)*3 <= (weight-1)*orbit := Nat.mul_le_mul_left _ hthree
    omega
  omega

theorem oddCannotBeEvenMultiple (m h s : Int)
    (hm : m % 2 = 1) (hs : s % 2 = 0) :
    m ≠ h*s := by
  intro he
  have hzero : (h*s) % 2 = 0 := by
    rw [Int.mul_emod, hs]
    simp
  omega

theorem signedCosetParity (m h S eps : Int)
    (hm : m % 2 = 1) (hS : S % 2 = 0)
    (heps : eps = 1 ∨ eps = -1) :
    m ≠ h*(m-1-eps*S) := by
  have hz : (m-1-eps*S) % 2 = 0 := by
    rcases heps with h1 | h2
    · rw [h1]; omega
    · rw [h2]; omega
  exact oddCannotBeEvenMultiple m h _ hm hz

#print axioms exactTightBudget
#print axioms oneConductorImpossible
#print axioms exactOrbitEquality
#print axioms oddCannotBeEvenMultiple
#print axioms signedCosetParity
