import Std

namespace RankWord114

/-- Scan decreasing top ranks. The two counts accumulate the insertion
    factors (previous position+1), while lastA/B retain the excluded factors. -/
structure State where
  n : Nat
  lastA : Nat
  lastB : Nat
  countA : Nat
  countB : Nat
  deriving Repr

def init : State := ⟨0,0,0,1,1⟩

def step (s : State) (a : Bool) : State :=
  if a then ⟨s.n+1,s.n+1,s.lastB,s.countA*(s.lastA+1),s.countB⟩
  else ⟨s.n+1,s.lastA,s.n+1,s.countA,s.countB*(s.lastB+1)⟩

def mass (s : State) : Nat := s.countA*s.countB*(s.lastA+1)*(s.lastB+1)

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

/-- Adding a rank transfers one old last-position factor into its count,
    then introduces the factor for the new rank. -/
theorem step_mass (s : State) (a : Bool) :
    mass (step s a) = mass s * (s.n+2) := by
  cases a <;> simp [step,mass,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm]

theorem step_size (s : State) (a : Bool) : (step s a).n = s.n+1 := by
  cases a <;> rfl

/-- The scan is expressed by cons recursion (the list is supplied in reverse
    rank order). The invariant is independent of the order of the types. -/
def scan : List Bool → State
  | [] => init
  | a::w => step (scan w) a

theorem scan_size (w : List Bool) : (scan w).n = w.length := by
  induction w with
  | nil => rfl
  | cons a w ih => simp [scan,step_size,ih]

theorem factorial_invariant (w : List Bool) : mass (scan w) = fact (w.length+1) := by
  induction w with
  | nil => decide
  | cons a w ih =>
    rw [scan,step_mass,scan_size,ih]
    simp [fact,Nat.mul_comm]

/-- In a binary four-block shuffle, 3 new branching vertices are added,
    and the terminal leaf counts simply add. -/
theorem four_block_leaves (a b c d : Nat) :
    (a+1)+(b+1)+(c+1)+(d+1) = (a+b+c+d+3)+1 := by omega

/-- Integer slot capacity for the four-block variant and the two free sides. -/
theorem two_free_sides (r : Nat) (hr : 2 ≤ r) :
    2*r-2 = 2*(r-1) := by omega

#print axioms step_mass
#print axioms step_size
#print axioms scan_size
#print axioms factorial_invariant
#print axioms four_block_leaves
#print axioms two_free_sides
end RankWord114
