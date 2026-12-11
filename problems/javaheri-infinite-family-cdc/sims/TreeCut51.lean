import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace TreeCut51

def cross (a b : Bool) (n : Nat) : Nat := if a != b then n else 0

def capCost (p q r : Nat) (x0 x1 x2 y0 y1 y2 : Bool) : Nat :=
  cross x0 y0 (p+q) + cross x1 y1 (p+r) + cross x2 y2 (q+r) +
  cross y0 y1 p + cross y0 y2 q + cross y1 y2 r

def uniformCost (p q r : Nat) (x0 x1 x2 y : Bool) : Nat :=
  cross x0 y (p+q) + cross x1 y (p+r) + cross x2 y (q+r)

/-- The internal-edge cut projection. -/
theorem uniform_min_le (p q r : Nat) (x0 x1 x2 y0 y1 y2 : Bool) :
  min (uniformCost p q r x0 x1 x2 false) (uniformCost p q r x0 x1 x2 true)
    <= capCost p q r x0 x1 x2 y0 y1 y2 := by
  cases x0 <;> cases x1 <;> cases x2 <;> cases y0 <;> cases y1 <;> cases y2 <;>
    simp [uniformCost, capCost, cross] <;> omega

/-- The spoke-edge cut projection, first port. -/
theorem spoke0_projection (p q r : Nat) (x0 x1 x2 y0 y1 y2 : Bool)
    (h : x0 != y0) :
    2*(p+q) <= capCost p q r x0 x1 x2 y0 y1 y2 ∨
    uniformCost p q r x0 x1 x2 y0 <= capCost p q r x0 x1 x2 y0 y1 y2 := by
  cases x0 <;> cases x1 <;> cases x2 <;> cases y0 <;> cases y1 <;> cases y2 <;>
    simp [uniformCost, capCost, cross] at * <;> omega

theorem spoke1_projection (p q r : Nat) (x0 x1 x2 y0 y1 y2 : Bool)
    (h : x1 != y1) :
    2*(p+r) <= capCost p q r x0 x1 x2 y0 y1 y2 ∨
    uniformCost p q r x0 x1 x2 y1 <= capCost p q r x0 x1 x2 y0 y1 y2 := by
  cases x0 <;> cases x1 <;> cases x2 <;> cases y0 <;> cases y1 <;> cases y2 <;>
    simp [uniformCost, capCost, cross] at * <;> omega

theorem spoke2_projection (p q r : Nat) (x0 x1 x2 y0 y1 y2 : Bool)
    (h : x2 != y2) :
    2*(q+r) <= capCost p q r x0 x1 x2 y0 y1 y2 ∨
    uniformCost p q r x0 x1 x2 y2 <= capCost p q r x0 x1 x2 y0 y1 y2 := by
  cases x0 <;> cases x1 <;> cases x2 <;> cases y0 <;> cases y1 <;> cases y2 <;>
    simp [uniformCost, capCost, cross] at * <;> omega

/-- The same cap supplies additive strands to a safe patch and its residual. -/
theorem strand_add (x y z a b c x' y' z' a' b' c' X Y Z : Nat)
    (ha : x+y=a) (hb : x+z=b) (hc : y+z=c)
    (ha' : x'+y'=a') (hb' : x'+z'=b') (hc' : y'+z'=c')
    (hA : X+Y=a+a') (hB : X+Z=b+b') (hC : Y+Z=c+c') :
    X=x+x' ∧ Y=y+y' ∧ Z=z+z' := by omega

/-- Integer strand counts exist under triangle inequalities and even total. -/
theorem strands_exist (a b c : Nat)
    (ha : a <= b+c) (hb : b <= a+c) (hc : c <= a+b)
    (he : (a+b+c)%2 = 0) :
    ∃ x y z : Nat, x+y=a ∧ x+z=b ∧ y+z=c := by
  refine ⟨(a+b-c)/2, (a+c-b)/2, (b+c-a)/2, ?_, ?_, ?_⟩ <;> omega

#print axioms uniform_min_le
#print axioms spoke0_projection
#print axioms spoke1_projection
#print axioms spoke2_projection
#print axioms strand_add
#print axioms strands_exist
end TreeCut51
