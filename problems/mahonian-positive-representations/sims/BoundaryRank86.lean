import Std

namespace BoundaryRank86

abbrev Word := List Nat
abbrev Row := List Int

def digits (s : String) : Word := s.toList.map (fun c => c.toNat - '0'.toNat)
def atW (w : Word) (i : Nat) : Nat := w.getD i 0

def tri (a b c : Nat) : Nat :=
  if a < b then if b < c then 0 else if a < c then 1 else 3
  else if a < c then 2 else if b < c then 4 else 5

def triAt (w : Word) (i j k : Nat) := tri (atW w i) (atW w j) (atW w k)
def block (ts : List Nat) : Row := (List.range 6).map (fun i => Int.ofNat (ts.countP (· == i)))

/-- The 62 broad correction columns, in the order P,S,T,E,LA,LB,RA,RB,DA,DB, endpoints. -/
def features (w : Word) : Row :=
  let n := w.length
  let r := n-1
  let c := n-2
  let p := [triAt w 0 1 2]
  let s := [triAt w (n-3) c r]
  let t := (List.range (n-4)).map (fun i => triAt w (i+1) (i+2) (i+3))
  let e := (List.range (n-2)).map (fun i => triAt w 0 (i+1) r)
  let la := (List.range (n-2)).map (fun i => triAt w 0 1 (i+2))
  let lb := (List.range (n-2)).map (fun i => triAt w 0 (i+1) (i+2))
  let ra := (List.range (n-2)).map (fun i => triAt w i c r)
  let rb := (List.range (n-2)).map (fun i => triAt w i (i+1) r)
  let da := [triAt w 0 1 r]
  let db := [triAt w 0 c r]
  ([p,s,t,e,la,lb,ra,rb,da,db].flatMap block) ++
    [if atW w 0 < atW w r then 1 else 0, if atW w 0 > atW w r then 1 else 0]

def mak (w : Word) : Int := Int.ofNat <| (List.range (w.length-1)).foldl (fun s i =>
  if atW w i > atW w (i+1) then
    s+1+((w.drop (i+2)).countP (· < atW w i))+((w.take i).countP (· < atW w (i+1)))
  else s) 0

def addR := List.zipWith (· + · : Int → Int → Int)
def scaleR (c : Int) (r : Row) : Row := r.map (c * ·)
def total (r : List Row) : Row := r.foldl addR (List.replicate 62 0)

/-- Rank-affine defect: remove all but the four fixed boundary markers, then
    insert each nonpivot individually. No standardization needed since the
    feature map is based exclusively on comparisons. -/
def defect (w : Word) : Row :=
  let a := w.take 2
  let b := w.drop (w.length-2)
  let ys := (w.drop 2).take (w.length-4)
  let f0 := features (a++b)
  addR (addR (features w) (scaleR (Int.ofNat w.length-5) f0))
    (scaleR (-1) (total (ys.map (fun y => features (a++[y]++b)))))

def test : List (String × Int) := [("34152",1),("1342",-1),("1243",1),("2341",1),("3142",-1),("2134",1),("1234",-1),("12354",-1),("12345",2),("12435",-1),("12453",1),("13425",1),("23145",-1),("23451",-1),("31425",1),("21345",-1),("23415",-1)]

def annihilator : Row := total (test.map (fun (s,c) => scaleR c (features (digits s))))

theorem literal_annihilator : annihilator = List.replicate 48 0 ++ [0,-1,1,1,-1,0] ++ List.replicate 8 0 := by decide

theorem literal_delta : (test.map (fun (s,c) =>
  let w := digits s
  c*(mak (w.dropLast.drop 1)-mak w))).foldl (· + ·) 0 = -1 := by decide

/-- Fraction-free elimination with checked exact divisions, for the explicit
    square minors. The usual Bareiss determinant identity is used in prose. -/
def step (prev p : Int) (top row : Row) : Option Row := do
  if prev == 0 then none else
  let first := row.getD 0 0
  let xs := List.zipWith (fun a b => p*a-first*b) row.tail top.tail
  if xs.all (fun z => z % prev == 0) then some (xs.map (· / prev)) else none

def bareiss : Nat → Int → List Row → Option Int
  | 0, _, _ => none
  | k+1, prev, [r] => if r.length == 1 then some (r.getD 0 0) else none
  | k+1, prev, r::rs => do
      let p := r.getD 0 0
      if p == 0 then none else
      let rs' ← rs.mapM (step prev p r)
      bareiss k p rs'
  | _, _, [] => none

def minor (fn : Word → Row) (words : List String) (cols : List Nat) : List Row :=
  words.map (fun s => let r := fn (digits s); cols.map (fun i => r.getD i 0))

def defectWords : List String := ["124356","124536","124563","125346","125364","125436","125463","125634","125643","134256","234156","314256","324156","341256","342156","1245367"]
def defectCols : List Nat := [12,6,7,13,43,15,42,8,9,0,1,2,4,31,30,14]

def explicitWords : List String := ["1234","1243","1324","1342","1423","1432","2134","2314","2341","3124","3142","3214","3241","3412","3421","12345","12354","12435","12453","21345","23145","23451","34152","34251"]
def explicitCols : List Nat := [18,19,24,36,37,38,20,25,21,26,22,28,23,49,48,50,40,39,52,27,54,53,55,57]

def broadWords : List String := ["1234","1243","1324","1342","1423","1432","2134","2314","2341","3124","3142","3214","3241","3412","3421","12345","12354","12435","12453","13245","13425","13452","14235","14253","14325","14352","14523","14532","21345","23145","23415","23451","31425","32415","34125","34152","34215","34251","124536","134256"]
def broadCols : List Nat := [0,6,1,7,8,10,2,3,19,4,20,5,18,25,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,26,31,30,49,55,48,54,52,57]

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem defect_minor : bareiss 16 1 (minor defect defectWords defectCols) = some (-1) := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem explicit_minor : bareiss 24 1 (minor features explicitWords explicitCols) = some 1 := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem broad_minor : bareiss 40 1 (minor features broadWords broadCols) = some 1 := by decide

/-- A narrow correction cannot meet the odd defect when H has even defect. -/
theorem parity_obstruction (h k : Int) (he : h=2*k) : -1+h≠0 := by omega

#print axioms literal_annihilator
#print axioms literal_delta
#print axioms defect_minor
#print axioms explicit_minor
#print axioms broad_minor
#print axioms parity_obstruction

end BoundaryRank86
