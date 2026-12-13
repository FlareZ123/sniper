import Std

namespace ExtremeCrossover72

set_option maxHeartbeats 2000000

def H : Fin 12 -> Nat := fun i => #[11,5,3,8,2,9,1,6,10,0,4,7][i.val]!
def L : Fin 12 -> Nat := fun i => #[0,1,1,1,0,0,2,0,0,6,4,1][i.val]!
def edge (i j : Fin 12) : Bool :=
  (i.val < j.val && L j ≤ i.val && H i > H j) ||
  (j.val < i.val && L i ≤ j.val && H j > H i)
def proper (c : Fin 12 -> Fin 3) : Prop := ∀ i j, edge i j = true -> c i ≠ c j

theorem terminal_equalities (c : Fin 12 -> Fin 3) (P : proper c) :
    c 0 = c 10 ∧ c 1 = c 11 := by
  have e05 := P 0 5 (by decide)
  have e07 := P 0 7 (by decide)
  have e57 := P 5 7 (by decide)
  have e510 := P 5 10 (by decide)
  have e710 := P 7 10 (by decide)
  have A : c 0 = c 10 := by omega
  have e12 := P 1 2 (by decide)
  have e14 := P 1 4 (by decide)
  have e24 := P 2 4 (by decide)
  have e26 := P 2 6 (by decide)
  have e46 := P 4 6 (by decide)
  have B : c 1 = c 6 := by omega
  have e34 := P 3 4 (by decide)
  have e36 := P 3 6 (by decide)
  have D : c 2 = c 3 := by omega
  have e04 := P 0 4 (by decide)
  have e56 := P 5 6 (by decide)
  have e37 := P 3 7 (by decide)
  have e08 := P 0 8 (by decide)
  have e69 := P 6 9 (by decide)
  have e79 := P 7 9 (by decide)
  have e89 := P 8 9 (by decide)
  have e311 := P 3 11 (by decide)
  have e511 := P 5 11 (by decide)
  have e811 := P 8 11 (by decide)
  by_cases q : c 0 = c 1
  · have h7 : c 7 = c 4 := by omega
    have h5 : c 5 = c 2 := by omega
    have h9 : c 9 = c 2 := by omega
    have h8 : c 8 = c 4 := by omega
    exact ⟨A, by omega⟩
  · have h0 : c 0 = c 2 := by omega
    have h5 : c 5 = c 4 := by omega
    exact ⟨A, by omega⟩

def same : Fin 12 -> Fin 3 := fun i => (#[0,0,2,2,1,2,0,1,1,2,0,0] : Array (Fin 3))[i.val]!
def different : Fin 12 -> Fin 3 := fun i => (#[0,1,0,0,2,2,1,1,2,0,0,1] : Array (Fin 3))[i.val]!

theorem same_proper : proper same := by unfold proper; decide
theorem different_proper : proper different := by unfold proper; decide
theorem same_terminals : same 0 = same 1 ∧ same 0 = same 10 ∧ same 1 = same 11 := by decide
theorem different_terminals : different 0 ≠ different 1 ∧ different 0 = different 10 ∧ different 1 = different 11 := by decide

end ExtremeCrossover72

#print axioms ExtremeCrossover72.terminal_equalities
#print axioms ExtremeCrossover72.same_proper
#print axioms ExtremeCrossover72.different_proper
#print axioms ExtremeCrossover72.same_terminals
#print axioms ExtremeCrossover72.different_terminals
