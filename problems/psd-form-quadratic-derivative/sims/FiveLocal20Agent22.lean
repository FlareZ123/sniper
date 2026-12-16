import Std

/- Exact integer load certificate for the 20-coordinate five-local construction.
The real argument connecting these finite loads to strict annihilation is in
five-local20-agent22.md. No sorry or native_decide. -/
namespace FiveLocal20Agent22
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev Row := Nat × List (Nat × Int) × Int
def ix : List Nat := List.range 20
def masks : List Nat := [1,1,1,2,2,4,4,4,8,8,8,16,16,16,29,27,23,15,6,24]
def mask (i : Nat) : Nat := masks.getD i 0
def mom (i j : Nat) : Int :=
  ((List.range 5).filter (fun a => (mask i).testBit a && (mask j).testBit a)).length

def base : List Row := [
 (0, [(0,-1),(1,2),(2,2),(18,-3),(19,-3)],788800000000),
 (3, [(3,-11),(4,29),(14,-56),(15,8),(18,14)],3663000000),
 (5, [(5,-5),(6,7),(7,7),(15,-12),(18,3)],54375000000),
 (8, [(8,-5),(9,7),(10,7),(16,-12),(19,3)],52825000000),
 (11, [(11,-5),(12,7),(13,7),(17,-12),(19,3)],52825000000),
 (3, [(0,1000000),(5,1000000),(19,1000000),(14,-1000000),(3,-1)],8205111),
 (5, [(0,1000000),(3,1000000),(19,1000000),(15,-1000000),(5,-1)],6188967),
 (8, [(0,1000000),(18,1000000),(11,1000000),(16,-1000000),(8,-1)],7606791),
 (11, [(0,1000000),(18,1000000),(8,1000000),(17,-1000000),(11,-1)],7606791),
 (0, [(3,1000000),(5,1000000),(18,-1000000),(0,-1)],15889347),
 (0, [(8,1000000),(11,1000000),(19,-1000000),(0,-1)],15788169)]
def D0 : Int := 3600000000
def D : Int := 21600000000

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

def rot (r i : Nat) : Nat :=
  if i < 3 then (i+r)%3 else if i < 5 then 3+(i-3+r)%2 else
  if i < 14 then 5+3*((i-5)/3)+(i-5+r)%3 else i

def rows : List Row := (List.range 6).flatMap (fun n =>
  base.map (fun r => (rot n r.1, r.2.1.map (fun a => (rot n a.1,a.2)),r.2.2)))

def localPositive (rs : List Row) : Bool := rs.all (fun r =>
  r.1 < 20 && r.2.1.length <= 5 && r.2.2 > 0 &&
  r.2.1.all (fun a => a.1 < 20) && (r.2.1.map Prod.fst).contains r.1)

theorem base_local_positive : localPositive base = true := by decide
theorem row_count : rows.length = 66 := by decide
theorem rotated_local_positive : localPositive rows = true := by decide

theorem pre_transfer_project : project (lvec mom (base.take 5)) =
  [-110784000000,-79056000000,-134226000000,-79734000000,-79734000000] := by decide

theorem mixed_loads : (lvec mom (base.take 5)).drop 14 =
  [-32820480000000,-24755904000000,-30427200000000,-30427200000000,
   -2703096000000,-5576400000000] := by decide

theorem post_transfer_project : project (lvec mom base) =
  [-109833674520,-78809846670,-134040330990,-79505796270,-79505796270] := by decide

theorem mixed_after_transfer : (lvec mom base).drop 14 =
  [-36000000,-36000000,-36000000,-36000000,-36000000,-36000000] := by decide

theorem averaged_loads : lvec mom rows = [
  -219379349040,-219379349040,-219379349040,
  -235997540010,-235997540010,
  -267792661980,-267792661980,-267792661980,
  -158723592540,-158723592540,-158723592540,
  -158723592540,-158723592540,-158723592540,
  -216000000,-216000000,-216000000,-216000000,-216000000,-216000000] := by decide

def E : Int := 1000000000000000000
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

def pureCoeff (i : Nat) : Int := E * (rows.map (fun r =>
  if r.1 == i then r.2.2*(coefficient r i)^2 else 0)).sum + D

def scaledMinor (i j : Nat) : Int :=
  if i==j then 30*pureCoeff i*gmom i i-perturbedLoad i
  else 2*coeffPair i j*gmom i i

def inv11 (x : Int) : Int := x^9 % 11

def modRow (i : Nat) : List Int := ix.map (fun j => scaledMinor i j % 11)
def modMinor : List (List Int) := ix.map modRow

def get (r : List Int) (i : Nat) : Int := r.getD i 0

def det11 : Nat → List (List Int) → Int
  | 0, _ => 1
  | _, [] => 1
  | k+1, rs =>
    match rs.findIdx? (fun r => get r 0 != 0) with
    | none => 0
    | some j =>
      let pivot := rs.getD j []
      let d := get pivot 0
      let rem := (rs.take j ++ rs.drop (j+1)).map fun r =>
        (List.range k).map fun i => (get r (i+1) - get r 0 * inv11 d * get pivot (i+1)) % 11
      ((if j%2==0 then d else -d) * det11 k rem) % 11

theorem row_scale_product : (ix.map (fun i => D*E*gmom i i%11)).foldl (fun x y => x*y%11) 1 = 5 := by decide

theorem row0 : modRow 0 = [3, 3, 3, 3, 3, 2, 3, 3, 7, 3, 3, 7, 3, 3, 3, 3, 3, 3, 10, 10] := by decide
theorem row1 : modRow 1 = [3, 3, 3, 3, 3, 3, 2, 3, 3, 7, 3, 3, 7, 3, 3, 3, 3, 3, 10, 10] := by decide
theorem row2 : modRow 2 = [3, 3, 3, 3, 3, 3, 3, 2, 3, 3, 7, 3, 3, 7, 3, 3, 3, 3, 10, 10] := by decide
theorem row3 : modRow 3 = [1, 1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 0, 3, 3, 3, 3, 6] := by decide
theorem row4 : modRow 4 = [1, 1, 1, 3, 1, 3, 3, 3, 3, 3, 3, 3, 3, 3, 0, 3, 3, 3, 3, 6] := by decide
theorem row5 : modRow 5 = [1, 3, 3, 10, 10, 4, 2, 2, 3, 3, 3, 3, 3, 3, 3, 0, 3, 3, 0, 7] := by decide
theorem row6 : modRow 6 = [3, 1, 3, 10, 10, 2, 4, 2, 3, 3, 3, 3, 3, 3, 3, 0, 3, 3, 0, 7] := by decide
theorem row7 : modRow 7 = [3, 3, 1, 10, 10, 2, 2, 4, 3, 3, 3, 3, 3, 3, 3, 0, 3, 3, 0, 7] := by decide
theorem row8 : modRow 8 = [2, 3, 3, 3, 3, 3, 3, 3, 0, 7, 7, 0, 3, 3, 3, 3, 5, 3, 8, 4] := by decide
theorem row9 : modRow 9 = [3, 2, 3, 3, 3, 3, 3, 3, 7, 0, 7, 3, 0, 3, 3, 3, 5, 3, 8, 4] := by decide
theorem row10 : modRow 10 = [3, 3, 2, 3, 3, 3, 3, 3, 7, 7, 0, 3, 3, 0, 3, 3, 5, 3, 8, 4] := by decide
theorem row11 : modRow 11 = [2, 3, 3, 3, 3, 3, 3, 3, 0, 3, 3, 0, 7, 7, 3, 3, 3, 5, 8, 4] := by decide
theorem row12 : modRow 12 = [3, 2, 3, 3, 3, 3, 3, 3, 3, 0, 3, 7, 0, 7, 3, 3, 3, 5, 8, 4] := by decide
theorem row13 : modRow 13 = [3, 3, 2, 3, 3, 3, 3, 3, 3, 3, 0, 7, 7, 0, 3, 3, 3, 5, 8, 4] := by decide
theorem row14 : modRow 14 = [8, 8, 8, 4, 4, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8] := by decide
theorem row15 : modRow 15 = [8, 8, 8, 8, 8, 0, 0, 0, 8, 8, 8, 8, 8, 8, 8, 6, 8, 8, 8, 8] := by decide
theorem row16 : modRow 16 = [8, 8, 8, 8, 8, 8, 8, 8, 1, 1, 1, 8, 8, 8, 8, 8, 9, 8, 8, 8] := by decide
theorem row17 : modRow 17 = [8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 1, 1, 1, 8, 8, 8, 9, 8, 8] := by decide
theorem row18 : modRow 18 = [3, 3, 3, 1, 1, 9, 9, 9, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 6, 1] := by decide
theorem row19 : modRow 19 = [3, 3, 3, 6, 6, 4, 4, 4, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 8] := by decide

def literalMinor : List (List Int) := [
  [3, 3, 3, 3, 3, 2, 3, 3, 7, 3, 3, 7, 3, 3, 3, 3, 3, 3, 10, 10],
  [3, 3, 3, 3, 3, 3, 2, 3, 3, 7, 3, 3, 7, 3, 3, 3, 3, 3, 10, 10],
  [3, 3, 3, 3, 3, 3, 3, 2, 3, 3, 7, 3, 3, 7, 3, 3, 3, 3, 10, 10],
  [1, 1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 0, 3, 3, 3, 3, 6],
  [1, 1, 1, 3, 1, 3, 3, 3, 3, 3, 3, 3, 3, 3, 0, 3, 3, 3, 3, 6],
  [1, 3, 3, 10, 10, 4, 2, 2, 3, 3, 3, 3, 3, 3, 3, 0, 3, 3, 0, 7],
  [3, 1, 3, 10, 10, 2, 4, 2, 3, 3, 3, 3, 3, 3, 3, 0, 3, 3, 0, 7],
  [3, 3, 1, 10, 10, 2, 2, 4, 3, 3, 3, 3, 3, 3, 3, 0, 3, 3, 0, 7],
  [2, 3, 3, 3, 3, 3, 3, 3, 0, 7, 7, 0, 3, 3, 3, 3, 5, 3, 8, 4],
  [3, 2, 3, 3, 3, 3, 3, 3, 7, 0, 7, 3, 0, 3, 3, 3, 5, 3, 8, 4],
  [3, 3, 2, 3, 3, 3, 3, 3, 7, 7, 0, 3, 3, 0, 3, 3, 5, 3, 8, 4],
  [2, 3, 3, 3, 3, 3, 3, 3, 0, 3, 3, 0, 7, 7, 3, 3, 3, 5, 8, 4],
  [3, 2, 3, 3, 3, 3, 3, 3, 3, 0, 3, 7, 0, 7, 3, 3, 3, 5, 8, 4],
  [3, 3, 2, 3, 3, 3, 3, 3, 3, 3, 0, 7, 7, 0, 3, 3, 3, 5, 8, 4],
  [8, 8, 8, 4, 4, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8],
  [8, 8, 8, 8, 8, 0, 0, 0, 8, 8, 8, 8, 8, 8, 8, 6, 8, 8, 8, 8],
  [8, 8, 8, 8, 8, 8, 8, 8, 1, 1, 1, 8, 8, 8, 8, 8, 9, 8, 8, 8],
  [8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 1, 1, 1, 8, 8, 8, 9, 8, 8],
  [3, 3, 3, 1, 1, 9, 9, 9, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 6, 1],
  [3, 3, 3, 6, 6, 4, 4, 4, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 8]]

theorem actual_matrix : modMinor = literalMinor := by
  change [modRow 0, modRow 1, modRow 2, modRow 3, modRow 4, modRow 5, modRow 6, modRow 7, modRow 8, modRow 9, modRow 10, modRow 11, modRow 12, modRow 13, modRow 14, modRow 15, modRow 16, modRow 17, modRow 18, modRow 19] = literalMinor
  rw [row0, row1, row2, row3, row4, row5, row6, row7, row8, row9, row10, row11, row12, row13, row14, row15, row16, row17, row18, row19]
  rfl

theorem literal_det : det11 20 literalMinor = 10 := by decide
theorem scaled_minor_det : det11 20 modMinor = 10 := by rw [actual_matrix, literal_det]

#print axioms actual_matrix
#print axioms literal_det
#print axioms row_scale_product
#print axioms scaled_minor_det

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
end FiveLocal20Agent22
