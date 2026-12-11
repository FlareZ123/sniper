import Std

namespace BoundedMarker105

/-- Integer micro-units for the full selected-word block: each pair cancels,
and at the odd prefix of a pair the marker is either +1 or -1. -/
def pairTerm (positive : Bool) (i : Nat) : Int :=
  if i%2=0 then (if positive then 1 else -1)
  else (if positive then -1 else 1)

def pairPrefix (positive : Bool) : Nat → Int
  | 0 => 0
  | n+1 => pairPrefix positive n + pairTerm positive n

theorem pairPrefix_exact (positive : Bool) (n : Nat) :
  pairPrefix positive n = if n%2=0 then 0 else if positive then 1 else -1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [pairPrefix,ih]
    unfold pairTerm
    cases positive <;> by_cases h : n%2=0 <;> by_cases h' : (n+1)%2=0 <;>
      simp [h,h'] <;> omega

theorem pairPrefix_even (positive : Bool) (n : Nat) : pairPrefix positive (2*n)=0 := by
  rw [pairPrefix_exact]; simp

theorem pairPrefix_bound (positive : Bool) (n : Nat) :
  -1 ≤ pairPrefix positive n ∧ pairPrefix positive n ≤ 1 := by
  rw [pairPrefix_exact]; split <;> cases positive <;> decide

/-- If the compensators are forced off, selecting the distinguished word
selects a triangular marker: m positive microterms then m negative. -/
def triangle (m n : Nat) : Int :=
  if n≤m then (n:Int) else if n≤2*m then (2*m:Int)-(n:Int) else 0

theorem triangle_peak (m : Nat) : triangle m m = m := by simp [triangle]

theorem triangle_end (m : Nat) : triangle m (2*m)=0 := by
  unfold triangle
  by_cases h : 2*m≤m
  · have hm : m=0 := by omega
    subst m; decide
  · simp [h]

theorem triangle_bounds (m n : Nat) : 0 ≤ triangle m n ∧ triangle m n ≤ m := by
  by_cases h : n≤m
  · simp only [triangle, if_pos h]
    constructor <;> omega
  · by_cases h2 : n≤2*m
    · simp only [triangle, if_neg h, if_pos h2]
      constructor <;> omega
    · simp [triangle,h,h2]

/-- Each of the two opposite-sign microfamilies has m available slots.
Arbitrary finite subsums therefore never exceed 2m micro-units. -/
theorem arbitrary_marker_bound (m p d q e : Nat)
    (hp : p≤m) (hd : d≤m) (hq : q≤m) (he : e≤m) :
    -(2*(m:Int)) ≤ (p:Int)-(d:Int)-(q:Int)+(e:Int) ∧
    (p:Int)-(d:Int)-(q:Int)+(e:Int) ≤ 2*(m:Int) := by omega

/-- The selected word, plus all dummy terms, has exactly zero full marker. -/
theorem full_marker_zero (m : Nat) : (m:Int)-(m:Int)-(m:Int)+(m:Int)=0 := by omega

/-- A nonzero rational scale converts the integer marker bound into a
bounded norm coordinate. Here h=m*s is the peak height. -/
theorem scaled_bound (m : Nat) (k : Rat) (s h : Rat)
    (hs : 0≤s) (hh : h=(m:Rat)*s)
    (hl : -(2*(m:Rat))≤k) (hu : k≤2*(m:Rat)) :
    -2*h ≤ (k:Rat)*s ∧ (k:Rat)*s ≤ 2*h := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hl hs
  have h2 := Rat.mul_le_mul_of_nonneg_right hu hs
  grind

/-- First-difference separation survives the geometrically shrinking tails. -/
theorem separation_margin (d tail dist : Rat) (hd : 0<d)
    (ht : 31*tail≤d) (h : d/2-4*tail≤dist) : d/4<dist := by grind

#print axioms pairPrefix_exact
#print axioms pairPrefix_even
#print axioms pairPrefix_bound
#print axioms triangle_peak
#print axioms triangle_end
#print axioms triangle_bounds
#print axioms arbitrary_marker_bound
#print axioms full_marker_zero
#print axioms scaled_bound
#print axioms separation_margin

end BoundedMarker105
