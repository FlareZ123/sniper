import Std
set_option warningAsError true
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace DistinctDeficiency48

def tri (p : Nat) := p*(p+1)/2
def frontier (p : Nat) := (3*p*p-9*p)/2-2

def canonicalCost (p n : Nat) : Nat :=
  if p = 0 then 0 else
    let q := (n-tri p)/p
    let t := (n-tri p)%p
    p*q*q+q*p*(p+1)+p*(p+1)*(2*p+1)/6+t*(2*q+2*p-t+2)

def canonicalMax (p n : Nat) : Nat :=
  if p = 0 then 0 else
    let q := (n-tri p)/p
    let t := (n-tri p)%p
    q+p+(if t=0 then 0 else 1)

def tailTest (p n : Nat) : Bool :=
  (List.range (p-1)).all fun i =>
    let j := i+1
    let k := p-j
    let nn := n-k
    (List.range (nn-tri (j-1))).all fun x =>
      let a := x+1
      if j=1 && a != nn then true else
        let b := max a (canonicalMax (j-1) (nn-a)+1)
        decide (canonicalCost p n ≤ canonicalCost (j-1) (nn-a)+(a+k)*b+k*(k+1)/2)

theorem tailSix : (List.range 12).all (fun i => tailTest 6 (26+i)) = true := by decide
theorem tailSeven : (List.range 12).all (fun i => tailTest 7 (41+i)) = true := by decide

def largeSlackTest (n d : Nat) : Bool :=
  let b := canonicalMax 6 (n+d)
  decide (canonicalCost 6 n+d*b ≤ canonicalCost 6 (n+d))

theorem sixLargeSlack : (List.range 4).all (fun i => (List.range 2).all (fun j => largeSlackTest (26+i) (7+j))) = true := by decide

def balancedCost (p n : Nat) : Nat :=
  let q := n/p
  let t := n%p
  (p-t)*q*q+t*(q+1)*(q+1)

theorem fewerFiveSix : (List.range 3).all (fun i => decide (canonicalCost 6 (26+i) ≤ balancedCost 5 (26+i))) = true := by decide

-- Transfer one unit from a later partially filled label into an earlier one.
theorem greedyTransfer (a b x y : Int) (h : x < y) :
    (a+1)*x+(b-1)*y < a*x+b*y := by grind

-- The rank groups have a lower bound on their common minimum deficiency
-- equal to their total size; summing their minimum-degree costs is exact.
theorem mergeCost (a b x : Int) : a*x+b*x = (a+b)*x := by grind

-- A compression move changes distinct-label gaps by at least two,
-- giving a square-cost decrease of at least four.
theorem compressionCost (x y : Int) (h : x+3 ≤ y) :
    (x+1)*(x+1)+(y-1)*(y-1)+4 ≤ x*x+y*y := by grind

-- Weighted square cost with a positional weight difference at most four.
theorem compressionWeighted (x y u v : Int) (h : x+3 ≤ y) (hw : v-u ≤ 4) :
    (x+1)*(x+1)+(y-1)*(y-1)-u*(x+1)-v*(y-1) ≤ x*x+y*y-u*x-v*y := by grind

-- After balancing, the entire extra loss must occur outside a unique
-- minimum-loss-positive class, paying at least its minimum loss budget.
theorem singlePositive (d : Int) (hd : 1 ≤ d ∧ d ≤ 3) : 0 ≤ 3*d-d*d := by
  have h := Int.mul_nonneg (a := d) (b := 3-d) (by omega) (by omega)
  grind

-- Uniform small-p tail estimate and induction comparison in integer scaling.
theorem smallTailSix (n : Int) (hn : 38 ≤ n) : 36*28 ≤ (n-6)*(n-6) := by
  have h := Int.mul_nonneg (a := n-38) (b := n+26) (by omega) (by omega)
  grind

theorem smallTailSeven (n : Int) (hn : 53 ≤ n) : 49*42 ≤ (n-7)*(n-7) := by
  have h := Int.mul_nonneg (a := n-53) (b := n+39) (by omega) (by omega)
  grind

theorem inductionGap (p : Int) (hp : 8 ≤ p) : 576 < 49*p*p-264*p := by
  have h := Int.mul_nonneg (a := p-8) (b := 49*(p+8)-264) (by omega) (by omega)
  grind

theorem tinyPartGap (p : Int) (hp : 8 ≤ p) : 4*(p+1)*(p+2) < 11*p*p := by
  have h := Int.mul_nonneg (a := p-8) (b := 7*(p+8)-12) (by omega) (by omega)
  grind

theorem muInduction (p : Int) (hp : 8 ≤ p) : 11*p*p ≤ 18*p*p-54*p-12 := by
  have h := Int.mul_nonneg (a := p-8) (b := 7*(p+8)-54) (by omega) (by omega)
  grind

theorem muFewer (r n : Int) (hr : 7 ≤ r) (hn : 3*r*r-9*r-2 ≤ 2*n) :
    5*r*r ≤ 6*n := by
  have h := Int.mul_nonneg (a := r-7) (b := 4*(r+7)-27) (by omega) (by omega)
  grind

theorem fewerGap (r : Int) (hr : 7 ≤ r) : 144 < 7*r*r := by
  have h := Int.mul_nonneg (a := r-7) (b := 7*(r+7)) (by omega) (by omega)
  grind

#print axioms tailSix
#print axioms tailSeven
#print axioms sixLargeSlack
#print axioms fewerFiveSix
#print axioms greedyTransfer
#print axioms mergeCost
#print axioms compressionCost
#print axioms compressionWeighted
#print axioms singlePositive
#print axioms smallTailSix
#print axioms smallTailSeven
#print axioms inductionGap
#print axioms tinyPartGap
#print axioms muInduction
#print axioms muFewer
#print axioms fewerGap
end DistinctDeficiency48
