import Std

/-! Arithmetic replay of the cubic shifted-moment certificates.
The real-polynomial Bernstein identity and completeness of the local graph
enumeration are proved in the accompanying manuscript, not formalized here.
This file checks polynomial subinterval coefficient signs and moment bounds
with exact integer arithmetic; it imports no Mathlib or external axioms. -/

set_option maxRecDepth 10000
set_option maxHeartbeats 0

def tracePolys : List (List Int) := [
 [794336,1997734,568744,-467567,65226,33733,-7906],
 [183785,1219698,1630534,-254472,-224586,17332,12801],
 [118326,891507,1282767,-87905,-84039],
 [-384052,-113947,1389665,119899,-101609],
 [-214997,420424,1778154,47037,-237587,-6301,12970],
 [774001,2017611,644114,-558405,74755,48510,-11539],
 [985384,2118940,-124372,-711864,284493,69067,-27256],
 [999000,2000222,-110667,-185210,74025]]

def lowPolys : List (List Int) := [
 [-213941,392102,503099,-86640,-84270,2728,4130],
 [-131035,443964,275503,-75368,-25340],
 [-63508,595899,85984,-208633,33246,16096,-4772]]

def highPolys : List (List Int) := [
 [-36188,216037,199665,-35297,-17986],
 [-68374,166141,234413,11110,-17564,-5354,-168]]

-- Endpoints are scaled by 128; target coefficients are scaled by 900.
abbrev Piece := Int × Int × List Int

def tracePieces : List Piece := [(-384,-64,[-900,-1800]),(-64,384,[900,1800])]
def q : List Int := [0,300,275,-50,-25]
def tl : List Int := [0,150,150]
def tr : List Int := [1800,-150,-150]
def lowPieces : List Piece := [(-384,-128,q),(-128,0,[0,972,972]),(0,256,q),(256,384,tr)]
def highPieces : List Piece := [(-384,-128,tl),(-128,0,[0,324,324]),(0,256,tl),(256,384,q)]

def fact : Nat → Nat
 | 0 => 1
 | n+1 => (n+1)*fact n

def choose (n k : Nat) : Nat := if k≤n then fact n / (fact k * fact (n-k)) else 0

def isum (l : List Int) : Int := l.foldl (· + ·) 0

def powCoeff (p base : List Int) (a b : Int) (d j : Nat) : Int :=
 isum ((List.range (d+1)).map fun k =>
  if j≤k then
   let c := (base[k]?.getD 0)*1000000 - (p[k]?.getD 0)*900
   c * Int.ofNat (choose k j) * a^(k-j) * (b-a)^j * (128:Int)^(d-k)
  else 0)

def bernCoeff (p base : List Int) (a b : Int) (d i : Nat) : Int :=
 isum ((List.range (i+1)).map fun j =>
  powCoeff p base a b d j * Int.ofNat (choose i j) * Int.ofNat (fact d / choose d j))

def intervalOK (p base : List Int) (a b : Int) : Bool :=
 let d := max p.length base.length - 1
 (List.range (d+1)).all fun i => bernCoeff p base a b d i ≥ 0

def subdivisionOK (p base : List Int) (a b : Int) : Nat → Bool
 | 0 => intervalOK p base a b
 | f+1 => intervalOK p base a b ||
    let mid := (a+b)/2
    (subdivisionOK p base a mid f && subdivisionOK p base mid b f)

def allPolyOK (ps : List (List Int)) (pieces : List Piece) : Bool :=
 ps.all fun p => pieces.all fun (a,b,base) => subdivisionOK p base a b 6

theorem trace_bernstein : allPolyOK tracePolys tracePieces = true := by decide
theorem low_bernstein : allPolyOK lowPolys lowPieces = true := by decide
theorem high_bernstein : allPolyOK highPolys highPieces = true := by decide

#print axioms trace_bernstein
#print axioms low_bernstein
#print axioms high_bernstein

abbrev Edge := Nat × Nat

def pairs : List Nat → List Edge
 | [] => []
 | a::as => (as.map fun b => (a,b)) ++ pairs as

def subsets {α : Type} : List α → List (List α)
 | [] => [[]]
 | a::as => let ss := subsets as; ss ++ ss.map (a::·)

def place (a : Nat) : List (List Nat) → List (List (List Nat))
 | [] => []
 | b::bs => (if b.length < 3 && !b.contains a then [(a::b)::bs] else []) ++
             (place a bs).map (b::·)

def partitions : List Nat → List (List (List Nat))
 | [] => [[]]
 | a::as => (partitions as).flatMap fun bs => ([a]::bs)::place a bs

def incident (e : Edge) (v : Nat) : Bool := e.1 == v || e.2 == v

def deg (es : List Edge) (v : Nat) : Nat := (es.filter fun e => incident e v).length

def stubs (cap : Nat) (es : List Edge) (vs : List Nat) : List Nat :=
 vs.flatMap fun v => List.replicate (cap-deg es v) v

def advance (n : Nat) (es : List Edge) (v : List Int) : List Int :=
 (List.range n).map fun i => isum (es.map fun (a,b) =>
  if a==i then v[b]?.getD 0 else if b==i then v[a]?.getD 0 else 0)

def dot (a b : List Int) : Int := isum (List.zipWith (· * ·) a b)

def badMoment : List Int := [1,0,3,4,19,40,147]
def tipsMoment : List Int := [1,0,3,2,21]

def traceRefine : List (Int × Int) := [(0,19),(0,21),(0,23),(2,17),(2,19),(2,21),(4,19)]
def lowRefine : List (Int × Int) := [(2,19),(2,21),(4,17),(4,19)]
def highRefine : List (Int × Int) := [(4,19)]

def checkMoment (ps : List (List Int)) (threshold : List Int → Int) (m : List Int) : Bool :=
 ps.any fun p => p.length ≤ m.length && dot p m ≥ threshold m

def traceThreshold (m : List Int) : Int := if m==badMoment then 2440000 else if m.take 5==tipsMoment then 2670000 else 2510000

def lowThreshold (m : List Int) : Int := if m==badMoment then 62000 else if m.take 5==tipsMoment then 142000 else 105000

def highThreshold (_ : List Int) : Int := 105000

def checkSkeleton (ps : List (List Int)) (threshold : List Int → Int)
    (refine : List (Int × Int)) (skipK33 : Bool) (inside : List Edge) (blocks : List (List Nat)) : Bool :=
 let k := blocks.length
 let n := 4+k
 let root : List Edge := [(0,1),(0,2),(0,3)]
 let depth2 := (List.range k).map (·+4)
 let es := root ++ inside ++ ((List.range k).flatMap fun i => (blocks[i]?.getD []).map fun a => (a,i+4))
 let v1 := advance n es (1 :: List.replicate (n-1) 0)
 let v2 := advance n es v1
 let m3 := dot v1 v2
 let m4 := dot v2 v2
 let m := [1,0,3,m3,m4]
 if m3==6 then m4==21
 else if skipK33 && m3==0 && m4==27 then true
 else if !refine.contains (m3,m4) then checkMoment ps threshold m
 else (subsets (pairs depth2)).all fun extra =>
  let es' := es ++ extra
  if !(depth2.all fun i => deg es' i ≤ 3) then true
  else
   let v3 := advance n es' v2
   let m5 := dot v2 v3
   let m6 := dot v3 v3
   (partitions (stubs 3 es' depth2)).all fun external =>
    let extra6 := isum (external.map fun bl => (isum (bl.map fun i => v2[i]?.getD 0))^2)
    checkMoment ps threshold (m ++ [m5,m6+extra6])

def checkAllMoments (ps : List (List Int)) (threshold : List Int → Int)
    (refine : List (Int × Int)) (skipK33 : Bool) : Bool :=
 (subsets (pairs [1,2,3])).all fun inside =>
  (partitions (stubs 2 inside [1,2,3])).all fun blocks =>
   checkSkeleton ps threshold refine skipK33 inside blocks

-- The trace-norm profile table is obtained by the complete independent Python
-- census; the two normalized-chord modes below are enumerated again in Lean.
def traceProfiles : List (List Int) := [
 [1,0,3,0,15],
 [1,0,3,0,17],
 [1,0,3,0,19,0,133],
 [1,0,3,0,19,0,135],
 [1,0,3,0,19,0,137],
 [1,0,3,0,19,0,139],
 [1,0,3,0,19,0,141],
 [1,0,3,0,19,0,143],
 [1,0,3,0,19,0,145],
 [1,0,3,0,19,0,147],
 [1,0,3,0,19,0,149],
 [1,0,3,0,19,0,151],
 [1,0,3,0,19,0,153],
 [1,0,3,0,19,0,155],
 [1,0,3,0,19,2,133],
 [1,0,3,0,19,2,135],
 [1,0,3,0,19,2,137],
 [1,0,3,0,19,2,139],
 [1,0,3,0,19,2,141],
 [1,0,3,0,19,2,143],
 [1,0,3,0,19,2,149],
 [1,0,3,0,19,2,151],
 [1,0,3,0,19,4,133],
 [1,0,3,0,19,4,135],
 [1,0,3,0,19,4,137],
 [1,0,3,0,19,4,139],
 [1,0,3,0,19,4,141],
 [1,0,3,0,19,4,143],
 [1,0,3,0,19,4,145],
 [1,0,3,0,19,6,137],
 [1,0,3,0,19,6,139],
 [1,0,3,0,19,6,141],
 [1,0,3,0,19,6,143],
 [1,0,3,0,19,8,133],
 [1,0,3,0,19,8,135],
 [1,0,3,0,19,8,137],
 [1,0,3,0,19,8,139],
 [1,0,3,0,19,8,141],
 [1,0,3,0,19,8,143],
 [1,0,3,0,19,10,133],
 [1,0,3,0,19,10,135],
 [1,0,3,0,19,10,137],
 [1,0,3,0,19,10,139],
 [1,0,3,0,19,10,141],
 [1,0,3,0,19,10,143],
 [1,0,3,0,21,0,153],
 [1,0,3,0,21,0,155],
 [1,0,3,0,21,0,157],
 [1,0,3,0,21,0,159],
 [1,0,3,0,21,0,161],
 [1,0,3,0,21,0,165],
 [1,0,3,0,21,0,167],
 [1,0,3,0,21,0,183],
 [1,0,3,0,21,2,153],
 [1,0,3,0,21,2,155],
 [1,0,3,0,21,2,157],
 [1,0,3,0,21,2,159],
 [1,0,3,0,21,4,155],
 [1,0,3,0,21,4,157],
 [1,0,3,0,21,6,159],
 [1,0,3,0,21,8,159],
 [1,0,3,0,23,0,183],
 [1,0,3,0,23,0,187],
 [1,0,3,0,23,4,183],
 [1,0,3,0,27],
 [1,0,3,2,15],
 [1,0,3,2,17,20,111],
 [1,0,3,2,17,20,113],
 [1,0,3,2,17,20,115],
 [1,0,3,2,17,20,117],
 [1,0,3,2,17,20,121],
 [1,0,3,2,17,20,123],
 [1,0,3,2,17,22,113],
 [1,0,3,2,17,22,115],
 [1,0,3,2,17,22,117],
 [1,0,3,2,17,22,119],
 [1,0,3,2,17,22,123],
 [1,0,3,2,17,22,125],
 [1,0,3,2,17,24,113],
 [1,0,3,2,17,24,115],
 [1,0,3,2,17,24,117],
 [1,0,3,2,17,24,119],
 [1,0,3,2,17,24,123],
 [1,0,3,2,17,26,117],
 [1,0,3,2,17,26,119],
 [1,0,3,2,17,26,123],
 [1,0,3,2,17,28,121],
 [1,0,3,2,19,22,135],
 [1,0,3,2,19,22,143],
 [1,0,3,2,19,30,143],
 [1,0,3,2,21,26,157],
 [1,0,3,4,17],
 [1,0,3,4,19,40,147]]

theorem trace_moments : traceProfiles.all (checkMoment tracePolys traceThreshold) = true := by decide
theorem low_moments : checkAllMoments lowPolys lowThreshold lowRefine true = true := by decide
theorem high_moments : checkAllMoments highPolys highThreshold highRefine true = true := by decide

#print axioms trace_moments
#print axioms low_moments
#print axioms high_moments
