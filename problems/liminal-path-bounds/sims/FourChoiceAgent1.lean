import Std

namespace FourChoiceAgent1

/-- Positions use 0-based indexing. -/
def dist (x y : Nat) : Nat := max x y - min x y

def revealed (mask x : Nat) : Bool := mask.testBit x

def interiorBoundary (mask x : Nat) : Bool :=
  decide (0 < x ∧ x < 4) && revealed mask x &&
    ((!(revealed mask (x-1))) || (!(revealed mask (x+1))))

def hasInterior (mask : Nat) : Bool :=
  (List.range 5).any (fun x => decide (0 < x ∧ x < 4) && revealed mask x)

/-- Every proper reveal set containing an interior vertex has an interior
    revealed vertex adjacent to an unrevealed vertex. -/
theorem interior_boundary_certificate :
    ((List.range 31).all (fun mask =>
      !hasInterior mask || (List.range 5).any (interiorBoundary mask))) = true := by decide

/-- The remaining positions after age many spreads in a single block. -/
def remaining (l x age : Nat) : List Nat :=
  (List.range l).filter (fun y => decide (age < dist x y))

def targets (l x age : Nat) : List Nat := remaining l x (age+1)

def covers (l x age j : Nat) : Nat :=
  ((targets l x age).filter (fun y => decide (dist j y ≤ 1))).length

def goodCount (l x age need : Nat) : Nat :=
  ((remaining l x age).filter (fun j => decide (need ≤ covers l x age j))).length

def checkGeometry (l x : Nat) : Bool :=
  let w0 := (remaining l x 3).length
  let w1 := (remaining l x 2).length
  let w2 := (remaining l x 1).length
  let t1 := (targets l x 2).length
  let t2 := (targets l x 1).length
  decide (w0 ≤ 1 ∧ w1 ≤ 2 ∧ w2 ≤ 3 ∧
          (targets l x 3).length = 0 ∧ t1 ≤ 1 ∧ t2 ≤ 2 ∧
          (w0 = 1 → l = 5 ∧ (x = 0 ∨ x = 4)) ∧
          (w1 = 2 → l = 5 ∧ (x = 0 ∨ x = 4)) ∧
          (t1 = 1 → w1 = 2 ∧ goodCount l x 2 1 = 2 ∧ l = 5 ∧ (x = 0 ∨ x = 4)) ∧
          (t2 = 1 → 2 ≤ goodCount l x 1 1) ∧
          (t2 = 2 → w2 = 3 ∧ goodCount l x 1 1 = 3 ∧ goodCount l x 1 2 = 2 ∧
            l = 5 ∧ (x = 0 ∨ x = 4)))

theorem geometry_certificate :
    ((List.range 6).all (fun l => (List.range l).all (checkGeometry l))) = true := by decide

/-- A source in a block of length ≤5 has at most max(4-age,0)
    unburned positions after age spreads. -/
theorem age_bound_certificate :
    ((List.range 6).all (fun l => (List.range l).all (fun x =>
      (List.range 5).all (fun age =>
        decide ((remaining l x age).length ≤ 4-age))))) = true := by decide

/-- At the round following the last expensive activation, only the previous
    two activation times can have fresh vertices remaining; capacities 2,1. -/
theorem old_capacity (a b : Nat) (ha : a ≤ 2) (hb : b ≤ 1) : a+b ≤ 3 := by omega

theorem first_stall_impossible (i t old newer : Nat) (hit : i < t)
    (hold : old ≤ 4*i+3) (hnew : newer ≤ 4*(t-1-i)) :
    old+newer < 4*t := by omega

/-- Equality in the final count forces each of the last two cheap blocks to
    attain capacity four (other cheap blocks are bounded in aggregate). -/
theorem terminal_equality (i m old other a b : Nat) (hi : i+3 ≤ m)
    (hold : old ≤ 4*i+3) (hother : other ≤ 4*(m-3-i))
    (ha : a ≤ 4) (hb : b ≤ 4)
    (hs : old+other+a+b+1 = 4*m) : a=4 ∧ b=4 := by omega

theorem saturated_cheap_no_fresh (r f u : Nat) (hr : r = 4)
    (hf : 1 ≤ f) (h : r+f+u = 5) : u=0 := by omega

theorem two_targets_menu (w0 w1 w2 g1 g2 : Nat)
    (hw0 : w0 ≤ 1) (hw1 : w1 ≤ 2) (hw2 : w2 ≤ 3)
    (hg1 : 2 ≤ g1) (hg2 : 2 ≤ g2) : w0+w1+w2-(g1+g2) < 4 := by omega

theorem two_last_targets_menu (w0 w1 w2 g : Nat)
    (hw0 : w0 ≤ 1) (hw1 : w1 ≤ 2) (hw2 : w2 = 3) (hg : g = 3) :
    w0+w1+w2-g < 4 := by omega

theorem exceptional_menu_geometry (w0 w1 w2 good : Nat)
    (hw0 : w0 ≤ 1) (hw1 : w1 ≤ 2) (hw2 : w2 = 3) (hg : good = 2)
    (hbad : 4 ≤ w0+w1+w2-good) : w0=1 ∧ w1=2 := by omega

#print axioms interior_boundary_certificate
#print axioms geometry_certificate
#print axioms age_bound_certificate
#print axioms old_capacity
#print axioms first_stall_impossible
#print axioms terminal_equality
#print axioms saturated_cheap_no_fresh
#print axioms two_targets_menu
#print axioms two_last_targets_menu
#print axioms exceptional_menu_geometry

end FourChoiceAgent1
