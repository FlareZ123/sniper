import Std

def trit (x : Int) : Bool := x == -1 || x == 0 || x == 1

def fiberCount (a c : Int) : Nat :=
  ([-1, 0, 1] : List Int).countP (fun z => trit (-a-c-z))

-- The exact multiplicity of the auxiliary parameter in the 32-vertex module.
theorem fiber_count (a c : Int) (ha : -1 ≤ a ∧ a ≤ 1) (hc : -1 ≤ c ∧ c ≤ 1) :
    fiberCount a c = 3 - (a+c).natAbs := by
  have h1 : a = -1 ∨ a = 0 ∨ a = 1 := by omega
  have h2 : c = -1 ∨ c = 0 ∨ c = 1 := by omega
  rcases h1 with h|h|h <;> rcases h2 with k|k|k <;> subst a <;> subst c <;> decide

def nz (a : Int) : Nat := if a = 0 then 0 else 1

theorem mixed_neighborhood (a b c d : Int)
    (ha : -1 ≤ a ∧ a ≤ 1) (hb : -1 ≤ b ∧ b ≤ 1)
    (hc : -1 ≤ c ∧ c ≤ 1) (hd : -1 ≤ d ∧ d ≤ 1)
    (sum : a+b+c+d=0)
    (oneZero : a=0 ∨ b=0 ∨ c=0 ∨ d=0)
    (oneNonzero : a≠0 ∨ b≠0 ∨ c≠0 ∨ d≠0) :
    nz a + nz b + nz c + nz d = 2 := by
  unfold nz
  split <;> split <;> split <;> split <;> omega

#print axioms fiber_count
#print axioms mixed_neighborhood
