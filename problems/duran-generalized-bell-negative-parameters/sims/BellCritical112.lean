import Std

namespace BellCritical112

structure Term where
  root : Rat
  inverse : Rat
  weight : Nat
  deriving Repr

def good (x : Rat) (t : Term) : Prop :=
  (x-t.root)*t.inverse=1

def closer (x : Rat) (t : Term) : Prop :=
  (0 < t.root ∧ t.root < x) ∨ (x < t.root ∧ t.root < 0)

instance (x : Rat) (t : Term) : Decidable (closer x t) := by
  unfold closer
  infer_instance

def value (x : Rat) : List Term → Rat
  | [] => 0
  | t :: ts => (t.weight : Rat)*x*t.inverse + value x ts

def correction : List Term → Rat
  | [] => 0
  | t :: ts => (t.weight : Rat)*t.root*t.inverse^2 + correction ts

def energy (x : Rat) : List Term → Rat
  | [] => 0
  | t :: ts => (t.weight : Rat)*(x*t.inverse)^2 + energy x ts

def depth (x : Rat) : List Term → Rat
  | [] => 0
  | t :: ts => (if closer x t then (t.weight : Rat) else 0) + depth x ts

def allGood (x : Rat) : List Term → Prop
  | [] => True
  | t :: ts => good x t ∧ allGood x ts

def g (x : Rat) (ts : List Term) : Rat := x + value x ts

def slope (ts : List Term) : Rat := 1 - correction ts

theorem one_energy (x r z w : Rat) (h : (x-r)*z=1) :
    w*x*z + x*w*r*z^2 = w*(x*z)^2 := by
  have h' := congrArg (fun y : Rat => w*x*z*y) h
  grind

theorem sum_energy (x : Rat) (ts : List Term) (h : allGood x ts) :
    value x ts + x*correction ts = energy x ts := by
  induction ts with
  | nil => simp [value, correction, energy] <;> grind
  | cons t ts ih =>
    simp only [allGood] at h
    simp only [value, correction, energy]
    have he := one_energy x t.root t.inverse (t.weight : Rat) h.1
    have hi := ih h.2
    grind

theorem critical_energy (x : Rat) (ts : List Term) (h : allGood x ts) :
    g x ts - x*slope ts = energy x ts := by
  unfold g slope
  have he := sum_energy x ts h
  grind

theorem closer_ratio (x r z : Rat) (h : (x-r)*z=1)
    (hc : (0<r ∧ r<x) ∨ (x<r ∧ r<0)) : 1 < x*z := by
  rcases hc with hp | hn
  · have hz : 0 < z := by
      by_cases hz : 0 < z
      · exact hz
      · have hm := Rat.mul_nonneg (show 0 <= x-r by grind) (show 0 <= -z by grind)
        grind
    have hpos := Rat.mul_pos hp.1 hz
    grind
  · have hz : z < 0 := by
      by_cases hz : z < 0
      · exact hz
      · have hm := Rat.mul_nonneg (show 0 <= r-x by grind) (show 0 <= z by grind)
        grind
    have hpos := Rat.mul_pos (show 0 < -r by grind) (show 0 < -z by grind)
    grind

theorem square_nonnegative (x : Rat) : 0 <= x^2 := by
  rcases (Rat.le_total : (0 : Rat) <= x ∨ x <= 0) with h | h
  · have hh := Rat.mul_nonneg h h
    grind
  · have hh := Rat.mul_nonneg (show 0 <= -x by grind) (show 0 <= -x by grind)
    grind

theorem weight_nonnegative (n : Nat) : (0 : Rat) <= (n : Rat) := by
  grind

theorem weight_positive (n : Nat) (h : 0 < n) : (0 : Rat) < (n : Rat) :=
  Rat.natCast_pos.mpr h

theorem energy_nonnegative (x : Rat) (ts : List Term) : 0 <= energy x ts := by
  induction ts with
  | nil => simp [energy]
  | cons t ts ih =>
    simp only [energy]
    have hp := Rat.mul_nonneg (weight_nonnegative t.weight) (square_nonnegative (x*t.inverse))
    grind

theorem closer_weight (x : Rat) (t : Term) (hg : good x t) (hc : closer x t) :
    (t.weight : Rat) <= (t.weight : Rat)*(x*t.inverse)^2 := by
  have hr := closer_ratio x t.root t.inverse hg hc
  have hm := Rat.mul_pos (show 0 < x*t.inverse-1 by grind) (show 0 < x*t.inverse+1 by grind)
  have hs : 0 <= (x*t.inverse)^2-1 := by grind
  have hp := Rat.mul_nonneg (weight_nonnegative t.weight) hs
  grind

theorem closer_weight_strict (x : Rat) (t : Term) (hg : good x t) (hc : closer x t)
    (hw : 0 < t.weight) : (t.weight : Rat) < (t.weight : Rat)*(x*t.inverse)^2 := by
  have hr := closer_ratio x t.root t.inverse hg hc
  have hm := Rat.mul_pos (show 0 < x*t.inverse-1 by grind) (show 0 < x*t.inverse+1 by grind)
  have hs : 0 < (x*t.inverse)^2-1 := by grind
  have hp := Rat.mul_pos (weight_positive t.weight hw) hs
  grind

theorem depth_bound (x : Rat) (ts : List Term) (hg : allGood x ts) :
    depth x ts <= energy x ts := by
  induction ts with
  | nil => simp [depth, energy]
  | cons t ts ih =>
    simp only [allGood] at hg
    simp only [depth, energy]
    have ht := ih hg.2
    by_cases hc : closer x t
    · rw [ite_eq_left hc]
      have hp := closer_weight x t hg.1 hc
      grind
    · rw [ite_eq_right hc]
      have hp := Rat.mul_nonneg (weight_nonnegative t.weight) (square_nonnegative (x*t.inverse))
      grind

def activeCloser (x : Rat) : List Term → Prop
  | [] => False
  | t :: ts => (closer x t ∧ 0 < t.weight) ∨ activeCloser x ts

theorem depth_strict (x : Rat) (ts : List Term) (hg : allGood x ts)
    (ha : activeCloser x ts) : depth x ts < energy x ts := by
  induction ts with
  | nil => simp [activeCloser] at ha
  | cons t ts ih =>
    simp only [allGood] at hg
    simp only [activeCloser] at ha
    simp only [depth, energy]
    rcases ha with h | h
    · rw [ite_eq_left h.1]
      have ht := depth_bound x ts hg.2
      have hp := closer_weight_strict x t hg.1 h.1 h.2
      grind
    · have ht := ih hg.2 h
      by_cases hc : closer x t
      · rw [ite_eq_left hc]
        have hp := closer_weight x t hg.1 hc
        grind
      · rw [ite_eq_right hc]
        have hp := Rat.mul_nonneg (weight_nonnegative t.weight) (square_nonnegative (x*t.inverse))
        grind

theorem critical_nonnegative (x : Rat) (ts : List Term) (hg : allGood x ts)
    (hs : slope ts=0) : 0 <= g x ts := by
  have h := critical_energy x ts hg
  rw [hs] at h
  have hn := energy_nonnegative x ts
  grind

theorem critical_depth_strict (x : Rat) (ts : List Term) (hg : allGood x ts)
    (hs : slope ts=0) (ha : activeCloser x ts) : depth x ts < g x ts := by
  have h := critical_energy x ts hg
  rw [hs] at h
  have hn := depth_strict x ts hg ha
  grind

-- A closer root of multiplicity >=1 certifies critical level >1.
theorem outside_central_band (x : Rat) (ts : List Term) (hg : allGood x ts)
    (hs : slope ts=0) (ha : activeCloser x ts) (hd : 1 <= depth x ts) : 1 < g x ts := by
  have h := critical_depth_strict x ts hg hs ha
  grind

-- Source falling-factorial shift: prepend m zero coefficients, shift by m.
def evalFall (x : Rat) : List Rat → Rat
  | [] => 0
  | c :: cs => c + x*evalFall (x-1) cs

def fall (x : Rat) : Nat → Rat
  | 0 => 1
  | m+1 => x * fall (x-1) m

def pad : Nat → List Rat → List Rat
  | 0, cs => cs
  | m+1, cs => 0 :: pad m cs

theorem eval_pad (x : Rat) (m : Nat) (cs : List Rat) :
    evalFall x (pad m cs) = fall x m * evalFall (x-(m : Rat)) cs := by
  induction m generalizing x with
  | zero => simp [pad, fall] <;> grind
  | succ m ih =>
    simp only [pad, evalFall, fall, ih]
    have hh : x-1-(m : Rat)=x-((m+1 : Nat) : Rat) := by grind
    rw [hh]
    grind

-- A positive-root factor multiplies e^xP by (x-r); at the start of each
-- nonzero sign block, the new coefficient has the opposite sign.
theorem sign_start_pos (prev cur r : Rat) (hp : prev <= 0) (hc : 0 < cur)
    (hr : 0 < r) : prev-r*cur < 0 := by
  have hm := Rat.mul_pos hr hc
  grind

theorem sign_start_neg (prev cur r : Rat) (hp : 0 <= prev) (hc : cur < 0)
    (hr : 0 < r) : 0 < prev-r*cur := by
  have hm := Rat.mul_pos hr (show 0 < -cur by grind)
  grind

-- Sharp repeated pair obstruction after extracting x^m.
theorem shifted_pair_discriminant (m a : Rat) :
    (1+2*(m-a))^2-4*(m-a)^2 = 1+4*(m-a) := by grind

theorem shifted_pair_obstruction (m a : Rat) (ha : m+1/4 < a) :
    (1+2*(m-a))^2-4*(m-a)^2 < 0 := by
  rw [shifted_pair_discriminant]
  grind

end BellCritical112
#print axioms BellCritical112.one_energy
#print axioms BellCritical112.sum_energy
#print axioms BellCritical112.critical_energy
#print axioms BellCritical112.closer_ratio
#print axioms BellCritical112.energy_nonnegative
#print axioms BellCritical112.depth_bound
#print axioms BellCritical112.depth_strict
#print axioms BellCritical112.critical_nonnegative
#print axioms BellCritical112.critical_depth_strict
#print axioms BellCritical112.outside_central_band
#print axioms BellCritical112.eval_pad
#print axioms BellCritical112.sign_start_pos
#print axioms BellCritical112.sign_start_neg
#print axioms BellCritical112.shifted_pair_discriminant
#print axioms BellCritical112.shifted_pair_obstruction
