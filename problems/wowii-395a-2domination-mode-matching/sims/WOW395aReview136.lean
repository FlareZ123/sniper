import Std

namespace WOW395aReview136

-- Core vertex order: r,b,c,u,v,x0,x1,x2,x3.
def coreNbrs : List (List Nat) :=
  [[3,4], [3,5,7], [4,6,8], [0,1], [0,2],
   [1,6,8], [2,5,7], [1,6,8], [2,5,7]]

def selected (m v : Nat) : Bool := m.testBit v

def count (m : Nat) : Nat := ((List.range 9).filter (selected m)).length

def validAt (m v : Nat) : Bool :=
  selected m v || decide (2 <= ((coreNbrs[v]!).filter (selected m)).length)

-- Root alone may be supplied by arbitrary exterior neighbours.
def rootFree (m : Nat) : Bool := (List.range 8).all fun j => validAt m (j+1)

def boundCheck : Bool := (List.range 512).all fun m =>
  !rootFree m || decide (5 <= count m)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem core_lower : boundCheck = true := by decide

theorem core_upper : rootFree 103 = true ∧ count 103 = 5 ∧ selected 103 0 = true := by decide

-- More strongly the minimum remains five when the root must supply itself.
def fullValid (m : Nat) : Bool := rootFree m && validAt m 0

theorem full_upper : fullValid 103 = true := by decide

-- Lift the per-core integer lower bound to an arbitrary number of cores.
theorem sum_lower (sizes : List Nat) (h : ∀ s ∈ sizes, 5 ≤ s) :
    5 * sizes.length ≤ sizes.sum := by
  induction sizes with
  | nil => simp
  | cons s ss ih =>
    have hs : 5 ≤ s := h s (by simp)
    have ht : ∀ x ∈ ss, 5 ≤ x := fun x hx => h x (by simp [hx])
    have hi := ih ht
    simp only [List.length_cons, List.sum_cons]
    omega

theorem family_gap (t L : Nat) (ht : 2 ≤ t) :
    L + 4*t + 1 < L + 5*t ∧ (L + 5*t) - (L + 4*t + 1) = t-1 := by omega

theorem single_gap (L : Nat) : L + 4 < L + 5 := by omega

#print axioms core_lower
#print axioms core_upper
#print axioms full_upper
#print axioms sum_lower
#print axioms family_gap
#print axioms single_gap

end WOW395aReview136
