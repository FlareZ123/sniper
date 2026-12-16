import Std
namespace ConnectedLobes112
abbrev Edge := Nat × Nat

def allEdges (n : Nat) : List Edge :=
  (List.range n).flatMap fun u => ((List.range n).filter (u < ·)).map fun v => (u,v)

def missing : List Edge := [(0,1),(1,2),(2,3),(3,4),(5,6),(7,8),(9,10),(11,12)]
def H : List Edge := (allEdges 13).filter fun e => !missing.contains e
def D : List Edge := H ++ (H.map fun e => (e.1+13,e.2+13)) ++ [(1,14),(2,15),(3,16)]
def incident (v : Nat) (e : Edge) : Bool := e.1 == v || e.2 == v
def disjoint (a b : Edge) : Bool := !incident a.1 b && !incident a.2 b

def add (a b : List Nat) : List Nat := match a,b with
  | [], b => b
  | a, [] => a
  | x::xs,y::ys => (x+y)::add xs ys

def counts : Nat → List Edge → List Nat
  | 0, _ => [1]
  | _+1, [] => [1]
  | f+1, e::es => add (counts f es) (0::counts f (es.filter (disjoint e)))

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def cliqueCoeff (n j : Nat) : Nat := if 2*j ≤ n then fac n / (fac (n-2*j)*2^j*fac j) else 0

def selected (m : Nat) : List Nat := (List.range 3).filterMap fun i => if m / (2^i) % 2 == 1 then some (i+1) else none

def forbidden (m : Nat) : List Edge := missing.filter fun e => (selected m).all fun v => !incident v e

def lobeCoeff (m j : Nat) : Int :=
  let n := 13-(selected m).length
  let p := counts 8 (forbidden m)
  ((List.range (j+1)).map fun i => (-1:Int)^i * Int.ofNat (p[i]?.getD 0) * Int.ofNat (cliqueCoeff (n-2*i) (j-i))).foldl (· + ·) 0

def lobePoly (m : Nat) : List Int := (List.range ((13-(selected m).length)/2+1)).map (lobeCoeff m)

def lobes : List (List Int) := (List.range 8).map lobePoly

def explicitLobes : List (List Int) := [[1,70,1730,18680,88340,159304,71880], [1,60,1229,10456,35784,39232,5980], [1,60,1230,10480,35940,39504,6040], [1,50,820,5240,11980,6584], [1,60,1229,10456,35784,39232,5980], [1,51,852,5540,12876,7188], [1,50,820,5240,11980,6584], [1,41,524,2396,3292,604]]
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem lobe_counts : lobes = explicitLobes := by decide

def addZ (a b : List Int) : List Int := match a,b with
  | [], b => b
  | a, [] => a
  | x::xs,y::ys => (x+y)::addZ xs ys

def mulZ (a b : List Int) : List Int := match a,b with
  | [], _ => []
  | _, [] => []
  | x::xs,b => addZ (b.map (x * ·)) (0::mulZ xs b)

def doublePoly : List Int := ((explicitLobes.zipIdx).map fun (p,m) => List.replicate (selected m).length 0 ++ mulZ p p).foldl addZ []
def explicitDouble : List Int := [1,143,8723,298039,6302791,86120519,771169728,4499497472,16698068648,37633890632,47596171920,29344859472,6724714352,108367216]
set_option maxRecDepth 100000 in
theorem double_counts : doublePoly = explicitDouble := by decide

def clique (n : Nat) : List Int := (List.range (n/2+1)).map fun j => Int.ofNat (cliqueCoeff n j)
def evalScaled (p : List Int) (a b : Int) (n : Nat) : Int := ((p.zipIdx).map fun (c,i) => c*a^i*b^(n-i)).foldl (· + ·) 0

theorem regular : ((List.range 26).all fun v => ((D.filter (incident v)).length == 11)) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem simple : D.Nodup ∧ (D.all fun e => e.1 < e.2 && e.2 < 26) = true := by decide
theorem z_scaled : evalScaled explicitDouble 41 20 13 = 17164586771355807772763241971376 := by decide
theorem k_scaled : evalScaled (clique 12) 41 20 6 = 260694019182595 := by decide
theorem q_scaled : 20 * evalScaled (clique 11) 41 20 5 * evalScaled (clique 9) 41 20 4 - (evalScaled (clique 10) 41 20 5)^2 = 306508798494047697475 := by decide
theorem strict_inequality : (17164586771355807772763241971376:Int)^6 < 260694019182595^13 := by decide
theorem threshold_sign : (0:Int) < 306508798494047697475 := by decide

#print axioms lobe_counts
#print axioms double_counts
#print axioms regular
#print axioms simple
#print axioms z_scaled
#print axioms k_scaled
#print axioms q_scaled
#print axioms strict_inequality
#print axioms threshold_sign
end ConnectedLobes112
