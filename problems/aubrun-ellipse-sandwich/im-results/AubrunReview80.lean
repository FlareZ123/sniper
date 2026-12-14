import Lean
import Std
namespace AubrunReview80
open Lean.Grind Std
variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]
set_option maxHeartbeats 5000000
set_option linter.unusedSectionVars false

-- The stereographic pole is represented by none; every other circle point
-- is represented by some t. No assumption excludes the pole from contacts.
def den (t : R) : R := 1+t*t
def chord (a b : R) (t : Option R) : R :=
  match t with
  | none => 1
  | some x => (x-a)*(x-b)/den x

def cx (t : Option R) : R := match t with
  | none => -1
  | some x => (1-x*x)/den x
def sy (t : Option R) : R := match t with
  | none => 0
  | some x => (2*x)/den x

theorem den_pos (x : R) : 0 < den x := by
  have := OrderedRing.sq_nonneg (a := x)
  unfold den
  grind

theorem chord_affine (a b : R) (t : Option R) :
  2 * chord a b t = (1+a*b)+(a*b-1)*cx t-(a+b)*sy t := by
  cases t with
  | none => unfold chord cx sy; grind
  | some x =>
    have hd : den x ≠ 0 := by have := den_pos x; grind
    have hi := Field.mul_inv_cancel hd
    unfold den at hi
    unfold chord cx sy den
    simp only [Field.div_eq_mul_inv]
    grind

theorem chord_zero_iff (a b : R) (t : Option R) :
    chord a b t = 0 ↔ t = some a ∨ t = some b := by
  cases t with
  | none => simp [chord]; grind
  | some x =>
    have hd : den x ≠ 0 := by have := den_pos x; grind
    have hi := Field.mul_inv_cancel hd
    unfold chord
    simp only [Field.div_eq_mul_inv, Option.some.injEq]
    constructor
    · intro h
      have hh : (x-a)*(x-b) = 0 := by calc
        (x-a)*(x-b) = ((x-a)*(x-b)*(den x)⁻¹)*den x := by grind
        _ = 0 := by grind
      rcases (Field.of_mul_eq_zero hh) with h1 | h2
      · left; grind
      · right; grind
    · intro h
      rcases h with h | h <;> subst x <;> grind

theorem chord_nonneg_outside (a b : R) (t : Option R) (hab : a ≤ b)
    (h : ∀ x, t = some x → x ≤ a ∨ b ≤ x) : 0 ≤ chord a b t := by
  cases t with
  | none => unfold chord; grind
  | some x =>
    have hx := h x rfl
    have hp : 0 ≤ (x-a)*(x-b) := by
      rcases hx with h1 | h2
      · exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)
      · exact OrderedRing.mul_nonneg (by grind) (by grind)
    have hd := den_pos x
    change 0 ≤ (x-a)*(x-b)/den x
    rw [Field.div_eq_mul_inv]
    exact OrderedRing.mul_nonneg hp (Std.le_of_lt (Field.IsOrdered.inv_pos_iff.mpr hd))

theorem chord_square_nonneg (a : R) (t : Option R) : 0 ≤ chord a a t := by
  apply chord_nonneg_outside a a t (by grind)
  intro x _
  grind

-- Product of two affine chords is exactly a quadratic, including the pole.
def expose (a b c : R) (t : Option R) : R := chord a b t * chord c c t

theorem expose_zero_iff (a b c : R) (t : Option R) :
  expose a b c t = 0 ↔ t = some a ∨ t = some b ∨ t = some c := by
  unfold expose
  constructor
  · intro h
    rcases Field.of_mul_eq_zero h with h | h
    · have h := (chord_zero_iff a b t).1 h; grind
    · have h := (chord_zero_iff c c t).1 h; grind
  · intro h
    rcases h with h | h | h
    · rw [(chord_zero_iff a b t).2 (Or.inl h)]; grind
    · rw [(chord_zero_iff a b t).2 (Or.inr h)]; grind
    · rw [(chord_zero_iff c c t).2 (Or.inl h)]; grind

theorem expose_nonneg (a b c : R) (t : Option R) (hab : a ≤ b)
    (h : ∀ x, t = some x → x ≤ a ∨ b ≤ x) : 0 ≤ expose a b c t := by
  unfold expose
  exact OrderedRing.mul_nonneg (chord_nonneg_outside a b t hab h) (chord_square_nonneg c t)

-- A second chord vanishes on the two surviving support points.
theorem chord_before_pos (a b c : R) (hab : a < b) (hac : a < c) : 0 < chord b c (some a) := by
  change 0 < (a-b)*(a-c)/den a
  rw [Field.div_eq_mul_inv]
  have h1 : 0 < b-a := by grind
  have h2 : 0 < c-a := by grind
  have h3 := OrderedRing.mul_pos h1 h2
  have h4 : 0 < (a-b)*(a-c) := by grind
  exact OrderedRing.mul_pos h4 (Field.IsOrdered.inv_pos_iff.mpr (den_pos a))

-- Finite nonnegative weighted measures, with arbitrary many atoms.
def eval (f : Option R → R) : List (R × Option R) → R
  | [] => 0
  | (w,t)::xs => w*f t + eval f xs

theorem eval_nonneg (f : Option R → R) (xs : List (R × Option R))
    (h : ∀ w t, (w,t) ∈ xs → 0 ≤ w ∧ 0 ≤ f t) : 0 ≤ eval f xs := by
  induction xs with
  | nil => simp [eval]
  | cons p xs ih =>
    obtain ⟨w,t⟩ := p
    have h0 := h w t (by simp)
    have ht := ih (by intro w t hm; exact h w t (by simp [hm]))
    have hp := OrderedRing.mul_nonneg h0.1 h0.2
    simp only [eval]
    grind

theorem eval_zero_support (f : Option R → R) (xs : List (R × Option R))
    (h : ∀ w t, (w,t) ∈ xs → 0 < w ∧ 0 ≤ f t)
    (hz : eval f xs = 0) : ∀ w t, (w,t) ∈ xs → f t = 0 := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    obtain ⟨w,t⟩ := p
    have h0 := h w t (by simp)
    have ht : ∀ w t, (w,t) ∈ xs → 0 < w ∧ 0 ≤ f t := by
      intro w t hm; exact h w t (by simp [hm])
    have hn := eval_nonneg f xs (by intro w t hm; have := ht w t hm; grind)
    have hp := OrderedRing.mul_nonneg (Std.le_of_lt h0.1) h0.2
    have hz' : w*f t + eval f xs = 0 := hz
    have hzt : eval f xs = 0 := by grind
    have hwf : w*f t = 0 := by grind
    have hft : f t = 0 := by
      rcases Field.of_mul_eq_zero hwf with hh | hh
      · grind
      · exact hh
    intro v u hm
    rcases List.mem_cons.mp hm with hm | hm
    · cases hm; exact hft
    · exact ih ht hzt v u hm

theorem eval_zero_of_vanish (f : Option R → R) (xs : List (R × Option R))
    (h : ∀ w t, (w,t) ∈ xs → f t = 0) : eval f xs = 0 := by
  induction xs with
  | nil => rfl
  | cons p xs ih =>
    obtain ⟨w,t⟩ := p
    have h0 := h w t (by simp)
    have ht := ih (by intro w t hm; exact h w t (by simp [hm]))
    simp only [eval,h0,ht]
    grind

-- Exact exclusion of every common-contact probability representation.
-- hGap says support avoids the open gap (a,b), hMissing excludes its first
-- endpoint, and the two moment tests are implied by matching all quadratics.
theorem no_common_contact_measure (a b c A B C : R)
    (hab : a < b) (hbc : b < c) (hA : 0 < A)
    (xs : List (R × Option R))
    (hPos : ∀ w t, (w,t) ∈ xs → 0 < w)
    (hGap : ∀ w t x, (w,t) ∈ xs → t = some x → x ≤ a ∨ b ≤ x)
    (hMissing : ∀ w, (w,some a) ∉ xs) :
    ¬ (eval (expose a b c) xs =
      A*expose a b c (some a)+B*expose a b c (some b)+C*expose a b c (some c) ∧
      eval (chord b c) xs =
      A*chord b c (some a)+B*chord b c (some b)+C*chord b c (some c)) := by
  intro he
  have ha0 := (expose_zero_iff a b c (some a)).2 (Or.inl rfl)
  have hb0 := (expose_zero_iff a b c (some b)).2 (Or.inr (Or.inl rfl))
  have hc0 := (expose_zero_iff a b c (some c)).2 (Or.inr (Or.inr rfl))
  have hz : eval (expose a b c) xs = 0 := by rw [he.1,ha0,hb0,hc0]; grind
  have hs := eval_zero_support (expose a b c) xs (by
    intro w t hm
    exact ⟨hPos w t hm, expose_nonneg a b c t (Std.le_of_lt hab) (hGap w t · hm ·)⟩) hz
  have hv : ∀ w t, (w,t) ∈ xs → chord b c t = 0 := by
    intro w t hm
    have hz' := (expose_zero_iff a b c t).1 (hs w t hm)
    rcases hz' with h | h | h
    · subst t; exact False.elim (hMissing w hm)
    · exact (chord_zero_iff b c t).2 (Or.inl h)
    · exact (chord_zero_iff b c t).2 (Or.inr h)
  have hz' := eval_zero_of_vanish (chord b c) xs hv
  have hb' := (chord_zero_iff b c (some b)).2 (Or.inl rfl)
  have hc' := (chord_zero_iff b c (some c)).2 (Or.inr rfl)
  have hp := chord_before_pos a b c hab (by grind)
  have hp' := OrderedRing.mul_pos hA hp
  rw [hz',hb',hc'] at he
  grind

-- Every circle point is captured, including (-1,0).
theorem circle_complete (x y : R) (h : x*x+y*y=1) :
    ∃ t : Option R, cx t = x ∧ sy t = y := by
  by_cases hx : x = -1
  · have hy : y*y = 0 := by grind
    have hy' : y = 0 := by rcases Field.of_mul_eq_zero hy <;> assumption
    exact ⟨none, hx.symm, hy'.symm⟩
  · have hn : 1+x ≠ 0 := by grind
    have hi := Field.mul_inv_cancel hn
    let t := y/(1+x)
    have ht : t*(1+x)=y := by dsimp [t]; simp only [Field.div_eq_mul_inv]; grind
    have hd := den_pos t
    have hdn : den t ≠ 0 := by grind
    have hdi := Field.mul_inv_cancel hdn
    have h1 : (1+x)*den t = 2 := by
      have hh : ((1+x)*den t-2)*(1+x)=0 := by unfold den; grind
      rcases Field.of_mul_eq_zero hh with hh | hh
      · grind
      · contradiction
    have h2 : (1-t*t)=x*den t := by unfold den at h1 ⊢; grind
    have h3 : 2*t=y*den t := by grind
    refine ⟨some t, ?_, ?_⟩
    · change (1-t*t)/den t = x
      rw [Field.div_eq_mul_inv,h2]; grind
    · change (2*t)/den t = y
      rw [Field.div_eq_mul_inv,h3]; grind

-- Unscaled affine-quadratic evaluations and their universal equality.
def quad (p0 p1 p2 p3 p4 p5 : R) (t : Option R) : R :=
  p0+p1*cx t+p2*sy t+p3*cx t*cx t+p4*cx t*sy t+p5*sy t*sy t

theorem chord_quad (a b : R) (t : Option R) :
  2*chord a b t = quad (1+a*b) (a*b-1) (-(a+b)) 0 0 0 t := by
  have := chord_affine a b t
  unfold quad
  grind

theorem expose_quad (a b c : R) (t : Option R) :
  4*expose a b c t =
  quad ((1+a*b)*(1+c*c))
    ((1+a*b)*(c*c-1)+(a*b-1)*(1+c*c))
    (-(1+a*b)*(c+c)-(a+b)*(1+c*c))
    ((a*b-1)*(c*c-1))
    (-(a*b-1)*(c+c)-(a+b)*(c*c-1))
    ((a+b)*(c+c)) t := by
  have h1 := chord_affine a b t
  have h2 := chord_affine c c t
  unfold expose quad
  grind

theorem eval_scale (f g : Option R → R) (k : R) (xs : List (R × Option R))
    (h : ∀ t, k*f t = g t) : k*eval f xs = eval g xs := by
  induction xs with
  | nil => simp [eval,Semiring.mul_zero]
  | cons p xs ih =>
    obtain ⟨w,t⟩ := p
    have hh := h t
    simp only [eval]
    grind

theorem no_common_contact_all_quadratics (a b c A B C : R)
    (hab : a < b) (hbc : b < c) (hA : 0 < A)
    (xs : List (R × Option R))
    (hPos : ∀ w t, (w,t) ∈ xs → 0 < w)
    (hGap : ∀ w t x, (w,t) ∈ xs → t = some x → x ≤ a ∨ b ≤ x)
    (hMissing : ∀ w, (w,some a) ∉ xs) :
    ¬ (∀ p0 p1 p2 p3 p4 p5 : R, eval (quad p0 p1 p2 p3 p4 p5) xs =
      A*quad p0 p1 p2 p3 p4 p5 (some a)+B*quad p0 p1 p2 p3 p4 p5 (some b)+
      C*quad p0 p1 p2 p3 p4 p5 (some c)) := by
  intro h
  apply no_common_contact_measure a b c A B C hab hbc hA xs hPos hGap hMissing
  constructor
  · have hq := h ((1+a*b)*(1+c*c))
      ((1+a*b)*(c*c-1)+(a*b-1)*(1+c*c))
      (-(1+a*b)*(c+c)-(a+b)*(1+c*c))
      ((a*b-1)*(c*c-1))
      (-(a*b-1)*(c+c)-(a+b)*(c*c-1)) ((a+b)*(c+c))
    rw [← eval_scale (expose a b c) _ 4 xs (expose_quad a b c),
      ← expose_quad a b c, ← expose_quad a b c, ← expose_quad a b c] at hq
    grind
  · have hq := h (1+b*c) (b*c-1) (-(b+c)) 0 0 0
    rw [← eval_scale (chord b c) _ 2 xs (chord_quad b c),
      ← chord_quad b c, ← chord_quad b c, ← chord_quad b c] at hq
    grind

-- The limiting ellipse is forced to be the disk by isotropy and area.
def qform (a b d x y : R) : R := a*x*x+2*b*x*y+d*y*y

theorem limiting_disk (a b d x y : R)
    (ha : 0 < a) (hd : 0 < d) (hdet : 1 ≤ a*d-b*b)
    (htrace : a+d+2*qform a b d x y ≤ 2) :
    a=1 ∧ b=0 ∧ d=1 ∧ x=0 ∧ y=0 := by
  have hbb := OrderedRing.sq_nonneg (a := b)
  have hdiff := OrderedRing.sq_nonneg (a := a-d)
  have hy := OrderedRing.sq_nonneg (a := y)
  have hxy := OrderedRing.sq_nonneg (a := a*x+b*y)
  have hp := OrderedRing.mul_nonneg (a := a*d-b*b) (b := y^2) (by grind) hy
  have hq : 0 ≤ a*qform a b d x y := by unfold qform; grind
  have hq' : 0 ≤ qform a b d x y := by
    by_cases hn : 0 ≤ qform a b d x y
    · exact hn
    · skip
      have hn' : 0 < -(qform a b d x y) := by grind
      have := OrderedRing.mul_pos ha hn'
      grind
  have ht : a+d ≤ 2 := by grind
  have ht0 : 0 ≤ 2-(a+d) := by grind
  have ht1 : 0 ≤ 2+(a+d) := by grind
  have hprod := OrderedRing.mul_nonneg ht0 ht1
  have hadd : (a+d)*(a+d) ≤ 4 := by grind
  have had : 1 ≤ a*d := by grind
  have had' : a*d ≤ 1 := by grind
  have hde : a=d := by
    have hh : (a-d)*(a-d)=0 := by grind
    rcases Field.of_mul_eq_zero hh <;> grind
  have hb : b=0 := by
    have hh : b*b=0 := by grind
    rcases Field.of_mul_eq_zero hh <;> assumption
  have ha1 : a=1 := by
    have hh : (a-1)*(a+1)=0 := by grind
    rcases Field.of_mul_eq_zero hh <;> grind
  have hd1 : d=1 := by grind
  subst a; subst b; subst d
  unfold qform at htrace
  have hx := OrderedRing.sq_nonneg (a := x)
  have hxx : x*x=0 := by grind
  have hyy : y*y=0 := by grind
  have hx0 : x=0 := by rcases Field.of_mul_eq_zero hxx <;> assumption
  have hy0 : y=0 := by rcases Field.of_mul_eq_zero hyy <;> assumption
  grind

#print axioms chord_affine
#print axioms expose_zero_iff
#print axioms eval_zero_support
#print axioms no_common_contact_measure
#print axioms circle_complete
#print axioms expose_quad
#print axioms no_common_contact_all_quadratics
#print axioms limiting_disk
end AubrunReview80
