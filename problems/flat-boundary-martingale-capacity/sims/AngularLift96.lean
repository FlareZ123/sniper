import Lean
import Std

namespace AngularLift96

-- A list of positive radial capacities; split off a prescribed radial moment
-- with at most one partially used capacity.
def allocate (s : Rat) : List Rat → List (Rat × Rat)
  | [] => []
  | c :: cs => (c, min s c) :: allocate (s - min s c) cs

def capacitySum : List Rat → Rat
  | [] => 0
  | c :: cs => c + capacitySum cs

def allocatedSum : List (Rat × Rat) → Rat
  | [] => 0
  | (_,d) :: cs => d + allocatedSum cs

def fractionalCount : List (Rat × Rat) → Nat
  | [] => 0
  | (c,d) :: cs => (if 0 < d ∧ d < c then 1 else 0) + fractionalCount cs

def directCount : List (Rat × Rat) → Nat
  | [] => 0
  | (_,d) :: cs => (if 0 < d then 1 else 0) + directCount cs

def residualCount : List (Rat × Rat) → Nat
  | [] => 0
  | (c,d) :: cs => (if d < c then 1 else 0) + residualCount cs

-- The output retains the exact list length.
theorem allocate_length (s : Rat) (cs : List Rat) : (allocate s cs).length = cs.length := by
  induction cs generalizing s with
  | nil => simp [allocate]
  | cons c cs ih => simp [allocate, ih]

theorem capacity_nonneg (cs : List Rat) (hc : ∀ c ∈ cs, 0 ≤ c) : 0 ≤ capacitySum cs := by
  induction cs with
  | nil => simp [capacitySum]
  | cons c cs ih =>
    have h0 := hc c (by simp)
    have ht : ∀ c ∈ cs, 0 ≤ c := by intro c hm; exact hc c (by simp [hm])
    have h1 := ih ht
    simp only [capacitySum]
    grind

theorem allocate_bounds (s : Rat) (cs : List Rat) (hs : 0 ≤ s)
    (hc : ∀ c ∈ cs, 0 < c) : ∀ z ∈ allocate s cs, 0 < z.1 ∧ 0 ≤ z.2 ∧ z.2 ≤ z.1 := by
  induction cs generalizing s with
  | nil => simp [allocate]
  | cons c cs ih =>
    have h0 := hc c (by simp)
    have ht : ∀ c ∈ cs, 0 < c := by intro c hm; exact hc c (by simp [hm])
    by_cases h : s ≤ c
    · have hmin : min s c = s := by simp [Rat.min_def, h]
      simp only [allocate,hmin,List.mem_cons]
      intro z hz
      rcases hz with hz | hz
      · subst z; simp; grind
      · exact ih (s-s) (by grind) ht z hz
    · have hmin : min s c = c := by simp [Rat.min_def, h]
      simp only [allocate,hmin,List.mem_cons]
      intro z hz
      rcases hz with hz | hz
      · subst z; simp; grind
      · exact ih (s-c) (by grind) ht z hz

theorem allocated_exact (s : Rat) (cs : List Rat) (hs : 0 ≤ s)
    (hc : ∀ c ∈ cs, 0 ≤ c) : allocatedSum (allocate s cs) = min s (capacitySum cs) := by
  induction cs generalizing s with
  | nil => simp [allocate, allocatedSum, capacitySum, Rat.min_def]; grind
  | cons c cs ih =>
    have h0 := hc c (by simp)
    have ht : ∀ c ∈ cs, 0 ≤ c := by intro c hm; exact hc c (by simp [hm])
    have h1 := capacity_nonneg cs ht
    by_cases h : s ≤ c
    · have hm : min s c = s := by simp [Rat.min_def,h]
      simp only [allocate,hm,allocatedSum,capacitySum]
      rw [ih (s-s) (by grind) ht]
      simp [Rat.min_def]
      grind
    · have hm : min s c = c := by simp [Rat.min_def,h]
      simp only [allocate,hm,allocatedSum,capacitySum]
      rw [ih (s-c) (by grind) ht]
      simp only [Rat.min_def]
      split <;> split <;> grind

theorem allocate_zero_fractional (cs : List Rat) (hc : ∀ c ∈ cs, 0 ≤ c) :
    fractionalCount (allocate 0 cs) = 0 := by
  induction cs with
  | nil => simp [allocate, fractionalCount]
  | cons c cs ih =>
    have h0 := hc c (by simp)
    have ht : ∀ c ∈ cs, 0 ≤ c := by intro c hm; exact hc c (by simp [hm])
    have hm : min (0 : Rat) c = 0 := by simp [Rat.min_def,h0]
    have hz : (0 : Rat)-0 = 0 := by grind
    simp [allocate,hm,fractionalCount,hz,ih ht]

theorem allocate_at_most_one_fractional (s : Rat) (cs : List Rat)
    (hs : 0 ≤ s) (hc : ∀ c ∈ cs, 0 ≤ c) : fractionalCount (allocate s cs) ≤ 1 := by
  induction cs generalizing s with
  | nil => simp [allocate, fractionalCount]
  | cons c cs ih =>
    have h0 := hc c (by simp)
    have ht : ∀ c ∈ cs, 0 ≤ c := by intro c hm; exact hc c (by simp [hm])
    by_cases h : s ≤ c
    · have hm : min s c = s := by simp [Rat.min_def,h]
      simp only [allocate,hm,fractionalCount]
      have hz : s-s = 0 := by grind
      rw [hz, allocate_zero_fractional cs ht]
      split <;> omega
    · have hm : min s c = c := by simp [Rat.min_def,h]
      have hi := ih (s-c) (by grind) ht
      simp [allocate,hm,fractionalCount,hi]

-- Fully assigned and unassigned rows cost one support each; only a
-- fractional row is counted twice.
theorem support_count (xs : List (Rat × Rat))
    (hb : ∀ z ∈ xs, 0 < z.1 ∧ 0 ≤ z.2 ∧ z.2 ≤ z.1) :
    directCount xs + residualCount xs = xs.length + fractionalCount xs := by
  induction xs with
  | nil => simp [directCount,residualCount,fractionalCount]
  | cons z zs ih =>
    obtain ⟨c,d⟩ := z
    have h0 := hb (c,d) (by simp)
    have ht : ∀ z ∈ zs, 0 < z.1 ∧ 0 ≤ z.2 ∧ z.2 ≤ z.1 := by
      intro z hm; exact hb z (by simp [hm])
    have hh := ih ht
    simp only [directCount,residualCount,fractionalCount,List.length_cons]
    by_cases h1 : 0 < d <;> by_cases h2 : d < c <;> simp [h1,h2] <;> grind

theorem greedy_support_bound (s : Rat) (cs : List Rat) (hs : 0 ≤ s)
    (hc : ∀ c ∈ cs, 0 < c) :
    directCount (allocate s cs) + residualCount (allocate s cs) ≤ cs.length + 1 := by
  have hn : ∀ c ∈ cs, 0 ≤ c := by intro c hm; have := hc c hm; grind
  rw [support_count _ (allocate_bounds s cs hs hc), allocate_length]
  have hf := allocate_at_most_one_fractional s cs hs hn
  omega

-- The transportation cycle decomposition uses a two-branch convex mixture
-- preserving every matrix entry in expectation. Cross multiplication avoids
-- dividing by a parameter before its positivity is established.
theorem cycle_mix_identity (x a b d : Rat) :
    b*(x+a*d)+a*(x-b*d) = (a+b)*x := by grind

theorem cycle_mix (x a b d : Rat) (h : a+b ≠ 0) :
    (b*(x+a*d)+a*(x-b*d))/(a+b) = x := by
  rw [cycle_mix_identity]
  rw [Rat.mul_comm (a+b) x]
  exact Rat.mul_div_cancel h

-- A cycle has signed incidence sum zero in each row and column; such
-- incidence shifts preserve row/column sums for arbitrary list length.
def pairFirstSum : List (Rat × Rat) → Rat
  | [] => 0
  | (x,_) :: xs => x + pairFirstSum xs

def pairSecondSum : List (Rat × Rat) → Rat
  | [] => 0
  | (_,d) :: xs => d + pairSecondSum xs

def shiftedSum (t : Rat) : List (Rat × Rat) → Rat
  | [] => 0
  | (x,d) :: xs => x + t*d + shiftedSum t xs

theorem shifted_sum (t : Rat) (xs : List (Rat × Rat)) :
    shiftedSum t xs = pairFirstSum xs + t*pairSecondSum xs := by
  induction xs with
  | nil => simp [shiftedSum,pairFirstSum,pairSecondSum]; grind
  | cons z zs ih => obtain ⟨x,d⟩ := z; simp only [shiftedSum,pairFirstSum,pairSecondSum,ih]; grind

theorem zero_incidence_preserves_mass (t : Rat) (xs : List (Rat × Rat))
    (h : pairSecondSum xs = 0) : shiftedSum t xs = pairFirstSum xs := by
  simp [shifted_sum,h]; grind

-- Removing the radial weighting of a positive-radius row preserves its mass
-- and reweighting its contribution recovers the original column moment.
theorem unweight_reweight (a r : Rat) (hr : r ≠ 0) : (a/r)*r = a :=
  Rat.div_mul_cancel hr

theorem row_scaling (r w x : Rat) (hr : r ≠ 0) : r*(w-x)/r+x = w := by
  rw [Rat.mul_comm r (w-x), Rat.mul_div_cancel hr]
  grind

theorem total_radial_moment (s v e : Rat) : s*e+v*0 = s*e := by grind

-- If K is the scalar atom count, J the angular configuration support, at
-- most one fractional row and a forest residual matrix imply K+J atoms.
theorem angular_atom_bound (k i z d r j e : Nat)
    (hk : k = i+z) (hgreedy : d+r ≤ i+1)
    (hforest : e+1 ≤ r+j) : d+e+z ≤ k+j := by omega

theorem three_point_bound (m k j N : Nat) (hk : k ≤ 3) (hj : j ≤ m+1)
    (hn : N ≤ k+j) : N ≤ m+4 := by omega

#print axioms allocate_length
#print axioms capacity_nonneg
#print axioms allocate_bounds
#print axioms allocated_exact
#print axioms allocate_zero_fractional
#print axioms allocate_at_most_one_fractional
#print axioms support_count
#print axioms greedy_support_bound
#print axioms cycle_mix_identity
#print axioms cycle_mix
#print axioms shifted_sum
#print axioms zero_incidence_preserves_mass
#print axioms unweight_reweight
#print axioms row_scaling
#print axioms total_radial_moment
#print axioms angular_atom_bound
#print axioms three_point_bound

end AngularLift96
