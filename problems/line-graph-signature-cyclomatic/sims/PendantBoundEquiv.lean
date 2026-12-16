import Lean
open Lean

theorem floor_shift (c s : Int) :
    (c + 1 - 2*s) / 2 = (c + 1) / 2 - s := by
  omega

theorem pendant_inequality_equiv (c sG sH : Int) :
    sG - sH <= (c + 1 - 2*sH) / 2 ↔ sG <= (c + 1) / 2 := by
  rw [floor_shift]
  omega
