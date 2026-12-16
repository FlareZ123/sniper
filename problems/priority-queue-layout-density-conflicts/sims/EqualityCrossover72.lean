import Std

namespace EqualityCrossover72

def H : Fin 12 -> Nat := fun i => #[10,7,4,3,6,1,11,0,2,5,9,8][i.val]!
def L : Fin 12 -> Nat := fun i => #[0,1,2,0,1,3,0,4,2,0,0,0][i.val]!
def edge (i j : Fin 12) : Bool :=
  (i.val < j.val && L j ≤ i.val && H i > H j) ||
  (j.val < i.val && L i ≤ j.val && H j > H i)
def proper (c : Fin 12 -> Fin 3) : Prop :=
  ∀ i j, edge i j = true -> c i ≠ c j

theorem third (a b x y : Fin 3) (ab : a ≠ b) (xa : x ≠ a) (xb : x ≠ b)
    (ya : y ≠ a) (yb : y ≠ b) : x = y := by omega

theorem terminal_equalities (c : Fin 12 -> Fin 3) (P : proper c) :
    c 0 = c 2 ∧ c 1 = c 5 := by
  have p := P 10 11 (by decide)
  have a := P 0 10 (by decide)
  have b := P 0 11 (by decide)
  have d := P 6 10 (by decide)
  have e := P 6 11 (by decide)
  have h06 := third (c 10) (c 11) (c 0) (c 6) p a b d e
  have h03 := P 0 3 (by decide)
  have h67 := P 6 7 (by decide)
  have h68 := P 6 8 (by decide)
  have h69 := P 6 9 (by decide)
  have h23 := P 2 3 (by decide)
  have h28 := P 2 8 (by decide)
  have h38 := P 3 8 (by decide)
  have h02 : c 0 = c 2 := by omega
  have h13 := P 1 3 (by decide)
  have h14 := P 1 4 (by decide)
  have h19 := P 1 9 (by decide)
  have h35 := P 3 5 (by decide)
  have h45 := P 4 5 (by decide)
  have h47 := P 4 7 (by decide)
  have h48 := P 4 8 (by decide)
  have h49 := P 4 9 (by decide)
  have h57 := P 5 7 (by decide)
  have h79 : c 7 = c 9 := by
    by_cases q : c 7 = c 9
    · exact q
    · have h40 : c 4 = c 0 := by omega
      have h17 : c 1 = c 7 := by omega
      have h59 : c 5 = c 9 := by omega
      omega
  have h15 : c 1 = c 5 := by omega
  exact ⟨h02,h15⟩

def same : Fin 12 -> Fin 3 := fun i => (#[0,0,0,2,2,0,0,1,1,1,2,1] : Array (Fin 3))[i.val]!
def different : Fin 12 -> Fin 3 := fun i => (#[0,1,0,2,0,1,0,2,1,2,2,1] : Array (Fin 3))[i.val]!

theorem same_proper : proper same := by unfold proper; decide
theorem different_proper : proper different := by unfold proper; decide
theorem same_terminals : same 0 = same 1 ∧ same 0 = same 2 ∧ same 1 = same 5 := by decide
theorem different_terminals : different 0 ≠ different 1 ∧ different 0 = different 2 ∧ different 1 = different 5 := by decide

end EqualityCrossover72

#print axioms EqualityCrossover72.terminal_equalities
#print axioms EqualityCrossover72.same_proper
#print axioms EqualityCrossover72.different_proper
#print axioms EqualityCrossover72.same_terminals
#print axioms EqualityCrossover72.different_terminals
