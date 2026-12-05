import Lean

/- Finite rank-four obstruction, over F_3. Points are nonzero four-bit
masks; the standard basis points are implicit. See accompanying proof. -/
namespace WeakLift
abbrev Vec := List Int
abbrev Entry := Nat × Vec

def rows : List Nat := [0,1,2,3]
def bit (p i : Nat) : Int := if p.testBit i then 1 else 0

def choose {α : Type} : Nat → List α → List (List α)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, a::as => (choose k as).map (a::·) ++ choose (k+1) as

def det : Nat → List (List Int) → Int
  | 0, _ => 1
  | _+1, [] => 0
  | k+1, a::as => ((a.zipIdx).map fun (v,i) =>
      (if i % 2 = 0 then v else -v) * det k (as.map fun row => row.take i ++ row.drop (i+1))).foldl (· + ·) 0

def binMinor (es : List Entry) (rs : List Nat) : Int :=
  det rs.length (rs.map fun i => es.map fun e => bit e.1 i)
def ternMinor (es : List Entry) (rs : List Nat) : Int :=
  det rs.length (rs.map fun i => es.map fun e => e.2[i]!)
def valid (es : List Entry) : Bool :=
  (choose es.length rows).all fun rs =>
    binMinor es rs % 2 == 0 || ternMinor es rs % 3 != 0

def extendOK (e : Entry) (as : List Entry) : Bool :=
  [1,2,3].all fun k => (choose k as).all fun es => valid (e::es)

def products : List (List Int) → List Vec
  | [] => [[]]
  | a::as => a.flatMap fun x => (products as).map (x::·)

def domain (p : Nat) : List Vec :=
  if p = 15 then [[1,1,1,1]] else
  let first := (rows.find? fun i => p.testBit i).getD 0
  products (rows.map fun i => if i = first then [1] else if p.testBit i then [-1,1] else [-1,0,1])

def existsLift : List Nat → List Entry → Bool
  | [], _ => true
  | p::ps, as => (domain p).any fun v => extendOK (p,v) as && existsLift ps ((p,v)::as)

def points14 : List Nat := [15,3,5,6,7,9,10,11,12,13]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
 theorem noNormalizedLift14 : existsLift points14 [] = false := by native_decide

#print axioms noNormalizedLift14
#eval existsLift points14 []
end WeakLift
