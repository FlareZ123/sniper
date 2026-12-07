import Lean

namespace RankTwoSix53

-- Binary polynomial coefficients, least significant bit first.
def bit (x i : Nat) : Bool := x.testBit i

def mul (m p a b : Nat) : Nat :=
  ((List.range m).foldl (fun (t : Nat × Nat) i =>
    let (x,z) := t
    let y := x <<< 1
    (if bit y m then y ^^^ p else y, if bit b i then z ^^^ x else z)) (a,0)).2

def remPoly (a b : Nat) : Nat :=
  (List.range (a.log2 + 1)).reverse.foldl (fun x i =>
    if bit x i && b.log2 ≤ i then x ^^^ (b <<< (i - b.log2)) else x) a

-- Every proper factorization has a monic factor of degree <= floor(m/2).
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
  (x != (0,0)) && rank m (ds ++ ds.map (mul m p r)) == 10

def check (m p r : Nat) (s : List V) : Bool :=
  irreducible m p && r > 1 && r < 2^m && s.length == 6 &&
  s.all (fun v => v.1 < 2^m && v.2 < 2^m) &&
  (List.range 63).all (fun i => rowOK m p r s (i+1))

def s10 : List V := [(383,539),(519,597),(240,869),(823,399),(476,987),(82,585)]
def s13 : List V := [(1,0),(0,1),(5635,6228),(4706,5866),(4311,1202),(138,325)]
def s15 : List V := [(1,0),(0,1),(22463,16082),(8937,9561),(8366,18235),(4899,29532)]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness10 : check 10 1033 237 s10 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness13 : check 13 8219 2 s13 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness15 : check 15 32771 2 s15 = true := by decide

theorem ratio_quadratic : mul 10 1033 237 237 = (237 ^^^ 1) := by decide
theorem union_bound {Q : Nat} (h : Q ≥ 65536) : 64449*Q+63 < Q*Q := by
  have h1 : 64449 + 1 ≤ Q := by omega
  have h2 := Nat.mul_le_mul_right Q h1
  omega

#print axioms witness10
#print axioms witness13
#print axioms witness15
#print axioms ratio_quadratic
#print axioms union_bound
end RankTwoSix53
