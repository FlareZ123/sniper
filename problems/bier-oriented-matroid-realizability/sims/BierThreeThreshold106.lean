import Std

namespace Bier106Three

-- Boolean membership in order 0,1,2,3,4,5,6,7 (subset masks).
def Down (a b c d e f g h : Bool) : Prop :=
  (b = true → a = true) ∧ (c = true → a = true) ∧
  (d = true → b = true) ∧ (d = true → c = true) ∧
  (e = true → a = true) ∧ (f = true → b = true) ∧
  (f = true → e = true) ∧ (g = true → c = true) ∧
  (g = true → e = true) ∧ (h = true → d = true) ∧
  (h = true → f = true) ∧ (h = true → g = true)

def weights : Bool → Bool → Bool → Bool → Bool → Bool → Bool → Bool → Int × Int × Int × Int
  | false, false, false, false, false, false, false, false => (2,2,2,-1)
  | true, false, false, false, false, false, false, false => (2,2,2,1)
  | true, true, false, false, false, false, false, false => (2,4,4,3)
  | true, false, true, false, false, false, false, false => (4,2,4,3)
  | true, true, true, false, false, false, false, false => (2,2,4,3)
  | true, true, true, true, false, false, false, false => (2,2,6,5)
  | true, false, false, false, true, false, false, false => (4,4,2,3)
  | true, true, false, false, true, false, false, false => (2,4,2,3)
  | true, false, true, false, true, false, false, false => (4,2,2,3)
  | true, true, true, false, true, false, false, false => (2,2,2,3)
  | true, true, true, true, true, false, false, false => (2,2,4,5)
  | true, true, false, false, true, true, false, false => (2,6,2,5)
  | true, true, true, false, true, true, false, false => (2,4,2,5)
  | true, true, true, true, true, true, false, false => (2,4,4,7)
  | true, false, true, false, true, false, true, false => (6,2,2,5)
  | true, true, true, false, true, false, true, false => (4,2,2,5)
  | true, true, true, true, true, false, true, false => (4,2,4,7)
  | true, true, true, false, true, true, true, false => (4,4,2,7)
  | true, true, true, true, true, true, true, false => (2,2,2,5)
  | true, true, true, true, true, true, true, true => (2,2,2,7)
  | _,_,_,_,_,_,_,_ => (2,2,2,0)

def Good (a b c d e f g h : Bool) : Prop :=
  let (u,v,w,q) := weights a b c d e f g h
  0 < u ∧ 0 < v ∧ 0 < w ∧
  q ≠ 0 ∧ q ≠ u ∧ q ≠ v ∧ q ≠ u+v ∧
  q ≠ w ∧ q ≠ u+w ∧ q ≠ v+w ∧ q ≠ u+v+w ∧
  (a = true ↔ 0 < q) ∧ (b = true ↔ u < q) ∧
  (c = true ↔ v < q) ∧ (d = true ↔ u+v < q) ∧
  (e = true ↔ w < q) ∧ (f = true ↔ u+w < q) ∧
  (g = true ↔ v+w < q) ∧ (h = true ↔ u+v+w < q)

-- All 20 ideals have strict integer threshold representations.
-- Kernel reduction of the 256 Boolean patterns, no native_decide.
theorem threeVariableThreshold (a b c d e f g h : Bool) :
    Down a b c d e f g h → Good a b c d e f g h := by
  cases a <;> cases b <;> cases c <;> cases d <;>
  cases e <;> cases f <;> cases g <;> cases h <;>
  unfold Down Good weights <;> decide

#print axioms threeVariableThreshold
end Bier106Three
