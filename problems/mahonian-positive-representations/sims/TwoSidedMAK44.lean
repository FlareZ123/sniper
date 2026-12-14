import Std

namespace TwoSidedMAK44

abbrev Word := List Nat

def getAt (w : Word) (i : Nat) : Nat := w.getD i 0

def desc (w : Word) : Nat :=
  ((List.range (w.length - 1)).map fun i =>
    if getAt w i > getAt w (i+1) then 1 else 0).sum

def qpart (w : Word) : Nat :=
  ((List.range (w.length - 1)).map fun i =>
    if getAt w i > getAt w (i+1) then
      ((List.range w.length).map fun j =>
        if j > i+1 && getAt w j < getAt w i then 1 else 0).sum +
      ((List.range w.length).map fun j =>
        if j < i && getAt w j < getAt w (i+1) then 1 else 0).sum
    else 0).sum

def mak (w : Word) : Nat := qpart w + desc w

def qKernel (w : Word) : Nat := qpart w

def leftG (w : Word) (id : Fin 13) : Int := Id.run do
  let n := w.length
  let a := getAt w 0
  let b := getAt w 1
  let v := w.drop 1
  let l := Int.ofNat a
  let h := Int.ofNat (n - 1 - a)
  let bi := Int.ofNat b
  let ii : Int := if b < a then 1 else 0
  let mut ch : Nat := 0
  let mut cl : Nat := 0
  let mut dh : Nat := 0
  let mut dl : Nat := 0
  for k in List.range (v.length - 1) do
    let x := getAt v k
    let y := getAt v (k+1)
    if x >= a && y < a then ch := ch + 1
    if x < a && y >= a then cl := cl + 1
    if x >= a && y >= a && x > y then dh := dh + 1
    if x < a && y < a && x > y then dl := dl + 1
  let chI := Int.ofNat ch
  let clI := Int.ofNat cl
  let dhI := Int.ofNat dh
  let dlI := Int.ofNat dl
  let kl := dlI + chI
  let kk := kl + dhI
  let val : Int := match id.val with
    | 0 => l
    | 1 => l*ii + chI
    | 2 => l*ii + clI
    | 3 => if ii == 0 then l else h+bi+1
    | 4 => kl + (h+1)*ii
    | 5 => l - chI + dhI
    | 6 => l*ii + dhI
    | 7 => if ii == 0 then bi-l-1 else l
    | 8 => kk-l + (l+1)*ii + chI
    | 9 => ii + 2*chI + dhI
    | 10 => kk-l + (l+1)*ii + clI
    | 11 => if ii == 0 then bi-l-1 else h+bi+1
    | _ => (2*l+1)*ii + h-l-1-dhI
  return Int.ofNat (mak v) + val

def leftStat (w : Word) (id : Fin 13) : Int := leftG w id

def score (w : Word) (i j : Fin 13) : Int :=
  leftStat w i + leftStat w.reverse j - Int.ofNat (qKernel w)

def perms4 : List Word :=
  [[0,1,2,3],[0,1,3,2],[0,2,1,3],[0,2,3,1],[0,3,1,2],[0,3,2,1],
   [1,0,2,3],[1,0,3,2],[1,2,0,3],[1,2,3,0],[1,3,0,2],[1,3,2,0],
   [2,0,1,3],[2,0,3,1],[2,1,0,3],[2,1,3,0],[2,3,0,1],[2,3,1,0],
   [3,0,1,2],[3,0,2,1],[3,1,0,2],[3,1,2,0],[3,2,0,1],[3,2,1,0]]

def target4 : List Nat := [1,3,5,6,5,3,1]

def histogramMatches (i j : Fin 13) : Bool := Id.run do
  let scores := perms4.map fun w => score w i j
  for k in List.range 7 do
    if scores.count (Int.ofNat k) != target4[k]! then return false
  return true

theorem no_one_sided_pair_superposition_is_mahonian_at_four :
    ∀ i j : Fin 13, histogramMatches i j = false := by
  decide

def leftHistogramMatches (i : Fin 13) : Bool := Id.run do
  let scores := perms4.map fun w => leftStat w i
  for k in List.range 7 do
    if scores.count (Int.ofNat k) != target4[k]! then return false
  return true

theorem all_thirteen_left_candidates_pass_order_four :
    ∀ i : Fin 13, leftHistogramMatches i = true := by
  decide

#print axioms no_one_sided_pair_superposition_is_mahonian_at_four
#print axioms all_thirteen_left_candidates_pass_order_four

end TwoSidedMAK44
