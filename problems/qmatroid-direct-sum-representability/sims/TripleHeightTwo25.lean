import Std
namespace TripleHeightTwo25
def step (a : Nat) : Nat :=
  let x := a * 2
  if x < 64 then x else Nat.xor x 67
def mulAux : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, a, b => Nat.xor (if b % 2 = 1 then a else 0) (mulAux n (step a) (b / 2))
def mul (a b : Nat) : Nat := mulAux 6 a b
def elems : List Nat := (List.range 64).drop 2
def reps : List Nat := [2,4,6,8,10,12,14,16,18,20,58]
def plane (a : Nat) : List Nat := [0,1,a,Nat.xor a 1]
def space (a b : Nat) : List Nat := [0,1,a,Nat.xor a 1,b,Nat.xor b 1,Nat.xor a b,Nat.xor (Nat.xor a b) 1]
def fits (r : Nat) (W : List Nat) : Bool :=
  W.any (fun w => w != 0 && W.contains (mul r w))
def witnesses : List (Nat × Nat) := [(2,12),(2,24),(2,52),(4,18),(4,40),(2,20),(2,56),(2,16),(4,24)]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem nonzero_inverses : ((List.range 64).drop 1).all (fun a => ((List.range 64).drop 1).any (fun b => mul a b == 1)) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem orbit_cover : elems.all (fun r => reps.any (fun a => fits r (plane a))) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witnesses_dim_three : witnesses.all (fun (a,b) => (space a b).eraseDups.length == 8) = true := by decide
def masks : List (List Nat) := witnesses.map (fun (a,b) => reps.filter (fun r => fits r (space a b)))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_triples_covered : reps.all (fun a => reps.all (fun b => reps.all (fun c => masks.any (fun W => W.contains a && W.contains b && W.contains c)))) = true := by decide
#print axioms nonzero_inverses
#print axioms orbit_cover
#print axioms witnesses_dim_three
#print axioms all_triples_covered
end TripleHeightTwo25
