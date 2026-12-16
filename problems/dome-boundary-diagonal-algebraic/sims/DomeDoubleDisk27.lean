import Std

namespace DomeDoubleDisk27

def disk : List (List Nat) :=
  [[6,0,1],[6,1,2],[6,2,3],[6,3,4],[6,4,0],
   [5,1,2],[5,2,3],[5,3,4]]

def mirrorLabel : Nat → Nat
  | 0 => 5 | 5 => 0 | 1 => 1 | 4 => 4
  | 2 => 7 | 3 => 8 | 6 => 9 | a => a

def mirrorDisk : List (List Nat) := disk.map (List.map mirrorLabel)
def mesh : List (List Nat) := disk ++ mirrorDisk

def pair (a b : Nat) : Nat × Nat := (min a b,max a b)
def triEdges : List Nat → List (Nat × Nat)
  | [a,b,c] => [pair a b,pair b c,pair c a]
  | _ => []
def allEdges (f : List (List Nat)) := f.flatMap triEdges
def edgeSet (f : List (List Nat)) := (allEdges f).eraseDups

def boundary : List (Nat × Nat) := [pair 4 5,pair 5 1,pair 1 0,pair 0 4]
def interface := (edgeSet disk).filter fun e => (edgeSet mirrorDisk).contains e

theorem face_count : mesh.length = 16 := by decide
theorem vertex_count : (mesh.flatten.eraseDups).length = 10 := by decide
theorem edge_count : (edgeSet mesh).length = 24 := by decide
theorem edge_incidence : (edgeSet mesh).all (fun e => (allEdges mesh).count e == 2) = true := by decide
theorem interface_exact : interface.all (fun e => boundary.contains e) = true ∧
    boundary.all (fun e => interface.contains e) = true := by decide

theorem proper_distinct_faces :
    mesh.all (fun f => f.length == 3 && f.eraseDups.length == 3) = true ∧
      (mesh.map (fun f => (f.foldl min 99, f.foldl max 0, f.foldl (· + ·) 0))).eraseDups.length = 16 := by decide

def linkEdges (v : Nat) : List (Nat × Nat) :=
  (mesh.filter (fun f => f.contains v)).filterMap fun f =>
    match f.filter (fun w => w != v) with
    | [a,b] => some (pair a b)
    | _ => none

def links : List (List Nat) :=
  [[1,6,4,8,7],[0,6,2,5,9,7],[1,6,3,5],[2,6,4,5],[0,6,3,5,9,8],[1,2,3,4,9],[0,1,2,3,4],[0,1,9,8],[0,7,9,4],[1,5,4,8,7]]

def cycleEdges (l : List Nat) : List (Nat × Nat) :=
  (l.zip (l.drop 1 ++ l.take 1)).map fun (a,b) => pair a b

def sameSet (a b : List (Nat × Nat)) : Bool :=
  a.all (fun e => b.contains e) && b.all (fun e => a.contains e)

theorem vertex_links : (List.range 10).all (fun v =>
    let l := links[v]!
    l.eraseDups.length == l.length && sameSet (cycleEdges l) (linkEdges v)) = true := by decide

theorem reflection_scalar (q t d n : Rat) (h : t*n = 2*d) :
    q - 2*t*d + t*t*n = q := by
  grind

def signs : List Int := [-1,1]
def det7 (sx0 sx1 sy0 sy1 sz v : Int) : Int :=
  let h : Int := 2
  let u := (sx1-sx0)*h
  let w := (sy1-sy0)*h
  ((1-u*w)*((1-h)*sz*h+v)+(1-h)*(u+w+2)) % 7

def signPatterns : List (Int × Int × Int × Int × Int) :=
  signs.flatMap fun a => signs.flatMap fun b => signs.flatMap fun c =>
    signs.flatMap fun d => signs.map fun e => (a,b,c,d,e)

theorem two_root_det_guard : signPatterns.all (fun (a,b,c,d,e) =>
  det7 a b c d e 4 != 0 || det7 a b c d e 3 != 0) = true := by decide

#print axioms face_count
#print axioms vertex_count
#print axioms edge_count
#print axioms edge_incidence
#print axioms interface_exact
#print axioms proper_distinct_faces
#print axioms vertex_links
#print axioms reflection_scalar
#print axioms two_root_det_guard

end DomeDoubleDisk27
