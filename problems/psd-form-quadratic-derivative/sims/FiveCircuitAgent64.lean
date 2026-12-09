import Std
namespace FiveCircuit64
abbrev Poly := List Rat
def coeffAt (p : Poly) (i : Nat) : Rat := p[i]?.getD 0
def add (p q : Poly) : Poly :=
  (List.range (max p.length q.length)).map (fun i => coeffAt p i + coeffAt q i)
def smul (a : Rat) (p : Poly) : Poly := p.map (fun x => a*x)
def mul (p q : Poly) : Poly :=
  (List.range (p.length + q.length)).map (fun i =>
    ((List.range (i+1)).map (fun j => coeffAt p j * coeffAt q (i-j))).foldl (· + ·) 0)
def pow (p : Poly) : Nat → Poly
  | 0 => [1]
  | n+1 => mul p (pow p n)
def mono (i : Nat) (a : Rat := 1) : Poly := List.replicate i 0 ++ [a]
def sum (ps : List Poly) : Poly := ps.foldl add []
def c (a : Rat) : Poly := [a]
def r : Poly := [0,1]
def e (p : Poly) (n : Nat) : Rat := coeffAt p n
-- z^a p^b q^c s^d, p=(sum y_i^2)/6, q=(sum y_i^3)/6, s=d^2.
abbrev Exp := Nat × Nat × Nat × Nat
def basis : List Exp := [(0,0,2,0),(0,3,0,0),(1,1,1,0),(2,2,0,0),
  (3,0,1,0),(4,1,0,0),(6,0,0,0),(1,0,1,1),(0,2,0,1),
  (2,1,0,1),(4,0,0,1),(0,1,0,2),(2,0,0,2),(0,0,0,3)]
def evalM (m : Exp) (z p q s : Poly) : Poly :=
  mul (mul (pow z m.1) (pow p m.2.1)) (mul (pow q m.2.2.1) (pow s m.2.2.2))
def dzM (m : Exp) (z p q s : Poly) : Poly :=
  if m.1 = 0 then [0] else smul (Int.ofNat m.1 : Rat)
    (evalM (m.1-1,m.2) z p q s)
def aa (m : Exp) (i : Nat) : Poly :=
  [e (evalM m [2,2] [1,-1,1] [1,-3/2,-3/2,1] [0]) i]
def aaz (m : Exp) : Poly := dzM m [4] [1] [-1] [0]
def ab (m : Exp) (i : Nat) : Poly :=
  [e (evalM m [2,-3] [1] [1] [0,0,1]) i]
def abz (m : Exp) (sg : Rat) : Poly :=
  dzM m [-3*sg,2] (mono 2) (mono 3) [1]
def bb (m : Exp) (i : Nat) : Poly :=
  [e (evalM m [-3,-3] [0] [0] [1,-2,1]) i]
def rows (m : Exp) : List Poly := [aa m 0, aa m 1, aa m 2, aa m 3, aaz m,
  ab m 2, ab m 3, ab m 4, ab m 5, ab m 6, abz m (-1), abz m 1, bb m 2, bb m 3]
-- Row multipliers cleared by 3888 r^3 and 108 r^3, respectively.
def weightsF : List Poly := [
  mul (mono 3 (-6)) [2,0,3], mul (mono 3 (-3)) [3,0,2], mono 3 (-6),
  mono 3 (-3), mono 3 9, [], mono 3 6, [], mul (mono 1 6) [5,0,2],
  mul (mono 1 10) [3,0,2], [9], [9], mul (mono 1 (-2)) [1,0,2], mono 3 (-2)]
def weightsK : List Poly := [
  mul (mono 3 3) [-91,0,-14,0,24], mul (mono 3 3) [-57,0,-18,0,8],
  mul (mono 3 (-48)) [2,0,1], mul (mono 3 (-24)) [2,0,1], mul (mono 3 9) [7,0,4],
  mono 3 108, mul (mono 3 (-6)) [-7,0,4], [], mul (mono 1 (-6)) [19,0,9],
  mul (mono 1 (-30)) [5,0,1], smul (-9) [5,-4,4], smul (-9) [5,4,4],
  mul (mono 1 (-2)) [-5,0,1], mono 3 (-3)]
def rhs0 : List Poly := [[1],[-3,0,2],[-1],[6,0,-4],[],
  mono 2 (-1), mono 4 4, mono 4 (-1), mono 6 (-2), mono 6, [], [], mono 6 (-1), []]
def rhsH : List Poly := [[],mono 2 (1/3),[],mono 2 (-2/3),[],
  [],mono 4 (2/3),[],mono 6 (-1/3),[],[],[],[],mono 6 (-2)]
def dot (a b : List Poly) : Poly := sum ((a.zip b).map (fun (p,q) => mul p q))
def coeffPrefix (p : Poly) (n : Nat := 24) : List Rat := (List.range n).map (coeffAt p)
def checkRows (w : List Poly) (idx : Nat) (factor : Rat) : Bool :=
  ((basis.zipIdx).all (fun (m,i) =>
    coeffPrefix (dot w (rows m)) == coeffPrefix (if i=idx then mono 3 factor else [])))
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem rowF : checkRows weightsF 5 3888 = true := by decide +kernel
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem rowK : checkRows weightsK 8 108 = true := by decide +kernel
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem rhsF0 : coeffPrefix (dot weightsF rhs0) = coeffPrefix (mul (mono 3) [3,0,-6,0,-16]) := by decide +kernel
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem rhsFH : coeffPrefix (dot weightsF rhsH) = coeffPrefix (mul (mono 3) [0,0,-1,0,-8]) := by decide +kernel
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem rhsK0 : coeffPrefix (dot weightsK rhs0) = coeffPrefix (mul (mono 3) [48,0,-234,0,224,0,32]) := by decide +kernel
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem rhsKH : coeffPrefix (dot weightsK rhsH) = coeffPrefix (mul (mono 3) [0,0,-25,0,64,0,16]) := by decide +kernel
#print axioms rowF
#print axioms rowK
#print axioms rhsF0
#print axioms rhsFH
#print axioms rhsK0
#print axioms rhsKH
end FiveCircuit64
