import Std

namespace ShortCDC52

abbrev C := Fin 4
abbrev Mask := Fin 16
abbrev State := Fin 8
abbrev Idx := C × Bool

def xor (a b : C) : C := Fin.ofNat 4 (a.val ^^^ b.val)

def slot (s : State) : C := Fin.ofNat 4 s.val

def star (a : C) : State := ⟨a.val, by omega⟩
def triangle (m : C) : State := ⟨m.val + 4, by omega⟩

def slots (s : State) (c : C) : List C :=
  if c = 0 then [] else
    if s.val < 4 then [slot s, xor (slot s) c]
    else (List.finRange 4).filter (fun t => t != slot s && t != xor (slot s) c)

def tags (m : Mask) (s : State) (c : C) : List Idx :=
  (slots s c).map (fun t => (t, Nat.testBit m.val t.val))

def diff (x y : List Idx) : List Idx :=
  x.filter (fun t => !y.contains t) ++ y.filter (fun t => !x.contains t)

def Good (xs : List Idx) : Prop := xs.length = 2 ∧ (xs.map Prod.fst).Nodup

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem local_boundary : ∀ m : Mask, ∀ s : State, ∀ c : C,
    c ≠ 0 → Good (tags m s c) := by unfold Good; decide

-- All star and triangle states of one palette are compatible.
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem same_palette : ∀ s t : State, ∀ c d : C, c ≠ d →
    Good (diff (tags 0 s c) (tags 0 t d)) := by unfold Good; decide

-- Stars at a fixed common anchor stay compatible even if the other symbols change.
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem same_anchor : ∀ m : Mask, ∀ a c d : C,
    Nat.testBit m.val a.val = false → c ≠ d →
    Good (diff (tags 0 (star a) c) (tags m (star a) d)) := by unfold Good; decide

-- A triangle on three unchanged symbols is compatible with every state on
-- either side of a one-slot replacement. Mask bits encode unequal symbols.
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem cone : ∀ m : Mask, ∀ a : C, ∀ s : State, ∀ c d : C,
    (∀ i : C, i ≠ a → Nat.testBit m.val i.val = false) → c ≠ d →
    Good (diff (tags 0 (triangle a) c) (tags m s d)) := by unfold Good; decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem triangle_ignores_changed_slot : ∀ m : Mask, ∀ a c : C,
    (∀ i : C, i ≠ a → Nat.testBit m.val i.val = false) →
    tags 0 (triangle a) c = tags m (triangle a) c := by decide

#print axioms local_boundary
#print axioms same_palette
#print axioms same_anchor
#print axioms cone
#print axioms triangle_ignores_changed_slot

end ShortCDC52
