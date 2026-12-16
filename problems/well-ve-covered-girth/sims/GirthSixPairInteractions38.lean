import Std
namespace GirthSixPairInteractions38
abbrev Edge := Nat × Nat
abbrev Pattern := List Edge × List Edge

def delta (i j : Nat) : Nat := min ((i+7-j)%7) ((j+7-i)%7)
def positions : List Nat := List.range 7
def leaves : List Nat := [1,2,4,6]
def centers : List Nat := [0,3]

-- All partial matchings between two prescribed lists, in fixed left order.
def matchings : List Nat → List Nat → List (List Edge)
  | [], _ => [[]]
  | a::as, bs => matchings as bs ++ bs.flatMap (fun b =>
      (matchings as (bs.erase b)).map (fun r => (a,b)::r))

def pairOK (e f : Edge) : Bool := delta e.1 f.1 + delta e.2 f.2 >= 4
def compatible : List Edge → Bool
  | [] => true
  | e::es => es.all (pairOK e) && compatible es

def valid (p : Pattern) : Bool := !p.1.isEmpty && compatible p.1 &&
  p.1.all (fun e => p.2.all (fun w => delta e.1 w.1 + delta e.2 w.2 >= 3))

-- Each direct-edge endpoint has at most one neighbour on the other cycle
-- by the girth-six unique-attachment lemma. Connectors need not be a matching.
def subsets : List Edge → List (List Edge)
  | [] => [[]]
  | a::as => let r := subsets as; r ++ r.map (fun xs => a::xs)
def patterns : List Pattern := ((matchings leaves leaves).flatMap fun es =>
  (subsets [(0,0),(0,3),(3,0),(3,3)]).map fun ws => (es,ws)).filter valid

def rotation (h : Nat) : List Nat := [(h+5)%7,(h+2)%7]

def pairGain (p : Pattern) : Bool := positions.any fun h => positions.any fun k =>
  let a := rotation h
  let b := rotation k
  p.1.all (fun e => !(a.contains e.1 && b.contains e.2)) &&
  p.2.all (fun w => a.contains w.1 || b.contains w.2) &&
  p.1.any (fun e => (e.1 == h && b.contains e.2) || (e.2 == k && a.contains e.1))

def indepOnCycle (s : List Nat) : Bool := s.all fun a => s.all fun b => delta a b != 1

def coveredA (p : Pattern) (a b : List Nat) (i : Nat) : Bool :=
  a.any (fun j => delta i j <= 1) || p.1.any (fun e => e.1 == i && b.contains e.2)
def coveredB (p : Pattern) (a b : List Nat) (i : Nat) : Bool :=
  b.any (fun j => delta i j <= 1) || p.1.any (fun e => e.2 == i && a.contains e.1)

def gain (p : Pattern) (a b : List Nat) : Bool :=
  a.length + b.length == 4 && a.eraseDups.length == a.length && b.eraseDups.length == b.length &&
  a.all (fun i => i < 7) && b.all (fun i => i < 7) &&
  indepOnCycle a && indepOnCycle b &&
  p.1.all (fun e => !(a.contains e.1 && b.contains e.2)) &&
  p.2.all (fun w => a.contains w.1 || b.contains w.2) &&
  ((positions.filter (coveredA p a b)).length + (positions.filter (coveredB p a b)).length >= 13)

def extraChoices : List (List Nat × List Nat) :=
  [([1,3],[3,6]),([1,3],[0,4]),([0,2],[3,6]),([0,2],[0,4])]

def extraGain (p : Pattern) : Bool := extraChoices.any fun s => gain p s.1 s.2

def allChoices : List (List Nat × List Nat) :=
  (positions.flatMap fun h => positions.map fun k => (rotation h,rotation k)) ++ extraChoices

def gainWitness (p : Pattern) : Bool := allChoices.any fun s => gain p s.1 s.2

-- Six residual classes with connector sets allowed to have degree two.
def representatives : List Pattern :=
  [ ([(1,1)],[(0,3),(3,0)]),
    ([(1,1)],[(0,3),(3,0),(3,3)]),
    ([(1,1),(4,4)],[(0,3),(3,0)]),
    ([(4,4)],[(0,3),(3,0)]),
    ([(4,4)],[(0,0),(0,3),(3,0)]),
    ([(4,4),(6,6)],[(0,3),(3,0)]) ]

def refl (r : Bool) (i : Nat) : Nat := if r then (10-i)%7 else i

def transform (r s sw : Bool) (e : Edge) : Edge :=
  if sw then (refl s e.2,refl r e.1) else (refl r e.1,refl s e.2)

def equalSet (a b : List Edge) : Bool := a.all b.contains && b.all a.contains

def samePattern (p q : Pattern) : Bool := equalSet p.1 q.1 && equalSet p.2 q.2

def residual (p : Pattern) : Bool := representatives.any fun q =>
  [false,true].any fun r => [false,true].any fun s => [false,true].any fun sw =>
    samePattern p ((q.1.map (transform r s sw)),(q.2.map (transform r s sw)))

-- All numbers are small enough for ordinary kernel reduction, no native_decide.
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem pattern_count : patterns.length = 536 := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem residual_count : (patterns.filter residual).length = 22 := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem classification : patterns.all (fun p => pairGain p || extraGain p || residual p) = true := by decide

-- Independent direct coverage check on precisely those cases where a pair
-- of ordinary rotations is claimed to gain a vertex.
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem gain_sound_on_pairs : patterns.all (fun p => !pairGain p || gainWitness p) = true := by decide

theorem explicit_gain (p : Pattern) (h : gainWitness p = true) :
    ∃ a b : List Nat, gain p a b = true := by
  simp only [gainWitness, List.any_eq_true] at h
  obtain ⟨s, _, hs⟩ := h
  exact ⟨s.1,s.2,hs⟩

-- Literal 25-vertex core of two tight pairs at one degree-four hole
-- with matching cross connectors and the two forced outside blockers.
def core : List Edge := [(0,6),(0,10),(6,14),(1,7),(1,11),(7,14),
 (2,8),(2,12),(8,14),(3,9),(3,13),(9,14),(10,11),(12,13),
 (4,15),(15,11),(4,16),(16,13),(5,17),(17,10),(5,18),(18,12),
 (19,0),(19,3),(20,1),(20,2),(21,4),(21,0),(22,4),(22,2),
 (23,5),(23,1),(24,5),(24,3)]
def adj (u v : Nat) : Bool := core.any (fun e => (e.1 == u && e.2 == v) || (e.1 == v && e.2 == u))
def nbr (v : Nat) : List Nat := core.filterMap (fun e => if e.1 == v then some e.2 else if e.2 == v then some e.1 else none)
def near : Nat → Nat → Nat → Bool
 | 0,u,v => u == v
 | k+1,u,v => u == v || (nbr u).any (fun w => near k w v)
def witness : List Nat := [0,2,4,7,24]
def holes : List Nat := [9,11,13,17,18,23]
def coveredCore (v : Nat) : Bool := witness.any (fun s => s == v || adj s v)
def independentCore (xs : List Nat) : Bool := xs.all (fun a => xs.all (fun b => !adj a b))
def shortPairs (xs : List Nat) : Bool := xs.all (fun a => xs.all (fun b => near 4 a b))

theorem core_exchange : witness.length = 5 ∧ witness.eraseDups.length = 5 ∧
  independentCore witness = true ∧ independentCore holes = true ∧
  ((List.range 25).filter (fun v => !coveredCore v)) = holes ∧
  core.all (fun (u,v) => coveredCore u || coveredCore v) = true := by decide

-- All absent edges between selected vertices, or between residual holes,
-- would create a cycle of length at most five. Thus the exchange survives
-- every extra edge allowed by girth six, without listing them.
theorem core_robust : shortPairs witness = true ∧ shortPairs holes = true := by decide

theorem center_saturation : ([0,1,2,3,4,5,14] : List Nat).all
  (fun v => (nbr v).length == 4) = true := by decide

#print axioms pattern_count
#print axioms residual_count
#print axioms classification
#print axioms gain_sound_on_pairs
#print axioms explicit_gain
#print axioms core_exchange
#print axioms core_robust
#print axioms center_saturation
end GirthSixPairInteractions38
