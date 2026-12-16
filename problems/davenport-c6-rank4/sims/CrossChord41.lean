import Lean
open Lean.Grind

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace CrossChord41

variable {R : Type} [CommRing R]

-- Common-third and commuting singleton exchanges; no cancellation in R.
theorem mixedDifference (E x y z u v w : R) :
    E*(y+z)*(v+w) - E*(x+z)*(v+w) -
      (E*(y+z)*(u+w) - E*(x+z)*(u+w)) = E*(y-x)*(v-u) := by grind

theorem mixedKillsChord (E x y z u v w : R)
    (h : E*(y-x)*(v-u) = 0) :
    (E*(y+z)*(v+w)-E*(x+z)*(v+w))*(v-u)=0 := by grind

theorem signChange (E x y z A B : R) :
    E*(y+z)*(x*A+B)-E*(x+z)*(y*A+B) = E*(y-x)*(B-z*A) := by grind

theorem signReplace (G x z A B : R) (h : G*(z-x)=0) :
    G*(B-z*A)=G*(B-x*A) := by grind

theorem rankWitness (E x y z : R)
    (h : Not (E*(y+z)*(y-x) = 0)) : Not (E*(y-x) = 0) := by grind

-- The rank-one support argument needs only these integer inequalities.
theorem sixSupport (a b c : Nat) (ha : a <= 2) (hb : b <= 2)
    (hc : c <= 2) (h : 6 <= a+b+c) :
    a=2 /\ b=2 /\ c=2 := by omega

theorem oneSlotStable (a x y : Nat)
    (h : a+x=6) (hl : a+y=6) : x=y := by omega

-- Once a supported triple has a fixed complementary triple, a change in one
-- coordinate is impossible. The other five coordinates are held fixed.
variable {K : Type} [Field K]
theorem rankOneCoordinate (a b t t' : K)
    (ha : Not (a = 0)) (h : a*t+b=0) (h' : a*t'+b=0) : t=t' := by grind

-- Direct finite checks of the binary geometry used in the written argument.
def wt (m : Nat) : Nat := m / 1 % 2 + m / 2 % 2 + m / 4 % 2 + m / 8 % 2 + m / 16 % 2 + m / 32 % 2 + m / 64 % 2 + m / 128 % 2 + m / 256 % 2 + m / 512 % 2 + m / 1024 % 2 + m / 2048 % 2

def dual (w : Nat) : Nat :=
  (List.range 12).foldl (fun a j => a + (wt (w &&& (j+4)) % 2) * 2^j) 0

def ds : List Nat := (List.range 16).map dual

def chooseMasks : List Nat -> Nat -> List Nat
  | _, 0 => [0]
  | [], _+1 => []
  | x :: xs, k+1 => (chooseMasks xs k).map (x + ·) ++ chooseMasks xs (k+1)

def triples : List Nat := chooseMasks ((List.range 12).map (fun j => 2^j)) 3

def reps (m : Nat) : List Nat := (ds.map (fun d => m ^^^ d)).filter (fun t => wt t == 3)

def rowTriple (m : Nat) : Bool := [15,240,3840].any (fun row => (m &&& row)==m)

theorem sameRowUnique : triples.all (fun m => !rowTriple m || (reps m).length == 1) = true := by decide

theorem distinctTripleDisjoint : triples.all (fun m => (reps m).all (fun t => m == t || (m &&& t)==0)) = true := by decide

#print axioms mixedDifference
#print axioms mixedKillsChord
#print axioms signChange
#print axioms signReplace
#print axioms rankWitness
#print axioms sixSupport
#print axioms oneSlotStable
#print axioms rankOneCoordinate
#print axioms sameRowUnique
#print axioms distinctTripleDisjoint
end CrossChord41
