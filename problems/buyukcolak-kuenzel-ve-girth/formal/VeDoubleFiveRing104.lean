import Std
namespace VeDoubleFiveRing104
abbrev Edge := Nat × Nat
abbrev Graph := List Edge
abbrev Set := List Nat

def adj (g : Graph) (a b : Nat) : Bool :=
  g.any fun e => (e.1 == a && e.2 == b) || (e.1 == b && e.2 == a)
def closed (g : Graph) (s : Set) (a : Nat) : Bool :=
  s.any fun b => a == b || adj g a b
def ve (g : Graph) (s : Set) : Bool :=
  g.all fun e => closed g s e.1 || closed g s e.2
def ind (g : Graph) (s : Set) : Bool :=
  g.all fun e => !(s.contains e.1 && s.contains e.2)
def minimal (g : Graph) (s : Set) : Bool :=
  ve g s && s.all (fun a => !(ve g (s.filter (· != a))))
def good (g : Graph) (s : Set) : Bool := ind g s && minimal g s

def block (i : Nat) : Graph := [(4*i,4*i+1),(4*i,4*i+2),(4*i,4*i+3)]
def square : Graph :=
  (List.range 4).flatMap (fun i =>
    let j := (i+1)%4
    let a := if j == 0 then 2 else 1
    let b := if j == 0 then 1 else 2
    block i ++ [(4*i+1,4*j+a),(4*i+2,4*j+b)]) ++ [(3,11),(7,15)]
def forcing : List (Set × Set × Set) := [
 ([2,3,7,9,12],[3,7,9,10],[2,7,9]),
 ([1,3,7,10,12],[3,7,9,10],[1,7,10]),
 ([3,5,7,8,13],[3,7,13,14],[3,5,13]),
 ([0,6,7,11,13],[7,11,13,14],[6,11,13]),
 ([3,6,7,8,14],[3,7,13,14],[3,6,14]),
 ([0,5,7,11,14],[7,11,13,14],[5,11,14]),
 ([1,3,4,9,15],[3,9,10,15],[1,9,15]),
 ([2,3,4,10,15],[3,9,10,15],[2,10,15])]
theorem eight_forcings : forcing.all (fun (t,q,_) => good square t && good square q && t.length==5 && q.length==4) = true := by decide
-- Every pattern uses three distinct leaves in three different blocks;
-- any two patterns have at least five distinct leaf entries in their union.
def patterns := forcing.map (fun (_,_,p) => p)
theorem patterns_distinct : patterns.all (fun p => patterns.all fun q => p==q || (p++q).eraseDups.length>=5) = true := by decide

def Tstar : Set := [1,3,6,7,9]
def Qstar1 : Set := [3,6,9,12]
def Qstar2 : Set := [3,7,9,10]
theorem square_last : good square Tstar = true ∧ good square Qstar1 = true ∧ good square Qstar2 = true ∧ Tstar.length=5 ∧ Qstar1.length=4 ∧ Qstar2.length=4 := by decide

def base : Graph := (List.range 5).flatMap block ++
  (List.range 4).flatMap (fun i => [(4*i+1,4*(i+1)+1),(4*i+2,4*(i+1)+2)]) ++
  (List.range 3).map (fun i => (4*i+3,4*(i+2)+3))
def AB : Graph := base ++ [(1,14),(6,17)]
def AZ : Graph := base ++ [(1,14),(7,19)]
def ZA : Graph := base ++ [(3,15),(5,18)]
def V : List Nat := List.range 20
def step (g : Graph) (s : Set) : Set := V.filter (closed g s)
def reach4 (g : Graph) (u : Nat) : Set := step g (step g (step g (step g [u])))
def safe (g : Graph) (t : Set) : Bool :=
  ind g t && ve g t && t.length==4 && t.eraseDups.length==4 &&
  [1,2,3].all (fun u => [17,18,19].all fun v =>
    (reach4 g u).contains v || (!(t.contains u && t.contains v) && (closed g t u || closed g t v)))
theorem windows : safe AB [1,7,11,17] = true ∧ safe AZ [1,10,13,19] = true ∧ safe ZA [3,6,13,18] = true := by decide
#print axioms eight_forcings
#print axioms patterns_distinct
#print axioms square_last
#print axioms windows
end VeDoubleFiveRing104
