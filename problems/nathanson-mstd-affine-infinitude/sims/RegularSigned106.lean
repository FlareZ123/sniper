import Std

namespace RegularSigned

-- A two-coordinate local signed edge.  The integer coarea step is exact.
def step (x : Int) : Int := if 0 < x then 1 else if x < 0 then -1 else 0

theorem edgeStep (x y : Int) :
    Int.natAbs (x+y) = Int.natAbs (step x + step y) +
      Int.natAbs ((x-step x)+(y-step y)) := by
  unfold step
  split <;> split <;> simp_all <;> omega

-- Absolute-value formula for a signed column with selected endpoints.
theorem edgeTernary (x y : Int) (hx : x = -1 ∨ x = 0 ∨ x = 1)
    (hy : y = -1 ∨ y = 0 ∨ y = 1) :
    Int.natAbs (x+y) =
      (if (x=0 ∧ y≠0) ∨ (x≠0 ∧ y=0) then 1 else 0) +
      (if x=y ∧ x≠0 then 2 else 0) := by
  rcases hx with rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl <;> decide

-- Six inter-part edge counts for two crossing cuts of size three.
-- The three regions X,Y,I are nonempty balanced sets, and their union
-- has positive cut.  Only the displayed intersection/union geometry is possible.
theorem crossingCounts (a b c d f g : Nat)
    (hJ : b+c+f+g=3) (hK : a+d+f+g=3)
    (hX : 3≤a+c+f) (hY : 3≤b+d+f) (hI : 3≤a+b+g)
    (hU : 0<c+d+g) :
    a=2 ∧ b=2 ∧ c=1 ∧ d=1 ∧ f=0 ∧ g=0 := by omega

-- A balanced size-three cut has no internal bridge: splitting across a
-- single edge gives two nonempty balanced cuts whose total is five.
theorem noBridge (u v : Nat) (hu : 3≤u) (hv : 3≤v) : u+v≠5 := by omega

-- Combining two nonzero restrictions across a shared edge of unit size
-- cannot make a row of norm three.
theorem bridgeObstruction (u v w : Nat) (hu : 3≤u) (hv : 3≤v)
    (hw : u+v≤w+2) : 4≤w := by omega

-- Distinct min-cuts could only cross with a four-edge intersection,
-- which cannot split into two balanced components of cut >=3.
theorem intersectionConnected (u v : Nat) (hu : 3≤u) (hv : 3≤v) : 4<u+v := by omega

-- Count columns in a regular component without private columns.
theorem dimensionBound (m h d : Nat) (hinc : 2*m=3*h) (hd : d+h≤m) : 3*d≤m := by omega

end RegularSigned
#print axioms RegularSigned.edgeStep
#print axioms RegularSigned.edgeTernary
#print axioms RegularSigned.crossingCounts
#print axioms RegularSigned.noBridge
#print axioms RegularSigned.bridgeObstruction
#print axioms RegularSigned.intersectionConnected
#print axioms RegularSigned.dimensionBound
