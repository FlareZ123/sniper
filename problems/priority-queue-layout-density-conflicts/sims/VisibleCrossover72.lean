import Std

namespace VisibleCrossover72

set_option maxHeartbeats 2000000

def H : Fin 14 -> Nat := fun i => #[12,10,8,13,6,2,7,11,4,1,5,9,3,0][i.val]!
def L : Fin 14 -> Nat := fun i => #[0,1,1,0,4,0,2,0,5,4,3,0,8,9][i.val]!
def edge (i j : Fin 14) : Bool :=
  (i.val < j.val && L j ≤ i.val && H i > H j) ||
  (j.val < i.val && L i ≤ j.val && H j > H i)
def proper (c : Fin 14 -> Fin 3) : Prop := ∀ i j, edge i j = true -> c i ≠ c j

theorem terminal_equalities (c : Fin 14 -> Fin 3) (P : proper c) :
    c 0 = c 3 ∧ c 1 = c 4 ∧ c 1 = c 13 := by
  have e07 := P 0 7 (by decide)
  have e011 := P 0 11 (by decide)
  have e37 := P 3 7 (by decide)
  have e311 := P 3 11 (by decide)
  have e711 := P 7 11 (by decide)
  have A : c 0 = c 3 := by omega
  have e310 := P 3 10 (by decide)
  have e710 := P 7 10 (by decide)
  have Y : c 10 = c 11 := by omega
  have e36 := P 3 6 (by decide)
  have e610 := P 6 10 (by decide)
  have X : c 6 = c 7 := by omega
  have e78 := P 7 8 (by decide)
  have e79 := P 7 9 (by decide)
  have e89 := P 8 9 (by decide)
  have e05 := P 0 5 (by decide)
  have e15 := P 1 5 (by decide)
  have e111 := P 1 11 (by decide)
  have e12 := P 1 2 (by decide)
  have e25 := P 2 5 (by decide)
  have e26 := P 2 6 (by decide)
  have e45 := P 4 5 (by decide)
  have e49 := P 4 9 (by decide)
  have e410 := P 4 10 (by decide)
  have e59 := P 5 9 (by decide)
  have e812 := P 8 12 (by decide)
  have e1012 := P 10 12 (by decide)
  have e1112 := P 11 12 (by decide)
  have e913 := P 9 13 (by decide)
  have e1013 := P 10 13 (by decide)
  have e1113 := P 11 13 (by decide)
  have e1213 := P 12 13 (by decide)
  by_cases q : c 5 = c 7
  · have h1 : c 1 = c 0 := by omega
    have h4 : c 4 = c 0 := by omega
    have h9 : c 9 = c 11 := by omega
    have h8 : c 8 = c 0 := by omega
    have h12 : c 12 = c 7 := by omega
    have h13 : c 13 = c 0 := by omega
    exact ⟨A, by omega, by omega⟩
  · have h5 : c 5 = c 11 := by omega
    have h2 : c 2 = c 0 := by omega
    have h1 : c 1 = c 7 := by omega
    have h9 : c 9 = c 0 := by omega
    have h4 : c 4 = c 7 := by omega
    have h13 : c 13 = c 7 := by omega
    exact ⟨A, by omega, by omega⟩

def same : Fin 14 -> Fin 3 := fun i => (#[0,0,1,0,0,2,2,2,0,1,1,1,2,0] : Array (Fin 3))[i.val]!
def different : Fin 14 -> Fin 3 := fun i => (#[0,1,0,0,1,2,1,1,2,0,2,2,0,1] : Array (Fin 3))[i.val]!

theorem same_proper : proper same := by unfold proper; decide
theorem different_proper : proper different := by unfold proper; decide
theorem same_terminals : same 0 = same 1 ∧ same 0 = same 3 ∧ same 1 = same 13 := by decide
theorem different_terminals : different 0 ≠ different 1 ∧ different 0 = different 3 ∧ different 1 = different 13 := by decide
theorem visible_first : ∀ j : Fin 14, (3 : Fin 14) < j -> H j < H 3 := by decide
theorem visible_second : ∀ j : Fin 14, (13 : Fin 14) < j -> H j < H 13 := by decide

end VisibleCrossover72

#print axioms VisibleCrossover72.terminal_equalities
#print axioms VisibleCrossover72.same_proper
#print axioms VisibleCrossover72.different_proper
#print axioms VisibleCrossover72.same_terminals
#print axioms VisibleCrossover72.different_terminals
#print axioms VisibleCrossover72.visible_first
#print axioms VisibleCrossover72.visible_second
