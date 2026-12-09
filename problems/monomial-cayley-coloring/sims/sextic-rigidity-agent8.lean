import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def f : List Int := [1,0,-1,-1,-1,0,1]
def dot (a b : List Int) : Int := (List.zipWith (· * ·) a b).sum
def conv (a b : List Int) : List Int :=
  (List.range (a.length + b.length - 1)).map fun k =>
    ((List.range a.length).map fun i =>
      if i ≤ k then a[i]! * (b[k-i]?.getD 0) else 0).sum
def l1 (a : List Int) : Nat := (a.map Int.natAbs).sum
def signword (m n : Nat) : List Int :=
  (List.range m).map fun i => if (n / 2^i) % 2 = 0 then -1 else 1

def forms (m : Nat) (ls : List (List Int)) : List (List Int) :=
  ls.flatMap fun a => [a,a.reverse].flatMap fun b =>
    (List.range (m+1-b.length)).map fun i =>
      List.replicate i 0 ++ b ++ List.replicate (m-i-b.length) 0

def cut (n d : Nat) (a s : List Int) : Bool :=
  decide (d * Int.natAbs (dot a s) ≥ n * l1 (conv a f))
def exceeds (n d : Nat) (a s : List Int) : Bool :=
  decide (d * Int.natAbs (dot a s) > n * l1 (conv a f))
def covered (m n d : Nat) (ls : List (List Int)) : Bool :=
  (List.range (2^m)).all fun j =>
    (forms m ls).any fun a => cut n d a (signword m j)

def t1 : List (List Int) := [[1]]
def t3 : List (List Int) := [[1,-1],[1,0,1]]
def t7 : List (List Int) := [[1,-1,0,1],[1,-1,-1,0,-1],[1,-1,1,-1,1],[1,0,1,0,1]]
def t9 : List (List Int) := [[1,-1,0,1],[1,-1,1,0,1,0,1],[1,0,1,1,-1,-1,0,-1],[0,1,-3,1,-2,-1,2,0,2]]
def t10 : List (List Int) := [[1,-1,1,0,1,0,1],[1,-1,0,1],[1,0,1,1,-1,-1,0,-1],[1,0,1,-1,0,0,-1,1,0,1]]
def rigidity : List (List Int) := [[1,-1,1],[1,0,0,1,1,0,1],[1,0,-1,1,0,0,-1],[1,-1,1,-1,1,0,0,1],[1,0,0,0,1,-1,-1,0,-1],[1,0,1,1,0,1],[1,-1,1,-1,1,-1,1,-1],[1,-1,0,0,0,-1,1]]

theorem lower1 : covered 1 1 5 t1 = true := by decide
theorem lower3 : covered 3 1 3 t3 = true := by decide
theorem lower7 : covered 7 2 5 t7 = true := by decide
theorem lower9 : covered 9 5 12 t9 = true := by decide
theorem lower10 : covered 10 3 7 t10 = true := by decide

def period (phase i : Nat) : Int := if (phase+i)%8 < 4 then 1 else -1
def phaseWords : List (List Int) := (List.range 8).map fun phase => (List.range 10).map (period phase)
def survivors : List (List Int) := ((List.range 1024).map (signword 10)).filter fun s =>
  !(forms 10 rigidity).any (fun a => exceeds 3 7 a s)
theorem rigidity_words : survivors.length = 8 ∧ survivors.all (fun s => phaseWords.contains s) = true := by decide

def upper (v : List Int) (D n d : Nat) : Bool :=
  v.all (fun x => decide (d * x.natAbs ≤ n*D)) &&
  (List.range (v.length-6)).all fun i => decide (Int.natAbs (dot f ((v.drop i).take 7)) = D)
theorem upper2 : upper [1,1,-1,-1,-1,-1,1,1] 5 1 5 = true := by decide
theorem upper6 : upper [1,-1,1,-1,-1,-1,1,1,1,-1,1,-1] 3 1 3 = true := by decide
theorem upper8 : upper [0,2,-2,-2,1,0,2,2,0,1,-2,-2,2,0] 5 2 5 = true := by decide
theorem upper9 : upper [1,5,-5,-4,3,-1,5,5,0,1,-5,-5,3,-2,5] 12 5 12 = true := by decide

theorem tight_polynomial : conv [1,0,1,1,-1,-1,0,-1] f = [1,0,0,0,-3,-3,0,0,3,3,0,0,0,-1] := by decide

#print axioms lower1
#print axioms lower3
#print axioms lower7
#print axioms lower9
#print axioms lower10
#print axioms rigidity_words
#print axioms upper2
#print axioms upper6
#print axioms upper8
#print axioms upper9
#print axioms tight_polynomial
