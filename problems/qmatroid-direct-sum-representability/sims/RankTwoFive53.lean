import Lean

namespace RankTwoFive53

-- All numbers encode binary polynomial coefficients, least significant first.
def bit (x i : Nat) : Bool := x.testBit i

def mul (m p a b : Nat) : Nat :=
  ((List.range m).foldl (fun (t : Nat × Nat) i =>
    let (x,z) := t
    let y := x <<< 1
    (if bit y m then y ^^^ p else y, if bit b i then z ^^^ x else z)) (a,0)).2

def remPoly (a b : Nat) : Nat :=
  (List.range (a.log2 + 1)).reverse.foldl (fun x i =>
    if bit x i && b.log2 ≤ i then x ^^^ (b <<< (i - b.log2)) else x) a

def irreducible (m p : Nat) : Bool :=
  p.log2 == m && (List.range (2^(m/2+1)-2)).all (fun i => remPoly p (i+2) != 0)

abbrev V := Nat × Nat

def xorV (a b : V) : V := (a.1 ^^^ b.1,a.2 ^^^ b.2)

def sumV (s : List V) (u : Nat) : V :=
  ((s.zipIdx).foldl (fun z (v,i) => if bit u i then xorV z v else z) (0,0))

def det (m p : Nat) (u v : V) : Nat :=
  mul m p u.1 v.2 ^^^ mul m p u.2 v.1

def elim (m x : Nat) (xs : List Nat) : List Nat :=
  xs.map (fun y => if bit y m then y ^^^ x else y)

def rank (m : Nat) (xs : List Nat) : Nat :=
  ((List.range m).reverse.foldl (fun (t : List Nat × Nat) i =>
    match t.1.find? (fun x => bit x i) with
    | none => t
    | some x => (elim i x t.1,t.2+1)) (xs,0)).2

def rowOK (m p r : Nat) (s : List V) (u : Nat) : Bool :=
  let x := sumV s u
  let ds := s.map (det m p x)
  (x != (0,0)) && rank m (ds ++ ds.map (mul m p r)) == 8

def check (m p r : Nat) (s : List V) : Bool :=
  irreducible m p && r > 1 && r < 2^m && s.length == 5 &&
  s.all (fun v => v.1 < 2^m && v.2 < 2^m) &&
  (List.range 31).all (fun i => rowOK m p r s (i+1))

def s9 : List V := [(1,0),(0,1),(397,131),(65,406),(42,220)]
def s10 : List V := [(1,0),(0,1),(356,114),(299,659),(6,290)]
def s11 : List V := [(1,0),(0,1),(356,1138),(299,659),(4,46)]
def s12 : List V := [(1,0),(0,1),(2404,3186),(900,238),(4,20)]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness9 : check 9 529 2 s9 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness10 : check 10 1033 2 s10 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness11 : check 11 2053 2 s11 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness12 : check 12 4179 2 s12 = true := by decide

theorem union_bound {Q : Nat} (h : Q ≥ 8192) : 7905*Q+31 < Q*Q := by
  have h1 : 7905 + 1 ≤ Q := by omega
  have h2 := Nat.mul_le_mul_right Q h1
  omega

#print axioms witness9
#print axioms witness10
#print axioms witness11
#print axioms witness12
#print axioms union_bound
end RankTwoFive53
