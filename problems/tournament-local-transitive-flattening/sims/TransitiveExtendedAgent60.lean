import Std
namespace TransitiveExtendedAgent60

def residues : List Nat := [2,3,4,5,6,9,10,13,14,15,18,19,22,25,26,27,28,29,30,31,32,41,42,44,45,48,49,53,54,57,58,64]
def arc (q : Nat) (R : List Nat) (i j : Nat) : Bool := R.contains ((j + q - i) % q)
def flippedArc (q : Nat) (R : List Nat) (d i j : Nat) : Bool :=
  if (i == 0 && j == d) || (i == d && j == 0) then !arc q R i j else arc q R i j

def hasTT (q : Nat) (R : List Nat) : Nat → List Nat → Bool
  | 0, _ => true
  | k+1, s => if s.length < k+1 then false else
      s.any (fun v => hasTT q R k (s.filter (arc q R v)))

def transitiveOrder (q : Nat) (R : List Nat) (d : Nat) : List Nat → Bool
  | [] => true
  | x::xs => xs.all (flippedArc q R d x) && transitiveOrder q R d xs

def witnesses : List (Nat × List Nat) := [
  (4,[4,7,17,0,22,49,26,6,48,10,32]),
  (2,[2,20,47,24,46,51,8,50,12,0,30]),
  (3,[39,3,52,61,0,18,45,2,44,6,28]),
  (5,[17,21,43,5,20,47,46,35,23,0,49]),
  (6,[7,6,33,55,16,35,38,60,0,64,48]),
  (18,[8,35,12,34,39,61,38,18,1,0,27]),
  (9,[9,8,35,50,12,34,11,38,0,53,14]),
  (10,[7,11,33,10,36,55,39,16,38,0,64]),
  (19,[17,43,20,19,46,23,0,45,22,49,48]),
  (13,[7,33,36,51,13,55,12,39,16,61,0]),
  (22,[22,1,0,27,49,26,6,10,32,54,15]),
  (26,[7,11,33,60,37,17,21,26,36,39,0])]

def mults : List Nat := [1,16,61]

def validWitness (q : Nat) (R : List Nat) (k : Nat) (w : Nat × List Nat) : Bool :=
  R.contains w.1 && w.2.length == k && w.2.all (fun v => v < q) &&
  w.2.contains 0 && w.2.contains w.1 && transitiveOrder q R w.1 w.2

theorem residue_tournament : (List.range 65).all (fun i =>
  if i == 0 then !residues.contains i else residues.contains i != residues.contains (65-i)) = true := by decide

theorem multiplier_automorphisms : mults.all (fun m => Nat.gcd m 65 == 1 &&
  residues.all (fun d => residues.contains ((m*d)%65))) = true := by decide

theorem rooted_orbit_coverage : residues.all (fun d => witnesses.any (fun w =>
  mults.any (fun m => (m*w.1)%65 == d))) = true := by decide

theorem witness_valid : witnesses.all (validWitness 65 residues 11) = true := by decide

-- Every prospective TT11 can be normalized by translation and the
-- multiplier orbit representatives at its first two vertices.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_TT9_in_common_out_neighborhood : witnesses.all (fun w =>
  !hasTT 65 residues 9 (residues.filter (arc 65 residues w.1))) = true := by decide

end TransitiveExtendedAgent60
#print axioms TransitiveExtendedAgent60.residue_tournament
#print axioms TransitiveExtendedAgent60.multiplier_automorphisms
#print axioms TransitiveExtendedAgent60.rooted_orbit_coverage
#print axioms TransitiveExtendedAgent60.witness_valid
#print axioms TransitiveExtendedAgent60.no_TT9_in_common_out_neighborhood
