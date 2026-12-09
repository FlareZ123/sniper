import Std

/- Exact integer load certificate for the 18-coordinate six-local construction.
The real argument connecting these finite loads to strict annihilation is in
five-six-local-improvements-agent22.md. No sorry or native_decide. -/
namespace SixLocal18Agent22
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev Row := Nat × List (Nat × Int) × Int
def ix : List Nat := List.range 18
def mask (i : Nat) : Nat :=
  if i < 3 then 1 else if i < 7 then 2 else
  if i < 11 then 4 else if i < 15 then 8 else
  if i == 15 then 6 else if i == 16 then 13 else 11
def mom (i j : Nat) : Int :=
  ((List.range 4).filter (fun a => (mask i).testBit a && (mask j).testBit a)).length

def base : List Row := [
 (0, [(0,-21),(1,35),(2,35),(11,-70),(15,-70),(16,10)],190800000),
 (11, [(11,-3),(0,-5),(12,3),(13,3),(14,3),(15,-6)],22540000000),
 (3, [(3,-11),(4,9),(5,9),(6,9),(15,4),(16,-20)],2160900000),
 (7, [(7,-11),(8,9),(9,9),(10,9),(15,4),(17,-20)],2028600000),
 (0, [(3,100000),(7,100000),(15,-100000),(0,-1)],11301759),
 (3, [(0,100000),(7,100000),(11,100000),(16,-100000),(3,-1)],7135839),
 (7, [(0,100000),(3,100000),(11,100000),(17,-100000),(7,-1)],8113959)]
def D0 : Int := 17640000000
def D : Int := 211680000000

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

def project (v : List Int) : List Int := (List.range 4).map (fun a =>
  ((ix.filter (fun i => (mask i).testBit a)).map (fun j => v.getD j 0)).sum)

def rot (r i : Nat) : Nat :=
  if i < 3 then (i+r)%3 else if i < 7 then 3+(i-3+r)%4 else
  if i < 11 then 7+(i-7+r)%4 else if i < 15 then 11+(i-11+r)%4 else i

def rows : List Row := (List.range 12).flatMap (fun n =>
  base.map (fun r => (rot n r.1, r.2.1.map (fun a => (rot n a.1,a.2)),r.2.2)))

theorem base_local_positive : base.all (fun r =>
  r.1 < 18 && r.2.1.length <= 6 && r.2.2 > 0 &&
  r.2.1.all (fun a => a.1 < 18) && (r.2.1.map Prod.fst).contains r.1) = true := by decide

theorem row_count : rows.length = 84 := by decide

theorem rotated_local_positive : rows.all (fun r =>
  r.1 < 18 && r.2.1.length <= 6 && r.2.2 > 0 &&
  r.2.1.all (fun a => a.1 < 18) && (r.2.1.map Prod.fst).contains r.1) = true := by decide

theorem pre_transfer_project : project (lvec mom (base.take 4)) =
  [-22548000000,-21974400000,-104889600000,-10888000000] := by decide

theorem mixed_loads : (lvec mom (base.take 4)).drop 15 =
  [-4520880000000,-2854512000000,-3245760000000] := by decide

theorem post_transfer_project : project (lvec mom base) =
  [-22208947230,-21760324830,-104646181230,-10888000000] := by decide

theorem mixed_after_transfer : (lvec mom base).drop 15 =
  [-176400000,-176400000,-176400000] := by decide

theorem averaged_loads : lvec mom rows = [
  -87424588920,-87424588920,-87424588920,
  -64222574490,-64222574490,-64222574490,-64222574490,
  -312880143690,-312880143690,-312880143690,-312880143690,
  -31605600000,-31605600000,-31605600000,-31605600000,
  -2116800000,-2116800000,-2116800000] := by decide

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
end SixLocal18Agent22
