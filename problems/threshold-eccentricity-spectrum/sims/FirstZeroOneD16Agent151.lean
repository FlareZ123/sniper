import Lean

def kDen (b h bp hp : Nat) : Int :=
  ((bp : Int) - b) * h * (hp - 1) - (b : Int) * (bp + 1) * (h - hp)

def endpointRow (b h bp hp : Nat) : Option (Nat × Nat × Nat × Nat × Nat) := Id.run do
  if !(0 < b && 2 <= h && b < bp && b + 2 <= hp && hp < h && bp + 2 <= h && b + h <= 14 && bp + hp <= 14) then
    return none
  let k := kDen b h bp hp
  if k <= 0 then return none
  let den := k.toNat
  let num := 2 * h * hp * (bp - b)
  if num % den != 0 then return none
  let t := num / den
  if t < 5 then return none
  return some (b,h,bp,hp,t)

def endpointCandidates : List (Nat × Nat × Nat × Nat × Nat) :=
  (List.range 13).flatMap fun b =>
  (List.range 14).flatMap fun h =>
  (List.range 12).flatMap fun bp =>
  (List.range 13).filterMap fun hp => endpointRow b h bp hp

theorem endpoint_candidates_exact : endpointCandidates = [
  (1,5,3,3,5),(1,6,2,3,12),(1,6,3,3,6),(1,7,2,3,21),
  (1,7,3,3,7),(1,8,2,3,48),(1,8,3,3,8),(1,9,2,4,6),
  (1,9,3,3,9),(1,9,5,3,6),(1,10,3,3,10),(1,11,3,3,11),
  (1,12,2,4,8),(1,12,3,3,12),(1,12,4,3,8),(1,12,7,3,6),
  (1,13,3,3,13),(2,6,3,4,24),(2,6,4,4,6),(2,8,3,5,10),
  (2,8,4,4,16),(2,8,5,4,8),(2,9,4,4,36),(2,10,5,5,5),
  (2,12,3,6,12),(2,12,5,4,24),(2,12,5,5,6),(2,12,6,4,12),
  (2,12,8,4,8),(3,7,5,5,7),(3,8,5,5,16),(3,9,5,6,6),
  (3,10,6,5,20),(3,10,7,5,10),(3,11,6,5,55),(4,8,6,6,8),
  (4,9,5,7,21),(4,9,6,6,36),(4,10,7,7,5),(5,9,7,7,9)
] := by decide

def zDen (b hp t : Nat) : Int :=
  (t : Int) * (b + 1) - (hp : Int) * ((t : Int) - 2 - 4*b)

def tNum (b hp t : Nat) : Nat := 2*b*hp*33^2*(t+2)

def rowTData (r : Nat × Nat × Nat × Nat × Nat) : Option (Nat × Nat × Nat × Nat × Nat × Nat) := Id.run do
  let (b,h,bp,hp,t) := r
  let z := zDen b hp t
  if z <= 0 then return none
  let zn := z.toNat
  let n := tNum b hp t
  if n % zn != 0 then return none
  return some (b,h,bp,hp,t,n/zn)

def positiveIntegralRows : List (Nat × Nat × Nat × Nat × Nat × Nat) :=
  endpointCandidates.filterMap rowTData

theorem positive_integral_T_exact : positiveIntegralRows = [
  (1,6,2,3,12,15246),(1,6,3,3,6,4356),(1,7,3,3,7,5346),
  (1,8,3,3,8,6534),(1,9,2,4,6,5808),(1,9,3,3,9,7986),
  (1,9,5,3,6,4356),(1,10,3,3,10,9801),(1,12,2,4,8,10890),
  (1,12,3,3,12,15246),(1,12,4,3,8,6534),(1,12,7,3,6,4356),
  (1,13,3,3,13,19602),(2,6,3,4,24,28314),(2,8,3,5,10,8712),
  (2,8,4,4,16,13068),(2,8,5,4,8,5445),(2,9,4,4,36,165528),
  (2,12,3,6,12,15246),(2,12,5,4,24,28314),(2,12,6,4,12,8712),
  (2,12,8,4,8,5445),(3,8,5,5,16,10890),(3,9,5,6,6,4356),
  (3,10,7,5,10,6534),(3,11,6,5,55,124146),(4,9,5,7,21,16698),
  (4,9,6,6,36,27588)
] := by decide

theorem final_fifth_trace_gap : 9470720100 != 9506214180 := by decide

#print axioms endpoint_candidates_exact
#print axioms positive_integral_T_exact
#print axioms final_fifth_trace_gap
