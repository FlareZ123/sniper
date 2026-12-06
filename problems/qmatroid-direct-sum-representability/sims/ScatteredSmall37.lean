import Std

namespace ScatteredSmall37

abbrev Vec := List Nat

def dot (q : Nat) (a b : Vec) : Nat := ((a.zipWith (·*·) b).foldl (·+·) 0) % q

def coefficients (q n : Nat) (v : Nat) : Vec := (List.range n).map (fun i => (v/q^i)%q)
def allVec (q n : Nat) : List Vec := (List.range (q^n)).map (coefficients q n)

def replace (v : Vec) (i x : Nat) : Vec := v.set i x

def subtractMultiple (q : Nat) (a b : Vec) (c : Nat) : Vec :=
  a.zipWith (fun x y => (x+q^2-c*y%q)%q) b

def reducePoly (q : Nat) (p a : Vec) : Vec :=
  let d := p.length-1
  let r := (List.range (a.length-d)).reverse.foldl (fun w i =>
    let c := w[i+d]!
    (List.range p.length).foldl (fun w' j => replace w' (i+j) ((w'[i+j]!+q^2-c*p[j]!%q)%q)) w) a
  r.take d

def mul (q : Nat) (p a b : Vec) : Vec :=
  let c := (List.range (a.length+b.length-1)).map (fun j =>
    ((List.range a.length).foldl (fun s i => if i ≤ j then s+a[i]!*b[j-i]?.getD 0 else s) 0)%q)
  reducePoly q p c

def scale (q : Nat) (p l a : Vec) : Vec :=
  mul q p l (a.take 5) ++ mul q p l ((a.drop 5).take 5) ++ mul q p l (a.drop 10)

def p2 : Vec := [1,0,1,0,0,1]
def p3 : Vec := [1,2,0,0,0,1]
def w2 : List Vec := [1,32,1024,16882,28885,535,28339].map (coefficients 2 15)
def w3 : List Vec := [
[0,0,1,1,2,2,1,2,2,1,1,0,1,0,2],
[2,2,1,2,1,1,1,1,0,2,2,1,1,1,1],
[1,1,1,1,2,1,2,0,1,0,0,1,0,1,0],
[2,0,0,2,1,2,2,2,0,2,2,0,0,0,0],
[1,0,0,2,2,2,2,2,0,2,2,1,1,0,0],
[0,1,2,2,2,1,0,2,0,1,0,0,0,0,1],
[1,2,0,1,1,2,2,2,2,0,0,0,2,1,0]]

def nonzero (v : Vec) : Bool := v.any (· != 0)
def irreducibleCheck (q : Nat) (p : Vec) : Bool :=
  ((allVec q 1) ++ (allVec q 2)).all (fun a => nonzero (reducePoly q (a++[1]) p))

-- Gaussian elimination: remove one pivot row after reducing every other row.
def inverse (q x : Nat) : Nat := ((List.range q).find? (fun y => (x*y)%q==1)).getD 0

def rankAux (q : Nat) (rows : List Vec) (i : Nat) : Nat → Nat
  | 0 => 0
  | k+1 =>
    match rows.find? (fun r => r[i]! != 0) with
    | none => rankAux q rows (i+1) k
    | some row =>
      let pivot := row.map (fun x => (x*inverse q row[i]!)%q)
      let remaining := rows.erase row
      let next := remaining.map (fun r => subtractMultiple q r pivot r[i]!)
      1+rankAux q next (i+1) k

def fieldAdd (q : Nat) (a b : Vec) : Vec := a.zipWith (fun x y => (x+y)%q) b
def fieldScale (q k : Nat) (a : Vec) : Vec := a.map (fun x => (k*x)%q)
def code (q : Nat) (a : Vec) : Nat := a.reverse.foldl (fun c x => q*c+x) 0
def affineOrbit (q : Nat) (a : Vec) : List Nat :=
  (List.range q).flatMap (fun b => (List.range (q-1)).map (fun c =>
    code q (fieldAdd q (coefficients q 5 b) (fieldScale q (c+1) a))))
def orbit (q r : Nat) (invs : List Nat) : List Nat :=
  (r :: invs).flatMap (fun t => affineOrbit q (coefficients q 5 t))
def inverseCheck (q : Nat) (p : Vec) (r : Nat) (invs : List Nat) : Bool :=
  invs.length == q && ((List.range q).zip invs).all (fun (c,i) =>
    mul q p (fieldAdd q (coefficients q 5 r) (coefficients q 5 c)) (coefficients q 5 i) == [1,0,0,0,0])
def cert (q : Nat) (p : Vec) (w : List Vec) (r : Nat) (invs : List Nat) : Prop :=
  inverseCheck q p r invs = true ∧ rankAux q (w ++ w.map (scale q p (coefficients q 5 r))) 0 15 = 14

def insert (n : Nat) : List Nat → List Nat
  | [] => [n]
  | a :: as => if n ≤ a then n :: a :: as else a :: insert n as
def sort (l : List Nat) : List Nat := l.foldl (fun r a => insert a r) []

set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem irreducible2 : irreducibleCheck 2 p2 = true := by decide
theorem irreducible3 : irreducibleCheck 3 p3 = true := by decide

def data2 : List (Nat × List Nat) := [(16, [11, 24]), (8, [22, 4]), (20, [30, 26]), (12, [7, 15]), (28, [3, 19])]
theorem c2_16 : cert 2 p2 w2 16 [11, 24] := by constructor <;> decide
theorem c2_8 : cert 2 p2 w2 8 [22, 4] := by constructor <;> decide
theorem c2_20 : cert 2 p2 w2 20 [30, 26] := by constructor <;> decide
theorem c2_12 : cert 2 p2 w2 12 [7, 15] := by constructor <;> decide
theorem c2_28 : cert 2 p2 w2 28 [3, 19] := by constructor <;> decide
theorem all_c2 (r : Nat) (i : List Nat) (h : (r,i) ∈ data2) : cert 2 p2 w2 r i := by
  simp only [data2, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with h | h | h | h | h
  · cases h; exact c2_16
  · cases h; exact c2_8
  · cases h; exact c2_20
  · cases h; exact c2_12
  · cases h; exact c2_28
theorem cover2 : sort (data2.flatMap (fun (r,i) => orbit 2 r i)) = (List.range (2^5)).drop 2 := by decide
#print axioms all_c2
#print axioms cover2

def data3 : List (Nat × List Nat) := [(81, [241, 212, 6]), (27, [235, 98, 37]), (108, [61, 59, 18]), (189, [138, 148, 76]), (90, [169, 186, 111]), (171, [166, 47, 174]), (198, [48, 177, 14]), (144, [66, 203, 228]), (225, [231, 206, 237]), (192, [116, 79, 22])]
theorem c3_81 : cert 3 p3 w3 81 [241, 212, 6] := by constructor <;> decide
theorem c3_27 : cert 3 p3 w3 27 [235, 98, 37] := by constructor <;> decide
theorem c3_108 : cert 3 p3 w3 108 [61, 59, 18] := by constructor <;> decide
theorem c3_189 : cert 3 p3 w3 189 [138, 148, 76] := by constructor <;> decide
theorem c3_90 : cert 3 p3 w3 90 [169, 186, 111] := by constructor <;> decide
theorem c3_171 : cert 3 p3 w3 171 [166, 47, 174] := by constructor <;> decide
theorem c3_198 : cert 3 p3 w3 198 [48, 177, 14] := by constructor <;> decide
theorem c3_144 : cert 3 p3 w3 144 [66, 203, 228] := by constructor <;> decide
theorem c3_225 : cert 3 p3 w3 225 [231, 206, 237] := by constructor <;> decide
theorem c3_192 : cert 3 p3 w3 192 [116, 79, 22] := by constructor <;> decide
theorem all_c3 (r : Nat) (i : List Nat) (h : (r,i) ∈ data3) : cert 3 p3 w3 r i := by
  simp only [data3, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with h | h | h | h | h | h | h | h | h | h
  · cases h; exact c3_81
  · cases h; exact c3_27
  · cases h; exact c3_108
  · cases h; exact c3_189
  · cases h; exact c3_90
  · cases h; exact c3_171
  · cases h; exact c3_198
  · cases h; exact c3_144
  · cases h; exact c3_225
  · cases h; exact c3_192
theorem cover3 : sort (data3.flatMap (fun (r,i) => orbit 3 r i)) = (List.range (3^5)).drop 3 := by decide
#print axioms all_c3
#print axioms cover3

#print axioms irreducible2
#print axioms irreducible3
end ScatteredSmall37
