import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace CommonLine144

-- Literal projected singleton normal form; base-five coordinate encoding.
def labels : List Nat := [1,1,5,5,25,25,31,31,26,26,30,30]
def coord (a j : Nat) : Nat := a / 5^j % 5
def selected (m i : Nat) : Bool := m.testBit i
def binarySum (m : Nat) : Nat := (List.range 12).foldl (fun s i => if selected m i then s ^^^ (i+4) else s) 0
def centered (m j : Nat) : Nat := ((List.range 12).foldl (fun s i => s + (if selected m i then 2 else 3) * coord (labels[i]!) j) 0) % 5
def q (x y z : Nat) : Nat := (4*x^3 + 4*y^3 + 4*z^3 + 3*x*x*y + 3*x*y*y + 3*x*z*z + 3*y*z*z + 4*x*y*z + 3*x + 3*y + 3*z) % 5

def momentOK (m : Nat) : Bool := if binarySum m != 0 then true else q (centered m 0) (centered m 1) (centered m 2) == (if m == 0 then 1 else if m == 4095 then 4 else 0)

theorem literal_projected_moments : (List.range 4096).all momentOK = true := by decide

def M : List (List Nat) := [[2,0,0,2,2,0],[0,2,0,2,0,2],[0,0,2,2,2,2],[4,1,1,1,0,0],[1,4,1,1,0,0],[0,0,4,1,1,1]]
def N : List (List Nat) := [[4,4,0,2,0,2],[4,4,0,0,2,2],[0,0,4,0,0,2],[0,0,1,3,3,3],[4,1,4,0,2,0],[1,4,4,2,0,0]]
def rhs : List Nat := [4,4,2,3,3,3]
def dot (a b : List Nat) : Nat := ((List.zip a b).foldl (fun s p => s+p.1*p.2) 0) % 5
def cols (a : List (List Nat)) : List (List Nat) := (List.range 6).map (fun j => a.map (fun r => r[j]!))
def matmul (a b : List (List Nat)) : List (List Nat) := a.map (fun r => (cols b).map (dot r))
def identity : List (List Nat) := (List.range 6).map (fun i => (List.range 6).map (fun j => if i==j then 1 else 0))
theorem rigid_inverse : matmul N M = identity := by decide
theorem rigid_counts : N.map (fun r => dot r rhs) = [4,4,4,4,4,4] := by decide

theorem six_counts_impossible (a b c d e f : Nat)
    (ha : a % 5 = 4) (hb : b % 5 = 4) (hc : c % 5 = 4)
    (hd : d % 5 = 4) (he : e % 5 = 4) (hf : f % 5 = 4) :
    a+b+c+d+e+f ≠ 13 := by
  have h1 := Nat.mod_le a 5
  have h2 := Nat.mod_le b 5
  have h3 := Nat.mod_le c 5
  have h4 := Nat.mod_le d 5
  have h5 := Nat.mod_le e 5
  have h6 := Nat.mod_le f 5
  omega

theorem affine_matching_budget (m r : Nat) (hr : 0 < r) (hm : r <= m) :
    2*(m+1-r) <= 2*m+1-r ∧ m+1-r <= 2*m+1-r-r := by omega

def weight (m : Nat) : Nat := (List.range 12).countP (fun i => selected m i)
def dualWord (a : Nat) : Nat := (List.range 12).foldl (fun s i => if ((List.range 4).countP (fun j => (a &&& (i+4)).testBit j)) % 2 == 1 then s+2^i else s) 0
def good (m : Nat) : Bool := weight m == 3 && (List.range 15).all (fun a => weight (m ^^^ dualWord (a+1)) > 3)
theorem unique_triples : (List.range 4096).countP good = 28 := by decide

theorem fourier_scale : (2^17 : Nat) % 5 = 2 := by decide

#print axioms literal_projected_moments
#print axioms rigid_inverse
#print axioms rigid_counts
#print axioms six_counts_impossible
#print axioms affine_matching_budget
#print axioms unique_triples
#print axioms fourier_scale
end CommonLine144
