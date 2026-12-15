import Std
namespace NormalRebase6561_10

def fc (r : Nat) : Nat := [1,3,9,27,81,729,6561,177147,1594323][r]!
def fo (r : Nat) : Nat := [1,3,9,81,243,2187,59049,177147,1859760][r]!
def gc (r : Nat) : Nat := [1,3,9,36,144,1440,6561,177147,1612800][r]!
def go (r : Nat) : Nat := [1,3,9,81,324,3240,59049,362880,3628800][r]!
def sc (r : Nat) : Nat := [1,3,9,27,81,729,6561,177147,1594323][r]!
def so (r : Nat) : Nat := [1,3,9,81,243,2187,59049,177147,1594323][r]!
def polar (r : Nat) : List (Nat × Nat) :=
  match r with
  | 1 => [(0,1)]
  | 2 => [(0,1),(1,2)]
  | 3 => [(1,4)]
  | 4 => [(1,10),(2,8)]
  | 5 => [(2,40)]
  | 6 => [(2,280),(3,80)]
  | 7 => [(3,1120)]
  | 8 => [(3,22960),(4,2240)]
  | _ => []
def polarBound (f : Nat → Nat) (m : Nat) : Nat :=
  ((List.range m).flatMap (fun i => (polar (i+1)).map (fun (w,n) => n*f (m-(i+1)+w)))).foldl max 0
def lagrangians (b : Nat) : Nat := ((List.range b).map (fun i => 3^(i+1)+1)).foldl (·*·) 1
def alternatingBound (f : Nat → Nat) (m : Nat) : Nat :=
  ((List.range ((m-1)/2)).map (fun b => lagrangians (b+1) * f (m-(b+1)))).foldl max 0

theorem polar_constrained : ∀ m : Fin 9, sc m.val ≤ fc m.val ∧ polarBound fc m.val ≤ fc m.val := by decide
theorem polar_ordinary : ∀ m : Fin 9, so m.val ≤ fo m.val ∧ polarBound fo m.val ≤ fo m.val := by decide
theorem arbitrary_constrained : ∀ m : Fin 9, fc m.val ≤ gc m.val ∧ gc (m.val-1) ≤ gc m.val ∧ alternatingBound gc m.val ≤ gc m.val := by decide
theorem arbitrary_ordinary : ∀ m : Fin 9, fo m.val ≤ go m.val ∧ go (m.val-1) ≤ go m.val ∧ alternatingBound go m.val ≤ go m.val := by decide
theorem constant_bound : ∀ m : Fin 9, gc m.val < 3^14 ∧ go (m.val-1) < 3^14 := by decide

def linearBound (a : Nat) : Nat := if a = 2 then 3 * gc 6 else 3^(a-1) * max (gc (8-a)) (go (8-a))
theorem linear_half : ∀ a : Fin 9, a.val ≥ 2 → 2 * linearBound a.val < 3^10 := by decide

def e (s r : Nat) : Nat := (s-8)^2+2*s*r+r*(r-1)/2-10*(r-1)-4

def gauss8 (r : Nat) : Nat := [1,3280,896260,25095280,75913222,25095280,896260,3280,1][r]!
def ceilGauss (r : Nat) : Nat := [0,8,13,16,17,16,13,8,0][r]!
theorem gaussian_bounds : ∀ r : Fin 9, gauss8 r.val ≤ 3^(ceilGauss r.val) := by decide
theorem high_absorb_at_eight : ∀ r : Fin 8, 3 ≤ r.val → e 8 r.val + ceilGauss r.val + 5 ≤ e 8 8 := by decide

theorem e8 (t : Nat) : e (t+8) 8 = (t+8)^2+18 := by
  simp [e,Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega

theorem square_rebase (s l : Nat) : (s+l)^2 = s^2+2*s*l+l^2 := by
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul, Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
  rw [Nat.mul_comm l s, Nat.two_mul]
  omega

theorem degree_two_square (s l : Nat) (hl : 2 ≤ l) : (s+2)^2 ≤ (s+l)^2 := by
  exact Nat.pow_le_pow_left (by omega) 2

theorem window_threshold (s : Nat) : (s+1)^2+9 = s^2+2*s+10 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega

theorem remainder_fraction : 2 * 3^18 + 4 * 3^14 + 4 * 3^11 < 4 * 3^18 := by decide

#print axioms polar_constrained
#print axioms polar_ordinary
#print axioms arbitrary_constrained
#print axioms arbitrary_ordinary
#print axioms constant_bound
#print axioms linear_half
#print axioms gaussian_bounds
#print axioms high_absorb_at_eight
#print axioms e8
#print axioms square_rebase
#print axioms degree_two_square
#print axioms window_threshold
#print axioms remainder_fraction
end NormalRebase6561_10
