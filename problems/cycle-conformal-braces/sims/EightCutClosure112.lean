import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace EightCutClosure112

def irange (lo hi : Int) : List Int := (List.range (Int.toNat (hi-lo+1))).map (fun n => lo+Int.ofNat n)
def sortedTuples : Nat → Int → Int → List (List Int)
| 0, _, _ => [[]]
| n+1, lo, hi => (irange lo hi).flatMap (fun x => (sortedTuples n x hi).map (x::·))
def positive (d : List Int) : Int := (d.map (max 0)).sum
def negative (d : List Int) : Int := positive (d.map Neg.neg)
def fits (d : List Int) (a b : Int) : Bool := positive d <= b && negative d <= a
-- Extremal proper-subset sums: if all terms have one strict sign, omit
-- the smallest absolute value; if all have the opposite weak sign, use a singleton.
def hall (a b : Int) (d : List Int) : Bool :=
  let pos := positive d
  let neg := negative d
  let mn := d.foldl min 8
  let mx := d.foldl max (-8)
  let lo := if mn >= 0 then mn else if mx < 0 then d.sum-mx else -neg
  let hi := if mx <= 0 then mx else if mn > 0 then d.sum-mn else pos
  2-a <= lo && hi <= b-2

def sortedSum : Nat → Int → Int → Int → List (List Int)
| 0, _, _, s => if s == 0 then [[]] else []
| n+1, lo, hi, s => (irange lo hi).flatMap fun x =>
  if Int.ofNat n*x <= s-x && s-x <= Int.ofNat n*hi then
    (sortedSum n x hi (s-x)).map (x::·) else []
-- Color A is 1 and B is 0.
def bitLists : Nat → List (List Int)
| 0 => [[]]
| n+1 => (bitLists n).flatMap (fun l => [0::l,1::l])
def removeNth {α : Type} : Nat → List α → List α
| _, [] => []
| 0, _::xs => xs
| n+1, x::xs => x :: removeNth n xs
-- Consume successive segment imbalances in distinct outside shores.
def deductions : List Int → List Int → List (List Int)
| [], ds => [ds]
| u::us, ds => (List.range ds.length).flatMap fun i =>
    let v := ds[i]!
    (deductions us (removeNth i ds)).map fun l => (v-u)::l
def segs : List Int → List Int
| x::y::xs => (1-x-y)::segs (y::xs)
| _ => []
def profileOK (a b : Int) (f : Int) (rs : List Int) : Bool :=
  (irange 0 4).all fun x =>
    if x > a || 4-x > b then true else
    ([0,1] : List Int).all fun p => ([0,1] : List Int).all fun q =>
      let e := p+q
      if e > x || 2-e > 4-x then true else
      (List.range (min 5 rs.length)).all fun m =>
        (bitLists m).all fun mid =>
          let y := mid.sum
          let aa := a-x-y
          let bb := b-4+x-(Int.ofNat m-y)
          if aa < 0 || bb < 0 then true else
            let u := 3-2*x+e
            let v := segs (p::mid++[q])
            (deductions v rs).all (fun ds => fits ((f-u)::ds) aa bb)
def profiles (a : Int) : List (List Int) :=
  let b := 8-a
  (List.range 6).flatMap fun i =>
    (irange (2-a) (b-2)).flatMap fun f =>
      ((sortedSum (i+1) (2-a) (b-2) (b-a-f)).filter fun rs =>
        hall a b (f::rs) && profileOK a b f rs).map (f::·)

theorem profile_0 : profiles 0 = [[3,5],[4,4],[5,3],[6,2],[3,2,3],[4,2,2]] := by decide
theorem profile_1 : profiles 1 = [[2,4],[3,3],[4,2],[5,1],[3,1,2],[4,1,1],[3,1,1,1]] := by decide
theorem profile_2 : profiles 2 = [[1,3],[2,2],[3,1],[2,1,1]] := by decide
theorem profile_3 : profiles 3 = [[0,2],[1,1],[2,0]] := by decide
theorem profile_4 : profiles 4 = [[-1,1],[0,0],[1,-1],[0,0,0]] := by decide

-- Status 1 = private, 2 = exactly two neighbors, 3 = at least three.
def statuses (n : Nat) : List (List Int) := sortedTuples n 1 3
def colorStatus (sa sb : List Int) : List (Int × Int) :=
  sa.map (fun d => (1,d)) ++ sb.map (fun d => (0,d))
def chooseRemove {α : Type} : Nat → List α → List (List α × List α)
| 0, xs => [([],xs)]
| _+1, [] => []
| n+1, x::xs => (chooseRemove n xs).map (fun (l,r) => (x::l,r)) ++
    (chooseRemove (n+1) xs).map (fun (l,r) => (l,x::r))
def statusOK (f r : Int) (sa sb : List Int) : Bool :=
  let ports := colorStatus sa sb
  (List.range 3).all fun n =>
    (chooseRemove n ports).all fun (mid,rem) =>
      if !(mid.all (fun v => v.2 >= 2)) || (n == 2 && !(mid.any (fun v => v.2 >= 3))) then true else
      let y := (mid.map Prod.fst).sum
      let aa0 := (rem.map Prod.fst).sum
      let bb0 := Int.ofNat rem.length-aa0
      (irange 0 4).all fun x =>
        if x > aa0 || 4-x > bb0 then true else
        let aa := aa0-x
        let bb := bb0-4+x
        (irange 0 2).all fun e =>
          if e > x || 2-e > 4-x then true else
          let f' := f-(3-2*x+e)
          let r' := r-(1-e+Int.ofNat n-2*y)
          fits [f',r'] aa bb &&
            (n == 2 || rem.all fun v => v.2 != 1 ||
              (if v.1 == 1 then aa == 0 else bb == 0) ||
              fits [r'] (aa-v.1) (bb-1+v.1))
def countHigh (s : List Int) : Nat := (s.filter (· >= 3)).length
def allPrivate (s : List Int) : Bool := s.all (· == 1)
def allNonprivate (s : List Int) : Bool := s.all (· >= 2)
def allAtMostTwo (s : List Int) : Bool := s.all (· <= 2)
def uniformSmall (sa sb : List Int) : Bool :=
  allPrivate (sa++sb) || (sa++sb).all (· == 2)
def statusConclusion (a f : Int) (sa sb : List Int) : Bool :=
  if a == 0 then
    if f == 3 then allNonprivate sb
    else if f == 6 then allAtMostTwo sb || (sb.filter (· >= 2)).length <= 1
    else true
  else if a == 1 then
    if f == 2 then allPrivate sa && allNonprivate sb
    else if f == 3 then allPrivate sa || allNonprivate sb
    else if f == 4 then countHigh sb <= 1
    else allPrivate sb
  else if a == 2 then
    if f == 1 then allPrivate sa && allNonprivate sb
    else if f == 2 then countHigh sb <= 1
    else allPrivate sb
  else if a == 3 then
    if f == 0 then allPrivate sa && allNonprivate sb
    else if f == 1 then uniformSmall sa sb
    else allNonprivate sa && allPrivate sb
  else
    if f == -1 then allPrivate sa && allNonprivate sb
    else if f == 0 then uniformSmall sa sb
    else allNonprivate sa && allPrivate sb

def checkStatus (a f r : Int) : Bool :=
  (statuses a.toNat).all fun sa => (statuses (8-a).toNat).all fun sb =>
    statusConclusion a f sa sb || !(statusOK f r sa sb)
theorem status_03 : checkStatus 0 (3) (5) = true := by decide
theorem status_06 : checkStatus 0 (6) (2) = true := by decide
theorem status_12 : checkStatus 1 (2) (4) = true := by decide
theorem status_13 : checkStatus 1 (3) (3) = true := by decide
theorem status_14 : checkStatus 1 (4) (2) = true := by decide
theorem status_15 : checkStatus 1 (5) (1) = true := by decide
theorem status_21 : checkStatus 2 (1) (3) = true := by decide
theorem status_22 : checkStatus 2 (2) (2) = true := by decide
theorem status_23 : checkStatus 2 (3) (1) = true := by decide
theorem status_30 : checkStatus 3 (0) (2) = true := by decide
theorem status_31 : checkStatus 3 (1) (1) = true := by decide
theorem status_32 : checkStatus 3 (2) (0) = true := by decide
theorem status_4neg : checkStatus 4 (-1) (1) = true := by decide
theorem status_40 : checkStatus 4 (0) (0) = true := by decide
theorem status_41 : checkStatus 4 (1) (-1) = true := by decide
#print axioms profile_0
#print axioms profile_1
#print axioms profile_2
#print axioms profile_3
#print axioms profile_4
#print axioms status_03
#print axioms status_06
#print axioms status_12
#print axioms status_13
#print axioms status_14
#print axioms status_15
#print axioms status_21
#print axioms status_22
#print axioms status_23
#print axioms status_30
#print axioms status_31
#print axioms status_32
#print axioms status_4neg
#print axioms status_40
#print axioms status_41
end EightCutClosure112
