import Std

/- Exact integer load certificate for the 21-coordinate five-local construction.
The real argument connecting these finite loads to strict annihilation is in
five-six-local-improvements-agent22.md. No sorry or native_decide. -/
namespace FiveLocal21Agent22
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev Row := Nat × List (Nat × Int) × Int
def ix : List Nat := List.range 21
def mask (i : Nat) : Nat :=
  if i < 15 then 2^(i/3) else if i < 19 then 31-2^(i-14) else
  if i == 19 then 6 else 24
def mom (i j : Nat) : Int :=
  ((List.range 5).filter (fun a => (mask i).testBit a && (mask j).testBit a)).length

def base : List Row := [
 (0, [(0,-1),(1,2),(2,2),(19,-3),(20,-3)],40000000),
 (3, [(3,-20),(4,28),(5,28),(15,-51),(19,12)],156250),
 (6, [(6,-20),(7,28),(8,28),(16,-51),(19,12)],156250),
 (9, [(9,-20),(10,28),(11,28),(17,-51),(20,12)],156250),
 (12, [(12,-20),(13,28),(14,28),(18,-51),(20,12)],156250),
 (3, [(20,100000),(0,100000),(6,100000),(15,-100000),(3,-1)],3816),
 (6, [(20,100000),(0,100000),(3,100000),(16,-100000),(6,-1)],3816),
 (9, [(19,100000),(0,100000),(12,100000),(17,-100000),(9,-1)],3816),
 (12, [(19,100000),(0,100000),(9,100000),(18,-100000),(12,-1)],3816),
 (0, [(3,100000),(6,100000),(19,-100000),(0,-1)],8523),
 (0, [(9,100000),(12,100000),(20,-100000),(0,-1)],8523)]
def D0 : Int := 360000000
def D : Int := 1080000000

def coefficient (r : Row) (i : Nat) : Int :=
  ((r.2.1.filter (fun x => x.1 == i)).map Prod.snd).sum

def rowLoad (M : Nat → Nat → Int) (r : Row) (j : Nat) : Int :=
  let c := r.1
  let u := coefficient r j
  let dot := (r.2.1.map (fun x => x.2 * M c x.1)).sum
  let norm := (r.2.1.map (fun x =>
      (r.2.1.map (fun y => x.2 * y.2 * M x.1 y.1)).sum)).sum
  r.2.2 * if c == j then 2*norm + 20*u*dot + 8*u*u*M c c
          else 4*u*dot+8*u*u*M c j

def lvec (M : Nat → Nat → Int) (rs : List Row) : List Int :=
  ix.map (fun j => (rs.map (fun r => rowLoad M r j)).sum)

def project (v : List Int) : List Int := (List.range 5).map (fun a =>
  ((ix.filter (fun i => (mask i).testBit a)).map (fun j => v.getD j 0)).sum)

def rot (r i : Nat) : Nat := if i < 15 then 3*(i/3)+(i%3+r)%3 else i

def rows : List Row := (List.range 3).flatMap (fun n =>
  base.map (fun r => (rot n r.1, r.2.1.map (fun a => (rot n a.1,a.2)),r.2.2)))

theorem base_local_positive : base.all (fun r =>
  r.1 < 21 && r.2.1.length <= 5 && r.2.2 > 0 &&
  r.2.1.all (fun a => a.1 < 21) && (r.2.1.map Prod.fst).contains r.1) = true := by decide

theorem row_count : rows.length = 33 := by decide

theorem rotated_local_positive : rows.all (fun r =>
  r.1 < 21 && r.2.1.length <= 5 && r.2.2 > 0 &&
  r.2.1.all (fun a => a.1 < 21) && (r.2.1.map Prod.fst).contains r.1) = true := by decide

theorem pre_transfer_project : project (lvec mom (base.take 5)) =
  [-120000000,-176250000,-176250000,-176250000,-176250000] := by decide

theorem mixed_loads : (lvec mom (base.take 5)).drop 15 =
  [-1530000000,-1530000000,-1530000000,-1530000000,-360000000,-360000000] := by decide

theorem post_transfer_project : project (lvec mom base) =
  [-119488620,-176135520,-176135520,-176135520,-176135520] := by decide

theorem mixed_after_transfer : (lvec mom base).drop 15 =
  [-3600000,-3600000,-3600000,-3600000,-3600000,-3600000] := by decide

theorem averaged_loads : lvec mom rows = [
  -105088620,-105088620,-105088620,
  -161735520,-161735520,-161735520,-161735520,-161735520,-161735520,
  -161735520,-161735520,-161735520,-161735520,-161735520,-161735520,
  -10800000,-10800000,-10800000,-10800000,-10800000,-10800000] := by decide

def E : Int := 1000000000000
def gmom (i j : Nat) : Int := E * mom i j + if i == j then 3 else 1

def radialLoad (j : Nat) : Int :=
  6 * (ix.map (fun i => (ix.map (fun b => gmom i b)).sum)).sum +
  24 * (ix.map (fun i => gmom j i)).sum

def perturbedLoad (j : Nat) : Int :=
  E * (rows.map (fun r => rowLoad gmom r j)).sum + D * radialLoad j

theorem perturbed_strict_load : ix.all (fun i => 200*perturbedLoad i < -(D*E*E)) = true := by decide

def coeffPair (i j : Nat) : Int := E * (rows.map (fun r =>
  if r.1 == i then 2*r.2.2*coefficient r i*coefficient r j
  else if r.1 == j then r.2.2*(coefficient r i)^2 else 0)).sum + 3*D

theorem pair_coeff_nonzero : ix.all (fun i => ix.all (fun j =>
  i == j || coeffPair i j != 0)) = true := by decide

#print axioms base_local_positive
#print axioms row_count
#print axioms rotated_local_positive
#print axioms pre_transfer_project
#print axioms mixed_loads
#print axioms post_transfer_project
#print axioms mixed_after_transfer
#print axioms averaged_loads
#print axioms perturbed_strict_load
#print axioms pair_coeff_nonzero
end FiveLocal21Agent22
