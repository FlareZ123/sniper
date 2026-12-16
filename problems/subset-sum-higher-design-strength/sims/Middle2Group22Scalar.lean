import Std
namespace Middle2Group22

-- The integer numerator e-2m of the sawtooth coefficient changes by
-- exactly e under a half-period shift (no cancellation in a primitive
-- 2-power cyclotomic coefficient pair).
theorem sawtooth_shift (e m : Int) (he : 0 < e) : 
  (e - 2*m) - (e - 2*m - e) = e ∧
  (e - 2*m) ≠ (e - 2*m - e) := by omega

-- From Vandermonde's central summand and at least one further positive
-- summand, the ratio exceeds L-1 when the central coefficient is >=2(L-1).
theorem ratio_strict (L A B C : Nat)
    (hB : 2*(L-1) <= B) (hC : A*B < C) :
    2*A*(L-1) < C := by
  have h := Nat.mul_le_mul_left A hB
  calc
    2*A*(L-1) = A*(2*(L-1)) := by ac_rfl
    _ <= A*B := h
    _ < C := hC

theorem root_bound (q L : Nat) (hq : q <= 2*L) : q/2-1 <= L-1 := by omega

theorem exceptional_sign (W c : Int) (hw : W ≠ 0) (h1 : c = W) (h2 : c = -W) : False := by omega

theorem middle_index (e L : Nat) (hLe:L%2=0) :
    (e*L)/2-1 = e*(L/2)-1 := by
  have h : L = 2*(L/2) := by omega
  have hprod : e*L = (e*(L/2))*2 := by
    calc
      e*L = e*(2*(L/2)) := congrArg (e*·) h
      _ = (e*(L/2))*2 := by ac_rfl
  rw [hprod]
  simp

theorem positivity_base : (32:Nat)*31*16 < 2^14 := by decide

#print axioms sawtooth_shift
#print axioms ratio_strict
#print axioms root_bound
#print axioms exceptional_sign
#print axioms middle_index
#print axioms positivity_base
end Middle2Group22
