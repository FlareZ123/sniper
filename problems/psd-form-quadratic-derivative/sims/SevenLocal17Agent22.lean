import Std

/- Exact integer certificate for the seven-local, 17-coordinate SOS witness.
   No floating point, native_decide, or sorry. The real cone and compactness
   arguments and the correspondence of rowLoad to pure differentiation are
   in the accompanying manuscript. All polynomial and moment denominators
   are cleared explicitly. -/
namespace SevenLocal17Agent22

set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Row := Nat × List (Nat × Int) × Int

def ix : List Nat := List.range 17

def mask (i : Nat) : Nat :=
  if i < 3 then 1 else if i < 6 then 2 else
  if i < 11 then 4 else if i < 16 then 8 else 3

def mom (i j : Nat) : Int :=
  ((List.range 4).filter (fun a => (mask i).testBit a && (mask j).testBit a)).length

def E : Int := 1000000000000

def gmom (i j : Nat) : Int := E * mom i j + if i == j then 3 else 1

def coefficient (r : Row) (i : Nat) : Int :=
  ((r.2.1.filter (fun x => x.1 == i)).map Prod.snd).sum

-- Scale all five base rows by 19,600,000. The first two linear forms
-- have denominator 7, the next two 20, and the transfer denominator 1000.
def base : List Row := [
 (0, [(0,-3),(1,4),(2,4),(3,-9),(6,-7),(11,-7),(16,2)],400000),
 (3, [(3,-3),(4,4),(5,4),(0,-9),(6,-7),(11,-7),(16,2)],400000),
 (6, [(6,-12),(7,8),(8,8),(9,8),(10,8),(11,-20),(16,-15)],78400),
 (11,[(11,-12),(12,8),(13,8),(14,8),(15,8),(6,-20),(16,-15)],78400),
 (6, [(0,1000),(3,1000),(16,-1000),(6,-1)],29391)]

def rot (r i : Nat) : Nat :=
  if i < 3 then (i+r)%3 else if i < 6 then 3+(i-3+r)%3 else
  if i < 11 then 6+(i-6+r)%5 else if i < 16 then 11+(i-11+r)%5 else 16

def rows : List Row := (List.range 15).flatMap (fun n =>
  base.map (fun r => (rot n r.1, r.2.1.map (fun a => (rot n a.1,a.2)),r.2.2)))

def D : Int := 294000000

-- Literal center formula for a square t_c L², derived by two derivatives.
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

theorem base_local_positive : base.all (fun r =>
  r.1 < 17 && r.2.1.length <= 7 && r.2.2 > 0 &&
  r.2.1.all (fun a => a.1 < 17)) = true := by decide

theorem row_count : rows.length = 75 := by decide

theorem rotated_local_positive : rows.all (fun r =>
  r.1 < 17 && r.2.1.length <= 7 && r.2.2 > 0 &&
  r.2.1.all (fun a => a.1 < 17) &&
  (r.2.1.map Prod.fst).contains r.1) = true := by decide

-- Four base squares, before signed transfer, in units of 19,600,000.
theorem pre_transfer_project : project (lvec mom (base.take 4)) =
  [-8960000,-8960000,-10976000,-10976000] := by decide

theorem pre_transfer_aux : (lvec mom (base.take 4)).getD 16 0 = -117760000 := by decide

theorem transfer_exact : lvec mom (base.drop 4) =
  [-117564000,0,0,-117564000,0,0,881730,0,0,0,0,0,0,0,0,0,117564000] := by decide

-- Certificate after cyclic averaging, scaled by D=19,600,000*15.
theorem averaged_strict_load : lvec mom rows =
  [-43820000,-43820000,-43820000,-43820000,-43820000,-43820000,
   -30282810,-30282810,-30282810,-30282810,-30282810,
   -32928000,-32928000,-32928000,-32928000,-32928000,-2940000] := by decide

-- Gaussian perturbation and radial term: denominator D*E² for all loads.
def radialLoad (j : Nat) : Int :=
  6 * (ix.map (fun i => (ix.map (fun b => gmom i b)).sum)).sum +
  24 * (ix.map (fun i => gmom j i)).sum

def perturbedLoad (j : Nat) : Int :=
  E * (rows.map (fun r => rowLoad gmom r j)).sum + D * radialLoad j

-- P1 numerator over D*E for pure powers and ordered pair monomials.
def coeffPure (i : Nat) : Int := E * (rows.map (fun r =>
  if r.1 == i then r.2.2 * (coefficient r i)^2 else 0)).sum + D

def coeffPair (i j : Nat) : Int := E * (rows.map (fun r =>
  if r.1 == i then 2*r.2.2*coefficient r i*coefficient r j
  else if r.1 == j then r.2.2*(coefficient r i)^2 else 0)).sum + 3*D

-- Row i of the pure derivative minor, after the exact positive pure correction,
-- multiplied by D*E*gmom(i,i). This is an integer matrix.
def minorEntry (i j : Nat) : Int :=
  if i == j then 30 * coeffPure i * gmom i i - perturbedLoad i
  else 2 * coeffPair i j * gmom i i

def residues : List (List Int) := ix.map (fun i => ix.map (fun j => minorEntry i j % 23))

-- Negative by at least 1/200, exactly, in the unscaled moment convention.
theorem perturbed_strict_load : ix.all (fun i => 200*perturbedLoad i < -(D*E*E)) = true := by decide

theorem pair_coeff_nonzero : ix.all (fun i => ix.all (fun j =>
  i == j || coeffPair i j != 0)) = true := by decide

-- The literal matrix below is the output of #eval residues. The accompanying
-- independent exact Python checker directly checks the unscaled rational minor.
-- Kernel-check the right inverse of these literal residues separately.
#eval residues
def literalResidues : List (List Int) := [
  [21, 10, 10, 15, 18, 18, 18, 18, 18, 18, 18, 8, 8, 8, 8, 8, 6],
  [10, 21, 10, 18, 15, 18, 18, 18, 18, 18, 18, 8, 8, 8, 8, 8, 6],
  [10, 10, 21, 18, 18, 15, 18, 18, 18, 18, 18, 8, 8, 8, 8, 8, 6],
  [15, 18, 18, 21, 10, 10, 18, 18, 18, 18, 18, 8, 8, 8, 8, 8, 6],
  [18, 15, 18, 10, 21, 10, 18, 18, 18, 18, 18, 8, 8, 8, 8, 8, 6],
  [18, 18, 15, 10, 10, 21, 18, 18, 18, 18, 18, 8, 8, 8, 8, 8, 6],
  [8, 8, 8, 8, 8, 8, 18, 12, 12, 12, 12, 19, 18, 18, 18, 18, 4],
  [8, 8, 8, 8, 8, 8, 12, 18, 12, 12, 12, 18, 19, 18, 18, 18, 4],
  [8, 8, 8, 8, 8, 8, 12, 12, 18, 12, 12, 18, 18, 19, 18, 18, 4],
  [8, 8, 8, 8, 8, 8, 12, 12, 12, 18, 12, 18, 18, 18, 19, 18, 4],
  [8, 8, 8, 8, 8, 8, 12, 12, 12, 12, 18, 18, 18, 18, 18, 19, 4],
  [14, 14, 14, 14, 14, 14, 19, 18, 18, 18, 18, 10, 12, 12, 12, 12, 9],
  [14, 14, 14, 14, 14, 14, 18, 19, 18, 18, 18, 12, 10, 12, 12, 12, 9],
  [14, 14, 14, 14, 14, 14, 18, 18, 19, 18, 18, 12, 12, 10, 12, 12, 9],
  [14, 14, 14, 14, 14, 14, 18, 18, 18, 19, 18, 12, 12, 12, 10, 12, 9],
  [14, 14, 14, 14, 14, 14, 18, 18, 18, 18, 19, 12, 12, 12, 12, 10, 9],
  [14, 14, 14, 14, 14, 14, 22, 22, 22, 22, 22, 5, 5, 5, 5, 5, 18]
]


def inverse23 : List (List Int) := [
  [18, 14, 14, 17, 18, 18, 19, 19, 19, 19, 19, 21, 21, 21, 21, 21, 2],
  [14, 18, 14, 18, 17, 18, 19, 19, 19, 19, 19, 21, 21, 21, 21, 21, 2],
  [14, 14, 18, 18, 18, 17, 19, 19, 19, 19, 19, 21, 21, 21, 21, 21, 2],
  [17, 18, 18, 18, 14, 14, 19, 19, 19, 19, 19, 21, 21, 21, 21, 21, 2],
  [18, 17, 18, 14, 18, 14, 19, 19, 19, 19, 19, 21, 21, 21, 21, 21, 2],
  [18, 18, 17, 14, 14, 18, 19, 19, 19, 19, 19, 21, 21, 21, 21, 21, 2],
  [0, 0, 0, 0, 0, 0, 13, 4, 4, 4, 4, 17, 1, 1, 1, 1, 15],
  [0, 0, 0, 0, 0, 0, 4, 13, 4, 4, 4, 1, 17, 1, 1, 1, 15],
  [0, 0, 0, 0, 0, 0, 4, 4, 13, 4, 4, 1, 1, 17, 1, 1, 15],
  [0, 0, 0, 0, 0, 0, 4, 4, 4, 13, 4, 1, 1, 1, 17, 1, 15],
  [0, 0, 0, 0, 0, 0, 4, 4, 4, 4, 13, 1, 1, 1, 1, 17, 15],
  [6, 6, 6, 6, 6, 6, 7, 14, 14, 14, 14, 2, 6, 6, 6, 6, 7],
  [6, 6, 6, 6, 6, 6, 14, 7, 14, 14, 14, 6, 2, 6, 6, 6, 7],
  [6, 6, 6, 6, 6, 6, 14, 14, 7, 14, 14, 6, 6, 2, 6, 6, 7],
  [6, 6, 6, 6, 6, 6, 14, 14, 14, 7, 14, 6, 6, 6, 2, 6, 7],
  [6, 6, 6, 6, 6, 6, 14, 14, 14, 14, 7, 6, 6, 6, 6, 2, 7],
  [22, 22, 22, 22, 22, 22, 13, 13, 13, 13, 13, 2, 2, 2, 2, 2, 12]
]

def matGet (A : List (List Int)) (i j : Nat) : Int := (A.getD i []).getD j 0

theorem inverse_mod23 : ix.all (fun i => ix.all (fun j =>
  (ix.map (fun k => matGet literalResidues i k * matGet inverse23 k j)).sum % 23 ==
    if i == j then 1 else 0)) = true := by decide

#print axioms inverse_mod23

#print axioms base_local_positive
#print axioms row_count
#print axioms rotated_local_positive
#print axioms pre_transfer_project
#print axioms pre_transfer_aux
#print axioms transfer_exact
#print axioms averaged_strict_load
#print axioms perturbed_strict_load
#print axioms pair_coeff_nonzero

end SevenLocal17Agent22
