import Lean.Elab.Tactic.Ring

def MaxQuarticT (a b c : Int) : Int := 2 * (a + c - 2)
def MaxQuarticU (a b c : Int) : Int := -4 * (a + b*c + c - 1)
def MaxQuarticV (a b c : Int) : Int := -8 * b*c*(a - 1)

def SplitsQuartic (T U V W : Int) : Prop :=
  ∃ r s t u : Int,
    T = r+s+t+u ∧
    U = r*s+r*t+r*u+s*t+s*u+t*u ∧
    V = r*s*t+r*s*u+r*t*u+s*t*u ∧
    W = r*s*t*u

/-- An explicit infinite MAX-integral family; the last block does not enter the quotient. -/
theorem max_cube_family_integral (s : Int) :
    SplitsQuartic (MaxQuarticT (s*s*s) (s*s+1) (s*s+s))
      (MaxQuarticU (s*s*s) (s*s+1) (s*s+s))
      (MaxQuarticV (s*s*s) (s*s+1) (s*s+s)) 0 := by
  refine ⟨-2*(s*s+1), 0, 2*(s*s-1), 2*s*(s*s+s+1), ?_, ?_, ?_, ?_⟩
  all_goals dsimp [MaxQuarticT, MaxQuarticU, MaxQuarticV] <;> ring

#print axioms max_cube_family_integral
