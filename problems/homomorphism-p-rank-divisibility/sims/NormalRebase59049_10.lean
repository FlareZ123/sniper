import Std
namespace NormalRebase59049_10

def fc (r : Nat) : Nat := [1,3,9,27,81,729,6561,177147,1594323,43046721,3486784401][r]!
def fo (r : Nat) : Nat := [1,3,9,81,243,2187,59049,177147,1859760,43046721,3486784401][r]!
def gc (r : Nat) : Nat := [1,3,9,36,144,1440,6561,177147,1612800,132249600,3486784401][r]!
def go (r : Nat) : Nat := [1,3,9,81,324,3240,59049,362880,3628800,297561600,5423060160][r]!
def sc (r : Nat) : Nat := [1,3,9,27,81,729,6561,177147,1594323,43046721,3486784401][r]!
def so (r : Nat) : Nat := [1,3,9,81,243,2187,59049,177147,1594323,43046721,3486784401][r]!
def polar (r : Nat) : List (Nat × Nat) :=
  match r with
  | 1 => [(0,1)] | 2 => [(0,1),(1,2)] | 3 => [(1,4)]
  | 4 => [(1,10),(2,8)] | 5 => [(2,40)] | 6 => [(2,280),(3,80)]
  | 7 => [(3,1120)] | 8 => [(3,22960),(4,2240)]
  | 9 => [(4,91840)] | 10 => [(4,5602240),(5,183680)]
  | _ => []
def polarBound (f : Nat → Nat) (m : Nat) : Nat :=
  ((List.range m).flatMap (fun i => (polar (i+1)).map (fun (w,n) => n*f (m-(i+1)+w)))).foldl max 0
def lagrangians (b : Nat) : Nat := ((List.range b).map (fun i => 3^(i+1)+1)).foldl (·*·) 1
def alternatingBound (f : Nat → Nat) (m : Nat) : Nat :=
  ((List.range ((m-1)/2)).map (fun b => lagrangians (b+1) * f (m-(b+1)))).foldl max 0

theorem polar_constrained : ∀ m : Fin 11, sc m.val ≤ fc m.val ∧ polarBound fc m.val ≤ fc m.val := by decide
theorem polar_ordinary : ∀ m : Fin 11, so m.val ≤ fo m.val ∧ polarBound fo m.val ≤ fo m.val := by decide
theorem arbitrary_constrained : ∀ m : Fin 11, fc m.val ≤ gc m.val ∧ gc (m.val-1) ≤ gc m.val ∧ alternatingBound gc m.val ≤ gc m.val := by decide
theorem arbitrary_ordinary : ∀ m : Fin 11, fo m.val ≤ go m.val ∧ go (m.val-1) ≤ go m.val ∧ alternatingBound go m.val ≤ go m.val := by decide
theorem constant_bound : ∀ m : Fin 11, gc m.val ≤ 3^20 ∧ go (m.val-1) ≤ 3^20 := by decide

def linearBound (a : Nat) : Nat := if a = 2 then 3 * gc 8 else 3^(a-1) * max (gc (10-a)) (go (10-a))
theorem linear_bound : ∀ a : Fin 11, a.val ≥ 2 → linearBound a.val < 3^15 := by decide

def kernelQuadratic (a : Nat) : Nat := [0,0,0,0,81,243,729,6561,59049,531441,1594323][a]!
def quadraticBound (a : Nat) : Nat := kernelQuadratic a * (if a = 4 then gc 6 else max (gc (10-a)) (go (10-a)))
theorem small_kernel_quadratic : ∀ a : Fin 9, 2 * quadraticBound a.val < 3^13 := by decide

def divs221 : List (Nat × Nat × Nat) :=
  ((List.range 3).flatMap (fun i => (List.range 3).flatMap (fun j => (List.range 2).map (fun k => (i,j,k))))).filter (fun (i,j,k) => 0 < i+j+k && i+j+k < 5)

theorem joint_minor_counts : divs221.length = 16 ∧
  (divs221.filter (fun (i,j,k) => i ≥ 2 && i+j+k ≥ 3)).length = 4 ∧
  (divs221.filter (fun (i,j,k) => (i ≥ 1 && i+j+k ≥ 2) || (j ≥ 2 && i+j+k ≥ 3))).length = 11 ∧
  (divs221.filter (fun (i,j,k) => (i ≥ 1 || j ≥ 1) && i+j+k ≥ 2)).length = 13 := by decide

def e (s r : Nat) : Nat := (s-8)^2+2*s*r+r*(r-1)/2-13*r+11
-- Keep positive addends before natural-number subtraction.
def e' (s r : Nat) : Nat := (s-8)^2+2*s*r+r*(r-1)/2+11-13*r

def gauss10 (r : Nat) : Nat := [1,29524,72636421,18326727760,500777836042,1506472167928,500777836042,18326727760,72636421,29524,1][r]!
def ceilGauss (r : Nat) : Nat := [0,10,17,22,25,26,25,22,17,10,0][r]!
theorem gaussian_bounds : ∀ r : Fin 11, gauss10 r.val ≤ 3^(ceilGauss r.val) := by decide
theorem high_absorb_at_eight : ∀ r : Fin 10, 3 ≤ r.val → e' 8 r.val + ceilGauss r.val + 2 ≤ e' 8 10 := by decide

theorem e10 (t : Nat) : e' (t+8) 10 + 10 = (t+8)^2+4*(t+8) := by
  simp [e',Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega

theorem next_square (s l : Nat) (hl : 3 ≤ l) : (s+3)^2 ≤ (s+l)^2 := by
  exact Nat.pow_le_pow_left (by omega) 2

theorem window_threshold (s : Nat) : (s+2)^2+9 = s^2+4*s+13 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega

theorem remainder_fraction : 3^20 + 3^15*3^6 + 3^13*3^12/2 + 3^3 < 3^25 := by decide
theorem large_kernel_fraction : 3 * 3^9 + 1 < 3^21 := by decide

#print axioms polar_constrained
#print axioms polar_ordinary
#print axioms arbitrary_constrained
#print axioms arbitrary_ordinary
#print axioms constant_bound
#print axioms linear_bound
#print axioms small_kernel_quadratic
#print axioms joint_minor_counts
#print axioms gaussian_bounds
#print axioms high_absorb_at_eight
#print axioms e10
#print axioms next_square
#print axioms window_threshold
#print axioms remainder_fraction
#print axioms large_kernel_fraction
end NormalRebase59049_10
