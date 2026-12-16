import Std

/- Exact scalar and row-moment checks for the five-class exclusion.
   The affine geometric reductions are supplied in the companion proof. -/
def E : List (List Nat) := [[14,8,3],[10,10,13],[15,2,16],[16,5,12],[2,1,13],[12,9,12]]
def O : List (List Nat) := [[13,14],[11,5],[13,1],[4,13],[3,1],[12,10]]
def EI : List (List Nat) := [[1,4,12,14,4,16],[0,13,14,0,12,13],[0,3,0,2,0,12],[0,8,14,5,3,4],[0,16,14,8,12,1],[0,7,14,5,3,5]]
def OI : List (List Nat) := [[9,15,3,7,14,4],[11,3,13,2,10,12],[15,6,9,2,10,9],[3,16,14,10,15,10],[11,8,9,2,14,7],[16,13,5,3,13,1]]
def dot (a b : List Nat) : Nat := ((a.zipWith (·*·) b).sum)%17
def checkMatrix (odd : Nat) (I T : List (List Nat)) : Bool :=
  (List.range 6).all fun i =>
    (List.range (if odd=0 then 9 else 8)).all fun x =>
      dot I[i]! ((List.range 6).map fun j => (x+odd)^(2*j+odd)%17) ==
      (if x<6 then (if i=x then 1 else 0) else T[i]![x-6]!)
theorem evenElimination : checkMatrix 0 EI E = true := by decide
theorem oddElimination : checkMatrix 1 OI O = true := by decide

def C : List (List Nat) := [[6,1,13,10,0,14],[6,3,15,10,7,6],[6,3,15,12,11,1],[6,1,13,6,3,0],[6,3,15,16,2,8],[6,1,13,3,1,15]]
def res (base : List Nat) (M : List (List Nat)) (a : List Nat) : List Nat :=
  (base.zipWith (fun b r => (b+17-dot r a)%17) M) ++ a
def free2 : List (List Nat) := (List.range 17).flatMap fun a => (List.range 17).map fun b => [a,b]
def free3 : List (List Nat) := free2.flatMap fun a => (List.range 17).map fun c => a++[c]
def diff : List (List Nat) := free2.map (res [0,0,0,0,0,0] O)
def lifted (s : List Nat) : List (List Nat) :=
  if s.sum=23 then [s]
  else if s.sum=6 then
    ((List.range 8).map (·+1)).filterMap fun i =>
      if s[i]!≤7 then some (s.set i (s[i]!+17)) else none
  else []
def evenRowsAt (c : List Nat) (a : Nat) : List (List Nat) :=
  (free2.flatMap fun bc => lifted (res (EI.map (fun r => dot r c)) E (a::bc)))
def pairOk (s d : Nat) : Bool :=
  let x := (9*((s+d)%17))%17
  let y := (9*((s+17-d)%17))%17
  x≤12 && y≤12 && x+y==s
def possible (s : List Nat) : Bool :=
  s[0]!≤12 && diff.any (fun d => ((s.drop 1).zipWith pairOk d).all id)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem rowObstruction0 (a : Nat) (ha : a<17) : (evenRowsAt [6, 1, 13, 10, 0, 14] a).all (fun s => !possible s) = true := by
  have h : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 ∨ a=6 ∨ a=7 ∨ a=8 ∨ a=9 ∨ a=10 ∨ a=11 ∨ a=12 ∨ a=13 ∨ a=14 ∨ a=15 ∨ a=16 := by omega
  rcases h with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h <;> subst a <;> decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem rowObstruction1 (a : Nat) (ha : a<17) : (evenRowsAt [6, 3, 15, 10, 7, 6] a).all (fun s => !possible s) = true := by
  have h : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 ∨ a=6 ∨ a=7 ∨ a=8 ∨ a=9 ∨ a=10 ∨ a=11 ∨ a=12 ∨ a=13 ∨ a=14 ∨ a=15 ∨ a=16 := by omega
  rcases h with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h <;> subst a <;> decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem rowObstruction2 (a : Nat) (ha : a<17) : (evenRowsAt [6, 3, 15, 12, 11, 1] a).all (fun s => !possible s) = true := by
  have h : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 ∨ a=6 ∨ a=7 ∨ a=8 ∨ a=9 ∨ a=10 ∨ a=11 ∨ a=12 ∨ a=13 ∨ a=14 ∨ a=15 ∨ a=16 := by omega
  rcases h with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h <;> subst a <;> decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem rowObstruction3 (a : Nat) (ha : a<17) : (evenRowsAt [6, 1, 13, 6, 3, 0] a).all (fun s => !possible s) = true := by
  have h : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 ∨ a=6 ∨ a=7 ∨ a=8 ∨ a=9 ∨ a=10 ∨ a=11 ∨ a=12 ∨ a=13 ∨ a=14 ∨ a=15 ∨ a=16 := by omega
  rcases h with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h <;> subst a <;> decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem rowObstruction4 (a : Nat) (ha : a<17) : (evenRowsAt [6, 3, 15, 16, 2, 8] a).all (fun s => !possible s) = true := by
  have h : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 ∨ a=6 ∨ a=7 ∨ a=8 ∨ a=9 ∨ a=10 ∨ a=11 ∨ a=12 ∨ a=13 ∨ a=14 ∨ a=15 ∨ a=16 := by omega
  rcases h with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h <;> subst a <;> decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem rowObstruction5 (a : Nat) (ha : a<17) : (evenRowsAt [6, 1, 13, 3, 1, 15] a).all (fun s => !possible s) = true := by
  have h : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 ∨ a=6 ∨ a=7 ∨ a=8 ∨ a=9 ∨ a=10 ∨ a=11 ∨ a=12 ∨ a=13 ∨ a=14 ∨ a=15 ∨ a=16 := by omega
  rcases h with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h <;> subst a <;> decide

theorem rationalDegreeBound : ∀ n : Fin 6, ∀ j : Fin 6,
    1 ≤ n.val → 2 ≤ j.val → j.val*(j.val-1)+j.val*(n.val-1)<12*(j.val-1) := by decide
theorem quadraticTestDegree : ∀ p : Fin 6, 1 ≤ p.val →
    ∃ j k : Fin 6, j.val+k.val≤5 ∧ 5+p.val+2*j.val+k.val=16 := by decide
theorem allSixthRoots : ∀ a : Fin 17, a.val ≠ 0 →
    ((List.range 17).filter (fun x => x^6%17==a.val)).length ≤ 2 := by decide
#print axioms evenElimination
#print axioms oddElimination
#print axioms rowObstruction0
#print axioms rowObstruction1
#print axioms rowObstruction2
#print axioms rowObstruction3
#print axioms rowObstruction4
#print axioms rowObstruction5
#print axioms rationalDegreeBound
#print axioms quadraticTestDegree
#print axioms allSixthRoots
