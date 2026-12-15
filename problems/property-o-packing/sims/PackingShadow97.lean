import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace Packing97.Shadow

-- Integer interleaving formula for two increasing five-chains.  A subset
-- of labels below n is kept in common; all omitted ranks are duplicated.
def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def choose (n k : Nat) : Nat := fac n / (fac k * fac (n-k))

def kept (n mask v : Nat) : Bool := v < n && mask.testBit v

def chainGaps (p : Nat → Bool) : List Nat → Nat → List Nat
  | [], r => [r]
  | v::vs, r => if p v then r :: chainGaps p vs 0 else chainGaps p vs (r+1)

def interleave (n mask : Nat) (w v : List Nat) : Nat :=
  let p := kept n mask
  let a := w.filter p
  let b := v.filter p
  if a != b then 0 else
    (fac 10 / fac (10-a.length)) *
      ((List.zipWith (fun x y => choose (x+y) x) (chainGaps p w 0)
        (chainGaps p v 0)).foldl (·*·) 1)

-- Multiplication by 10! clears every conditional-square denominator.
def gram (n : Nat) (w v : List Nat) : Int :=
  ((List.range (2^n)).map fun mask =>
    let t := (w.filter (kept n mask)).length
    let a : Int := interleave n mask w v
    if (n-t)%2=0 then a else -a).sum

-- Exact top five-variable energy and the five possible four-variable
-- diagonal energies.  These are arithmetic instances, not the analytic
-- conditional expectation theorem or the exhaustive group minimum proof.
theorem top5 : gram 5 [0,1,2,3,4] [0,1,2,3,4] = 4108 := by decide

theorem diag0 : gram 4 [4,0,1,2,3] [4,0,1,2,3] = 2352 := by decide
theorem diag1 : gram 4 [0,4,1,2,3] [0,4,1,2,3] = 1692 := by decide
theorem diag2 : gram 4 [0,1,4,2,3] [0,1,4,2,3] = 2012 := by decide
theorem diag3 : gram 4 [0,1,2,4,3] [0,1,2,4,3] = 1692 := by decide
theorem diag4 : gram 4 [0,1,2,3,4] [0,1,2,3,4] = 2352 := by decide

theorem scale : fac 10 = 3628800 := by decide

def sizes : List (Int × Int) → Int
  | [] => 0
  | p::ps => p.1 + sizes ps

def energies : List (Int × Int) → Int
  | [] => 0
  | p::ps => p.2 + energies ps

-- Aggregation of the exact local inequality over all four-shadows.
theorem sum_bounds (xs : List (Int × Int))
    (h : ∀ p, p ∈ xs → 423*(9-p.1) ≤ 2*p.2) :
    423*(9*(xs.length : Int)-sizes xs) ≤ 2*energies xs := by
  induction xs with
  | nil => decide
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [sizes, energies, List.length_cons]
    omega

-- Conditional on the exact local group certificate, the 4/3 shadow
-- ratio, and Bessel's inequality (scaled by 10!), the new upper bound.
theorem scalar_bound (m s : Int) (hm : 0 < m) (hs : 4*m ≤ 3*s)
    (h : 423*(9*s-5*m) ≤ 2*(26132*m-252*(m*m))) : m ≤ 97 := by
  by_cases hb : m ≤ 97
  · exact hb
  have hm98 : 98 ≤ m := by omega
  have hsq := Int.mul_le_mul_of_nonneg_right hm98 (Int.le_of_lt hm)
  omega

theorem five_bound_of_counts (m : Int) (xs : List (Int × Int))
    (hm : 0 < m) (hs : 4*m ≤ 3*(xs.length : Int)) (hi : sizes xs = 5*m)
    (hloc : ∀ p, p ∈ xs → 423*(9-p.1) ≤ 2*p.2)
    (hv : energies xs ≤ 26132*m-252*(m*m)) : m ≤ 97 := by
  apply scalar_bound m (xs.length : Int) hm hs
  have h := sum_bounds xs hloc
  rw [hi] at h
  omega

end Packing97.Shadow

#print axioms Packing97.Shadow.top5
#print axioms Packing97.Shadow.diag1
#print axioms Packing97.Shadow.sum_bounds
#print axioms Packing97.Shadow.scalar_bound
#print axioms Packing97.Shadow.five_bound_of_counts
