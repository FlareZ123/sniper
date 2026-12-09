import Std

/-! Independent finite coefficient sieve for weighted signed F13 wings.
The manuscript proves that the following 834 normalized first moments
exhaust the second-moment-compatible profiles. This file checks all their
remaining moment conditions and the stronger delta-signature conclusion.
No native_decide, external axioms, or precomputed signature table. -/
namespace ReducedWing95
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev F := Nat
abbrev Poly := List F
def p : Nat := 13
def ff : List F := List.range p
def add (a b : F) : F := (a+b)%p
def neg (a : F) : F := (p-a%p)%p
def sub (a b : F) : F := add a (neg b)
def mul (a b : F) : F := (a*b)%p
def pow (a : F) : Nat → F
  | 0 => 1
  | n+1 => mul a (pow a n)
def inv (a : F) : F := pow a 11
def div (a b : F) : F := mul a (inv b)
def sum (xs : List F) : F := xs.foldl add 0
def prod (xs : List F) : F := xs.foldl mul 1
def ev (f : Poly) (s : F) : F := f.foldr (fun a z => add a (mul s z)) 0

def low : List Poly := [ [0,0,1] ] ++ ff.map (fun a => [0,0,a,1])
def par1 : List Poly := low ++
  (ff.flatMap fun a => ff.map fun b => [0,0,a,b,1]) ++
  (ff.map fun a => [0,0,a,0,0,0,1]) ++
  (ff.flatMap fun e => ff.map fun f =>
    let d := neg (mul e f)
    let c := neg (div (add (mul 2 (mul d f)) (mul e e)) 2)
    let a := neg (add (mul c f) (mul d e))
    [0,0,a,c,d,e,f,1])
def par2 (c : Nat) : List Poly := low ++
  if c==1 then [[0,0,0,0,0,0,1]] else
  ff.map fun f =>
    let δ := mul 2 f
    let d := div (sub δ (mul f f)) 2
    let c := div (sub δ (mul 2 (mul d f))) 2
    let a := div (sub (sub δ (mul 2 (mul c f))) (mul d d)) 2
    [0,0,a,c,d,f,1]
def par3 (u : List F) : List Poly := low ++
  if u.length != 3 then [] else
  let t := u.getD 2 0
  let D := inv (sub (pow t 2) t)
  let δ := neg (mul t D)
  let d := div (add δ (mul D (pow t 3))) 2
  let c := div (sub (add δ (mul D (pow t 4))) (mul d d)) 2
  let a := div (sub (add δ (mul D (pow t 5))) (mul 2 (mul c d))) 2
  [[0,0,a,c,d,1]]
def con1 : List Poly :=
  (ff.map fun e => [0,0,0,0,1,e]) ++ [[0,0,0,0,0,1]] ++
  (ff.map fun b =>
    let δ := mul 2 b
    let c := div (sub δ (mul b b)) 2
    let d := div (sub δ (mul 2 (mul b c))) 2
    let e := div (sub (sub δ (mul 2 (mul b d))) (mul c c)) 2
    [0,1,b,c,d,e])
def con2 (u : List F) : List Poly :=
  (ff.map fun d => [0,0,0,1,d]) ++ [[0,0,0,0,1]] ++
  if u.length != 2 then [] else
  let t := u.getD 1 0
  let D := inv (sub (pow t 3) (pow t 4))
  let δ := neg (mul (pow t 4) D)
  let b := div (add δ (mul D (pow t 2))) 2
  let c := div (sub (add δ (mul D t)) (mul b b)) 2
  let d := div (sub (add δ D) (mul 2 (mul b c))) 2
  [[0,1,b,c,d]]
def profiles (g : Nat) (con : Bool) (u : List F) : List Poly :=
  if con then (if g==1 then con1 else con2 u) else
  if g==1 then par1 else if g==2 then par2 u.length else par3 u

def w (g : Nat) (con : Bool) (s : F) : F := if con then pow s (7-g) else 1

def known (u : List F) : List F := ff.filter fun s => !u.contains s
def exclusive (con : Bool) (u : List F) : List F := (known u).filter fun s => !con || s != 0

def localPass (g : Nat) (con : Bool) (u d : List F) (f : Poly) : Bool :=
  let xs := exclusive con u
  let pairs := xs.map fun s => (s,div (ev f s) (w g con s))
  let triple := pairs.map fun (s,z) => (s,z,mul (w g con s) (prod ((u.zip d).map fun (t,n) => pow (sub s t) n)))
  (List.range 4).all (fun j0 =>
    let j := j0+1
    (List.range (5-j)).all fun a =>
      sum (triple.map fun (s,z,q) => mul q (mul (pow s a) (pow z j))) == 0)

-- Lagrange interpolation evaluated directly at a missing coordinate.
def lag (ks : List F) (s t : F) : F :=
  let other := ks.filter (· != s)
  div (prod (other.map fun x => sub t x)) (prod (other.map fun x => sub s x))
def interpolate (ks ys : List F) (t : F) : F :=
  sum ((ks.zip ys).map fun (s,y) => mul y (lag ks s t))

def weightedKnown (g : Nat) (con : Bool) (f : Poly) (s : F) (j : Nat) : F :=
  if con && s == 0 then 0 else mul (w g con s) (pow (div (ev f s) (w g con s)) j)

def signature (g : Nat) (con : Bool) (u : List F) (f : Poly) : Option (List (List F)) := Id.run do
  let ks := known u
  let mut columns : List (List F) := []
  for j0 in List.range (5+g-u.length) do
    let j := j0+1
    let ys := ks.map fun s => weightedKnown g con f s j
    let us := u.map fun t => interpolate ks ys t
    let vals := (ks.zip ys) ++ (u.zip us)
    if !(List.range (5+g-j)).all (fun a =>
      sum (vals.map fun (s,y) => mul y (pow s a)) == 0) then return none
    columns := columns ++ [ (u.zip us).map fun (t,y) => div y (w g con t) ]
  return some ((List.range u.length).map fun i => columns.map (fun a => a.getD i 0))

def delta (s : List F) : Bool :=
  let a := s.headD 0
  (s.zip (List.range s.length)).all fun (v,j) => v == pow a (j+1)

-- Enumerate only the completed multiset G. Newton gives the elementary
-- symmetric functions of the unknown actual multiset, and the monic
-- polynomial's recurrence is a necessary condition on all later moments.
def multisets (n : Nat) (lo : F) : List (List F) :=
  match n with
  | 0 => [[]]
  | n+1 => (ff.filter (· >= lo)).flatMap fun a => (multisets n a).map (a :: ·)
def elementary (mom : List F) (n : Nat) : List F := Id.run do
  let mut e := [1]
  for i0 in List.range n do
    let i := i0+1
    let z := sum ((List.range i).map fun j0 =>
      let j := j0+1
      let a := mul (e.getD (i-j) 0) (mom.getD j0 0)
      if j%2==1 then a else neg a)
    e := e ++ [div z i]
  return e

def recurrence (sig G : List F) : Bool :=
  let n := G.length+1
  let mom := (sig.zip (List.range sig.length)).map fun (s,j) => add s (sum (G.map fun x => pow x (j+1)))
  let e := elementary mom n
  (List.range (mom.length-n)).all fun k0 =>
    let k := k0+n+1
    sum ((List.range (n+1)).map fun j =>
      let a := mul (e.getD j 0) (mom.getD (k-j-1) 0)
      if j%2==0 then a else neg a) == 0

def necessary (sig : List F) (d : Nat) : Bool := (multisets d 0).any (recurrence sig)

def evaluate (g : Nat) (con : Bool) (u d : List F) : List (List (List F)) :=
  ((profiles g con u).filter (localPass g con u d)).filterMap (signature g con u)

def good (g : Nat) (con : Bool) (u d : List F) : Bool :=
  (evaluate g con u d).all fun sig =>
    if (sig.zip d).all (fun (s,n) => necessary s n) then
      (g<3 && (!con || g==1)) && sig.all delta
    else true

def extended (g : Nat) (con : Bool) (u d : List F) : Nat :=
  ((evaluate g con u d).filter fun sig => (sig.zip d).all (fun (s,n) => necessary s n)).length

def ts : List F := (List.range 11).map (·+2)
-- Separate kernel computations, not a native executable oracle.
-- Separate proof obligations for the four disjoint degree ranges of par1.
def goodList (g : Nat) (con : Bool) (u d : List F) (fs : List Poly) : Bool :=
  ((fs.filter (localPass g con u d)).filterMap (signature g con u)).all fun sig =>
    if (sig.zip d).all (fun (s,n) => necessary s n) then
      (g<3 && (!con || g==1)) && sig.all delta
    else true

def par1chunks : List (List Poly) := [low] ++
  (ff.map fun a => ff.map fun b => [0,0,a,b,1]) ++
  [ff.map fun a => [0,0,a,0,0,0,1]] ++
  (ff.map fun e => ff.map fun f =>
    let d := neg (mul e f)
    let c := neg (div (add (mul 2 (mul d f)) (mul e e)) 2)
    let a := neg (add (mul c f) (mul d e))
    [0,0,a,c,d,e,f,1])

theorem chunk_concat : par1chunks.flatten = par1 := by decide

theorem par_one_chunk_0 : goodList 1 false [0] [1] (par1chunks.getD 0 []) = true := by decide
theorem par_one_chunk_1 : goodList 1 false [0] [1] (par1chunks.getD 1 []) = true := by decide
theorem par_one_chunk_2 : goodList 1 false [0] [1] (par1chunks.getD 2 []) = true := by decide
theorem par_one_chunk_3 : goodList 1 false [0] [1] (par1chunks.getD 3 []) = true := by decide
theorem par_one_chunk_4 : goodList 1 false [0] [1] (par1chunks.getD 4 []) = true := by decide
theorem par_one_chunk_5 : goodList 1 false [0] [1] (par1chunks.getD 5 []) = true := by decide
theorem par_one_chunk_6 : goodList 1 false [0] [1] (par1chunks.getD 6 []) = true := by decide
theorem par_one_chunk_7 : goodList 1 false [0] [1] (par1chunks.getD 7 []) = true := by decide
theorem par_one_chunk_8 : goodList 1 false [0] [1] (par1chunks.getD 8 []) = true := by decide
theorem par_one_chunk_9 : goodList 1 false [0] [1] (par1chunks.getD 9 []) = true := by decide
theorem par_one_chunk_10 : goodList 1 false [0] [1] (par1chunks.getD 10 []) = true := by decide
theorem par_one_chunk_11 : goodList 1 false [0] [1] (par1chunks.getD 11 []) = true := by decide
theorem par_one_chunk_12 : goodList 1 false [0] [1] (par1chunks.getD 12 []) = true := by decide
theorem par_one_chunk_13 : goodList 1 false [0] [1] (par1chunks.getD 13 []) = true := by decide
theorem par_one_chunk_14 : goodList 1 false [0] [1] (par1chunks.getD 14 []) = true := by decide
theorem par_one_chunk_15 : goodList 1 false [0] [1] (par1chunks.getD 15 []) = true := by decide
theorem par_one_chunk_16 : goodList 1 false [0] [1] (par1chunks.getD 16 []) = true := by decide
theorem par_one_chunk_17 : goodList 1 false [0] [1] (par1chunks.getD 17 []) = true := by decide
theorem par_one_chunk_18 : goodList 1 false [0] [1] (par1chunks.getD 18 []) = true := by decide
theorem par_one_chunk_19 : goodList 1 false [0] [1] (par1chunks.getD 19 []) = true := by decide
theorem par_one_chunk_20 : goodList 1 false [0] [1] (par1chunks.getD 20 []) = true := by decide
theorem par_one_chunk_21 : goodList 1 false [0] [1] (par1chunks.getD 21 []) = true := by decide
theorem par_one_chunk_22 : goodList 1 false [0] [1] (par1chunks.getD 22 []) = true := by decide
theorem par_one_chunk_23 : goodList 1 false [0] [1] (par1chunks.getD 23 []) = true := by decide
theorem par_one_chunk_24 : goodList 1 false [0] [1] (par1chunks.getD 24 []) = true := by decide
theorem par_one_chunk_25 : goodList 1 false [0] [1] (par1chunks.getD 25 []) = true := by decide
theorem par_one_chunk_26 : goodList 1 false [0] [1] (par1chunks.getD 26 []) = true := by decide
theorem par_one_chunk_27 : goodList 1 false [0] [1] (par1chunks.getD 27 []) = true := by decide
theorem par_two_single : good 2 false [0] [2] = true := by decide
theorem par_two_double : good 2 false [0,1] [1,1] = true := by decide
theorem par_three_single : good 3 false [0] [3] = true := by decide
theorem par_three_mult12 : good 3 false [0,1] [1,2] = true := by decide
theorem par_three_mult21 : good 3 false [0,1] [2,1] = true := by decide
theorem par_three_2 : good 3 false [0,1,2] [1,1,1] = true := by decide
theorem par_three_3 : good 3 false [0,1,3] [1,1,1] = true := by decide
theorem par_three_4 : good 3 false [0,1,4] [1,1,1] = true := by decide
theorem par_three_5 : good 3 false [0,1,5] [1,1,1] = true := by decide
theorem par_three_6 : good 3 false [0,1,6] [1,1,1] = true := by decide
theorem par_three_7 : good 3 false [0,1,7] [1,1,1] = true := by decide
theorem par_three_8 : good 3 false [0,1,8] [1,1,1] = true := by decide
theorem par_three_9 : good 3 false [0,1,9] [1,1,1] = true := by decide
theorem par_three_10 : good 3 false [0,1,10] [1,1,1] = true := by decide
theorem par_three_11 : good 3 false [0,1,11] [1,1,1] = true := by decide
theorem par_three_12 : good 3 false [0,1,12] [1,1,1] = true := by decide
theorem con_one : good 1 true [1] [1] = true := by decide
theorem con_two_1 : good 2 true [1] [1] = true := by decide
theorem con_two_2 : good 2 true [1] [2] = true := by decide
theorem con_two_2_roots : good 2 true [1,2] [1,1] = true := by decide
theorem con_two_3_roots : good 2 true [1,3] [1,1] = true := by decide
theorem con_two_4_roots : good 2 true [1,4] [1,1] = true := by decide
theorem con_two_5_roots : good 2 true [1,5] [1,1] = true := by decide
theorem con_two_6_roots : good 2 true [1,6] [1,1] = true := by decide
theorem con_two_7_roots : good 2 true [1,7] [1,1] = true := by decide
theorem con_two_8_roots : good 2 true [1,8] [1,1] = true := by decide
theorem con_two_9_roots : good 2 true [1,9] [1,1] = true := by decide
theorem con_two_10_roots : good 2 true [1,10] [1,1] = true := by decide
theorem con_two_11_roots : good 2 true [1,11] [1,1] = true := by decide
theorem con_two_12_roots : good 2 true [1,12] [1,1] = true := by decide
-- Exact diagnostics, independent of the exclusion predicates.
#eval [extended 1 false [0] [1],extended 2 false [0,1] [1,1],extended 1 true [1] [1]]

#print axioms chunk_concat
#print axioms par_one_chunk_0
#print axioms par_one_chunk_1
#print axioms par_one_chunk_2
#print axioms par_one_chunk_3
#print axioms par_one_chunk_4
#print axioms par_one_chunk_5
#print axioms par_one_chunk_6
#print axioms par_one_chunk_7
#print axioms par_one_chunk_8
#print axioms par_one_chunk_9
#print axioms par_one_chunk_10
#print axioms par_one_chunk_11
#print axioms par_one_chunk_12
#print axioms par_one_chunk_13
#print axioms par_one_chunk_14
#print axioms par_one_chunk_15
#print axioms par_one_chunk_16
#print axioms par_one_chunk_17
#print axioms par_one_chunk_18
#print axioms par_one_chunk_19
#print axioms par_one_chunk_20
#print axioms par_one_chunk_21
#print axioms par_one_chunk_22
#print axioms par_one_chunk_23
#print axioms par_one_chunk_24
#print axioms par_one_chunk_25
#print axioms par_one_chunk_26
#print axioms par_one_chunk_27
#print axioms par_three_2
#print axioms par_three_3
#print axioms par_three_4
#print axioms par_three_5
#print axioms par_three_6
#print axioms par_three_7
#print axioms par_three_8
#print axioms par_three_9
#print axioms par_three_10
#print axioms par_three_11
#print axioms par_three_12
#print axioms con_two_2_roots
#print axioms con_two_3_roots
#print axioms con_two_4_roots
#print axioms con_two_5_roots
#print axioms con_two_6_roots
#print axioms con_two_7_roots
#print axioms con_two_8_roots
#print axioms con_two_9_roots
#print axioms con_two_10_roots
#print axioms con_two_11_roots
#print axioms con_two_12_roots
#print axioms par_two_single
#print axioms par_two_double
#print axioms par_three_single
#print axioms par_three_mult12
#print axioms par_three_mult21

#print axioms con_one
#print axioms con_two_1
#print axioms con_two_2


end ReducedWing95
