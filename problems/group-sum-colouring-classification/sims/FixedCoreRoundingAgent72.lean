import Std

-- The rational two-state recurrence is represented with scaled integers.
-- For three or two new X vertices, the relevant numerator is -unit or -unit^2.
theorem pair_num (k a b : Int) : k * (0 : Int) - (k + a - 2*b) = -(k+a-2*b) := by omega

theorem triple_num (k a b : Int) :
    k * (-(k+a-2*b)) - ((a-2*b)*(k+a-2*b)) = -(k+a-2*b)^2 := by
  grind

theorem root_pair_unit : (16 : Int) + 4 - 2*9 = 2 := by decide

theorem no_root_pair_unit : (4 : Int) + 1 - 2*2 = 1 := by decide

theorem residual_capacity (n u c delta s : Nat)
    (hu : 1 ≤ u) (hn : c+delta+s ≤ n) : c+delta+s*u ≤ n*u := by
  calc
    c+delta+s*u ≤ (c+delta)*u+s*u := by
      have h := Nat.mul_le_mul_left (c+delta) hu
      simpa using Nat.add_le_add_right h (s*u)
    _ = (c+delta+s)*u := by simp [Nat.add_mul]
    _ ≤ n*u := Nat.mul_le_mul_right u hn

theorem slot_bound (s d t c : Nat) (hs : 1 ≤ s) (h : c+d*t ≤ s*d*t) :
    c ≤ (s-1)*d*t := by
  have he : s*d*t = (s-1)*d*t+d*t := by
    have hh : s = (s-1)+1 := by omega
    calc
      s*d*t = ((s-1)+1)*d*t := by rw [← hh]
      _ = (s-1)*d*t+d*t := by simp [Nat.add_mul]
  omega

theorem ring_residue (m p0 p : Nat) (hp : 0 < p) (h : p ≤ p0) :
    let i := (m+p0)%p
    i < p ∧ (m+(p0-i))%p=0 := by
  dsimp
  have hi := Nat.mod_lt (m+p0) hp
  constructor
  · exact hi
  · have hh : m+(p0-(m+p0)%p) = (m+p0)-(m+p0)%p := by omega
    rw [hh]
    have he := Nat.mod_add_div (m+p0) p
    have he' : (m+p0)-(m+p0)%p = p*((m+p0)/p) := by omega
    rw [he']
    exact Nat.mul_mod_right p ((m+p0)/p)

#print axioms pair_num
#print axioms triple_num
#print axioms root_pair_unit
#print axioms no_root_pair_unit
#print axioms residual_capacity
#print axioms slot_bound
#print axioms ring_residue
