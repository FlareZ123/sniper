import Lean

namespace DefectTwoPair32

abbrev Triple := List Nat
abbrev Family := List Triple

def base : Family := [[0,2,3],[1,3,5],[2,4,5],[1,2,6],[3,4,6]]

def swap01 (x : Nat) : Nat := if x == 0 then 1 else if x == 1 then 0 else x
def swap23 (x : Nat) : Nat := if x == 2 then 3 else if x == 3 then 2 else x

def swapRows : Nat → Nat
  | 0 => 2 | 1 => 3 | 2 => 0 | 3 => 1
  | 4 => 5 | 5 => 4 | 6 => 7 | 7 => 6 | n => n

def reverseNames : Nat → Nat
  | 0 => 2 | 1 => 3 | 2 => 0 | 3 => 1
  | 4 => 6 | 5 => 7 | 6 => 4 | 7 => 5 | n => n

def rename (p : Nat → Nat) (F : Family) : Family := F.map (List.map p)

def locks : List Family :=
  let fs := [base, rename swap01 base, rename swap23 base,
    rename (swap23 ∘ swap01) base]
  fs ++ fs.map (rename swapRows)

def overlap (a b : Triple) : Nat := (a.filter fun x => b.contains x).length

def conflict (F G : Family) : Bool :=
  F.any fun a => G.any fun b => overlap a b == 2

/-- The 8 forward locks and 8 reversed locks are incompatible. Since the
triples consist of three distinct labels, overlap two means distinct
forbidden triples sharing a pair. Ordinary kernel reduction, not native. -/
theorem reverse_lock_table :
    locks.length = 8 ∧
    locks.all (fun F => locks.all fun G => conflict F (rename reverseNames G)) = true := by decide

/-- The needed rank-incidence bounds hold at the integer midpoint. -/
theorem midpoint_capacity (a b m cap : Nat)
    (ha : a ≤ cap) (hb : b ≤ cap) (hm : 2*m = a+b) : m ≤ cap := by omega

/-- Full indexed disjointness implies 2m_e≤k. The two retained occurrences
of u inside the marked pair preclude an exceptional first outside transfer. -/
theorem first_exception_impossible (k t mu mc ou oc : Nat)
    (hkt : k = t+2) (hu : 2*mu ≤ k) (hc : 2*mc ≤ k)
    (hou : ou+2 ≤ mu) (hoc : oc ≤ mc) (hexc : t+1 ≤ ou+oc) : False := by omega

/-- Normal preparation on both outside unit transfers. -/
theorem normal_budget (t prep residual : Nat) (ht : 1 ≤ t)
    (hp : prep ≤ 6) (hr : residual ≤ 3*(t-1)) :
    prep+residual ≤ 3*(t+2-1) := by omega

/-- A second exceptional transfer costs an extra swap, but four forced
indexed agreements in the balanced outside pair pay for it. -/
theorem exceptional_budget (t prep residual : Nat)
    (hp : prep ≤ 7) (hr : residual+4 ≤ 3*t) :
    prep+residual ≤ 3*(t+2-1) := by omega

/-- Correct one or two rows, then apply the hereditary smaller-length bound. -/
theorem delete_budget (k fixed prep residual : Nat) (hk : fixed < k)
    (hp : prep ≤ 3*fixed) (hr : residual ≤ 3*(k-fixed-1)) :
    prep+residual ≤ 3*(k-1) := by omega

#print axioms reverse_lock_table
#print axioms midpoint_capacity
#print axioms first_exception_impossible
#print axioms normal_budget
#print axioms exceptional_budget
#print axioms delete_budget

end DefectTwoPair32
