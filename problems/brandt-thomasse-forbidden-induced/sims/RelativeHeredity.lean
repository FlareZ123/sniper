import Std

namespace RelativeHeredity

def hAdj (u v : Fin 9) : Bool :=
  let a := u.val
  let b := v.val
  if a < 6 && b < 6 then
    (a + 1) % 6 == b || (b + 1) % 6 == a
  else if a < 6 then a % 3 == b - 6
  else if b < 6 then b % 3 == a - 6
  else (a == 7 && (b == 6 || b == 8)) ||
       (b == 7 && (a == 6 || a == 8))

def gAdj (u v : Fin 11) : Bool :=
  let a := u.val
  let b := v.val
  if ha : a < 9 then
    if hb : b < 9 then hAdj ⟨a, ha⟩ ⟨b, hb⟩
    else if b == 9 then a == 0 || a == 3 || a == 8
    else a == 0 || a == 2 || a == 4
  else if b < 9 then
    if a == 9 then b == 0 || b == 3 || b == 8
    else b == 0 || b == 2 || b == 4
  else false

def inclusion (v : Fin 9) : Fin 11 := ⟨v.val, by omega⟩

def weight (v : Fin 11) : Nat :=
  if v.val == 0 then 4
  else if v.val == 2 || v.val == 3 || v.val == 4 || v.val == 7 || v.val == 8 then 3
  else 2

def wDegree (v : Fin 11) : Nat :=
  ((List.finRange 11).map (fun u => if gAdj v u then weight u else 0)).sum

def cycleCount (v : Fin 9) : Nat :=
  (List.finRange 9).countP (fun u => u.val < 6 && hAdj v u)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem certificate :
    (∀ v : Fin 9, hAdj v v = false) ∧
    (∀ u v : Fin 9, hAdj u v = hAdj v u) ∧
    (∀ u v w : Fin 9, ¬ (hAdj u v = true ∧ hAdj v w = true ∧ hAdj w u = true)) ∧
    (∀ u v : Fin 9, u ≠ v → hAdj u v = false →
        ∃ w : Fin 9, hAdj u w = true ∧ hAdj v w = true) ∧
    (∀ v : Fin 9, cycleCount v = 2) ∧
    (∀ u v : Fin 9, gAdj (inclusion u) (inclusion v) = hAdj u v) ∧
    (∀ v : Fin 11, gAdj v v = false) ∧
    (∀ u v : Fin 11, gAdj u v = gAdj v u) ∧
    (∀ u v w : Fin 11, ¬ (gAdj u v = true ∧ gAdj v w = true ∧ gAdj w u = true)) ∧
    (∀ u v : Fin 11, u ≠ v → gAdj u v = false →
        ∃ w : Fin 11, gAdj u w = true ∧ gAdj v w = true) ∧
    (∀ v : Fin 11, 0 < weight v) ∧
    ((List.finRange 11).map weight).sum = 29 ∧
    (∀ v : Fin 11, wDegree v = 10) := by
  decide

#print axioms certificate

end RelativeHeredity
