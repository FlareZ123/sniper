import Lean

namespace Diamond47

def rows : List (List String) := [
 ["4656735", "4466754444663354477555566755446624435117554366234", "6577676666763675552556555655444344371117213663331", "5357142"],
 ["4467245", "7577774666774465522447757733664260475577246652603", "4577474537377444424246556005470707647774742322226", "7776050"],
 ["6745103", "3753336634337674116043771776361133635733743343336", "3353355575335566776763303356637640435533553411443", "4663435"],
 ["6717202", "2672222255767576116042257672221162225172722252622", "2775225677545544554452505226660640422772726211222", "4642625"]]

def idx (h x : Nat) : Nat := if x < h then x else x-1

def get (h i j : Nat) : Nat :=
  (((rows[h]!).getD i "").toList.getD j '9').toNat - '0'.toNat

def endGuess (h i x : Nat) : Nat := get h i (idx h x)
def innerGuess (h i x y : Nat) : Nat := get h i (7*idx h x + idx h y)

def hit (h a b c d : Nat) : Prop :=
  endGuess h 0 b = a ∨ innerGuess h 1 a c = b ∨
  innerGuess h 2 b d = c ∨ endGuess h 3 c = d

def legalWord (h k a b c d : Nat) : Prop :=
  a ≠ h ∧ b ≠ h ∧ c ≠ h ∧ d ≠ h ∧
  a ≠ k ∧ b ≠ k ∧ c ≠ k ∧ d ≠ k ∧ a ≠ b ∧ b ≠ c ∧ c ≠ d

instance (h a b c d : Nat) : Decidable (hit h a b c d) := by unfold hit; infer_instance
instance (h k a b c d : Nat) : Decidable (legalWord h k a b c d) := by unfold legalWord; infer_instance

def separates (h k : Nat) : Prop := ∀ a b c d : Fin 8,
  legalWord h k a.val b.val c.val d.val →
  hit h a.val b.val c.val d.val ∨ hit k a.val b.val c.val d.val

instance (h k : Nat) : Decidable (separates h k) := by unfold separates; infer_instance

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem edge01 : separates 0 1 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem edge02 : separates 0 2 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem edge03 : separates 0 3 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem edge12 : separates 1 2 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem edge13 : separates 1 3 := by decide

def legalEnd (h i : Nat) : Prop := ∀ x : Fin 8, x.val ≠ h →
  endGuess h i x.val < 8 ∧ endGuess h i x.val ≠ h ∧ endGuess h i x.val ≠ x.val

def legalInner (h i : Nat) : Prop := ∀ x y : Fin 8, x.val ≠ h → y.val ≠ h →
  innerGuess h i x.val y.val < 8 ∧ innerGuess h i x.val y.val ≠ h ∧
  innerGuess h i x.val y.val ≠ x.val ∧ innerGuess h i x.val y.val ≠ y.val

instance (h i : Nat) : Decidable (legalEnd h i) := by unfold legalEnd; infer_instance
instance (h i : Nat) : Decidable (legalInner h i) := by unfold legalInner; infer_instance

set_option maxHeartbeats 0 in
theorem tablesLegal : ∀ h : Fin 4,
  legalEnd h.val 0 ∧ legalInner h.val 1 ∧ legalInner h.val 2 ∧ legalEnd h.val 3 := by decide

#print axioms tablesLegal
#print axioms edge01
#print axioms edge02
#print axioms edge03
#print axioms edge12
#print axioms edge13

end Diamond47
