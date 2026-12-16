import Std
namespace ComplementCollision81

def a (u : Rat) := 1+u
def b (u : Rat) := 1+u+u^2
def p (u t : Rat) (i : Nat) := 1-u^i*t

-- After the common join factors and pole factors are cleared, the exact
-- two full rational functions agree (not just finitely many coefficients).
def numA (u t : Rat) : Rat :=
  a u * p u t 4 * p u t 3 * p u t 2 +
  b u * p u t 4 * p u t 3 * p u t 1 -
  2*u*a u * p u t 4 * p u t 1 * p u t 2 +
  u^2 * p u t 3 * p u t 1 * p u t 2

def numB (u t : Rat) : Rat :=
  a u * b u * p u t 3 * (p u t 2)^2 -
  u*((a u)^2+b u)*p u t 3*p u t 1*p u t 2 +
  u^2*a u*p u t 1*(p u t 2)^2 +
  p u t 5*p u t 4*p u t 1

theorem full_identity (u t : Rat) : numA u t = numB u t := by
  simp [numA,numB,a,b,p]
  grind

-- Literal graph complements of (2K2) join (K2+2K1) and
-- (K2+K3) join (3K1). The component lists use local labels.
abbrev E := Nat × Nat

def allPairs (n : Nat) : List E := (List.range n).flatMap (fun i => (List.range n).filterMap (fun j => if i<j then some (i,j) else none))
def complement (n : Nat) (e : List E) := (allPairs n).filter (fun x => !e.contains x)
def completeCross (as bs : List Nat) : List E := as.flatMap (fun i => bs.map (fun j => (i,j)))
def ga : List E := [(0,1),(2,3),(4,5)] ++ completeCross [0,1,2,3] [4,5,6,7]
def gb : List E := [(0,1),(2,3),(2,4),(3,4)] ++ completeCross [0,1,2,3,4] [5,6,7]
def c4 : List E := [(0,2),(0,3),(1,2),(1,3)]
def diamond : List E := [(0,2),(0,3),(1,2),(1,3),(2,3)]
def k23 : List E := [(0,2),(0,3),(0,4),(1,2),(1,3),(1,4)]
def k3 : List E := [(0,1),(0,2),(1,2)]
def shift (d : Nat) (es : List E) := es.map (fun (u,v) => (u+d,v+d))

theorem actual_complements : complement 8 ga = c4 ++ shift 4 diamond ∧ complement 8 gb = k23 ++ shift 5 k3 := by decide

-- On each literal small component, compute the binary-support rank
-- |closed neighborhood|-number of support components.
def has (m i : Nat) : Bool := m.testBit i
def neigh (es : List E) (i j : Nat) : Bool := es.contains (i,j) || es.contains (j,i)
def expand (n : Nat) (es : List E) (mask : Nat) (reach : List Nat) : List Nat :=
  (List.range n).filter (fun j => has mask j && (reach.contains j || reach.any (fun i => neigh es i j)))
def reach (n : Nat) (es : List E) (mask i : Nat) : List Nat :=
  (List.range n).foldl (fun r _ => expand n es mask r) [i]
def support (n mask : Nat) : List Nat := (List.range n).filter (has mask)
def rank (n : Nat) (es : List E) (mask : Nat) : Nat :=
  let u := support n mask
  let nb := (List.range n).filter (fun j => u.contains j || u.any (fun i => neigh es i j))
  let c := u.filter (fun i => (reach n es mask i).all (fun j => i≤j))
  nb.length-c.length

def scaledCoeff (n : Nat) (es : List E) : Nat := ((List.range (2^n)).map (fun mask => 2^(n-1-rank n es mask))).sum
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem c4_coeff : (List.range 16).all (fun m => rank 4 c4 m ≤ 3) = true ∧ scaledCoeff 4 c4 = 29 := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem diamond_coeff : (List.range 16).all (fun m => rank 4 diamond m ≤ 3) = true ∧ scaledCoeff 4 diamond = 26 := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem k23_coeff : (List.range 32).all (fun m => rank 5 k23 m ≤ 4) = true ∧ scaledCoeff 5 k23 = 71 := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem k3_coeff : (List.range 8).all (fun m => rank 3 k3 m ≤ 2) = true ∧ scaledCoeff 3 k3 = 11 := by decide

theorem unequal : 29*26 ≠ 71*11 := by decide

#print axioms full_identity
#print axioms actual_complements
#print axioms c4_coeff
#print axioms diamond_coeff
#print axioms k23_coeff
#print axioms k3_coeff
#print axioms unequal
end ComplementCollision81
