import Std

namespace BeattyPhase118

def a : Array Int := #[47,20,13,28,33,24,41,39,47,28,47,33,40,35,13,43,14,25,14,13,26,13,19,15,38,23,41,38,47,13]
def b : Array Int := #[46,14,14,25,34,21,37,43,46,29,46,36,44,38,14,46,22,26,19,14,31,19,17,18,39,26,40,36,46,14]

def cyc (v : Array Int) (p j : Nat) : Int :=
  ((List.range p).map (fun l => v[j+l*(30/p)]!)).sum

def k (p j : Nat) : Int := if j = 0 then 1 else if j+1 = 30/p then -1 else 0

def rhs (e p j : Nat) : Int := 2*(p:Int)*(j:Int) + 30*((p:Int)-1) + (e:Int)*(p:Int) + 60*k p j

theorem endpoint0_bounds : (List.range 30).all (fun j => decide (13 ≤ a[j]! ∧ a[j]! ≤ 47)) = true := by decide
theorem endpoint1_bounds : (List.range 30).all (fun j => decide (14 ≤ b[j]! ∧ b[j]! ≤ 46)) = true := by decide
theorem endpoint0_cycles : ([2,3,5] : List Nat).all (fun p => (List.range (30/p)).all (fun j => decide (cyc a p j = rhs 0 p j))) = true := by decide
theorem endpoint1_cycles : ([2,3,5] : List Nat).all (fun p => (List.range (30/p)).all (fun j => decide (cyc b p j = rhs 1 p j))) = true := by decide

def cap : Array Int := #[2,4,6,8,10,12,14,16,16,14,12,10,8,6,4]
def cut (I J : List Nat) : Int := ((List.range 15).filter (fun j => I.contains (j%5) != J.contains (j%3))).map (fun j => cap[j]!) |>.sum

theorem six_cuts : cut [1,3] [0,2] = 56 ∧ cut [0] [2] = 50 ∧ cut [0,1,3] [1,2] = 60 ∧ cut [0,1,3] [2] = 56 ∧ cut [0] [1] = 50 ∧ cut [1,3] [0] = 60 := by decide

theorem interp_bounds (u x y : Rat) (hu : 0 ≤ u) (hv : u ≤ 1) (hx : 13 ≤ x) (hX : x ≤ 47) (hy : 14 ≤ y) (hY : y ≤ 46) :
  13 + u ≤ (1-u)*x+u*y ∧ (1-u)*x+u*y ≤ 47-u := by
  have h0 : 0 ≤ 1-u := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hx h0
  have h2 := Rat.mul_le_mul_of_nonneg_left hy hu
  have h3 := Rat.mul_le_mul_of_nonneg_left hX h0
  have h4 := Rat.mul_le_mul_of_nonneg_left hY hu
  constructor <;> grind

#print axioms endpoint0_bounds
#print axioms endpoint1_bounds
#print axioms endpoint0_cycles
#print axioms endpoint1_cycles
#print axioms six_cuts
#print axioms interp_bounds
end BeattyPhase118
