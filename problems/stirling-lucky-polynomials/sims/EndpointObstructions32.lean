import Std

namespace EndpointObstructions32

-- Counts of deficits at most a fixed cutoff d never decrease.
def aInc (d v : Nat) : Nat := if v <= d then 1 else 0
def bInc (d M v : Nat) : Nat :=
  (if v <= d then 2 else 0) - (if M <= d then 1 else 0)

theorem a_frozen_iff (d v : Nat) : aInc d v = 0 ↔ d < v := by
  unfold aInc
  split <;> omega

theorem b_frozen_iff (d M v : Nat) (hv : v <= M) :
    bInc d M v = 0 ↔ d < v := by
  unfold bInc
  split <;> split <;> omega

theorem b_count_identity (d M v c : Nat) (hv : v <= M)
    (hc : (if M <= d then 1 else 0) <= c) :
    c - (if M <= d then 1 else 0) + (if v <= d then 2 else 0)
      = c + bInc d M v := by
  unfold bInc
  by_cases a : v <= d <;> by_cases b : M <= d <;>
    simp only [a,b,ite_true,ite_false] at hc ⊢ <;> omega

theorem frozen_step_of_equal (d M v c : Nat) (hv : v <= M)
    (hc : (if M <= d then 1 else 0) <= c)
    (he : c - (if M <= d then 1 else 0) + (if v <= d then 2 else 0) = c) :
    d < v := by
  rw [b_count_identity d M v c hv hc] at he
  exact (b_frozen_iff d M v hv).mp (by omega)

-- The exact endpoint witnesses are evaluated using integer arithmetic.
theorem rayleigh_negative : (-688 : Int)*30 - (-348)*46 = -4632 := by decide

theorem laguerre_negative : (44 : Int)^2 - 48*96 = -2672 := by decide

theorem logconcavity_negative : (474 : Int)^2 < 125782*2 := by decide

#print axioms a_frozen_iff
#print axioms b_frozen_iff
#print axioms b_count_identity
#print axioms frozen_step_of_equal
#print axioms rayleigh_negative
#print axioms laguerre_negative
#print axioms logconcavity_negative
end EndpointObstructions32
