import Std

namespace OrderedCyclesAgent60

def residues : List Nat := [1,2,3,4,6,8,9,12,13,16,18]
def vs := List.range 23
def arc (i j : Nat) : Bool := residues.contains ((j + 23 - i) % 23)
def cyc (i j k : Nat) : Bool := arc i j && arc j k && arc k i
def completions : List Nat := vs.filter (fun z => cyc 0 1 z)
def commonOut (z : Nat) : List Nat := vs.filter (fun v => arc 0 v && arc 1 v && arc z v)
def transitiveList : List Nat → Bool
  | [] => true
  | x :: xs => xs.all (arc x) && transitiveList xs

theorem residue_tournament : vs.all (fun i => vs.all (fun j =>
    if i == j then !arc i j else arc i j != arc j i)) = true := by decide

theorem normalize_triangle_completions : completions = [5,7,10,14,17,19] := by decide

theorem common_out_lists : completions.map commonOut =
    [[9,13],[2,9,13],[3,13],[3,4,9],[2,3],[2,4,9]] := by decide

theorem common_out_transitive_orders :
    ([[9,13],[9,13,2],[13,3],[3,9,4],[2,3],[9,2,4]] : List (List Nat)).all transitiveList = true := by decide

theorem cyclic_witness : cyc 2 3 9 = true := by decide

theorem witness_padding : ([2,3,9] : List Nat).all (fun v =>
    arc 0 v && arc 1 v && arc v 4) = true := by decide

theorem padding_edges : arc 0 1 && arc 0 4 && arc 1 4 = true := by decide

theorem residue_multiplicative : residues.all (fun a => residues.all (fun b =>
    residues.contains ((a*b)%23))) = true := by decide

theorem residue_inverse : residues.all (fun a => residues.any (fun b =>
    (a*b)%23 == 1)) = true := by decide

end OrderedCyclesAgent60
#print axioms OrderedCyclesAgent60.residue_tournament
#print axioms OrderedCyclesAgent60.normalize_triangle_completions
#print axioms OrderedCyclesAgent60.common_out_lists
#print axioms OrderedCyclesAgent60.common_out_transitive_orders
#print axioms OrderedCyclesAgent60.cyclic_witness
#print axioms OrderedCyclesAgent60.witness_padding
#print axioms OrderedCyclesAgent60.padding_edges
#print axioms OrderedCyclesAgent60.residue_multiplicative
#print axioms OrderedCyclesAgent60.residue_inverse
