import Std
import Init.Grind.Ordered.Rat

/- Independent Lean arithmetic for Agent26's Genkin second-order gap proof.
   Core and central checks use kernel reduction. Large layer arithmetic
   uses native_decide, with the additional native axiom printed below.
   This is not a full formalization of the group-theoretic argument. -/
namespace GenkinSecondGapElementary

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def C (n k : Int) : Nat :=
  if n < 0 || k < 0 || k > n then 0 else
    (List.range k.toNat).foldl (fun a i => a * (n.toNat-i) / (i+1)) 1

def cR (n k : Int) : Rat := (C n k : Rat)
def ratN (n : Nat) : Rat := n

def compatible (a b : Nat × Nat) : Bool :=
  let (p,q) := a; let (r,s) := b
  p != r && q != s && (p &&& s) != 0 && (q &&& r) != 0 &&
    ((p ||| q) != (r ||| s) || (p == s && q == r))

def core (b : Nat) : Nat × Nat := Id.run do
  let masks := (List.range (2^b)).filter (fun m => ((List.range b).filter (fun i => m.testBit i)).length == 2)
  let rows := masks.flatMap (fun p => (masks.filter (fun q => (p &&& q) == 0)).map (fun q => (p,q)))
  let first := (3,12)
  let candidates := rows.filter (compatible first)
  let mut count := 0
  let mut mx := 0
  for i in [:candidates.length] do
    let a := candidates[i]!
    for c in candidates.drop (i+1) do
      if compatible a c && ((first.1 ||| first.2 ||| a.1 ||| a.2 ||| c.1 ||| c.2) == 2^b-1) then
        count := count+1
        let free := ((List.range (2^b)).filter (fun T => [first,a,c].all (fun (p,q) => (p &&& T) != p && (q &&& T) != 0))).length
        mx := max mx free
  return (count,mx)

theorem core4 : core 4 = (0,0) := by decide +kernel
theorem core5 : core 5 = (24,5) := by decide +kernel
theorem core6 : core 6 = (60,7) := by decide +kernel

def central (n j k : Nat) : Rat :=
  let s : Int := (n/2 : Nat)
  let t : Int := ((n+1)/2 : Nat)
  let ni : Int := n
  let a := 2*ratN n*cR ni (s-2)/(ratN (j+1))
  let b := 2*ratN n*cR ni (t-2)/(ratN (k+1))
  let w := ((List.range (n/2)).map (fun (rr : Nat) =>
    let r : Int := Int.ofNat (rr+1)
    let e := ratN (4^(rr+1 : Nat))
    2*e*cR (ni-2*r) (s-2-r)/ratN (j*(j+1)) +
    2*e*cR (ni-2*r) (t-2-r)/ratN (k*(k+1)))).foldl max 0
  (cR ni s + a + b - cR ni 2*w/3)/ratN (2^n)

def centralWitnesses : List (Nat × Nat × Nat) :=
  [(4,1,1),(5,1,1),(6,1,1),(7,1,2),(8,2,2),(9,2,2),(10,2,3),(11,2,3),
   (12,3,3),(13,3,3),(14,3,4),(15,3,5),(16,4,4),(17,4,5),(18,4,6),
   (19,5,5),(20,5,6),(21,5,6),(22,6,6),(23,6,7)]

theorem centralCoverage : centralWitnesses.map (fun x => x.1) = (List.range 20).map (·+4) := by decide +kernel
theorem centralCases : centralWitnesses.all (fun (n,j,k) => decide (central n j k > (3/4 : Rat))) = true := by decide +kernel
theorem concaveBound (t : Rat) : (1-t)*(t+1/8) ≤ 81/256 := by
  have h : 0 ≤ (t-7/16)*(t-7/16) := by
    by_cases ht : 0 ≤ t-7/16
    · exact Rat.mul_nonneg ht ht
    · have hneg : 0 ≤ -(t-7/16) := by grind
      have := Rat.mul_nonneg hneg hneg
      grind
  grind

theorem varianceBound (u v q : Rat) (hu : 0 ≤ u) (hv : 0 ≤ v)
    (h : q*q ≤ u*v) : -v + q ≤ u/4 := by
  by_cases hz : u = 0
  · have hh : q = 0 := by
      have h' : q*q ≤ 0 := by simpa [hz] using h
      by_cases hpos : 0 < q
      · have := Rat.mul_pos hpos hpos
        grind
      · by_cases heq : q = 0
        · exact heq
        · have hneg : 0 < -q := by grind
          have := Rat.mul_pos hneg hneg
          grind
    grind
  · have hp : 0 < u := by grind
    apply Rat.le_of_mul_le_mul_left _ hp
    have hh : 0 ≤ (q-u/2)*(q-u/2) := by
      by_cases ht : 0 ≤ q-u/2
      · exact Rat.mul_nonneg ht ht
      · have hneg : 0 ≤ -(q-u/2) := by grind
        have := Rat.mul_nonneg hneg hneg
        grind
    grind

-- n>=24 entails sqrt(n-2)<=n/5 and (871/5120)*n>4.
theorem largeThreshold (n : Int) (hn : 24 ≤ n) :
    25*(n-2) ≤ n*n ∧ 20480 < 871*n := by
  have hh := Int.mul_nonneg (show 0 ≤ n-24 by omega) (show 0 ≤ n-1 by omega)
  constructor
  · grind
  · omega

#print axioms core4
#print axioms core5
#print axioms core6
#print axioms centralCases
#print axioms concaveBound
#print axioms varianceBound
#print axioms largeThreshold
end GenkinSecondGapElementary
