import Std
import Std.Tactic

namespace WeightedDependentThree13

-- Critical residue budgets; these are integer because s' can be negative.
theorem critical_v_two_impossible (D s' : Int) (hs : s' <= 7)
    (hl : 24 - s' <= D) (hu : D <= 13) : False := by omega

theorem critical_v_zero_residue (D s z h : Int)
    (hl : 8 - (s-z-h) <= D) (hu : D <= 3) : 5 + z + h <= s := by omega

theorem critical_v_one_residue (D s z h : Int)
    (hl : 16 - (s-z-h) <= D) (hu : D <= 9) : 7 + z + h <= s := by omega

theorem surplus_free_budget (D s z h b : Int)
    (hl : 8*(1+z-b)-s+h+b <= D)
    (hu : D <= 3+6*(z-b)) : 5+h+2*z-b <= s := by omega

theorem two_surplus_free (s h b : Int) (hs : s <= 7) (hh : 0 <= h)
    (hb : b <= 2) (hbgt : 5+h+4-b <= s) : b = 2 := by omega

theorem transposition_free (s b : Int) (hs : s <= 7) (hb : b <= 1)
    (hbudget : 5+1+2-b <= s) : b = 1 := by omega

theorem exceptional_free_equalities (D DX s : Int)
    (hs : s <= 7) (hl : 16-s <= D) (hu : D <= DX+6)
    (hq : DX <= 3) : s = 7 ∧ D = 9 ∧ DX = 3 := by omega

-- A parity table on the eight dual vectors is encoded by a byte.
def moment (mask : Nat) : Nat :=
  (List.range 8).foldl (fun a x => if mask.testBit x then a ^^^ x else a) 0

def count (mask : Nat) : Nat :=
  ((List.range 8).filter (fun x => mask.testBit x)).length

def pairMoment (mask : Nat) : Nat :=
  (List.range 8).foldl (fun a x =>
    (List.range 8).foldl (fun b y =>
      if x < y && mask.testBit x && mask.testBit y then b ^^^ (x ^^^ y) else b) a) 0

-- The unordered-pair sum equals (sum m + 1) times the ordinary moment.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem unordered_pair_moment :
  (List.range 256).all (fun mask =>
    pairMoment mask == (if count mask % 2 == 0 then moment mask else 0)) = true := by decide

-- Valuation gate for a full-rank lift with a nonzero intersection with F.
theorem noncomplement_lift_budget (b : Nat) (hb : 1 <= b) (hb' : b <= 3) :
    b*(3-b) + b*(b-1)/2 >= 2 := by
  have h : b = 1 ∨ b = 2 ∨ b = 3 := by omega
  rcases h with rfl | rfl | rfl <;> decide

#print axioms critical_v_two_impossible
#print axioms critical_v_zero_residue
#print axioms critical_v_one_residue
#print axioms surplus_free_budget
#print axioms two_surplus_free
#print axioms transposition_free
#print axioms exceptional_free_equalities
#print axioms unordered_pair_moment
#print axioms noncomplement_lift_budget
end WeightedDependentThree13
