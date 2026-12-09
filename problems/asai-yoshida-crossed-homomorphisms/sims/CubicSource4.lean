import Std

/- Arithmetic interfaces of the cubic-source Lie-ring proof.
   Group-theoretic and linear-algebra fibre-count arguments are supplied in the manuscript. -/
namespace CubicSource4

-- The high-exponent decomposition has at most two short digits.
theorem highExpBudget (n k b : Nat) (hn : 3 ≤ n) (hk : n < k) (hh : k+b ≤ n+3) :
    ∃ d : Nat, k = n+d ∧ 1 ≤ d ∧ d+b ≤ 3 ∧ b ≤ 2 := by
  refine ⟨k-n, ?_, ?_, ?_, ?_⟩ <;> omega

-- The generic linear count exponent is at least the entire target order exponent.
theorem linearCountBudget (n d b r : Nat) (hd : d+b ≤ 3) (hr : r ≤ 3-d+b) :
    n+d+b ≤ n+3+2*b-r := by omega

-- Only index p² and excess exponent one needs nonlinear analysis.
theorem nonlinearBudget (d b : Nat) (hd : 1 ≤ d) (hb : 2 ≤ b) (h : d+b ≤ 3) :
    d=1 ∧ b=2 := by omega

-- Elementary short summand: unit cyclic coefficient gives n+1 free digits,
-- while the 4-variable homogeneous short equation leaves at least two digits.
theorem elementaryUnitBudget (n rank : Nat) (hr : rank ≤ 2) :
    n+3 ≤ n+1+(4-rank) := by omega

-- A nonzero p-multiple coefficient has one more free cyclic digit.
theorem elementaryNonUnitBudget (n rank : Nat) (hr : rank ≤ 2) :
    n+3 ≤ n+2+(4-rank) := by omega

-- No cyclic coefficient: every admissible short pair contributes enough.
theorem elementaryZeroBudget (n : Nat) : n+3 ≤ n+3 := Nat.le_refl _

-- Cyclic short summand: four low digits satisfy at most two equations;
-- one equation on four high digits; extra n-1 higher digits unconstrained.
theorem cyclicUnitBudget (n rank : Nat) (hn : 3 ≤ n) (hr : rank ≤ 2) :
    n+3 ≤ (n-1)+3+(4-rank) := by omega

-- If the leading linear equation vanishes modulo p, all four high digits are free.
theorem cyclicZeroBudget (n : Nat) (hn : 3 ≤ n) : n+3 ≤ (n-1)+4 := by omega

-- Exact p-divisibility interface: a uniform number of free base-p digits.
theorem uniformFibreDvd (p h f k : Nat) (hle : h ≤ f) : p^h ∣ k*p^f := by
  refine ⟨k*p^(f-h), ?_⟩
  have he : h+(f-h)=f := by omega
  calc
    k*p^f = k*p^(h+(f-h)) := by rw [he]
    _ = p^h*(k*p^(f-h)) := by rw [Nat.pow_add]; ac_rfl

-- The inequality needed when extending the known source-factor induction.
theorem inductionLcmBudget (h hcore m s : Nat) (hc : hcore ≤ h) (hh : h ≤ m+s) :
    h ≤ min hcore m + max (h-hcore) s := by omega

#print axioms highExpBudget
#print axioms linearCountBudget
#print axioms nonlinearBudget
#print axioms elementaryUnitBudget
#print axioms elementaryNonUnitBudget
#print axioms elementaryZeroBudget
#print axioms cyclicUnitBudget
#print axioms cyclicZeroBudget
#print axioms uniformFibreDvd
#print axioms inductionLcmBudget
end CubicSource4
