import Std

/-! Finite signed octahedral interfaces. True means negative orientation.
The topological gluing and integral presentation argument are analytic. -/
namespace OctaDegree18
abbrev Quad := List Nat
abbrev Interface := Quad × Quad

def p : Quad := [3,5,7,9]
def q : Quad := [3,5,7,11]
def r : Quad := [9,11,11,11]
def u : Quad := [1,1,1,1]

def validRanks (a : Quad) : Bool :=
  a.length == 4 && a.all (fun n => n < 4) && a.eraseDups.length == 4

def odd (a : Quad) : Bool :=
  ([(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)].filter
    (fun ij => a[ij.1]! > a[ij.2]!)).length % 2 == 1

def axes (i : Nat) : Nat × Nat := if i == 0 then (1,2) else if i == 1 then (0,2) else (0,1)

def validTet (i : Nat) (t : Quad) : Bool :=
  t.length == 4 && t[0]! == 2*i && t[1]! == 2*i+1 &&
  t[2]! / 2 == (axes i).1 && t[3]! / 2 == (axes i).2

def negative (i : Nat) (x : Interface) : Bool :=
  Bool.xor (Bool.xor (Bool.xor (Bool.xor true (i == 1)) (x.1[2]! % 2 == 1))
    (x.1[3]! % 2 == 1)) (odd x.2)

def load (i : Nat) (x : Interface) (v : Nat) : Nat :=
  (if v/2 == i then 3 else if x.1.contains v then 1 else 2) +
  (((x.1.zip x.2).filter (fun z => z.1 == v)).map (fun z => p[z.2]!)).sum

def witness : Bool → Bool → Bool → List Interface
  | true, true, true => [([0,1,2,4],[0,1,2,3]),([2,3,0,5],[1,0,3,2]),([4,5,1,3],[0,1,2,3])]
  | true, true, false => [([0,1,2,4],[0,3,1,2]),([2,3,0,5],[2,1,3,0]),([4,5,1,3],[1,3,0,2])]
  | true, false, true => [([0,1,2,4],[0,3,1,2]),([2,3,0,5],[2,0,3,1]),([4,5,1,3],[1,2,0,3])]
  | true, false, false => [([0,1,2,4],[0,1,2,3]),([2,3,0,5],[1,2,3,0]),([4,5,1,3],[0,3,2,1])]
  | false, true, true => [([0,1,2,4],[0,1,3,2]),([2,3,1,5],[0,3,2,1]),([4,5,0,3],[1,2,3,0])]
  | false, true, false => [([0,1,2,4],[0,3,2,1]),([2,3,0,5],[1,0,3,2]),([4,5,1,3],[2,1,0,3])]
  | false, false, true => [([0,1,2,4],[0,3,2,1]),([2,3,0,5],[1,2,3,0]),([4,5,1,3],[2,3,0,1])]
  | false, false, false => [([0,1,2,4],[0,1,3,2]),([2,3,1,5],[0,1,2,3]),([4,5,0,3],[1,0,3,2])]

def cert (xs : List Interface) (signs : List Bool) : Bool :=
  xs.length == 3 && xs.all (fun x => validRanks x.2) &&
  ([0,1,2].zip xs).all (fun ix => validTet ix.1 ix.2.1) &&
  (([0,1,2].zip xs).map (fun ix => negative ix.1 ix.2)) == signs &&
  [0,1,2,3,4,5].all (fun v => (([0,1,2].zip xs).map (fun ix => load ix.1 ix.2 v)).sum == 18)

theorem octa_all_signs (a b c : Bool) : cert (witness a b c) [a,b,c] = true := by
  cases a <;> cases b <;> cases c <;> decide

def pair (a b : Bool) : List Quad :=
  if !a then (if !b then [[0,1,2,3],[3,2,1,0]] else [[0,1,2,3],[3,2,0,1]])
  else (if !b then [[1,0,2,3],[2,3,0,1]] else [[1,0,2,3],[2,3,1,0]])

def pairLoads (f g : Quad) (a b : Bool) : List Nat :=
  [0,1,2,3].map (fun j => f[(pair a b)[0]![j]!]! + g[(pair a b)[1]![j]!]!)

def pairCert (f g : Quad) (a b : Bool) : Bool :=
  (pair a b).all validRanks && (pair a b).map odd == [a,b] &&
  (pairLoads f g a b).all (fun x => x <= 18)

theorem rp_all_signs (a b : Bool) : pairCert r p a b = true := by
  cases a <;> cases b <;> decide

theorem qp_all_signs (a b : Bool) : pairCert q p a b = true := by
  cases a <;> cases b <;> decide

theorem pp_all_signs (a b : Bool) : pairCert p p a b = true := by
  cases a <;> cases b <;> decide

theorem pu_all_signs (a b : Bool) : pairCert p u a b = true := by
  cases a <;> cases b <;> decide

theorem bridge_slack (a b : Bool) : ((pairLoads r p a b).filter (fun x => x <= 17)).length >= 2 := by
  cases a <;> cases b <;> decide

theorem triple_count (k b t : Nat) (h : 2*(3*k+3*b+1)+t = 7*k+7*b+1) : t+1=k+b := by omega

theorem counts (k b t : Nat) (h : t+1=k+b) :
  4*(3*k+3*b+1)+2*t = 14*(k+b)+2 ∧
  12*(2*k+2*b)+23*(k+b)+1+9*t+8 = 56*(k+b) := by omega

theorem graph_bounds (k b K v e : Nat) (hk : k <= K+1) (hb : 2*b <= k)
    (hv : v+6 = 70*(k+b)) (he : e+32 = 224*(k+b)) :
    v+6 <= 105*(K+1) ∧ e+32 <= 336*(K+1) := by omega

#print axioms octa_all_signs
#print axioms rp_all_signs
#print axioms qp_all_signs
#print axioms pp_all_signs
#print axioms pu_all_signs
#print axioms bridge_slack
#print axioms triple_count
#print axioms counts
#print axioms graph_bounds
end OctaDegree18
