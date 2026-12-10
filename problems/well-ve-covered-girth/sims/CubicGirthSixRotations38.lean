import Std
namespace CubicGirthSixRotations38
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

def patterns : List Pattern := ((matchings leaves leaves).flatMap fun es =>
  (matchings centers centers).map fun ws => (es,ws)).filter valid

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

-- The only possible failures of the certified gain search are symmetry
-- images of these four explicit configurations. Both connector sets are
-- perfect matchings on the selected centers 0,3.
def representatives : List Pattern :=
  [ ([(1,1)],[(0,3),(3,0)]),
    ([(1,1),(4,4)],[(0,3),(3,0)]),
    ([(4,4)],[(0,3),(3,0)]),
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
theorem pattern_count : patterns.length = 440 := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem pair_exceptions : (patterns.filter (fun p => !(pairGain p))).length = 22 := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem residual_count : (patterns.filter residual).length = 14 := by decide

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

-- At a fixed external hole the number of tight centers in each rotation is
-- even. At most three centers can become tight there in a cubic graph.
-- Persistent centers contribute 7p across the seven rotations, and each
-- private-boundary center at position i contributes twice. Parity forces
-- p even. If p=2, any variable gives three tight centers in a rotation;
-- if p=0, equality of bits along the distance-three 7-cycle forces all
-- seven or no variable positions. The following finite theorem checks the
-- combined conclusion for all 128 masks and 0 <= p <= 3.
def bit (mask i : Nat) : Nat := (mask / (2^i)) % 2
def countBits (mask : Nat) : Nat := (positions.map (bit mask)).sum

def parityOK (p mask : Nat) : Bool :=
  p + countBits mask <= 3 && positions.all (fun h =>
    let t := p + bit mask ((h+5)%7) + bit mask ((h+2)%7)
    t == 0 || t == 2)

set_option maxHeartbeats 0 in
theorem parity_eliminates_variables :
    (List.range 4).all (fun p => (List.range 128).all (fun m => !parityOK p m || m == 0)) = true := by decide

#print axioms pattern_count
#print axioms pair_exceptions
#print axioms residual_count
#print axioms classification
#print axioms gain_sound_on_pairs
#print axioms explicit_gain
#print axioms parity_eliminates_variables
end CubicGirthSixRotations38
