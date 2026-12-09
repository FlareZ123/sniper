import Std

/-! Independent finite checks of the combinatorial cores in Agent 4's
McInnis Q7.1.8 manuscript. Not a formalization of arbitrary-length branch
propagation or the full theorem. All checks use kernel reduction, not native_decide. -/
namespace McInnisCycleCore4

abbrev Word := List Nat

def ids : List Nat := [0,1,2,3]
def colors : List Nat := [0,1,2]
def pis : List Word := [[1,0,3,2],[1,2,3,0]]
def idx (w : Word) (i : Nat) : Nat := w[i]!
def inv (p : Word) (i : Nat) : Nat := (ids.find? (fun j => idx p j == i)).getD 0
def third (a b : Nat) : Nat := 3-a-b

def words (k : Nat) : Nat -> List Word
  | 0 => [[]]
  | n+1 => (List.range k).flatMap (fun x => (words k n).map (fun xs => x::xs))

def proper (p w : Word) : Bool := ids.all (fun i => idx w i != idx w (inv p i))
def properWords (p : Word) (k : Nat) : List Word := (words k 4).filter (proper p)
def extra (p w : Word) (i : Nat) : Nat := third (idx w i) (idx w (inv p i))
def high (p : Word) (i j : Nat) : Bool := i != j && idx p i != j

-- m=1: both excluded colors differ, yet off-diagonal equalities force coincidence.
def m1Ok (c y : Word) : Bool :=
  ids.all (fun i => idx c i != idx y i &&
    ids.all (fun j => i == j || idx c i == idx y j))

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem m1Core : (words 3 4).all (fun c => (words 3 4).all (fun y => !(m1Ok c y))) = true := by decide

-- m=2: (6) determines d_i,s_i from one bit per label; (7) must hold on high profiles.
def m2Ok (p c y sig : Word) : Bool :=
  let e := extra p c
  let f := extra p y
  let d := fun i => if idx sig i == 0 then idx y i else f i
  let s := fun i => if idx sig i == 0 then e i else idx c i
  ids.all (fun i => ids.all (fun j =>
    (!high p i j || d i == (if idx c i == s j then f j else idx y j)) &&
    (!high p j i || s j == (if idx y j == d i then e i else idx c i))))

theorem m2Core : pis.all (fun p => (properWords p 3).all (fun c =>
    (properWords p 3).all (fun y => (words 2 4).all (fun sig => !(m2Ok p c y sig))))) = true := by decide

-- m=3: if all three C colors occur, majority and middle-prefix constraints
-- force incompatible images of rows indexed by the third color.
def usesThree (w : Word) : Bool := colors.all (fun x => w.contains x)
def compressionOk (p c d : Word) : Bool :=
  ids.all (fun i => idx d (extra p c i) != idx d (idx c i) &&
    ids.all (fun j => extra p c i != extra p c j || idx d (idx c i) == idx d (idx c j)))

theorem m3Compression : pis.all (fun p => (properWords p 3).all (fun c =>
    !usesThree c || (words 3 3).all (fun d => !(compressionOk p c d)))) = true := by decide

-- After compression there are two used colors on each side, relabeled 0,1.
-- d and s give the respective majorities. Entries are (C,Y,M(C,Y)).
abbrev Entry := Nat × Nat × Nat

def forcedEntries (p c y d s : Word) : List Entry :=
  let di := fun i => idx d (idx c i)
  let si := fun i => idx s (idx y i)
  ids.flatMap (fun i =>
    [(idx c i, 2, di i), (2, idx y i, si i), (2, 2, third (di i) (si i))] ++
    (ids.filter (high p i)).flatMap (fun j =>
      ((colors.filter (fun v => v != (if di i == si j then 2 else idx y j))).map
        (fun v => (idx c i, v, di i))) ++
      ((colors.filter (fun u => u != (if di j == si i then 2 else idx c j))).map
        (fun u => (u, idx y i, si i)))))

def compatible (es : List Entry) : Bool := es.all (fun e => es.all (fun f =>
  e.1 != f.1 || e.2.1 != f.2.1 || e.2.2 == f.2.2))

def m3Ok (p c y d s : Word) : Bool :=
  ids.all (fun i => idx d (idx c i) != idx s (idx y i)) && compatible (forcedEntries p c y d s)

theorem m3BinaryCore : pis.all (fun p => (properWords p 2).all (fun c =>
    (properWords p 2).all (fun y => (words 3 2).all (fun d =>
      (words 3 2).all (fun s => !(m3Ok p c y d s)))))) = true := by decide

-- Arithmetic tables underlying Sections 3 and 5, with a row-bound improvement
-- when every endpoint is good and there is a single strong left row.
abbrev Profile := Nat × Nat -- good, strong

def ordinary : List Profile := [(3,3),(3,2),(4,1)]
def asymmetric : List Profile := [(2,2),(2,2),(3,1),(3,2)]
def unionBound (a b : Profile) : Nat := a.2*b.1 + a.1*b.2 - a.2*b.2
def rowBound (a b : Profile) : Nat := a.2*b.1 + (a.1-a.2)*2
def bound (a b : Profile) : Nat := max (unionBound a b) (rowBound a b)

theorem ordinaryTable : ordinary.map (fun a => ordinary.map (bound a)) =
  [[9,9,12],[9,8,10],[12,9,10]] := by decide

theorem asymmetricTable : asymmetric.map (fun a => ordinary.map (bound a)) =
  [[6,6,8],[6,6,8],[9,7,8],[9,8,10]] := by decide

#print axioms m1Core
#print axioms m2Core
#print axioms m3Compression
#print axioms m3BinaryCore
#print axioms ordinaryTable
#print axioms asymmetricTable
end McInnisCycleCore4
