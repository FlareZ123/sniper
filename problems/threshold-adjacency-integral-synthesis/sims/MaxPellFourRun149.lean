import Lean.Elab.Tactic.Omega

def MaxQuarticT (a b c : Int) : Int := 2 * (a + c - 2)
def MaxQuarticU (a b c : Int) : Int := -4 * (a + b*c + c - 1)
def MaxQuarticV (a b c : Int) : Int := -8 * b*c*(a - 1)

def SplitsQuartic (T U V W : Int) : Prop :=
  ∃ r s t u : Int,
    T = r+s+t+u ∧
    U = r*s+r*t+r*u+s*t+s*u+t*u ∧
    V = r*s*t+r*s*u+r*t*u+s*t*u ∧
    W = r*s*t*u

theorem max_pell_four_run_integral (s y : Int)
    (hp : y*y - 8*s*s = 1) :
    SplitsQuartic (MaxQuarticT s (s+1) (2*s))
      (MaxQuarticU s (s+1) (2*s))
      (MaxQuarticV s (s+1) (2*s)) 0 := by
  refine ⟨-2*(s+1), 0, 4*s-1-y, 4*s-1+y, ?_, ?_, ?_, ?_⟩
  · dsimp [MaxQuarticT]
    nlinarith [hp]
  · dsimp [MaxQuarticU]
    nlinarith [hp]
  · dsimp [MaxQuarticV]
    nlinarith [hp]
  · ring

def maxPellPair : Nat → Int × Int
  | 0 => (3, 1)
  | n+1 =>
      let p := maxPellPair n
      (3*p.1 + 8*p.2, p.1 + 3*p.2)

theorem max_pell_pair_invariant (n : Nat) :
    (maxPellPair n).1 * (maxPellPair n).1 -
      8*(maxPellPair n).2*(maxPellPair n).2 = 1 := by
  induction n with
  | zero => norm_num [maxPellPair]
  | succ n ih =>
      simp only [maxPellPair]
      nlinarith [ih]

theorem max_pell_pair_positive (n : Nat) :
    0 < (maxPellPair n).1 ∧ 0 < (maxPellPair n).2 := by
  induction n with
  | zero => norm_num [maxPellPair]
  | succ n ih =>
      simp only [maxPellPair]
      omega

theorem max_pell_s_strict (n : Nat) :
    (maxPellPair n).2 < (maxPellPair (n+1)).2 := by
  have hp := max_pell_pair_positive n
  simp only [maxPellPair]
  omega

#print axioms max_pell_four_run_integral
#print axioms max_pell_pair_invariant
