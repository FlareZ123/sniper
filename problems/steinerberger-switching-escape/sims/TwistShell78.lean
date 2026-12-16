import Std

namespace TwistShell78

/-- Ordered inclusive arc-index intervals. Consecutive shells may share one arc. -/
def ordered : Nat → Nat → List (Nat × Nat) → Prop
  | lo, hi, [] => lo ≤ hi
  | lo, hi, (a,b)::xs => lo ≤ a ∧ a ≤ b ∧ ordered b hi xs

def intersections : List (Nat × Nat) → Nat
  | [] => 0
  | (a,b)::xs => b-a+1 + intersections xs

/-- The extra intersections beyond one per shell are charged injectively to arc boundaries. -/
theorem intersection_bound (xs : List (Nat × Nat)) (lo hi : Nat)
    (h : ordered lo hi xs) : intersections xs + lo ≤ hi + xs.length := by
  induction xs generalizing lo with
  | nil => simpa [ordered, intersections] using h
  | cons p xs ih =>
    rcases p with ⟨a,b⟩
    simp only [ordered] at h
    have htail := ih b h.2.2
    simp only [intersections, List.length_cons]
    omega

theorem shell_arc_bound (xs : List (Nat × Nat)) (m : Nat) (hm : 0 < m)
    (h : ordered 0 (m-1) xs) : intersections xs ≤ m + xs.length - 1 := by
  have hh := intersection_bound xs 0 (m-1) h
  omega

/-- Lower cost of one shell, before discarding its radius factor on the error term. -/
theorem one_shell (r M d B p ell : Rat)
    (_hr0 : 0 ≤ r) (hr1 : r ≤ 1) (hB : 0 ≤ B) (hp : 0 ≤ p)
    (h : r * (M*d - B*p) ≤ ell) : M*(r*d) - B*p ≤ ell := by
  have hBp : 0 ≤ B*p := Rat.mul_nonneg hB hp
  have hrBp := Rat.mul_le_mul_of_nonneg_right hr1 hBp
  have hEq : r * (M*d - B*p) = M*(r*d) - r*(B*p) := by grind
  have h0 : M*(r*d) - B*p ≤ r * (M*d - B*p) := by
    rw [hEq]
    grind
  exact Rat.le_trans h0 h

structure Shell where
  gain : Rat
  arcs : Nat
  cost : Rat

def gainSum : List Shell → Rat
  | [] => 0
  | s::xs => s.gain + gainSum xs

def arcSum : List Shell → Nat
  | [] => 0
  | s::xs => s.arcs + arcSum xs

def costSum : List Shell → Rat
  | [] => 0
  | s::xs => s.cost + costSum xs

def localBounds (M B : Rat) : List Shell → Prop
  | [] => True
  | s::xs => M*s.gain - B*(s.arcs : Rat) ≤ s.cost ∧ localBounds M B xs

/-- Sum the independent shell inequalities without charging each shell for all m arcs. -/
theorem sum_shells (M B : Rat) (xs : List Shell) (h : localBounds M B xs) :
    M*gainSum xs - B*(arcSum xs : Rat) ≤ costSum xs := by
  induction xs with
  | nil => simp [gainSum, arcSum, costSum]; grind
  | cons s xs ih =>
    simp only [localBounds] at h
    have ht := ih h.2
    simp only [gainSum, arcSum, costSum]
    have he : ((s.arcs + arcSum xs : Nat) : Rat) = (s.arcs : Rat) + (arcSum xs : Rat) := by simp
    rw [he]
    have heq : M*(s.gain + gainSum xs) - B*((s.arcs : Rat)+(arcSum xs : Rat)) =
      (M*s.gain - B*(s.arcs : Rat)) + (M*gainSum xs - B*(arcSum xs : Rat)) := by grind
    rw [heq]
    grind

/-- Final finite inequality after a certified bound on total intersections. -/
theorem shell_bound (M B : Rat) (xs : List Shell) (N : Nat)
    (hB : 0 ≤ B) (h : localBounds M B xs) (hN : arcSum xs ≤ N) :
    M*gainSum xs - B*(N : Rat) ≤ costSum xs := by
  have hcast : (arcSum xs : Rat) ≤ (N : Rat) := Rat.natCast_le_natCast.mpr hN
  have hb := Rat.mul_le_mul_of_nonneg_left hcast hB
  have hs := sum_shells M B xs h
  grind

/-- Cauchy's exact algebraic remainder for the sheared angular waveform. -/
theorem shear_identity (h p t : Rat) :
    (1+t*t)*((h-t*p)*(h-t*p)+p*p)-h*h =
      (t*(h-t*p)-p)*(t*(h-t*p)-p) := by grind

theorem shear_square_bound (h p t : Rat) :
    h*h ≤ (1+t*t)*((h-t*p)*(h-t*p)+p*p) := by
  have hnn := Rat.mul_nonneg (a := t*(h-t*p)-p) (b := t*(h-t*p)-p)
  have hs : 0 ≤ (t*(h-t*p)-p)*(t*(h-t*p)-p) := by
    by_cases hpos : 0 ≤ t*(h-t*p)-p
    · exact hnn hpos hpos
    · have hneg : 0 ≤ -(t*(h-t*p)-p) := by grind
      have hh := Rat.mul_nonneg hneg hneg
      grind
  have he := shear_identity h p t
  grind

/-- Pairwise alternating family tags suffice for the gradient-arc budget. -/
def paired : List Bool → Prop
  | a::b::xs => a ≠ b ∧ paired xs
  | _ => True

def gradients : List Bool → Nat
  | [] => 0
  | a::xs => (if a then 1 else 0) + gradients xs

theorem gradient_budget (xs : List Bool) (h : paired xs) :
    2 * gradients xs ≤ xs.length + 1 := by
  match xs with
  | [] => simp [gradients]
  | [a] => cases a <;> simp [gradients]
  | a::b::xs =>
    have hp : a ≠ b ∧ paired xs := h
    have ht := gradient_budget xs hp.2
    cases a <;> cases b <;> simp [gradients] at * <;> omega
termination_by xs.length

/-- Net sector-index change is bounded by the number of gradient arcs.
    Each tag carries a signed integer sector displacement. -/
def sectorGood : List (Bool × Int) → Prop
  | [] => True
  | (a,z)::xs => (-(if a then 1 else 0 : Int) ≤ z ∧
      z ≤ (if a then 1 else 0 : Int)) ∧ sectorGood xs

def sectorSum : List (Bool × Int) → Int
  | [] => 0
  | (_,z)::xs => z + sectorSum xs

def gradCount : List (Bool × Int) → Nat
  | [] => 0
  | (a,_)::xs => (if a then 1 else 0) + gradCount xs

theorem sector_budget (xs : List (Bool × Int)) (h : sectorGood xs) :
    -(gradCount xs : Int) ≤ sectorSum xs ∧ sectorSum xs ≤ (gradCount xs : Int) := by
  induction xs with
  | nil => simp [gradCount, sectorSum]
  | cons p xs ih =>
    rcases p with ⟨a,z⟩
    have hp := h
    simp only [sectorGood] at hp
    have ht := ih hp.2
    cases a <;> simp [gradCount, sectorSum] at * <;> omega

/-- Dual shell inequality: an angular cancellation at radius r saves at most
    min(r,t) times its phase budget, and hence at most t times it. -/
theorem weighted_shell (r t D E ell : Rat)
    ( _hr : 0 ≤ r) (ht : 0 ≤ t) (hE : 0 ≤ E)
    (hell : 0 ≤ ell) (h : r*(D-E) ≤ ell) :
    min r t * D - t*E ≤ ell := by
  by_cases hrt : r ≤ t
  · rw [Rat.min_def, if_pos hrt]
    have he := Rat.mul_le_mul_of_nonneg_right hrt hE
    grind
  · have htr : t ≤ r := by grind
    rw [Rat.min_def, if_neg hrt]
    by_cases hDE : E ≤ D
    · have hdiff : 0 ≤ D-E := by grind
      have hm := Rat.mul_le_mul_of_nonneg_right htr hdiff
      grind
    · have hd : D ≤ E := by grind
      have hm := Rat.mul_le_mul_of_nonneg_left hd ht
      grind

#print axioms intersection_bound
#print axioms shell_arc_bound
#print axioms one_shell
#print axioms sum_shells
#print axioms shell_bound
#print axioms shear_identity
#print axioms shear_square_bound
#print axioms gradient_budget
#print axioms sector_budget
#print axioms weighted_shell

end TwistShell78
