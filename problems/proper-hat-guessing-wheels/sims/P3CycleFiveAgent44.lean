import Std

namespace P3CycleFiveAgent44

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option synthInstance.maxSize 100000
set_option maxSynthPendingDepth 1000

def leftTable : Array (Array Nat) :=
  #[#[0,3,6,5,2,2,3,4],
  #[5,1,7,4,7,6,5,3],
  #[4,5,2,7,0,0,3,6],
  #[1,0,6,3,7,0,2,5],
  #[6,5,7,1,4,1,7,2],
  #[7,6,0,7,6,5,0,1],
  #[5,2,7,2,7,3,6,3],
  #[1,4,3,1,2,3,2,7]]

def rightTable : Array (Array Nat) :=
  #[#[0,7,5,2,6,6,7,5],
  #[7,1,3,5,7,3,4,3],
  #[5,6,2,6,6,7,1,0],
  #[7,4,0,3,1,0,4,5],
  #[5,6,1,1,4,2,5,3],
  #[6,4,4,4,1,5,7,4],
  #[1,4,5,0,5,4,6,3],
  #[1,4,6,0,2,2,5,7]]

def middleTable : Array (Array Nat) :=
  #[#[0,6,3,6,7,1,1,1],
  #[0,0,7,6,7,2,2,2],
  #[0,3,0,7,6,1,1,1],
  #[0,6,1,0,1,1,1,1],
  #[0,7,3,7,0,1,1,1],
  #[0,7,6,2,1,0,1,1],
  #[0,7,1,7,2,1,0,1],
  #[0,6,3,6,2,1,1,0],
  #[0,0,4,6,7,2,2,2],
  #[7,0,5,7,6,0,0,0],
  #[7,0,0,7,6,0,0,0],
  #[6,0,0,0,2,0,0,0],
  #[2,0,7,5,0,0,0,0],
  #[2,0,6,4,2,0,0,0],
  #[7,0,5,7,2,0,0,0],
  #[2,0,4,6,2,0,0,0],
  #[0,3,0,1,1,1,1,1],
  #[6,0,0,5,0,0,0,0],
  #[6,7,0,0,1,0,0,0],
  #[1,6,0,0,6,0,0,0],
  #[7,3,0,0,0,0,0,0],
  #[3,6,0,0,1,0,0,0],
  #[3,7,0,5,0,0,0,0],
  #[3,0,0,5,1,0,0,0],
  #[0,5,4,0,1,1,1,1],
  #[7,0,0,0,5,0,0,0],
  #[4,5,0,0,7,0,0,0],
  #[5,4,0,0,2,0,0,0],
  #[2,5,0,0,0,0,0,0],
  #[4,0,4,0,0,0,0,0],
  #[2,0,5,0,7,0,0,0],
  #[5,2,0,0,2,0,0,0],
  #[0,5,6,1,0,1,1,1],
  #[2,0,7,5,0,0,0,0],
  #[6,5,0,0,0,0,0,0],
  #[6,0,6,0,0,0,0,0],
  #[2,5,7,5,0,0,0,0],
  #[6,7,6,1,0,0,0,0],
  #[2,5,7,5,0,0,0,0],
  #[5,2,6,1,0,0,0,0],
  #[0,3,4,6,1,0,1,1],
  #[7,0,0,0,6,0,0,0],
  #[7,4,0,0,6,0,0,0],
  #[6,4,0,0,2,0,0,0],
  #[2,7,3,0,0,0,0,0],
  #[4,7,4,6,2,0,0,0],
  #[7,2,7,0,2,0,0,0],
  #[2,3,4,6,2,0,0,0],
  #[0,3,4,1,7,1,0,1],
  #[5,0,0,5,7,0,0,0],
  #[7,4,0,7,1,0,0,0],
  #[5,4,0,0,1,0,0,0],
  #[7,3,0,5,0,0,0,0],
  #[3,4,4,1,1,0,0,0],
  #[3,7,0,5,7,0,0,0],
  #[3,3,4,1,5,0,0,0],
  #[0,5,6,1,1,1,1,0],
  #[2,0,5,0,5,0,0,0],
  #[6,5,0,0,1,0,0,0],
  #[5,6,0,0,1,0,0,0],
  #[3,5,0,5,0,0,0,0],
  #[3,6,6,1,1,0,0,0],
  #[3,0,5,0,5,0,0,0],
  #[3,5,6,1,5,0,0,0]]

def leftGuess (h c : Fin 8) : Fin 8 := ⟨leftTable[h.val]![c.val]! % 8, Nat.mod_lt _ (by decide)⟩
def rightGuess (h c : Fin 8) : Fin 8 := ⟨rightTable[h.val]![c.val]! % 8, Nat.mod_lt _ (by decide)⟩
def middleGuess (h a b : Fin 8) : Fin 8 := ⟨middleTable[8*a.val+b.val]![h.val]! % 8, Nat.mod_lt _ (by decide)⟩

def hit (h a c b : Fin 8) : Prop := leftGuess h c = a ∨ middleGuess h a b = c ∨ rightGuess h c = b

instance (h a c b : Fin 8) : Decidable (hit h a c b) := by unfold hit; infer_instance

theorem endpoint_legal : ∀ h c : Fin 8, h ≠ c →
    leftGuess h c ≠ h ∧ leftGuess h c ≠ c ∧ rightGuess h c ≠ h ∧ rightGuess h c ≠ c := by decide

theorem middle_legal : ∀ h a b : Fin 8, h ≠ a → h ≠ b →
    middleGuess h a b ≠ h ∧ middleGuess h a b ≠ a ∧ middleGuess h a b ≠ b := by decide

theorem separates_graph : ∀ h k a c b : Fin 8, ((k.val = h.val + 1 ∧ k.val < 5) ∨ (h.val = 0 ∧ k.val = 4)) →
    a ≠ h → a ≠ k → c ≠ h → c ≠ k → b ≠ h → b ≠ k → a ≠ c → c ≠ b →
    hit h a c b ∨ hit k a c b := by decide

#print axioms endpoint_legal
#print axioms middle_legal
#print axioms separates_graph
end P3CycleFiveAgent44
