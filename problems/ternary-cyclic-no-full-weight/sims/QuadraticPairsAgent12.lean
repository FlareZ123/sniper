import Std
namespace QuadraticPairsAgent12
set_option maxRecDepth 20000
set_option maxHeartbeats 0

def primeTest (n : Nat) : Bool := n > 1 && (List.range n).all (fun d => d < 2 || n % d != 0)
def powMod (a k n : Nat) : Nat := (List.range k).foldl (fun x _ => x*a % n) 1
def orderTest (n f : Nat) : Bool := powMod 3 f n == 1 && (List.range f).all (fun k => k == 0 || powMod 3 k n != 1)
def residues (n : Nat) : List Nat := ((List.range n).filter (· != 0) |>.map (fun i => i*i % n)).eraseDups
-- A word is encoded by its bitmask of coefficients equal to 2; all other coefficients equal 1.
def coeff (x i : Nat) : Nat := if x.testBit i then 2 else 1
def conv (n : Nat) (q : List Nat) (x k : Nat) : Nat := q.foldl (fun a i => (a + coeff x ((k+n-i)%n))%3) 0
def aug (n x : Nat) : Nat := (List.range n).foldl (fun a i => (a + coeff x i)%3) 0
theorem full_coeff (x i : Nat) : coeff x i = 1 ∨ coeff x i = 2 := by
  unfold coeff
  split <;> simp

theorem all_rows {n x : Nat} {q : List Nat} (h : (List.range n).all (fun k => conv n q x k == 0) = true) : ∀ k < n, conv n q x k = 0 := by
  intro k hk
  have hh := List.all_eq_true.mp h k (List.mem_range.mpr hk)
  exact beq_iff_eq.mp hh

def q109 : List Nat := [1, 4, 9, 16, 25, 36, 49, 64, 81, 100, 12, 35, 60, 87, 7, 38, 71, 106, 34, 73, 5, 48, 93, 31, 80, 22, 75, 21, 78, 28, 89, 43, 108, 66, 26, 97, 61, 27, 104, 74, 46, 20, 105, 83, 63, 45, 29, 15, 3, 102, 94, 88, 84, 82]
def w109 : Nat := 621764689751306386641716178909534
theorem parameters109 : primeTest 109 = true ∧ orderTest 109 27 = true ∧ 109 % 12 = 1 ∧ 4*27 = 109-1 ∧ 27%2=1 := by decide
theorem residues109 : residues 109 = q109 := by decide
theorem aug109 : aug 109 w109 = 0 := by decide
theorem rows109 : (List.range 109).all (fun k => conv 109 q109 w109 k == 0) = true := by decide
theorem annihilates109 : ∀ k < 109, conv 109 (residues 109) w109 k = 0 := by rw [residues109]; exact all_rows rows109
#print axioms parameters109
#print axioms residues109
#print axioms aug109
#print axioms rows109
#print axioms annihilates109

def q181 : List Nat := [1, 4, 9, 16, 25, 36, 49, 64, 81, 100, 121, 144, 169, 15, 44, 75, 108, 143, 180, 38, 79, 122, 167, 33, 82, 133, 5, 60, 117, 176, 56, 119, 3, 70, 139, 29, 102, 177, 73, 152, 52, 135, 39, 126, 34, 125, 37, 132, 48, 147, 67, 170, 94, 20, 129, 59, 172, 106, 42, 161, 101, 43, 168, 114, 62, 12, 145, 99, 55, 13, 154, 116, 80, 46, 14, 165, 137, 111, 87, 65, 45, 27, 11, 178, 166, 156, 148, 142, 138, 136]
def w181 : Nat := 1775982433926876811566024200061337419584847002453633838
theorem parameters181 : primeTest 181 = true ∧ orderTest 181 45 = true ∧ 181 % 12 = 1 ∧ 4*45 = 181-1 ∧ 45%2=1 := by decide
theorem residues181 : residues 181 = q181 := by decide
theorem aug181 : aug 181 w181 = 0 := by decide
theorem rows181 : (List.range 181).all (fun k => conv 181 q181 w181 k == 0) = true := by decide
theorem annihilates181 : ∀ k < 181, conv 181 (residues 181) w181 k = 0 := by rw [residues181]; exact all_rows rows181
#print axioms parameters181
#print axioms residues181
#print axioms aug181
#print axioms rows181
#print axioms annihilates181

def q229 : List Nat := [1, 4, 9, 16, 25, 36, 49, 64, 81, 100, 121, 144, 169, 196, 225, 27, 60, 95, 132, 171, 212, 26, 71, 118, 167, 218, 42, 97, 154, 213, 45, 108, 173, 11, 80, 151, 224, 70, 147, 226, 78, 161, 17, 104, 193, 55, 148, 14, 111, 210, 82, 185, 61, 168, 48, 159, 43, 158, 46, 165, 57, 180, 76, 203, 103, 5, 138, 44, 181, 91, 3, 146, 62, 209, 129, 51, 204, 130, 58, 217, 149, 83, 19, 186, 126, 68, 12, 187, 135, 85, 37, 220, 176, 134, 94, 56, 20, 215, 183, 153, 125, 99, 75, 53, 33, 15, 228, 214, 202, 192, 184, 178, 174, 172]
def w229 : Nat := 841652384486393413291661910524331900114319818077647749158076940024638
theorem parameters229 : primeTest 229 = true ∧ orderTest 229 57 = true ∧ 229 % 12 = 1 ∧ 4*57 = 229-1 ∧ 57%2=1 := by decide
theorem residues229 : residues 229 = q229 := by decide
theorem aug229 : aug 229 w229 = 0 := by decide
theorem rows229 : (List.range 229).all (fun k => conv 229 q229 w229 k == 0) = true := by decide
theorem annihilates229 : ∀ k < 229, conv 229 (residues 229) w229 k = 0 := by rw [residues229]; exact all_rows rows229
#print axioms parameters229
#print axioms residues229
#print axioms aug229
#print axioms rows229
#print axioms annihilates229
#print axioms full_coeff
#print axioms all_rows
end QuadraticPairsAgent12
