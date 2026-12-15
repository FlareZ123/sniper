import Std
namespace ActualNeutralDescent44

def dot (a b : Nat) : Nat :=
  ((List.range 4).filter fun i => a.testBit i && b.testBit i).length % 2

def types : List Nat := (List.range 12).map (fun i => i + 4)

def gap (E Q : List Nat) (w : Nat) : Int :=
  ((types.filter fun t => !E.contains t).map fun t =>
    if Q.contains t then -(Int.ofNat (dot w t)) else Int.ofNat (dot w t)).sum

def restriction (E : List Nat) (w : Nat) : Nat :=
  ((E.zipIdx).map fun (t,i) => dot w t * 2^i).sum

def valid (E Q : List Nat) : Bool :=
  Q.length == 2 && Q.Nodup && Q.all (fun t => types.contains t && !E.contains t) &&
  (List.range 16).all (fun w => decide (0 ≤ gap E Q w))

def kills (E Q : List Nat) (y : Nat) : Bool :=
  valid E Q && (List.range 16).all (fun w => gap E Q w != 0 || dot (restriction E w) y == 0)

def profiles : List (List Nat × List (List Nat)) :=
  [([4,5,6,8], [[7,15]]),
   ([4,5,8,10], [[6,14],[7,13],[6,7]]),
   ([4,5,8,12], [[6,7],[6,10],[6,14]]),
   ([4,5,8,14], [[6,7]])]

/-- Every residual binary sum of the four marks is annihilated by all tied
    characters of at least one valid two-extra profile. -/
theorem actualProfileCoverage : profiles.all (fun (E,Qs) =>
    (List.range 16).all fun y => Qs.any fun Q => kills E Q y) = true := by decide

/-- If residual actual positions form a minimal zero-sum sequence of length
    at most p, the number of removed pair blocks has this stronger bound. -/
theorem pairRemovalBound (p k r N : Nat)
    (hN : N + 2*r = 2*p+2*k+4) (hlen : N ≤ p) :
    p+2*k+4 ≤ 2*r := by omega

/-- At p odd, three neutral groups at k=1 must consume at least (p+7)/2
    within-type pair blocks when the residual is nonempty. -/
theorem threeGroupBound (p r N : Nat) (hp : p % 2 = 1)
    (hN : N + 2*r = 2*p+6) (hlen : N ≤ p) : p+7 ≤ 2*r := by omega

/-- General actual-position bound is independent of the sizes of individual
    neutral groups. -/
theorem actualRemovalBound (p k R N : Nat)
    (hN : N+R=2*p+2*k+4) (hlen : N≤p) : p+2*k+4≤R := by omega

end ActualNeutralDescent44
#print axioms ActualNeutralDescent44.actualProfileCoverage
#print axioms ActualNeutralDescent44.pairRemovalBound
#print axioms ActualNeutralDescent44.threeGroupBound
#print axioms ActualNeutralDescent44.actualRemovalBound
