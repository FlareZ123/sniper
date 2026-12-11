import Std
import Std.Tactic

namespace ExceptionalUniformFour13

theorem critical_surplus_budget (D s H h z b : Int)
    (hl : 16*(1+z-b)-s+H+b <= D)
    (hu : D <= 4+h+14*(z-b)) : 12+(H-h)+2*z-b <= s := by omega

theorem exceptional_free_equalities (D DA s H h : Int)
    (hs : s <= 14) (he : H = h)
    (hl : 32-s+H <= D) (hu : D <= DA+14)
    (ha : DA <= 4+h) : s=14 ∧ DA=4+h ∧ D=18+h := by omega

theorem two_surplus_free (s H h b : Int) (hs : s <= 14) (hh : h <= H)
    (hb : b <= 2) (hg : 12+(H-h)+4-b <= s) : b=2 ∧ H=h := by omega

theorem extra_permutation_free (s H h b : Int) (hs : s <= 14) (hh : h < H)
    (hb : b <= 1) (hg : 12+(H-h)+2-b <= s) : b=1 ∧ H=h+1 ∧ s=14 := by omega

theorem small_residue_permutation_excluded (D h w : Int)
    (hlo : 4 <= D-h) (hhi : D-h <= w+h) (hwh : w+h <= 3) : False := by omega

theorem noncomplement_lifts (b : Nat) (hb : 1 <= b) (hb' : b <= 4) :
    b*(4-b)+b*(b-1)/2 >= 3 := by
  have h : b=1 ∨ b=2 ∨ b=3 ∨ b=4 := by omega
  rcases h with rfl | rfl | rfl | rfl <;> decide

def wt (x : Nat) : Nat := ((List.range 6).filter (fun i => x.testBit i)).length

def triangleSum : Nat := ((List.range 32).filter (fun x => wt x == 3)).foldl (fun a b => a ^^^ b) 0

theorem all_triangle_relation_vectors_sum_zero : triangleSum = 0 := by decide

def relationPairs : List (Nat × Nat) := (List.range 64).flatMap (fun a =>
  if wt a == 3 then ((List.range 64).filter (fun b => wt b == 4 && wt (a ^^^ b) == 5)).map (fun b => (a,b)) else [])

def plucker (a b i j : Nat) : Bool := (a.testBit i && b.testBit j) != (a.testBit j && b.testBit i)
def coeffCount (i j : Nat) : Nat := (relationPairs.filter (fun p => plucker p.1 p.2 i j)).length

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem weight_345_plane_count : relationPairs.length = 60 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem all_plucker_coordinates_even : (List.range 6).all (fun i =>
    (List.range 6).all (fun j => if i < j then coeffCount i j == 44 else true)) = true := by decide

theorem unique_witness_coefficient_valuation :
    ([504,1896,17640,32472] : List Nat).all (fun n => n % 16 == 8) = true := by decide

theorem first_saving_rank : (16*6+15 : Nat)=111 ∧ (16*7 : Nat)=112 := by decide

#print axioms critical_surplus_budget
#print axioms exceptional_free_equalities
#print axioms two_surplus_free
#print axioms extra_permutation_free
#print axioms small_residue_permutation_excluded
#print axioms noncomplement_lifts
#print axioms all_triangle_relation_vectors_sum_zero
#print axioms weight_345_plane_count
#print axioms all_plucker_coordinates_even
#print axioms unique_witness_coefficient_valuation
#print axioms first_saving_rank
end ExceptionalUniformFour13
