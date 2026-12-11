import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ThreeCut51

theorem pair_counts (x y z a b c : Nat)
    (ha : x+y=a) (hb : x+z=b) (hc : y+z=c) :
    2*x+c=a+b ∧ 2*y+b=a+c ∧ 2*z+a=b+c := by omega

theorem pair_unique (x y z x' y' z' : Nat)
    (ha : x+y=x'+y') (hb : x+z=x'+z') (hc : y+z=y'+z') :
    x=x' ∧ y=y' ∧ z=z' := by omega

def ps : List (Nat × Nat) := [(0,1),(0,2),(1,2)]

theorem pair_intersection :
    (ps.all fun p => ps.all fun q =>
      p.1 == q.1 || p.1 == q.2 || p.2 == q.1 || p.2 == q.2) = true := by decide

-- A map is a list of three images; 3 means dead. Weighted map tables are
-- independently generated from the 8 local neighbor assignments in the Python checker.
abbrev PM := List Nat

def val (f : PM) (i : Nat) : Nat := f[i]?.getD 3

def cMaps : List (Nat × PM) :=
  [(4,[3,1,3]),(4,[3,0,3]),(4,[3,2,3]),
   (1,[3,3,1]),(1,[3,3,0]),(1,[3,3,2]),
   (1,[1,3,3]),(1,[0,3,3]),(1,[2,3,3])]

def mMaps : List (Nat × PM) :=
  [(5,[3,1,0]),(5,[3,0,2]),(5,[3,2,1]),
   (5,[1,0,3]),(5,[0,2,3]),(5,[2,1,3]),
   (2,[0,3,1]),(2,[2,3,0]),(2,[1,3,2])]

def aMaps : List (List PM) :=
  [[[0,2,1],[1,0,2],[2,0,1],[2,1,0]],
   [[0,2,1],[1,0,2],[1,2,0],[2,1,0]],
   [[0,1,2],[0,2,1],[1,0,2],[2,1,0]]]

def rank (f : PM) : Nat := (f.filter (· < 3)).length

def injectiveLive (f : PM) : Bool :=
  let l := f.filter (· < 3)
  l.eraseDups.length == l.length

theorem table_counts : (cMaps.map Prod.fst).sum = 18 ∧ (mMaps.map Prod.fst).sum = 36 := by decide

theorem table_injections : (cMaps ++ mMaps).all (fun (_,f) => injectiveLive f) = true := by decide

theorem alternating_full_support : aMaps.all (fun fs =>
    fs.all (fun f => rank f == 3 && injectiveLive f) && (List.range 3).all (fun i =>
      (List.range 3).all fun j => fs.any fun f => val f i == j)) = true := by decide

def e1 (f : PM) (j i : Nat) : Int := if val f i == j then 1 else 0

def e2 (f : PM) (j i : Nat) : Int :=
  let (a,b) := ps[i]?.getD (0,0)
  let (c,d) := ps[j]?.getD (0,0)
  if val f a == c && val f b == d then 1
  else if val f a == d && val f b == c then -1 else 0

def matSum (entry : PM → Nat → Nat → Int) (fs : List (Nat × PM)) : List (List Int) :=
  (List.range 3).map fun j => (List.range 3).map fun i =>
    (fs.map fun (n,f) => (Int.ofNat n) * entry f j i).sum

theorem first_C_matrix : matSum e1 cMaps = [[1,4,1],[1,4,1],[1,4,1]] := by decide

theorem first_M_matrix : matSum e1 mMaps = [[7,10,7],[7,10,7],[7,10,7]] := by decide

theorem second_C_matrix : matSum e2 cMaps = [[0,0,0],[0,0,0],[0,0,0]] := by decide

theorem second_M_matrix : matSum e2 mMaps = [[-5,2,-5],[5,-2,5],[-5,2,-5]] := by decide

def allPM : List PM :=
  (((List.range 4).flatMap fun a => (List.range 4).flatMap fun b =>
    (List.range 4).map fun c => [a,b,c]).filter injectiveLive)

def comp (g f : PM) : PM := (List.range 3).map fun i => val g (val f i)

def zeroAfter3 (f : PM) : Bool := (comp f (comp f f)).all (· == 3)

def tr (entry : PM → Nat → Nat → Int) (f : PM) : Int :=
  ((List.range 3).map fun i => entry f i i).sum

theorem determinant_no_cycle : (allPM.filter (fun f => rank f < 3)).all (fun f =>
    (if zeroAfter3 f then (1:Int) else 0) == 1 - tr e1 f + tr e2 f) = true := by decide

/-- Sharp abstract mortality example for three states. -/
def letters : List PM := [[3,1,2],[1,0,2],[0,2,1]]
def subsets : List (List Nat) :=
  (List.range 8).map fun b => (List.range 3).filter fun i => (b/(2^i))%2 == 1

def act (f : PM) (s : List Nat) : List Nat := (s.map (val f)).filter (· < 3)
def potential (s : List Nat) : Nat := (s.map (·+1)).sum

theorem mortality_potential : subsets.all (fun s => letters.all fun f =>
    potential (act f s) + 1 >= potential s) = true := by decide

def killExample : List Nat := [0,1,0,2,1,0]

theorem six_step_kill :
    killExample.foldl (fun s i => act (letters[i]?.getD []) s) [0,1,2] = [] := by decide

#print axioms pair_counts
#print axioms pair_unique
#print axioms pair_intersection
#print axioms table_counts
#print axioms table_injections
#print axioms alternating_full_support
#print axioms first_C_matrix
#print axioms first_M_matrix
#print axioms second_C_matrix
#print axioms second_M_matrix
#print axioms determinant_no_cycle
#print axioms mortality_potential
#print axioms six_step_kill

end ThreeCut51
