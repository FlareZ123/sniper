import Std

namespace DoubleLobe112
abbrev Edge := Nat × Nat

def allEdges (n : Nat) : List Edge :=
  (List.range n).flatMap fun u => ((List.range n).filter (u < ·)).map fun v => (u,v)

def missing : List Edge := [(0,1),(0,2),(3,4),(5,6)]
def H : List Edge := (allEdges 7).filter fun e => !missing.contains e
def H0 : List Edge := H.filter fun e => e.1 != 0 && e.2 != 0
def doubleLobe : List Edge := H ++ (H.map fun e => (e.1+7,e.2+7)) ++ [(0,7)]
def star : List Edge := ((List.range 5).flatMap fun i => H.map fun e => (1+7*i+e.1,1+7*i+e.2)) ++ ((List.range 5).map fun i => (0,1+7*i))

def incident (v : Nat) (e : Edge) : Bool := e.1 == v || e.2 == v

def disjoint (a b : Edge) : Bool := !incident a.1 b && !incident a.2 b

-- Scan edges, not vertices; branch on exclusion or inclusion of the first edge.
-- Each matching is counted once; its contribution is encoded in the coefficient list.
def add (a b : List Nat) : List Nat := match a,b with
  | [], b => b
  | a, [] => a
  | x::xs,y::ys => (x+y)::add xs ys

def counts : Nat → List Edge → List Nat
  | 0, _ => [1]
  | _+1, [] => [1]
  | f+1, e::es => add (counts f es) (0::counts f (es.filter (disjoint e)))

def evalScaled (p : List Nat) (a b n : Nat) : Nat :=
  ((p.zipIdx).map fun (c,i) => c*a^i*b^(n-i)).foldl (· + ·) 0

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem lobe_counts : counts 17 H = [1,17,70,58] := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem deleted_counts : counts 13 H0 = [1,13,34,10] := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem clique_counts : counts 15 (allEdges 6) = [1,15,45,15] := by decide

theorem regular14 : ((List.range 14).all fun v => ((doubleLobe.filter (incident v)).length == 5)) = true := by decide
theorem simple14 : doubleLobe.Nodup ∧ (doubleLobe.all fun e => e.1 < e.2 && e.2 < 14) = true := by decide
theorem regular36 : ((List.range 36).all fun v => ((star.filter (incident v)).length == 5)) = true := by decide
theorem simple36 : star.Nodup ∧ (star.all fun e => e.1 < e.2 && e.2 < 36) = true := by decide

-- Independent direct matching count for the complete 14-vertex witness.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem double_counts : counts 35 doubleLobe = [1,35,455,2733,7776,9536,4044,100] := by decide

-- Both scaled denominators above have common total 2^42.
theorem scaled_double : evalScaled [1,35,455,2733,7776,9536,4044,100] 5 4 7 = 287059921*4 := by decide
theorem scaled_clique : evalScaled [1,15,45,15] 5 4 3 = 7639 := by decide
-- The scaled partition functions have powers 4^7 and 4^3; cubing and raising to the seventh power gives common 4^21.
theorem exact_double : 64 * 287059921^3 < 7639^7 := by decide

theorem below_threshold125 : 9*5^3 < 4^3 + 3*5*4^2 + 9*5^2*4 := by decide
-- Independent original A66 comparison, common 10^18 denominator.
theorem exact_star130 : 1000 * 268826^4 * (268826 + 65*9733) < 129505^6 := by decide

def evalSigned (p : List Int) (a b : Int) : Int :=
  ((p.zipIdx).map fun (c,i) => c*a^i*b^(p.length-1-i)).foldl (· + ·) 0

def addZ (a b : List Int) : List Int := match a,b with
  | [], b => b
  | a, [] => a
  | x::xs,y::ys => (x+y)::addZ xs ys

def mulZ (a b : List Int) : List Int := match a with
  | [] => []
  | x::xs => addZ (b.map (x * ·)) (0::mulZ xs b)

def powZ (a : List Int) : Nat → List Int
  | 0 => [1]
  | n+1 => mulZ a (powZ a n)

def delta : List Int := addZ (powZ [1,15,45,15] 7) ((powZ [1,35,455,2733,7776,9536,4044,100] 3).map (- ·))

theorem delta_coeffs : delta = [0,0,0,-44,-3483,-122583,-2535764,-34383588,-323154591,-2173817415,-10661417604,-38402523900,-100893844710,-187362570174,-225679497192,-131142251624,46939285245,136788036837,93563377416,28296176700,3466726875,169859375] := by decide

theorem crossing_low : evalSigned delta 123003 100000 < 0 := by decide

theorem crossing_high : 0 < evalSigned delta 123004 100000 := by decide

theorem below_threshold_high : 9*123004^3 < 100000^3 + 3*123004*100000^2 + 9*123004^2*100000 := by decide

#print axioms lobe_counts
#print axioms deleted_counts
#print axioms clique_counts
#print axioms regular14
#print axioms simple14
#print axioms regular36
#print axioms simple36
#print axioms double_counts
#print axioms scaled_double
#print axioms scaled_clique
#print axioms exact_double
#print axioms exact_star130
#print axioms delta_coeffs
#print axioms crossing_low
#print axioms crossing_high
#print axioms below_threshold_high
#print axioms below_threshold125
end DoubleLobe112
