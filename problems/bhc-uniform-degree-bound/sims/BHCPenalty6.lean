import Std

/- Algebraic core of a uniform penalized-Hessian criterion for BHC-style
   polynomial certificates, including dependent active gradients.
   No topology, real analysis or Positivstellensatz is formalized here. -/
namespace BHCPenalty6
open Lean.Grind Std
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Ordered-field natural coefficient used in the arbitrary-power estimates.
def cnt : Nat → R
  | 0 => 0
  | k+1 => cnt k + 1

theorem cnt_nonneg (n : Nat) : 0 ≤ (cnt (R := R) n) := by
  induction n with
  | zero => simp [cnt]
  | succ n ih => simp only [cnt]; grind

theorem cnt_add (m n : Nat) : (cnt (R := R) (m+n)) = cnt m + cnt n := by
  induction n with
  | zero => simp [cnt]; grind
  | succ n ih =>
    rw [show m + (n+1) = (m+n)+1 by omega]
    simp only [cnt,ih]
    grind

-- Use a recursive power so the proof is independent of library coercions.
def pw (q : R) : Nat → R
  | 0 => 1
  | k+1 => q * pw q k

theorem pw_nonneg (q : R) (hq : 0 ≤ q) (n : Nat) : 0 ≤ pw q n := by
  induction n with
  | zero => simp [pw]; grind
  | succ n ih => simp only [pw]; exact OrderedRing.mul_nonneg hq ih

theorem pw_le_one (q : R) (hq : 0 ≤ q) (hq1 : q ≤ 1) (n : Nat) : pw q n ≤ 1 := by
  induction n with
  | zero => simp [pw]
  | succ n ih =>
    have hp := pw_nonneg q hq n
    simp only [pw]
    have h := OrderedRing.mul_nonneg (show 0 ≤ 1-q by grind) hp
    grind

theorem pw_antitone_step (q : R) (hq : 0 ≤ q) (hq1 : q ≤ 1) (n : Nat) : pw q (n+1) ≤ pw q n := by
  have h := OrderedRing.mul_nonneg (show 0 ≤ 1-q by grind) (pw_nonneg q hq n)
  simp only [pw]; grind

theorem pw_antitone (q : R) (hq : 0 ≤ q) (hq1 : q ≤ 1) (m n : Nat) (hmn : m ≤ n) : pw q n ≤ pw q m := by
  induction n with
  | zero =>
    have hm : m=0 := by omega
    subst m
    grind
  | succ n ih =>
    by_cases h : m=n+1
    · subst m; grind
    · have hmn' : m≤n := by omega
      have hstep := pw_antitone_step q hq hq1 n
      have hprev := ih hmn'
      grind

-- Geometric telescoping without a calculus maximum: for every power,
-- (n+1)t(1-t)^n ≤ 1-(1-t)^(n+1) ≤ 1.
theorem damping_telescopes (t : R) (ht : 0 ≤ t) (ht1 : t ≤ 1) (n : Nat) :
    (cnt (R := R) n+1)*t*pw (1-t) n ≤ 1-pw (1-t) (n+1) := by
  induction n with
  | zero => simp [cnt,pw]; grind
  | succ n ih =>
    have hq : 0 ≤ 1-t := by grind
    have hp := pw_le_one (1-t) hq (by grind) (n+1)
    have hmul := OrderedRing.mul_nonneg hq (show 0 ≤ (1-pw (1-t) (n+1)) - (cnt (R := R) n+1)*t*pw (1-t) n by grind)
    have hmul2 := OrderedRing.mul_nonneg ht (show 0 ≤ 1-pw (1-t) (n+1) by grind)
    simp only [cnt,pw] at *
    grind

theorem damping_bound (t : R) (ht : 0 ≤ t) (ht1 : t ≤ 1) (n : Nat) :
    (cnt (R := R) n+1)*t*pw (1-t) n ≤ 1 := by
  have h := damping_telescopes t ht ht1 n
  have hp := pw_nonneg (1-t) (by grind) (n+1)
  grind

theorem damping_decreases (t : R) (ht : 0 ≤ t) (ht1 : t ≤ 1) (m n : Nat) (hmn : m ≤ n) :
    t*pw (1-t) n ≤ t*pw (1-t) m := by
  have h := pw_antitone (1-t) (by grind) (by grind) m n hmn
  have hm := OrderedRing.mul_nonneg ht (show 0 ≤ pw (1-t) m - pw (1-t) n by grind)
  grind

-- Weighted normal penalty. The pairs are (nonnegative weight, directional
-- constraint derivative), with no independence assumption on gradients.
def penalty : List (R × R) → R
  | [] => 0
  | (w,a)::xs => w*a*a + penalty xs

theorem penalty_nonneg (xs : List (R × R)) (h : ∀ p ∈ xs, 0 ≤ p.1) : 0 ≤ penalty xs := by
  induction xs with
  | nil => simp [penalty]
  | cons p xs ih =>
    rcases p with ⟨w,a⟩
    have hw := h (w,a) (by simp)
    have hx : ∀ p ∈ xs, 0 ≤ p.1 := by intro p hp; exact h p (by simp [hp])
    have ha : 0 ≤ a*a := by have hs : 0 ≤ a^2 := OrderedRing.sq_nonneg; grind
    have hwa := OrderedRing.mul_nonneg hw ha
    simp only [penalty]
    have hh := ih hx
    grind

theorem penalty_zero_iff (xs : List (R × R)) (h : ∀ p ∈ xs, 0 ≤ p.1) :
    penalty xs=0 ↔ ∀ p ∈ xs, 0 < p.1 → p.2=0 := by
  induction xs with
  | nil => simp [penalty]
  | cons p xs ih =>
    rcases p with ⟨w,a⟩
    have hw := h (w,a) (by simp)
    have hx : ∀ p ∈ xs, 0 ≤ p.1 := by intro p hp; exact h p (by simp [hp])
    have ha : 0 ≤ a*a := by have hs : 0 ≤ a^2 := OrderedRing.sq_nonneg; grind
    have hwa := OrderedRing.mul_nonneg hw ha
    have htail := penalty_nonneg xs hx
    constructor
    · intro hz p hp hpw
      have ht : penalty xs=0 := by simp only [penalty] at hz; grind
      have hwa0 : w*a*a=0 := by simp only [penalty] at hz; grind
      simp only [List.mem_cons] at hp
      rcases hp with heq | hp
      · subst p; simp at hpw ⊢; grind
      · exact (ih hx).mp ht p hp hpw
    · intro hz
      have hz' : ∀ p ∈ xs, 0 < p.1 → p.2=0 := by intro p hp; exact hz p (by simp [hp])
      have ht := (ih hx).mpr hz'
      by_cases hw0 : w=0
      · simp only [penalty, hw0, ht]; grind
      · have hwpos : 0 < w := by grind
        have ha0 : a = 0 := hz (w,a) (by simp) hwpos
        simp only [penalty, ha0, ht]; grind

theorem penalty_increase (h k l : R) (xs : List (R × R))
    (hw : ∀ p ∈ xs, 0 ≤ p.1) (hkl : k ≤ l) :
    h+k*penalty xs ≤ h+l*penalty xs := by
  have hp := penalty_nonneg xs hw
  have hm := OrderedRing.mul_nonneg (show 0 ≤ l-k by grind) hp
  grind

-- Taylor remainder bridge. Here `r` is a Euclidean distance, `H` is the
-- uniform positive penalized directional Hessian constant, `T` bounds the
-- third-derivative remainder (absorbing 1/6), and `f` majorizes the residual.
-- The actual Taylor estimate and generator nonnegativity are analytic inputs.
theorem local_growth (f residual H T r : R)
    (hr : 0 ≤ r) (hH : 0 < H) (hT : 0 ≤ T)
    (hsmall : 4*T*r ≤ H)
    (hTaylor : H*r*r/2 - T*r*r*r ≤ residual)
    (hmajor : residual ≤ f) : H*r*r/4 ≤ f := by
  have hr2 := OrderedRing.mul_nonneg hr hr
  have hmul := OrderedRing.mul_nonneg (show 0 ≤ H-4*T*r by grind) hr2
  grind

theorem distinct_zero_excluded (f residual H T r : R)
    (hr : 0 < r) (hH : 0 < H) (hT : 0 ≤ T)
    (hsmall : 4*T*r ≤ H)
    (hTaylor : H*r*r/2 - T*r*r*r ≤ residual)
    (hmajor : residual ≤ f) : 0 < f := by
  have hg := local_growth f residual H T r (by grind) hH hT hsmall hTaylor hmajor
  have hp := OrderedRing.mul_pos (OrderedRing.mul_pos hH hr) hr
  grind

#print axioms cnt_nonneg
#print axioms cnt_add
#print axioms pw_nonneg
#print axioms pw_le_one
#print axioms pw_antitone_step
#print axioms pw_antitone
#print axioms damping_telescopes
#print axioms damping_bound
#print axioms damping_decreases
#print axioms penalty_nonneg
#print axioms penalty_zero_iff
#print axioms penalty_increase
#print axioms local_growth
#print axioms distinct_zero_excluded
end BHCPenalty6
