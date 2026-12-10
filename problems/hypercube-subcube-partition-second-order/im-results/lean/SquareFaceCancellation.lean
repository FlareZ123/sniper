import Std

/-!
A small kernel-checked fragment of the face-lattice argument.
The full tensor-basis/lattice theorem is proved in the adjacent Markdown note;
this file checks the local alternating-sign cancellation used by its dual
functionals. It is not a formalization of the full lattice theorem.
-/

def signBit : Bool -> Int
  | false => 1
  | true => -1

theorem signBit_flip (b : Bool) : signBit b + signBit (!b) = 0 := by
  cases b <;> decide

/-- The alternating sum over a positive-dimensional Boolean cube vanishes.
    The recurrence splits the cube by its last coordinate. -/
def alternatingCubeSum : Nat -> Int
  | 0 => 1
  | n + 1 => alternatingCubeSum n + (-alternatingCubeSum n)

theorem alternatingCubeSum_succ (n : Nat) :
    alternatingCubeSum (n + 1) = 0 := by
  simp [alternatingCubeSum]
