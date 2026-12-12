/- Kernel-checkable finite ingredient for the covering-array palette bound. -/
import Std

namespace CoveringArray4

def bit (a : Fin 16) (i : Fin 4) : Bool := a.val.testBit i.val

def pairFull (a b : Fin 16) : Prop :=
  ∀ x y : Bool, ∃ i : Fin 4, bit a i = x ∧ bit b i = y

instance (a b : Fin 16) : Decidable (pairFull a b) := by
  unfold pairFull
  infer_instance

def norm (a : Fin 16) : Fin 16 :=
  if bit a 0 then ⟨15 - a.val, by omega⟩ else a

-- A pair that realizes all four bit pairs uses two balanced columns.
-- Complement either column so its first bit is zero; only three patterns remain.
theorem pair_norm (a b : Fin 16) (h : pairFull a b) :
    (norm a = 6 ∨ norm a = 10 ∨ norm a = 12) ∧
    (norm b = 6 ∨ norm b = 10 ∨ norm b = 12) ∧
    norm a ≠ norm b := by
  have all : ∀ a b : Fin 16, pairFull a b →
    (norm a = 6 ∨ norm a = 10 ∨ norm a = 12) ∧
    (norm b = 6 ∨ norm b = 10 ∨ norm b = 12) ∧
    norm a ≠ norm b := by decide
  exact all a b h

theorem no_four_columns (a b c d : Fin 16)
    (hab : pairFull a b) (hac : pairFull a c) (had : pairFull a d)
    (hbc : pairFull b c) (hbd : pairFull b d) (hcd : pairFull c d) : False := by
  obtain ⟨ha,hb,ab⟩ := pair_norm a b hab
  obtain ⟨_,hc,ac⟩ := pair_norm a c hac
  obtain ⟨_,hd,ad⟩ := pair_norm a d had
  have bc := (pair_norm b c hbc).2.2
  have bd := (pair_norm b d hbd).2.2
  have cd := (pair_norm c d hcd).2.2
  rcases ha with ha | ha | ha <;>
    rcases hb with hb | hb | hb <;>
    rcases hc with hc | hc | hc <;>
    rcases hd with hd | hd | hd <;>
    simp_all

#print axioms pair_norm
#print axioms no_four_columns
end CoveringArray4
