import Std
/-! Independent all-bad quotient arrangement certificate over F13.
Three triangle lines fixed; each has at most one extra intersection slot.
Pairs of the at most six permitted sites, together with the three
vertex/opposite-parallel lines, exhaust the remaining candidate lines.
The checked predicate is the disjunction of the two analytic local
obstructions in the manuscript, not a stored arrangement table. -/
namespace Arrangement95
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev F := Nat
abbrev Point := F × F
abbrev Line := Nat
def ff : List F := List.range 13
def add (a b : F) : F := (a+b)%13
def sub (a b : F) : F := (a+13-b%13)%13
def mul (a b : F) : F := (a*b)%13
def inv (a : F) : F := [0,1,7,9,10,8,11,2,5,3,4,6,12][a%13]!
def div (a b : F) : F := mul a (inv b)
def pow (a : F) : Nat → F | 0 => 1 | n+1 => mul a (pow a n)
def sum (xs : List F) := xs.foldl add 0
def prod (xs : List F) := xs.foldl mul 1
def line (a b c : F) : Line := if a==0 then 169+div c b else 13*div b a+div c a
def abc (L : Line) : F × F × F := if L<169 then (1,L/13,L%13) else (0,1,L-169)
def through (P Q : Point) : Line :=
  let a := sub P.2 Q.2
  let b := sub Q.1 P.1
  line a b (add (mul a P.1) (mul b P.2))
def meet (L M : Line) : Option Point :=
  let (a,b,c) := abc L
  let (d,e,f) := abc M
  let D := sub (mul a e) (mul b d)
  if D==0 then none else
    some (div (sub (mul c e) (mul b f)) D, div (sub (mul a f) (mul c d)) D)
def param (L : Line) (P : Point) : F := if L<169 then P.2 else P.1
def triangle : List Line := [0,169,14]
def vertices : List Point := [(0,0),(1,0),(0,1)]
def vertexPar : List Line := [13,1,170]
def slots : List F := 0 :: (List.range 11).map (·+2)
def pairs {α : Type} : List α → List (α × α)
  | [] => []
  | a::xs => xs.map (fun x => (a,x)) ++ pairs xs

def candidates (s t u : F) : List Line :=
  let pts := (vertices ++ [(0,s),(t,0),(sub 1 u,u)]).eraseDups
  let ls := ((pairs pts).map (fun (P,Q) => through P Q) ++ vertexPar).eraseDups
  ls.filter fun L => !triangle.contains L &&
    ((triangle.zip [s,t,u]).all fun (M,k) =>
      match meet M L with
      | none => true
      | some P => [0,1,k].contains (param M P))

def choose {α : Type} : Nat → List α → List (List α)
  | 0, _ => [[]]
  | _+1, [] => []
  | n+1, a::xs => (choose n xs).map (a::·) ++ choose (n+1) xs

def profile (L : Line) (A : List Line) : List (F × Nat) :=
  let xs := A.filterMap fun M => (meet L M).map (param L)
  xs.eraseDups.map fun x => (x,xs.count x)

def localObstruction (ps : List (F × Nat)) : Bool :=
  if ps.length != 3 then false else
    let simple := (ps.filter (fun x => x.2==1)).map Prod.fst
    let triple := (ps.filter (fun x => x.2==3)).map Prod.fst
    (simple.length==2 && triple.length==1 &&
      add (simple.getD 0 0) (simple.getD 1 0)==mul 2 (triple.headD 0)) ||
    (ps.all (fun x => x.2==2) &&
      ps.any (fun a => ps.any (fun b => a.1 != b.1 &&
        ps.any (fun c => sub c.1 a.1==mul 4 (sub b.1 a.1)))))

def allBad (s t u : F) : List (List (List (F × Nat))) :=
  ((choose 5 (candidates s t u)).map fun bs =>
    let A := triangle ++ bs
    A.map (fun L => profile L A)).filter fun ps => ps.all (fun q => q.length<=3)

def goodSlot (s t u : F) : Bool := (allBad s t u).all (fun ps => ps.any localObstruction)

def eightSignCubes : List F := Id.run do
  let roots := [0,1,4]
  let U := fun s => prod (roots.map (sub s))
  let xs := ff.filter fun s => U s != 0
  let mut out := []
  for a in [4,9] do
    for b in [3,10] do
      for c in [1,12] do
        let R := fun s => sum ((roots.zip [a,b,c]).map fun (t,y) =>
          let other := roots.filter (· != t)
          let num := prod (other.map (sub s))
          let den := prod (other.map (sub t))
          mul y (div num den))
        let P := fun s => add (mul (pow s 2) (U s)) (R s)
        out := out ++ [sum (xs.map (fun s => div (pow (P s) 3) (U s)))]
  return out

theorem local_cube_values : eightSignCubes = [6,11,11,3,1,6,6,11] := by decide
theorem local_cube_nonzero : eightSignCubes.all (· != 0) = true := by decide
theorem slot_0_0 : slots.all (goodSlot 0 0) = true := by decide
theorem slot_0_2 : slots.all (goodSlot 0 2) = true := by decide
theorem slot_0_3 : slots.all (goodSlot 0 3) = true := by decide
theorem slot_0_4 : slots.all (goodSlot 0 4) = true := by decide
theorem slot_0_5 : slots.all (goodSlot 0 5) = true := by decide
theorem slot_0_6 : slots.all (goodSlot 0 6) = true := by decide
theorem slot_0_7 : slots.all (goodSlot 0 7) = true := by decide
theorem slot_0_8 : slots.all (goodSlot 0 8) = true := by decide
theorem slot_0_9 : slots.all (goodSlot 0 9) = true := by decide
theorem slot_0_10 : slots.all (goodSlot 0 10) = true := by decide
theorem slot_0_11 : slots.all (goodSlot 0 11) = true := by decide
theorem slot_0_12 : slots.all (goodSlot 0 12) = true := by decide
theorem slot_2_0 : slots.all (goodSlot 2 0) = true := by decide
theorem slot_2_2 : slots.all (goodSlot 2 2) = true := by decide
theorem slot_2_3 : slots.all (goodSlot 2 3) = true := by decide
theorem slot_2_4 : slots.all (goodSlot 2 4) = true := by decide
theorem slot_2_5 : slots.all (goodSlot 2 5) = true := by decide
theorem slot_2_6 : slots.all (goodSlot 2 6) = true := by decide
theorem slot_2_7 : slots.all (goodSlot 2 7) = true := by decide
theorem slot_2_8 : slots.all (goodSlot 2 8) = true := by decide
theorem slot_2_9 : slots.all (goodSlot 2 9) = true := by decide
theorem slot_2_10 : slots.all (goodSlot 2 10) = true := by decide
theorem slot_2_11 : slots.all (goodSlot 2 11) = true := by decide
theorem slot_2_12 : slots.all (goodSlot 2 12) = true := by decide
theorem slot_3_0 : slots.all (goodSlot 3 0) = true := by decide
theorem slot_3_2 : slots.all (goodSlot 3 2) = true := by decide
theorem slot_3_3 : slots.all (goodSlot 3 3) = true := by decide
theorem slot_3_4 : slots.all (goodSlot 3 4) = true := by decide
theorem slot_3_5 : slots.all (goodSlot 3 5) = true := by decide
theorem slot_3_6 : slots.all (goodSlot 3 6) = true := by decide
theorem slot_3_7 : slots.all (goodSlot 3 7) = true := by decide
theorem slot_3_8 : slots.all (goodSlot 3 8) = true := by decide
theorem slot_3_9 : slots.all (goodSlot 3 9) = true := by decide
theorem slot_3_10 : slots.all (goodSlot 3 10) = true := by decide
theorem slot_3_11 : slots.all (goodSlot 3 11) = true := by decide
theorem slot_3_12 : slots.all (goodSlot 3 12) = true := by decide
theorem slot_4_0 : slots.all (goodSlot 4 0) = true := by decide
theorem slot_4_2 : slots.all (goodSlot 4 2) = true := by decide
theorem slot_4_3 : slots.all (goodSlot 4 3) = true := by decide
theorem slot_4_4 : slots.all (goodSlot 4 4) = true := by decide
theorem slot_4_5 : slots.all (goodSlot 4 5) = true := by decide
theorem slot_4_6 : slots.all (goodSlot 4 6) = true := by decide
theorem slot_4_7 : slots.all (goodSlot 4 7) = true := by decide
theorem slot_4_8 : slots.all (goodSlot 4 8) = true := by decide
theorem slot_4_9 : slots.all (goodSlot 4 9) = true := by decide
theorem slot_4_10 : slots.all (goodSlot 4 10) = true := by decide
theorem slot_4_11 : slots.all (goodSlot 4 11) = true := by decide
theorem slot_4_12 : slots.all (goodSlot 4 12) = true := by decide
theorem slot_5_0 : slots.all (goodSlot 5 0) = true := by decide
theorem slot_5_2 : slots.all (goodSlot 5 2) = true := by decide
theorem slot_5_3 : slots.all (goodSlot 5 3) = true := by decide
theorem slot_5_4 : slots.all (goodSlot 5 4) = true := by decide
theorem slot_5_5 : slots.all (goodSlot 5 5) = true := by decide
theorem slot_5_6 : slots.all (goodSlot 5 6) = true := by decide
theorem slot_5_7 : slots.all (goodSlot 5 7) = true := by decide
theorem slot_5_8 : slots.all (goodSlot 5 8) = true := by decide
theorem slot_5_9 : slots.all (goodSlot 5 9) = true := by decide
theorem slot_5_10 : slots.all (goodSlot 5 10) = true := by decide
theorem slot_5_11 : slots.all (goodSlot 5 11) = true := by decide
theorem slot_5_12 : slots.all (goodSlot 5 12) = true := by decide
theorem slot_6_0 : slots.all (goodSlot 6 0) = true := by decide
theorem slot_6_2 : slots.all (goodSlot 6 2) = true := by decide
theorem slot_6_3 : slots.all (goodSlot 6 3) = true := by decide
theorem slot_6_4 : slots.all (goodSlot 6 4) = true := by decide
theorem slot_6_5 : slots.all (goodSlot 6 5) = true := by decide
theorem slot_6_6 : slots.all (goodSlot 6 6) = true := by decide
theorem slot_6_7 : slots.all (goodSlot 6 7) = true := by decide
theorem slot_6_8 : slots.all (goodSlot 6 8) = true := by decide
theorem slot_6_9 : slots.all (goodSlot 6 9) = true := by decide
theorem slot_6_10 : slots.all (goodSlot 6 10) = true := by decide
theorem slot_6_11 : slots.all (goodSlot 6 11) = true := by decide
theorem slot_6_12 : slots.all (goodSlot 6 12) = true := by decide
theorem slot_7_0 : slots.all (goodSlot 7 0) = true := by decide
theorem slot_7_2 : slots.all (goodSlot 7 2) = true := by decide
theorem slot_7_3 : slots.all (goodSlot 7 3) = true := by decide
theorem slot_7_4 : slots.all (goodSlot 7 4) = true := by decide
theorem slot_7_5 : slots.all (goodSlot 7 5) = true := by decide
theorem slot_7_6 : slots.all (goodSlot 7 6) = true := by decide
theorem slot_7_7 : slots.all (goodSlot 7 7) = true := by decide
theorem slot_7_8 : slots.all (goodSlot 7 8) = true := by decide
theorem slot_7_9 : slots.all (goodSlot 7 9) = true := by decide
theorem slot_7_10 : slots.all (goodSlot 7 10) = true := by decide
theorem slot_7_11 : slots.all (goodSlot 7 11) = true := by decide
theorem slot_7_12 : slots.all (goodSlot 7 12) = true := by decide
theorem slot_8_0 : slots.all (goodSlot 8 0) = true := by decide
theorem slot_8_2 : slots.all (goodSlot 8 2) = true := by decide
theorem slot_8_3 : slots.all (goodSlot 8 3) = true := by decide
theorem slot_8_4 : slots.all (goodSlot 8 4) = true := by decide
theorem slot_8_5 : slots.all (goodSlot 8 5) = true := by decide
theorem slot_8_6 : slots.all (goodSlot 8 6) = true := by decide
theorem slot_8_7 : slots.all (goodSlot 8 7) = true := by decide
theorem slot_8_8 : slots.all (goodSlot 8 8) = true := by decide
theorem slot_8_9 : slots.all (goodSlot 8 9) = true := by decide
theorem slot_8_10 : slots.all (goodSlot 8 10) = true := by decide
theorem slot_8_11 : slots.all (goodSlot 8 11) = true := by decide
theorem slot_8_12 : slots.all (goodSlot 8 12) = true := by decide
theorem slot_9_0 : slots.all (goodSlot 9 0) = true := by decide
theorem slot_9_2 : slots.all (goodSlot 9 2) = true := by decide
theorem slot_9_3 : slots.all (goodSlot 9 3) = true := by decide
theorem slot_9_4 : slots.all (goodSlot 9 4) = true := by decide
theorem slot_9_5 : slots.all (goodSlot 9 5) = true := by decide
theorem slot_9_6 : slots.all (goodSlot 9 6) = true := by decide
theorem slot_9_7 : slots.all (goodSlot 9 7) = true := by decide
theorem slot_9_8 : slots.all (goodSlot 9 8) = true := by decide
theorem slot_9_9 : slots.all (goodSlot 9 9) = true := by decide
theorem slot_9_10 : slots.all (goodSlot 9 10) = true := by decide
theorem slot_9_11 : slots.all (goodSlot 9 11) = true := by decide
theorem slot_9_12 : slots.all (goodSlot 9 12) = true := by decide
theorem slot_10_0 : slots.all (goodSlot 10 0) = true := by decide
theorem slot_10_2 : slots.all (goodSlot 10 2) = true := by decide
theorem slot_10_3 : slots.all (goodSlot 10 3) = true := by decide
theorem slot_10_4 : slots.all (goodSlot 10 4) = true := by decide
theorem slot_10_5 : slots.all (goodSlot 10 5) = true := by decide
theorem slot_10_6 : slots.all (goodSlot 10 6) = true := by decide
theorem slot_10_7 : slots.all (goodSlot 10 7) = true := by decide
theorem slot_10_8 : slots.all (goodSlot 10 8) = true := by decide
theorem slot_10_9 : slots.all (goodSlot 10 9) = true := by decide
theorem slot_10_10 : slots.all (goodSlot 10 10) = true := by decide
theorem slot_10_11 : slots.all (goodSlot 10 11) = true := by decide
theorem slot_10_12 : slots.all (goodSlot 10 12) = true := by decide
theorem slot_11_0 : slots.all (goodSlot 11 0) = true := by decide
theorem slot_11_2 : slots.all (goodSlot 11 2) = true := by decide
theorem slot_11_3 : slots.all (goodSlot 11 3) = true := by decide
theorem slot_11_4 : slots.all (goodSlot 11 4) = true := by decide
theorem slot_11_5 : slots.all (goodSlot 11 5) = true := by decide
theorem slot_11_6 : slots.all (goodSlot 11 6) = true := by decide
theorem slot_11_7 : slots.all (goodSlot 11 7) = true := by decide
theorem slot_11_8 : slots.all (goodSlot 11 8) = true := by decide
theorem slot_11_9 : slots.all (goodSlot 11 9) = true := by decide
theorem slot_11_10 : slots.all (goodSlot 11 10) = true := by decide
theorem slot_11_11 : slots.all (goodSlot 11 11) = true := by decide
theorem slot_11_12 : slots.all (goodSlot 11 12) = true := by decide
theorem slot_12_0 : slots.all (goodSlot 12 0) = true := by decide
theorem slot_12_2 : slots.all (goodSlot 12 2) = true := by decide
theorem slot_12_3 : slots.all (goodSlot 12 3) = true := by decide
theorem slot_12_4 : slots.all (goodSlot 12 4) = true := by decide
theorem slot_12_5 : slots.all (goodSlot 12 5) = true := by decide
theorem slot_12_6 : slots.all (goodSlot 12 6) = true := by decide
theorem slot_12_7 : slots.all (goodSlot 12 7) = true := by decide
theorem slot_12_8 : slots.all (goodSlot 12 8) = true := by decide
theorem slot_12_9 : slots.all (goodSlot 12 9) = true := by decide
theorem slot_12_10 : slots.all (goodSlot 12 10) = true := by decide
theorem slot_12_11 : slots.all (goodSlot 12 11) = true := by decide
theorem slot_12_12 : slots.all (goodSlot 12 12) = true := by decide

#eval slots.map (fun s => (slots.flatMap (fun t => slots.map (fun u => (allBad s t u).length))).foldl (·+·) 0)
#print axioms local_cube_values
#print axioms local_cube_nonzero
#print axioms slot_0_0
#print axioms slot_0_2
#print axioms slot_0_3
#print axioms slot_0_4
#print axioms slot_0_5
#print axioms slot_0_6
#print axioms slot_0_7
#print axioms slot_0_8
#print axioms slot_0_9
#print axioms slot_0_10
#print axioms slot_0_11
#print axioms slot_0_12
#print axioms slot_2_0
#print axioms slot_2_2
#print axioms slot_2_3
#print axioms slot_2_4
#print axioms slot_2_5
#print axioms slot_2_6
#print axioms slot_2_7
#print axioms slot_2_8
#print axioms slot_2_9
#print axioms slot_2_10
#print axioms slot_2_11
#print axioms slot_2_12
#print axioms slot_3_0
#print axioms slot_3_2
#print axioms slot_3_3
#print axioms slot_3_4
#print axioms slot_3_5
#print axioms slot_3_6
#print axioms slot_3_7
#print axioms slot_3_8
#print axioms slot_3_9
#print axioms slot_3_10
#print axioms slot_3_11
#print axioms slot_3_12
#print axioms slot_4_0
#print axioms slot_4_2
#print axioms slot_4_3
#print axioms slot_4_4
#print axioms slot_4_5
#print axioms slot_4_6
#print axioms slot_4_7
#print axioms slot_4_8
#print axioms slot_4_9
#print axioms slot_4_10
#print axioms slot_4_11
#print axioms slot_4_12
#print axioms slot_5_0
#print axioms slot_5_2
#print axioms slot_5_3
#print axioms slot_5_4
#print axioms slot_5_5
#print axioms slot_5_6
#print axioms slot_5_7
#print axioms slot_5_8
#print axioms slot_5_9
#print axioms slot_5_10
#print axioms slot_5_11
#print axioms slot_5_12
#print axioms slot_6_0
#print axioms slot_6_2
#print axioms slot_6_3
#print axioms slot_6_4
#print axioms slot_6_5
#print axioms slot_6_6
#print axioms slot_6_7
#print axioms slot_6_8
#print axioms slot_6_9
#print axioms slot_6_10
#print axioms slot_6_11
#print axioms slot_6_12
#print axioms slot_7_0
#print axioms slot_7_2
#print axioms slot_7_3
#print axioms slot_7_4
#print axioms slot_7_5
#print axioms slot_7_6
#print axioms slot_7_7
#print axioms slot_7_8
#print axioms slot_7_9
#print axioms slot_7_10
#print axioms slot_7_11
#print axioms slot_7_12
#print axioms slot_8_0
#print axioms slot_8_2
#print axioms slot_8_3
#print axioms slot_8_4
#print axioms slot_8_5
#print axioms slot_8_6
#print axioms slot_8_7
#print axioms slot_8_8
#print axioms slot_8_9
#print axioms slot_8_10
#print axioms slot_8_11
#print axioms slot_8_12
#print axioms slot_9_0
#print axioms slot_9_2
#print axioms slot_9_3
#print axioms slot_9_4
#print axioms slot_9_5
#print axioms slot_9_6
#print axioms slot_9_7
#print axioms slot_9_8
#print axioms slot_9_9
#print axioms slot_9_10
#print axioms slot_9_11
#print axioms slot_9_12
#print axioms slot_10_0
#print axioms slot_10_2
#print axioms slot_10_3
#print axioms slot_10_4
#print axioms slot_10_5
#print axioms slot_10_6
#print axioms slot_10_7
#print axioms slot_10_8
#print axioms slot_10_9
#print axioms slot_10_10
#print axioms slot_10_11
#print axioms slot_10_12
#print axioms slot_11_0
#print axioms slot_11_2
#print axioms slot_11_3
#print axioms slot_11_4
#print axioms slot_11_5
#print axioms slot_11_6
#print axioms slot_11_7
#print axioms slot_11_8
#print axioms slot_11_9
#print axioms slot_11_10
#print axioms slot_11_11
#print axioms slot_11_12
#print axioms slot_12_0
#print axioms slot_12_2
#print axioms slot_12_3
#print axioms slot_12_4
#print axioms slot_12_5
#print axioms slot_12_6
#print axioms slot_12_7
#print axioms slot_12_8
#print axioms slot_12_9
#print axioms slot_12_10
#print axioms slot_12_11
#print axioms slot_12_12

end Arrangement95
