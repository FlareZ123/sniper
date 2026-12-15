import Std

/-! Independent integer jet certificate for Scherbak's truncated-binomial witness.
No external libraries or native evaluation. At x=-1/3, the row r is scaled
by 3^(d-r). The determinant with rows 0,1,2,4 is the derivative of the
four-column Wronskian (the other differentiated terms have duplicate rows).
The analytic correspondence between these integer jets and the original
Schubert problem is explained in the independent review. -/
namespace ScherbakJet35

set_option warningAsError true
set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- Pascal recursion, with no external coefficient table.
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => choose n k + choose n (k+1)

def falling (j r : Nat) : Nat :=
  (List.range r).foldl (fun a i => a * (j-i)) 1

-- J(d,m,r) = 3^(d-r) P_(m;d)^(r)(-1/3), for 0 <= r <= d.
def jet (d m r : Nat) : Int :=
  (List.range (m+1)).foldl (fun acc j =>
    if r ≤ j then
      acc + (Int.ofNat (choose d j * falling j r * 3^(d-j))) * (-1 : Int)^(j-r)
    else acc) 0

-- Laplace expansion in the first row. All tested matrices are square.
def detAux : Nat → List (List Int) → Int
  | 0, _ => 1
  | _ + 1, [] => 1
  | n + 1, row :: rest => (List.range row.length).foldl (fun acc i =>
      acc + (-1 : Int)^i * row[i]! * detAux n (rest.map fun r => r.take i ++ r.drop (i+1))) 0

def det (rows : List (List Int)) : Int := detAux rows.length rows

def minor (d : Nat) (degrees rows : List Nat) : Int :=
  det (rows.map fun r => degrees.map fun m => jet d m r)

-- Root in each adjacent intermediate Wronskian.
theorem common_root_w3_w4 :
    minor 9 [1,2,3] [0,1,2] = 0 ∧
    minor 9 [1,2,3,5] [0,1,2,3] = 0 := by decide

-- Double root in W4, independently of W3.
theorem w4_derivative_zero : minor 9 [1,2,3,5] [0,1,2,4] = 0 := by decide

-- The full plane has no singularity at the point.
theorem regular_full_plane : minor 9 [1,2,3,5,9] [0,1,2,3,4] ≠ 0 := by decide

-- Independent exact value tests using only the normalized jets.
#eval minor 9 [1,2,3,5,9] [0,1,2,3,4]
#eval minor 9 [1,2,3] [0,1,3]

#print axioms common_root_w3_w4
#print axioms w4_derivative_zero
#print axioms regular_full_plane
end ScherbakJet35
