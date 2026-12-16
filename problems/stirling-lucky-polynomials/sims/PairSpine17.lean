import Std

namespace PairSpine17

-- A mixed spine choice consumes a pair of exterior deletions, except
-- possibly the last mixed opening. A final separate branch forces that
-- opening to have closed as well. The excursion length is even.
theorem pairedBranchBudget (l k : Nat) (hl : l % 2 = 0)
    (extra : Bool) (h : 2*k + (if extra then 1 else 0) <= l) :
    k + (if extra then 1 else 0) <= l/2 := by
  cases extra <;> simp_all <;> omega

theorem pairedLabelBudget (l k b : Nat) (hl : l % 2 = 0)
    (extra : Bool) (h : 2*k + (if extra then 1 else 0) <= l)
    (hb : l <= 2*(b+1)) :
    k + (if extra then 1 else 0) <= b+1 := by
  have h' := pairedBranchBudget l k hl extra h
  omega

def fac : Nat -> Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

theorem factorialCharge (b k : Nat) (h : k <= b+1) :
    k * fac b <= fac (b+1) := by
  change k * fac b <= (b+1)*fac b
  exact Nat.mul_le_mul_right (fac b) h

-- Literal reverse-parking witness, with a sufficient appended zero tail.
-- The carry at index i is the fold through c[0..i].
def carry (c : List Nat) (i : Nat) : Nat :=
  ((c ++ List.replicate (i+1) 0).take (i+1)).foldl
    (fun q v => q+v-1) 0

def eligible (c : List Nat) (j : Nat) : Bool :=
  j < c.length && (c[j]! == 1 || c[j]! == 2) &&
    ((List.range c.length).all (fun k => k <= j || c[k]! != 1))

def step (c : List Nat) (j : Nat) : Option (Nat × List Nat) := do
  if !eligible c j then none else
    let b ← (List.range (c.length + c.sum + 1)).find? (fun i => j <= i && carry c i == 0)
    some (b-j, c.set j (c[j]!-1))

def run (c : List Nat) : List Nat -> Option (List Nat)
  | [] => if c.all (· == 0) then some [] else none
  | j::js => do
    let (d, c') ← step c j
    let ds ← run c' js
    some (d::ds)

def internalLabels (n : Nat) (js ds : List Nat) : List Nat :=
  ((js.zip ds).filter (fun (j,d) => j+d < n)).map Prod.fst

def c : List Nat := [2,2,0,0,2,2]
def w : List Nat := [2,1,2,1,1,0,1,0]
def p : List Nat := [1,1,5,5,0,0,4,4]
def q : List Nat := [5,5,1,1,0,0,4,4]

theorem literalInternalCollision :
    run c p = some w ∧ run c q = some w ∧ p ≠ q ∧
      internalLabels c.length p w = internalLabels c.length q w := by decide

#print axioms pairedBranchBudget
#print axioms pairedLabelBudget
#print axioms factorialCharge
#print axioms literalInternalCollision
end PairSpine17
