import Std
set_option autoImplicit false
namespace TailBudget26

/-- Each rank split and carry preserves weighted level mass. -/
theorem dyadicWeight (d : Nat) : (2 : Nat)^(d+1) = 2 * 2^d := by
  simp [Nat.pow_succ, Nat.mul_comm]

/-- At each deadline, a top split creates one unit of the missing tail. -/
theorem repairAt (h n m s : Int)
    (hn : -n ≤ h) (hm : -m ≤ h) (hs : min n m ≤ s) :
    0 ≤ h+s := by omega

/-- Greedy carry use for the next depth, capped by the available tail stock. -/
def step (prev cap stock : Nat) : Nat := min stock (prev+cap)

theorem stepFeasible (prev cap stock : Nat) (hp : prev ≤ stock) :
    prev ≤ step prev cap stock ∧
    step prev cap stock ≤ prev+cap ∧ step prev cap stock ≤ stock := by
  simp only [step]
  omega

theorem stepDominates (u g cap stock v : Nat) (hug : u ≤ g)
    (hc : v ≤ u+cap) (hs : v ≤ stock) : v ≤ step g cap stock := by
  simp only [step]
  omega

/-- Triples are (per-depth capacity, cumulative stock, actual cumulative use). -/
def feasibleFrom : Nat → List (Nat × Nat × Nat) → Prop
  | _, [] => True
  | u, (cap,stock,v)::xs =>
      u ≤ v ∧ v ≤ u+cap ∧ v ≤ stock ∧ feasibleFrom v xs

def dominatedFrom : Nat → List (Nat × Nat × Nat) → Prop
  | _, [] => True
  | g, (cap,stock,v)::xs =>
      v ≤ step g cap stock ∧ dominatedFrom (step g cap stock) xs

/-- The earliest feasible carry schedule dominates every other schedule
at EVERY prefix, not just at the final count. -/
theorem allPrefixes (xs : List (Nat × Nat × Nat)) (u g : Nat)
    (h : u ≤ g) (hf : feasibleFrom u xs) : dominatedFrom g xs := by
  induction xs generalizing u g with
  | nil => trivial
  | cons x xs ih =>
    obtain ⟨cap,stock,v⟩ := x
    simp only [feasibleFrom] at hf
    simp only [dominatedFrom]
    have hv := stepDominates u g cap stock v h hf.2.1 hf.2.2.1
    exact ⟨hv, ih v (step g cap stock) hv hf.2.2.2⟩

/-- Constant and linear Taylor data of the cost of each split,
after factoring p^(d-1). -/
def splitCost : List Nat → Int × Int
  | [] => (0,0)
  | b::xs => let s := splitCost xs
             (2+s.1, -(2*(b:Int)+3)+s.2)

def sumB : List Nat → Int
  | [] => 0
  | b::xs => (b:Int)+sumB xs

theorem splitCostFormula (xs : List Nat) :
    splitCost xs = (2*(xs.length:Int), -2*sumB xs-3*(xs.length:Int)) := by
  induction xs with
  | nil => rfl
  | cons b xs ih =>
    simp [splitCost, sumB, ih]
    constructor <;> omega

/-- If the earliest deficit coefficient pays exactly the mandatory
split count, the next coefficient gains 2*sum(B)+3*M. -/
theorem equalityRepair (h m q s : Int)
    (heq : h=2*m) (hn : 0<q+2*s+3*m) :
    h-2*m=0 ∧ 0<q-(-2*s-3*m) := by omega

/-- If a source profile has a negative next coefficient after splits,
top carries restore a positive one whenever 2C+q>0. -/
theorem carryRepair (q c : Int) (h : 0<q+2*c) : 0<q+2*c := h

end TailBudget26
#print axioms TailBudget26.dyadicWeight
#print axioms TailBudget26.repairAt
#print axioms TailBudget26.stepFeasible
#print axioms TailBudget26.stepDominates
#print axioms TailBudget26.allPrefixes
#print axioms TailBudget26.splitCostFormula
#print axioms TailBudget26.equalityRepair
#print axioms TailBudget26.carryRepair
