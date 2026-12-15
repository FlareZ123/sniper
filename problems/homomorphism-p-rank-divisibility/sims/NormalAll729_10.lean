import Std
namespace NormalAll729_10

def constrained (r : Nat) : Nat := [1,3,9,36,144,1440,6561][r]!
def ordinary (r : Nat) : Nat := [1,3,9,81,324,3240][r]!
def elemConstrained (r : Nat) : Nat := [1,3,9,27,81,729,6561][r]!
def elemOrdinary (r : Nat) : Nat := [1,3,9,81,243,2187][r]!

def lagrangians (b : Nat) : Nat := ((List.range b).map (fun i => 3^(i+1)+1)).foldl (·*·) 1

def alternatingBound (f : Nat → Nat) (m : Nat) : Nat :=
  ((List.range ((m-1)/2)).map (fun b => lagrangians (b+1) * f (m-(b+1)))).foldl max 0

theorem alternating_counts : lagrangians 1 = 4 ∧ lagrangians 2 = 40 := by decide

theorem constrained_table : (List.range 7).map (alternatingBound constrained) = [0,0,0,36,144,1440,5760] := by decide

theorem ordinary_table : (List.range 6).map (alternatingBound ordinary) = [0,0,0,36,324,3240] := by decide

theorem constrained_induction : ∀ m : Fin 7, elemConstrained m.val ≤ constrained m.val ∧
  constrained (m.val-1) ≤ constrained m.val ∧ alternatingBound constrained m.val ≤ constrained m.val := by decide

theorem ordinary_induction : ∀ m : Fin 6, elemOrdinary m.val ≤ ordinary m.val ∧
  ordinary (m.val-1) ≤ ordinary m.val ∧ alternatingBound ordinary m.val ≤ ordinary m.val := by decide

theorem all_constrained : ∀ m : Fin 7, constrained m.val ≤ 3^8 := by decide

theorem all_ordinary : ∀ m : Fin 6, ordinary m.val < 3^8 := by decide

theorem cyclic_norm (u : Nat) : (1+(1+3*u)+(1+3*u)^2) = 3*(1+3*u+3*u*u) := by
  simp [Nat.pow_succ,Nat.mul_add, Nat.mul_left_comm, Nat.mul_comm] <;> omega

theorem norm_unit (u : Nat) : (1+3*u+3*u*u)%3 = 1 := by
  simp [Nat.add_mod, Nat.mul_mod]

theorem square_window (s : Nat) : (s+1)^2 = s^2+2*s+1 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega

#print axioms alternating_counts
#print axioms constrained_table
#print axioms ordinary_table
#print axioms constrained_induction
#print axioms ordinary_induction
#print axioms all_constrained
#print axioms all_ordinary
#print axioms cyclic_norm
#print axioms norm_unit
#print axioms square_window
end NormalAll729_10
