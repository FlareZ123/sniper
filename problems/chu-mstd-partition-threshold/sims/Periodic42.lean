import Std

/- Small kernel-checked certificates for the bounded-gap periodic tiling theorem.
   The general subgroup and interval arguments are proved in the manuscript. -/
namespace Periodic42
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def p : List Int := [0,2,3,4,7,11,12,14]
def pairset (f : Int → Int → Int) (a : List Int) : List Int :=
  (a.flatMap fun x => a.map fun y => f x y).eraseDups

def sums (a : List Int) := pairset (· + ·) a
def diffs (a : List Int) := pairset (· - ·) a
def starts (a : List Int) := a.filter fun x => !a.contains (x-1)
def stats (a : List Int) : List Nat :=
  [(sums a).length,(diffs a).length,(starts (sums a)).length,(starts (diffs a)).length]

def u : List Int := [0,3,4,9,10,11,12,13,14,15,16,18,19,20,21,22,26,30,31,32]
def v : List Int := ((List.range 34).map Int.ofNat).filter fun x => !u.contains x

def packing : List (Int × Int) := [(34,13),(51,12),(32,13),(10,44),(7,51),(35,6),(8,44)]
def residues : List Int := packing.flatMap fun (a,d) => p.map fun x => (a+d*x)%57

theorem pattern : (sums p).length = 26 ∧ (diffs p).length = 25 ∧ p.sum = 53 := by decide

theorem punctured57 : residues.length = 56 ∧ residues.eraseDups.length = 56 ∧ residues.all (fun x => decide (1 ≤ x ∧ x ≤ 56)) = true := by decide

theorem capStats : stats u = [60,61,5,3] ∧ stats v = [56,57,7,5] := by decide

theorem capStarts : (starts (sums u)).length = 5 ∧ ([0,3,6,56,60] : List Int).all (starts (sums u)).contains = true := by decide

theorem affectedStarts :
  let a := (starts (sums u)).filter fun s => !(sums (u.filter (· != 0))).contains s
  a.length = 2 ∧ ([0,3] : List Int).all a.contains = true := by decide

def f (x : Int) := (3*x)%8
def occupancy (x : Int) := (p.map fun y => f (x-y)).sum

theorem outerWeights : ((List.range 16).map (fun x : Nat => f (Int.ofNat x))).sum = 56 := by decide

theorem outerOccupancies : (List.range 16).map (fun x : Nat => occupancy (Int.ofNat x)) =
  [33,33,25,25,25,33,25,25,33,33,25,25,25,33,25,25] := by decide

theorem outerCongruence : ∀ x : Fin 16, occupancy x % 8 = 1 := by decide

theorem outerInjective : (p.map (· % 16)).eraseDups.length = 8 ∧ Nat.gcd 16 57 = 1 := by decide

theorem exactCount (k t : Nat) (ht : 0 < t) (hk : 14*t+8 ≤ k) :
    let L := (k-8)/t
    let n := (k-8)%t+2
    14 ≤ L ∧ 2 ≤ n ∧ n ≤ t+1 ∧ k = t*L+6+n := by
  dsimp
  have h := Nat.mod_add_div (k-8) t
  have hr := Nat.mod_lt (k-8) ht
  have hdiv : 14 ≤ (k-8)/t := (Nat.le_div_iff_mul_le ht).2 (by omega)
  omega

theorem capConstants (b m t : Nat) (hb : 61 ≤ b) (ht : 8*t=b) (hm : m≤14*b) :
    34*(3*m+3)+20 ≤ 1430*b+m ∧
    1430*b+34*(3*m+3)+10*(t+1) ≤ 3000*b ∧
    2*(14*t+8) ≤ 3000*b := by omega

#print axioms pattern
#print axioms punctured57
#print axioms capStats
#print axioms capStarts
#print axioms affectedStarts
#print axioms outerWeights
#print axioms outerOccupancies
#print axioms outerCongruence
#print axioms outerInjective
#print axioms exactCount
#print axioms capConstants
end Periodic42
