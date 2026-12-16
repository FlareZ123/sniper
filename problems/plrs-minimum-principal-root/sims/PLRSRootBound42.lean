import Lean

/-! Arithmetic certificates for the weighted Brown-gap proof of Conjecture 4.9.
    No unproved axioms or native_decide. The analytic coefficient expansion,
    log-concavity argument, and finite recursive checker are in the manuscript. -/
namespace PLRSRootBound42

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => choose n k + choose n (k + 1)

def G (k r : Nat) : Int :=
  2 * (choose (r+k+1) (k+2) : Int) - (choose (r+k+2) (k+2) : Int)

-- The exact negative child values at depths 2 through 9.
def M (k : Nat) : Nat :=
  ((List.range (k+2)).map (fun r => (-G k r).toNat)).foldl max 0

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

-- Use a fast, multiplicative binomial evaluator on the constants instead of
-- the exponential recursion above. It is defined by the exact factorial ratio.
def chooseFast (n k : Nat) : Nat := fact n / (fact k * fact (n-k))
def Gfast (k r : Nat) : Int :=
  2 * (chooseFast (r+k+1) (k+2) : Int) - (chooseFast (r+k+2) (k+2) : Int)
def Mfast (k : Nat) : Nat :=
  ((List.range (k+2)).map (fun r => (-Gfast k r).toNat)).foldl max 0

-- For the negative arguments, the Pascal definition and factorial computation agree.
-- At r=0 the first binomial's upper argument is one smaller than its lower argument;
-- the factorial ratio with truncated subtraction is still 0 (n!/(n+1)!=0).
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem negative_children_exact :
  (List.range 8).map (fun j => Mfast (j+2)) =
  [5,14,42,132,429,1430,4862,16796] := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem child_parent_constants :
  ((List.range 8).all fun j =>
    let k := j+2
    decide (2 * (Mfast k : Int) ≤ Gfast (k-1) 52 ∧
      Mfast k * fact (k+1) ≤ (256-k-1) * 256^(k-2))) = true := by decide

theorem root_negative_values : [Gfast 1 0,Gfast 1 1,Gfast 1 2,Gfast 1 3] = [-1,-2,-2,0] := by decide

-- Exact polynomial expansion for the endpoint comparison at n=L-1,
-- after clearing L^2 from (L-1)(L-2)(1+3/L)^2.
theorem endpoint_expansion (l : Int) :
    (l-1)*(l-2)*(l+3)^2 - (l*l+l+6)*l*l =
      2*l^3-13*l^2-15*l+18 := by grind

-- Clear denominators at n=L.
theorem endpoint_last_expansion (l : Int) :
    (l*l-l+2)*(l+3)-(l*l+l+6)*l = l*l-7*l+6 := by grind

-- The sum of the three budget bounds is not needed: each one is safe alone.
-- First, a list-level unweighted inequality (valid for arbitrary natural counts).
theorem count_loss_bound (xs : List (Nat × Nat)) (u : Nat)
    (h : ∀ p ∈ xs, p.2 ≤ u) :
    (xs.map (fun p => p.1*p.2)).sum ≤ u*(xs.map Prod.fst).sum := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    have hm := Nat.mul_le_mul_left p.1 hp
    simp only [List.map_cons, List.sum_cons]
    rw [Nat.mul_add]
    rw [Nat.mul_comm u p.1]
    omega

-- The weighted loss inequality is exact after cross multiplication.  Each list
-- element is (multiplicity, cost, negative magnitude).
theorem cross_weighted_loss (xs : List (Nat × Nat × Nat)) (C U : Nat)
    (h : ∀ p ∈ xs, C*p.2.2 ≤ U*p.2.1) :
    C*(xs.map (fun p => p.1*p.2.2)).sum ≤
      U*(xs.map (fun p => p.1*p.2.1)).sum := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    have hm := Nat.mul_le_mul_left p.1 hp
    simp only [List.map_cons, List.sum_cons]
    rw [Nat.mul_add,Nat.mul_add]
    have he1 : C*(p.1*p.2.2) = p.1*(C*p.2.2) := by grind
    have he2 : U*(p.1*p.2.1) = p.1*(U*p.2.1) := by grind
    rw [he1,he2]
    omega

-- The third bound follows by summing the independent coordinate caps.
theorem coordinate_loss_bound (xs : List (Nat × Nat × Nat))
    (h : ∀ p ∈ xs, p.1 ≤ p.2.1) :
    (xs.map (fun p => p.1*p.2.2)).sum ≤
      (xs.map (fun p => p.2.1*p.2.2)).sum := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    have hm := Nat.mul_le_mul_right p.2.2 hp
    simp only [List.map_cons, List.sum_cons]
    omega

#print axioms negative_children_exact
#print axioms child_parent_constants
#print axioms root_negative_values
#print axioms endpoint_expansion
#print axioms endpoint_last_expansion
#print axioms count_loss_bound
#print axioms cross_weighted_loss
#print axioms coordinate_loss_bound
end PLRSRootBound42
