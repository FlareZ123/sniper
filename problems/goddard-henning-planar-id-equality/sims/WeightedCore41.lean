import Std

namespace WeightedCore41
abbrev Pair := Nat × Nat × Nat

def bits (n s : Nat) : List Nat := (List.range n).filter (fun i => s.testBit i)
def count (n s : Nat) : Nat := (bits n s).length
def hasPair (ps : List Pair) (s : Nat) : Bool := ps.any fun (u,v,_) => s.testBit u && s.testBit v
def weightAt (ps : List Pair) (i : Nat) : Nat :=
  (ps.map fun (u,v,w) => if i == u || i == v then w else 0).sum
def hitWeight (ps : List Pair) (s : Nat) : Nat :=
  (ps.map fun (u,v,w) => if s.testBit u || s.testBit v then w else 0).sum

def rows (_b : Nat) (rs : List Nat) (j : Nat) : Nat :=
  ((List.range rs.length).map fun i => if (rs[i]!).testBit j then 2^i else 0).sum

def encode (b : Nat) (rs : List Nat) : Nat :=
  ((List.range rs.length).map fun i => rs[i]! * 2^(b*i)).sum

def options (b : Nat) (pa pb : List Pair) (i : Nat) : List Nat :=
  (List.range (2^b)).filter fun r => count b r >= 2 && count b r + weightAt pa i >= 3 && hasPair pb r

def choices (a b : Nat) (pa pb : List Pair) : List (List Nat) :=
  (List.range a).foldr (fun i acc => (options b pa pb i).flatMap fun r => acc.map (r :: ·)) [[]]

def necessary (a b : Nat) (pa pb : List Pair) (rs : List Nat) : Bool :=
  let cs := (List.range b).map (rows b rs)
  let e := (rs.map (count b)).sum
  e <= 2*(a+b)-4 &&
  (List.range b).all (fun j => count a cs[j]! >= 2 && count a cs[j]! + weightAt pb j >= 3 && hasPair pa cs[j]!) &&
  (List.range a).all (fun i => (List.range a).all (fun j => (List.range a).all (fun k =>
    if i < j && j < k then count b (rs[i]! &&& rs[j]! &&& rs[k]!) < 3 else true)))

def complementary (a b : Nat) (rs : List Nat) (s : Nat) : Nat :=
  ((List.range b).map fun j =>
    if (bits a s).all (fun i => !(rs[i]!.testBit j)) then 2^j else 0).sum

def maximal (a b : Nat) (rs : List Nat) (s t : Nat) : Bool :=
  (List.range a).all fun i => s.testBit i || (bits b t).any (fun j => rs[i]!.testBit j)

def costOK (m a b : Nat) (pa pb : List Pair) (rs : List Nat) : Bool :=
  (List.range (2^a)).all fun s =>
    let t := complementary a b rs s
    if maximal a b rs s t then
      count a s + count b t + (pa.map Prod.snd |>.map Prod.snd).sum + (pb.map Prod.snd |>.map Prod.snd).sum >=
        m + hitWeight pa s + hitWeight pb t
    else true

def connected (a b : Nat) (pa pb : List Pair) (rs : List Nat) : Bool :=
  let adj := fun u v => if u < a && v >= a then rs[u]!.testBit (v-a)
    else if v < a && u >= a then rs[v]!.testBit (u-a)
    else if u < a && v < a then pa.any (fun (x,y,_) => (u == x && v == y) || (u == y && v == x))
    else pb.any (fun (x,y,_) => (u-a == x && v-a == y) || (u-a == y && v-a == x))
  let step := fun s => (List.range (a+b)).filter fun u => s.contains u || s.any (adj u)
  ((List.range (a+b)).foldl (fun s _ => step s) [0]).length == a+b

def survivors (m a b : Nat) (pa pb : List Pair) : List Nat :=
  ((choices a b pa pb).filter (fun rs => necessary a b pa pb rs && connected a b pa pb rs && costOK m a b pa pb rs)).map (encode b)

def p3 : List Pair := [(0,2,2),(1,2,2)]
def p35 : List Pair := [(0,2,2),(1,2,3)]
def p4 : List Pair := [(1,3,2),(2,3,2)]
def p45 : List Pair := [(1,3,2),(2,3,3)]
def m4 : List Pair := [(0,3,2),(1,2,2)]
def m45 : List Pair := [(0,3,2),(1,2,3)]

set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem m7p3p3 : survivors 7 3 3 p3 p3 = [] := by decide
theorem m8p3p3 : survivors 8 3 3 p35 p35 = [510] := by decide
theorem m8p3p4 : survivors 8 3 4 p3 p45 = [] := by decide
theorem m8p3m4 : survivors 8 3 4 p3 m45 = [4086,3951] := by decide
theorem m8p4p4 : survivors 8 4 4 p4 p4 = [] := by decide
theorem m8p4m4 : survivors 8 4 4 p4 m4 = [] := by decide
theorem m8m4p4 : survivors 8 4 4 m4 p4 = [] := by decide
def partialSurvivors (m a b : Nat) (pa pb : List Pair) (r : Nat) : List Nat :=
  (((List.range a).drop 1 |>.foldr (fun i acc => (options b pa pb i).flatMap fun s => acc.map (s :: ·)) [[]]).map (r :: ·) |>.filter (fun rs => necessary a b pa pb rs && connected a b pa pb rs && costOK m a b pa pb rs)).map (encode b)

theorem firstRows : options 4 m4 m4 0 = [6,7,9,11,13,14,15] := by decide
theorem prefix6 : partialSurvivors 8 4 4 m4 m4 6 = [28662] := by decide
theorem prefix7 : partialSurvivors 8 4 4 m4 m4 7 = [] := by decide
theorem prefix9 : partialSurvivors 8 4 4 m4 m4 9 = [40953] := by decide
theorem prefix11 : partialSurvivors 8 4 4 m4 m4 11 = [] := by decide
theorem prefix13 : partialSurvivors 8 4 4 m4 m4 13 = [] := by decide
theorem prefix14 : partialSurvivors 8 4 4 m4 m4 14 = [] := by decide
theorem prefix15 : partialSurvivors 8 4 4 m4 m4 15 = [63087,63903] := by decide

#print axioms m7p3p3
#print axioms m8p3p3
#print axioms m8p3p4
#print axioms m8p3m4
#print axioms m8p4p4
#print axioms m8p4m4
#print axioms m8m4p4
#print axioms firstRows
#print axioms prefix6
#print axioms prefix7
#print axioms prefix9
#print axioms prefix11
#print axioms prefix13
#print axioms prefix14
#print axioms prefix15
end WeightedCore41
