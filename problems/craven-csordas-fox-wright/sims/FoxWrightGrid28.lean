import Std

namespace FoxWrightGrid28

def Covered (q d : Rat) : Prop :=
  forall n : Nat, 0 < n -> exists j : Nat, 0 < j /\ q * (n : Rat) = d + (j : Rat)

/-- The arithmetic content of the exact one-numerator pole-cancellation criterion. -/
theorem covered_iff (q d : Rat) (hq : 0 < q) (hd : 0 <= d) :
    Covered q d <-> exists Q D : Nat, 0 < Q /\ D < Q /\ q = (Q : Rat) /\ d = (D : Rat) := by
  constructor
  · intro h
    obtain ⟨j1, hj1, e1⟩ := h 1 (by decide)
    obtain ⟨j2, hj2, e2⟩ := h 2 (by decide)
    have eQ : q = (j2 : Rat) - (j1 : Rat) := by grind
    have Qpos : (0 : Int) < (j2 : Int) - (j1 : Int) := by
      apply Rat.intCast_pos.mp
      rw [Rat.intCast_sub, Rat.intCast_natCast, Rat.intCast_natCast, ← eQ]
      exact hq
    have eD : d = ((j2 : Int) - 2 * (j1 : Int) : Int) := by
      push_cast
      grind
    have Dnonneg : 0 <= (j2 : Int) - 2 * (j1 : Int) := by
      apply Rat.intCast_nonneg.mp
      rw [← eD]
      exact hd
    have hj : j1 < j2 := by omega
    have hj' : 2*j1 <= j2 := by omega
    refine ⟨j2-j1, j2-2*j1, by omega, by omega, ?_, ?_⟩
    · have hcast : ((j2-j1 : Nat) : Int) = (j2 : Int) - (j1 : Int) := by omega
      rw [← Rat.intCast_natCast, hcast, Rat.intCast_sub, Rat.intCast_natCast, Rat.intCast_natCast, ← eQ]
    · have hcast : ((j2-2*j1 : Nat) : Int) = (j2 : Int) - 2 * (j1 : Int) := by omega
      rw [← Rat.intCast_natCast, hcast, ← eD]
  · rintro ⟨Q,D,hQ,hDQ,rfl,rfl⟩ n hn
    have hmul := Nat.le_mul_of_pos_right Q hn
    refine ⟨Q*n-D, by omega, ?_⟩
    rw [← Rat.natCast_mul, ← Rat.natCast_add]
    congr 1
    omega

/-- Two completely covered positive grids necessarily collide at one denominator slot.
    A single denominator Gamma zero cannot remove the two simple numerator poles. -/
theorem double_grid_collision (q r d : Rat) (hq : 0 < q) (hr : 0 < r) (hd : 0 <= d)
    (hcq : Covered q d) (hcr : Covered r d) :
    exists n m j : Nat, 0 < n /\ 0 < m /\ 0 < j /\
      q * (n : Rat) = d + (j : Rat) /\ r * (m : Rat) = d + (j : Rat) := by
  obtain ⟨Q,D,hQ,hDQ,eQ,eD⟩ := (covered_iff q d hq hd).mp hcq
  obtain ⟨R,E,hR,hER,eR,eE⟩ := (covered_iff r d hr hd).mp hcr
  obtain ⟨j,hj,hjval⟩ := hcq R hR
  refine ⟨R,Q,j,hR,hQ,hj,hjval,?_⟩
  rw [eR, ← hjval, eQ, Rat.mul_comm]

#print axioms covered_iff
#print axioms double_grid_collision
end FoxWrightGrid28
