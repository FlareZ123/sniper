import Std
namespace Odd65Intervals25

-- Positive absolute representatives in C65. Each sum interval lies in [0,64].
def inInterval (x lo hi : Nat) : Bool := decide (lo <= x && x <= hi)
def folded (x lo hi : Nat) : Bool :=
  inInterval x lo hi || inInterval (65-x) lo hi

def positiveCount (r a : Nat) : Nat :=
  let b := 9-r
  let u := max (2*r) (b-1)
  ((List.range 32).filter fun i =>
    let x := i+1
    decide (x <= u) || folded x (a-r) (a+8) ||
      folded x (2*a) (2*a+2*b-2)).length

-- Distinct, non-touching reflected runs. Exact doubling 39 leaves two cases.
theorem reflectedShapes : ∀ (r : Fin 9) (a : Fin 33),
    r.val+2 <= a.val → a.val+9-r.val <= 32 →
    positiveCount r.val a.val = 19 →
      (r.val=2 ∧ a.val=19) ∨ (r.val=8 ∧ a.val=10) := by decide

-- The one smaller scalar shape is ruled out by the Vosper hypothesis.
theorem smallerShapes : ∀ (r : Fin 9) (a : Fin 33),
    r.val+2 <= a.val → a.val+9-r.val <= 32 →
    positiveCount r.val a.val < 19 → r.val=3 ∧ a.val=19 := by decide

theorem properThirteen : ∀ r : Fin 6,
    let a := 2*r.val+1
    let b := 9-r.val
    min 13 (2*max a b-1) + 2*min 13 (a+b-1) +
      2*min 13 (2*b-1) > 39 := by decide

-- The fixed-cardinality sum intervals [39,52], [60,75] and [82,97]
-- are after adding the central [0,3] to the 2-,3-,4-sums of [19,25].
def layer (j : Nat) (x : Nat) : Bool :=
  let l := j*19+j*(j-1)/2
  let u := l+j*(7-j)+3
  inInterval x l u || inInterval (x+65) l u

theorem threeLayers : ((List.range 65).filter fun x =>
    layer 2 x || layer 3 x || layer 4 x).length = 46 := by decide

theorem invariantRadius : ∀ r : Fin 9,
    1 <= r.val → max (2*r.val) (2*(9-r.val)-1) <= 16 := by decide

-- Inductive overlap for the odd weights 1,3,...,2n-1.
theorem oddIntervalOverlap (n : Nat) (hn : 4 <= n) :
    2*n+4 <= n*n-2 := by
  have h := Nat.mul_le_mul_right n hn
  omega

#print axioms reflectedShapes
#print axioms smallerShapes
#print axioms properThirteen
#print axioms threeLayers
#print axioms invariantRadius
#print axioms oddIntervalOverlap
end Odd65Intervals25
