import Lean
import Lean.Elab.Tactic.Omega

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace ChainE6

def signWord (n k : Nat) : List Bool :=
  (List.range n).map (fun i => Nat.testBit k i)

def prefixOK : List Bool → Nat → Bool
  | [], _ => true
  | b :: bs, h =>
      if b then prefixOK bs (h + 1)
      else if h = 0 then false else prefixOK bs (h - 1)

def finalHeight : List Bool → Nat → Nat
  | [], h => h
  | b :: bs, h => finalHeight bs (if b then h + 1 else h - 1)

def goodPrefix (u : Nat) (w : List Bool) : Bool :=
  w.length = 2 * u - 5 &&
  w.count true = u &&
  prefixOK w 0 &&
  finalHeight w 0 = 5

def prefixShapes (u : Nat) : List (List Bool) :=
  (List.range (2 ^ (2 * u - 5))).filterMap (fun k =>
    let w := signWord (2 * u - 5) k
    if goodPrefix u w then some (w ++ List.replicate 5 false) else none)

def shapeCount (u : Nat) : Nat := (prefixShapes u).length

theorem shape_count_5 : shapeCount 5 = 1 := by decide
theorem shape_count_6 : shapeCount 6 = 6 := by decide
theorem shape_count_7 : shapeCount 7 = 27 := by decide
theorem total_shape_count : shapeCount 5 + shapeCount 6 + shapeCount 7 = 34 := by decide

theorem chain_count_range (U : Nat) (hE : 5 ≤ U) (hL : U ≤ 7) :
    U = 5 ∨ U = 6 ∨ U = 7 := by omega

def factorial : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * factorial n

theorem cell_parameters :
    2 * 16 - 6 = 26 ∧ (2 * 16 - 6) / 2 = 13 ∧
    16 - 3 = 13 ∧ 16 - 4 = 12 := by decide

theorem factorial_split : 13 * factorial 12 = factorial 13 := by rfl

theorem fiber_bound_from_layout_count (layoutCount : Nat) (h : layoutCount ≤ 13) :
    layoutCount * factorial 12 ≤ factorial 13 := by
  calc
    layoutCount * factorial 12 ≤ 13 * factorial 12 :=
      Nat.mul_le_mul_right (factorial 12) h
    _ = factorial 13 := factorial_split

end ChainE6
