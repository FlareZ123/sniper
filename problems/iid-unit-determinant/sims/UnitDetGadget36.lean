import Std

namespace UnitDetGadget36
abbrev Vec3 := Int × Int × Int

def V : Nat → Vec3
  | 0 => (0,1,1)
  | 1 => (-2,0,1)
  | 2 => (-1,-2,1)
  | 3 => (-1,-1,0)
  | 4 => (0,1,0)
  | _ => (0,0,0)

def det (a b c : Vec3) : Int :=
  a.1 * (b.2.1*c.2.2-b.2.2*c.2.1) -
  a.2.1 * (b.1*c.2.2-b.2.2*c.1) +
  a.2.2 * (b.1*c.2.1-b.2.1*c.1)

def edgeMasks : List Nat := [11,25,26,21,22,28]

def tripleMask (i j k : Nat) : Nat := 2^i+2^j+2^k

def isGood (i j k : Nat) : Bool :=
  let d := det (V i) (V j) (V k)
  d == 1 || d == -1

def checkDeterminants : Bool := (List.range 5).all fun i =>
  (List.range 5).all fun j => (List.range 5).all fun k =>
    if i < j ∧ j < k then isGood i j k == edgeMasks.contains (tripleMask i j k)
    else true

theorem exact_unit_triples : checkDeterminants = true := by decide

def chosen (m : Nat) : List Nat :=
  ((List.range 6).filter fun i => m.testBit i).map fun i => edgeMasks[i]!

def member (a i : Nat) : Bool := a.testBit i

def exchange (a b : Nat) (bs : List Nat) : Bool :=
  (List.range 5).all fun i =>
    if member a i && !(member b i) then
      (List.range 5).any fun j =>
        member b j && !(member a j) && bs.contains ((a-2^i)+2^j)
    else true

def exchangeOK (m : Nat) : Bool :=
  let bs := chosen m
  bs.all fun a => bs.all fun b => exchange a b bs

-- The first edge is ABD; if it occurs, every C-containing edge is forbidden.
-- Otherwise all selected edges contain E.  The 64 masks include the empty family.
def classified (m : Nat) : Bool :=
  !m.testBit 0 || (!m.testBit 3 && !m.testBit 4 && !m.testBit 5)

theorem all_basis_exchange_subfamilies :
  (List.range 64).all (fun m => !exchangeOK m || classified m) = true := by decide

theorem maximum_five_edges :
  (List.range 64).all (fun m => !exchangeOK m || (chosen m).length <= 5) = true := by decide

-- Weights (15,15,17,23,30)/100. This exact integer numerator includes all orders.
theorem weighted_probability_numerator :
  6*(15*15*23 + 15*23*30 + 15*23*30 + 15*17*30 + 15*17*30 + 17*23*30) = 317430 := by decide

theorem strictly_better_than_any_matroid : 31743*27 > 8*100000 := by decide

theorem matroid_mass_numerators :
  6*(15*23*30 + 15*23*30 + 15*17*30 + 15*17*30 + 17*23*30) = 286380 ∧
  6*(15*15*23 + 15*23*30 + 15*23*30) = 155250 := by decide

theorem strict_relative_loss : 286380 < 317430 := by decide

#print axioms exact_unit_triples
#print axioms all_basis_exchange_subfamilies
#print axioms maximum_five_edges
#print axioms weighted_probability_numerator
#print axioms strictly_better_than_any_matroid
#print axioms matroid_mass_numerators
#print axioms strict_relative_loss
end UnitDetGadget36
