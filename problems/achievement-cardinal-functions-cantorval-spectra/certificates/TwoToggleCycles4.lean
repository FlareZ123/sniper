import Std
namespace TwoToggleCycles4
def signs : Nat → List (List Int)
  | 0 => [[]]
  | n+1 => (signs n).flatMap (fun s => [1 :: s, (-1) :: s])
def steps (q p : Int) (s t : List Int) : List Int :=
  (s.zip t).flatMap (fun (u,v) => [q*u,p*v])
def points (q p : Int) (s t : List Int) : List Int :=
  (steps q p s t).scanl (· + ·) 0
def valid (m : Nat) (v : List Int) : Bool :=
  v.getLast? == some 0 && v.dropLast.eraseDups.length == 2*m
def lexLE : List Int → List Int → Bool
  | [], _ => true
  | _::_, [] => false
  | a::as, b::bs => if a < b then true else if a == b then lexLE as bs else false
def insert (x : Int) : List Int → List Int
  | [] => [x]
  | y::ys => if x ≤ y then x::y::ys else y :: insert x ys
def sort (xs : List Int) : List Int := xs.foldr insert []
def normalize (v : List Int) : List Int :=
  let lo := v.foldl min 0
  let hi := v.foldl max 0
  let s := sort (v.map (· - lo))
  let t := sort (v.map (hi - ·))
  if lexLE s t then s else t
def shapes (m : Nat) (q p : Int) : List (List Int) :=
  ((signs m).flatMap (fun s => (signs m).filterMap fun t =>
    let v := points q p s t
    if valid m v then some (normalize v.dropLast) else none)).eraseDups
set_option maxRecDepth 10000
set_option maxHeartbeats 0
-- 100 collision-free encodes formal pairs for m=4.
theorem no8formal : shapes 4 1 100 = [] := by decide
theorem no8ratio2 : shapes 4 1 2 = [] := by decide
theorem six_shape : shapes 3 1 3 = [[0,1,2,3,4,5]] := by decide
theorem ten_ratio3 : shapes 5 1 3 = [] := by decide
theorem ten_ratio5 : shapes 5 1 5 =
  [[0,1,4,5,6,7,8,9,12,13], [0,1,2,3,4,5,6,7,8,9]] := by decide
theorem ten_ratio5_3 : shapes 5 3 5 = [[0,2,3,4,5,6,7,8,9,11]] := by decide
-- Exact row covers, and majority-compatible multisets.
def digits (a b : Int) : List Int := [0,a,b,a+b]
def tile (a b h : Int) : List Int := (digits a b).map (h + ·)
def anchors (F : List Int) (a b : Int) : List Int :=
  sort ((F.flatMap fun x => (digits a b).map (x - ·)).eraseDups)
def cover (F : List Int) (a b : Int) : Nat → List Int → List (List Int)
  | 0, rem => if rem.isEmpty then [[]] else []
  | n+1, rem => match rem with
    | [] => [[]]
    | x::_ => (anchors F a b).flatMap fun h =>
      let T := (tile a b h).filter (F.contains ·)
      if T.contains x && T.all (rem.contains ·) then
        (cover F a b n (rem.filter fun y => !(T.contains y))).map (h :: ·)
      else []
def edges10 : List (Int × Int × Int) :=
  [(0,3,3),(6,9,3),(2,5,3),(8,11,3),(4,7,3),
   (0,5,5),(2,7,5),(3,8,5),(4,9,5),(6,11,5)]
def edges5b : List (Int × Int × Int) :=
  [(0,1,1),(4,5,1),(6,7,1),(8,9,1),(12,13,1),
   (0,5,5),(1,6,5),(4,9,5),(7,12,5),(8,13,5)]
def good (a b : Int) (hs : List Int) (e : Int × Int × Int) : Bool :=
  let (x,y,d) := e
  let other := if d == a then b else a
  hs.any fun h => (x == h && y == h+d) || (x == h+other && y == h+other+d)
def rowBits (a b : Int) (E : List (Int × Int × Int)) (hs : List Int) : List Nat :=
  E.map fun e => if good a b hs e then 1 else 0
def rowAssign (R : List (List Nat)) : Nat → Nat → List Nat → List (List Nat)
  | 0, _, cs => if cs.all (· ≥ 3) then [[]] else []
  | k+1, i, cs =>
    if !(cs.all fun c => c+k+1 ≥ 3) then [] else
    ((List.range R.length).drop i).flatMap fun j =>
      let bs := R[j]!
      (rowAssign R k j (List.zipWith (· + ·) cs bs)).map (j :: ·)
def F10 : List Int := [0,2,3,4,5,6,7,8,9,11]
def F5b : List Int := [0,1,4,5,6,7,8,9,12,13]
def rows10 := cover F10 3 5 F10.length F10
def rows5b := cover F5b 1 5 F5b.length F5b
def assign10 := rowAssign (rows10.map (rowBits 3 5 edges10)) 5 0 (List.replicate 10 0)
def assign5b := rowAssign (rows5b.map (rowBits 1 5 edges5b)) 5 0 (List.replicate 10 0)
theorem rows10_count : rows10.length = 16 := by decide
theorem rows5b_count : rows5b.length = 11 := by decide
theorem no_assign5b : assign5b = [] := by decide
theorem assign10_exact : assign10 =
  [[7,8,12,12,15],[8,8,12,12,15],[8,8,12,15,15],
   [8,10,12,15,15],[8,12,12,15,15]] := by decide
-- A two-row exterior point with one possible fresh remainder anchor.
def hits (hs : List Int) (w : Int) : Nat :=
  (hs.filter fun h => (tile 3 5 h).contains w).length
def fresh (w : Int) : List Int :=
  ((digits 3 5).map (w - ·)).filter fun h =>
    (tile 3 5 h).all fun v => !(F10.contains v)
def forcedAt (js : List Nat) (w h : Int) : Bool :=
  let cs := js.map fun j => hits rows10[j]! w
  !(F10.contains w) && (F10.any fun x => (w-x).natAbs ≤ 5) &&
    cs.all (· ≤ 1) && cs.sum == 2 && fresh w == [h]
def clash (js : List Nat) (w h v k : Int) : Bool :=
  h != k && forcedAt js w h && forcedAt js v k &&
    (tile 3 5 h).any ((tile 3 5 k).contains ·)
theorem all_five_clashes :
  clash [7,8,12,12,15] (-3) (-11) (-1) (-9) &&
  clash [8,8,12,12,15] 10 10 12 12 &&
  clash [8,8,12,15,15] (-1) (-9) 1 (-7) &&
  clash [8,10,12,15,15] (-3) (-11) (-1) (-9) &&
  clash [8,12,12,15,15] (-3) (-11) (-1) (-9) := by decide
#print axioms six_shape
#print axioms ten_ratio5
#print axioms ten_ratio5_3
#print axioms no8formal
#print axioms no8ratio2
#print axioms ten_ratio3
#print axioms no_assign5b
#print axioms assign10_exact
#print axioms all_five_clashes
end TwoToggleCycles4
