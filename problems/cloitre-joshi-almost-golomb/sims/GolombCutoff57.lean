import Std
import Lean
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000
namespace GolombCutoff57

-- Exact integer-power checks; the real-power monotonicity bridge is in the review.
def pless (an ad en ed bn bd : Nat) : Bool :=
  decide (an^en * bd^ed < ad^en * bn^ed)

theorem phi_q : pless 16181 10000 6181 10000 27 20 = true := by decide +kernel
theorem lower_q : pless 700 809 309 500 25 27 = true := by decide +kernel
theorem base128 : pless 1 128 309 500 1 20 = true := by decide +kernel
theorem x_const : pless 64724 10000 6181 10000 16 5 = true := by decide +kernel
theorem r_q : pless 1 1000 309 500 1 70 = true := by decide +kernel
theorem r_1q : pless 1 1000 3819 10000 1 13 = true := by decide +kernel
theorem m_const : pless 999 1 6181 10000 1001 14 = true := by decide +kernel
theorem tail_gap : pless 1 1000 118 500 6 29 = true := by decide +kernel
theorem t_lo : pless 3 5 309 500 3 4 = true := by decide +kernel
theorem t_hi : pless 47 10 6181 10000 8 3 = true := by decide +kernel

-- The power induction base is computed directly from the defining Golomb recurrence.
def golomb : Nat → Array Nat
  | 0 => #[0,1,2]
  | n+1 => let g := golomb n; let j := g.size; g.push (1+g[j-g[g[j-1]!]!]!)

def checkBase (n : Nat) : Bool :=
  let g := (golomb 126)[n]!
  decide (n^6181 ≤ g^10000 ∧ (5*g)^500 ≤ 7^500 * n^309)
theorem small0 : (List.range 8).all (fun j => checkBase (1+j)) = true := by decide +kernel
theorem small1 : (List.range 8).all (fun j => checkBase (9+j)) = true := by decide +kernel
theorem small2 : (List.range 8).all (fun j => checkBase (17+j)) = true := by decide +kernel
theorem small3 : (List.range 8).all (fun j => checkBase (25+j)) = true := by decide +kernel
theorem small4 : (List.range 8).all (fun j => checkBase (33+j)) = true := by decide +kernel
theorem small5 : (List.range 8).all (fun j => checkBase (41+j)) = true := by decide +kernel
theorem small6 : (List.range 8).all (fun j => checkBase (49+j)) = true := by decide +kernel
theorem small7 : (List.range 8).all (fun j => checkBase (57+j)) = true := by decide +kernel
theorem small8 : (List.range 8).all (fun j => checkBase (65+j)) = true := by decide +kernel
theorem small9 : (List.range 8).all (fun j => checkBase (73+j)) = true := by decide +kernel
theorem small10 : (List.range 8).all (fun j => checkBase (81+j)) = true := by decide +kernel
theorem small11 : (List.range 8).all (fun j => checkBase (89+j)) = true := by decide +kernel
theorem small12 : (List.range 8).all (fun j => checkBase (97+j)) = true := by decide +kernel
theorem small13 : (List.range 8).all (fun j => checkBase (105+j)) = true := by decide +kernel
theorem small14 : (List.range 8).all (fun j => checkBase (113+j)) = true := by decide +kernel
theorem small15 : (List.range 8).all (fun j => checkBase (121+j)) = true := by decide +kernel
#print axioms phi_q
#print axioms lower_q
#print axioms base128
#print axioms x_const
#print axioms r_q
#print axioms r_1q
#print axioms m_const
#print axioms tail_gap
#print axioms t_lo
#print axioms t_hi
#print axioms small0
#print axioms small1
#print axioms small2
#print axioms small3
#print axioms small4
#print axioms small5
#print axioms small6
#print axioms small7
#print axioms small8
#print axioms small9
#print axioms small10
#print axioms small11
#print axioms small12
#print axioms small13
#print axioms small14
#print axioms small15
end GolombCutoff57
