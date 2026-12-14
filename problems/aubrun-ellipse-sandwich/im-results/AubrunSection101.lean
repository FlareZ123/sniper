import Lean
import Std
namespace AubrunSection101
open Lean.Grind Std
variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192
set_option linter.unusedSectionVars false

/-! Projective-circle crossing algebra and finite moment support restriction.
    No analytic or topological geometry is assumed formalized here. -/

def avg {V : Type} : List (R × V) → (V → R) → R
  | [], _ => 0
  | (w,v)::l, f => w*f v + avg l f

theorem avg_nonneg {V : Type} (l : List (R × V)) (f : V → R)
    (hw : ∀ p ∈ l, 0 ≤ p.1) (hf : ∀ p ∈ l, 0 ≤ f p.2) : 0 ≤ avg l f := by
  induction l with
  | nil => simp [avg]
  | cons p l ih =>
    have hp := OrderedRing.mul_nonneg (hw p (by simp)) (hf p (by simp))
    have hl := ih (fun q h => hw q (by simp [h])) (fun q h => hf q (by simp [h]))
    cases p with | mk w v => simp only [avg] at *; grind

theorem avg_zero_support {V : Type} (l : List (R × V)) (f : V → R)
    (hw : ∀ p ∈ l, 0 < p.1) (hf : ∀ p ∈ l, 0 ≤ f p.2)
    (hz : avg l f = 0) : ∀ p ∈ l, f p.2 = 0 := by
  induction l with
  | nil => simp
  | cons p l ih =>
    have hwp := hw p (by simp)
    have hfp := hf p (by simp)
    have hl := avg_nonneg l f (fun q h => by have := hw q (by simp [h]); grind)
      (fun q h => hf q (by simp [h]))
    have hp := OrderedRing.mul_nonneg (show 0 ≤ p.1 from by grind) hfp
    cases p with | mk w v =>
      simp only [avg] at hz
      have hz1 : w*f v = 0 := by grind
      have hz2 : avg l f = 0 := by grind
      have hv : f v = 0 := by
        by_cases he : f v = 0
        · exact he
        · have hpos : 0 < f v := by grind
          have := OrderedRing.mul_pos hwp hpos
          grind
      intro p hp
      rcases List.mem_cons.mp hp with rfl | h
      · exact hv
      · exact ih (fun q h => hw q (by simp [h])) (fun q h => hf q (by simp [h])) hz2 p h

theorem avg_zero_of_zero {V : Type} (l : List (R × V)) (f : V → R)
    (hf : ∀ p ∈ l, f p.2 = 0) : avg l f = 0 := by
  induction l with
  | nil => rfl
  | cons p l ih =>
    have h := hf p (by simp)
    have hl := ih (fun q h => hf q (by simp [h]))
    cases p with | mk w v =>
      simp only [avg] at *
      grind

-- A weighted second moment supported on a subspace admits no positive
-- representation with atoms outside that subspace. The subspace is
-- represented by the vanishing of a family of linear functionals;
-- linearity is unnecessary for this positivity argument.
theorem second_moment_support {V J : Type} (a b : List (R × V)) (f : J → V → R)
    (ha : ∀ p ∈ a, ∀ j, f j p.2 = 0)
    (hb : ∀ p ∈ b, 0 < p.1)
    (hm : ∀ j, avg a (fun x => (f j x)^2) = avg b (fun x => (f j x)^2)) :
    ∀ p ∈ b, ∀ j, f j p.2 = 0 := by
  intro p hp j
  have hz : avg a (fun x => (f j x)^2) = 0 := by
    apply avg_zero_of_zero
    intro q hq
    have := ha q hq j
    grind
  have hh : avg b (fun x => (f j x)^2) = 0 := (hm j).symm.trans hz
  have hf := avg_zero_support b (fun x => (f j x)^2) hb
    (fun q _ => OrderedRing.sq_nonneg (a := f j q.2)) hh p hp
  have hsq : f j p.2 * f j p.2 = 0 := by grind
  by_cases he : f j p.2 = 0
  · exact he
  · have h2 := Field.mul_inv_cancel he
    grind

-- Four ordered points on a projective line. Their rank-one projector
-- coordinates are (1,x,x^2)/(1+x^2). The homogeneous quadratic pairing
-- includes the missing vertical point by setting its value to h2.
def den (x : R) : R := 1+x^2
def quad (h0 h1 h2 x : R) : R := h0+h1*x+h2*x^2
def eval (h0 h1 h2 : R) : Option R → R
  | none => h2
  | some x => quad h0 h1 h2 x / den x

theorem den_pos (x : R) : 0 < den x := by
  have := OrderedRing.sq_nonneg (a := x)
  unfold den
  grind

def wa (_a b c d : R) : R := (c-b)*(d-b)*(d-c)
def wb (a _b c d : R) : R := (c-a)*(d-a)*(d-c)
def wc (a b _c d : R) : R := (b-a)*(d-a)*(d-b)
def wd (a b c _d : R) : R := (b-a)*(c-a)*(c-b)

theorem alternate_quad (a b c d h0 h1 h2 : R) :
    wa a b c d * quad h0 h1 h2 a + wc a b c d * quad h0 h1 h2 c =
    wb a b c d * quad h0 h1 h2 b + wd a b c d * quad h0 h1 h2 d := by
  unfold wa wb wc wd quad
  grind

theorem weight_scale (w x h0 h1 h2 : R) :
    (w*den x)*eval h0 h1 h2 (some x) = w*quad h0 h1 h2 x := by
  have hn : den x ≠ 0 := by have := den_pos x; grind
  have hi := Field.mul_inv_cancel hn
  simp only [eval,Field.div_eq_mul_inv]
  grind

theorem four_contact_moment (a b c d : R) (hab : a<b) (hbc : b<c) (hcd : c<d) :
    ∃ (A B C D : R), 0<A ∧ 0<B ∧ 0<C ∧ 0<D ∧
      ∀ h0 h1 h2 : R,
        A*eval h0 h1 h2 (some a) + C*eval h0 h1 h2 (some c) =
        B*eval h0 h1 h2 (some b) + D*eval h0 h1 h2 (some d) := by
  have h1 : 0<c-b := by grind
  have h2 : 0<d-b := by grind
  have h3 : 0<d-c := by grind
  have h4 : 0<c-a := by grind
  have h5 : 0<d-a := by grind
  have h6 : 0<b-a := by grind
  refine ⟨wa a b c d*den a, wb a b c d*den b, wc a b c d*den c, wd a b c d*den d, ?_, ?_, ?_, ?_, ?_⟩
  · exact OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos h1 h2) h3) (den_pos a)
  · exact OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos h4 h5) h3) (den_pos b)
  · exact OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos h6 h5) h2) (den_pos c)
  · exact OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos h6 h4) h1) (den_pos d)
  · intro h0 h1 h2
    simp only [weight_scale]
    exact alternate_quad _ _ _ _ _ _ _

-- Exposing quadratic for the complement of the projective gap (a,c).
def gap (a c : R) (x : Option R) : R := eval (a*c) (-(a+c)) 1 x

theorem gap_eval (a c x : R) : gap a c (some x) = ((x-a)*(x-c))/den x := by
  unfold gap eval quad
  congr 1
  grind

theorem gap_nonneg (a c : R) (hac : a < c) (x : Option R)
    (outside : ∀ y, x = some y → y ≤ a ∨ c ≤ y) : 0 ≤ gap a c x := by
  cases x with
  | none => simp [gap,eval]; have := OrderedRing.zero_lt_one (R := R); grind
  | some y =>
    rw [gap_eval,Field.div_eq_mul_inv]
    have hi := Field.IsOrdered.inv_pos_iff.mpr (den_pos y)
    apply OrderedRing.mul_nonneg _ (by grind)
    rcases outside y rfl with h | h
    · have hya : 0 ≤ a-y := by grind
      have hyc' : 0 ≤ c-y := by grind
      have hp := OrderedRing.mul_nonneg hya hyc'
      have he : (a-y)*(c-y)=(y-a)*(y-c) := by grind
      rw [← he]; exact hp
    · exact OrderedRing.mul_nonneg (by grind) (by grind)

theorem gap_zero (a c : R) (x : Option R) (hz : gap a c x = 0) :
    x = some a ∨ x = some c := by
  cases x with
  | none =>
    simp [gap,eval] at hz
    have := OrderedRing.zero_lt_one (R := R)
    grind
  | some y =>
    rw [gap_eval,Field.div_eq_mul_inv] at hz
    have hden : den y ≠ 0 := by have := den_pos y; grind
    have hi := Field.mul_inv_cancel hden
    have he : (y-a)*(y-c) = 0 := by grind
    by_cases hya : y = a
    · exact Or.inl (congrArg some hya)
    · have hne : y-a ≠ 0 := by grind
      have hinv := Field.mul_inv_cancel hne
      have hyc : y = c := by grind
      exact Or.inr (congrArg some hyc)

theorem gap_at_left (a c : R) : gap a c (some a) = 0 := by
  rw [gap_eval,Field.div_eq_mul_inv]
  grind

theorem gap_at_right (a c : R) : gap a c (some c) = 0 := by
  rw [gap_eval,Field.div_eq_mul_inv]
  grind

-- The exposed chord cannot be represented by common atoms if its right
-- endpoint is forbidden by the other contact set. This statement includes
-- arbitrary finite positive mixtures, not just another two-point chord.
theorem exposed_chord_not_common (a c A C : R) (hac : a < c) (_hA : 0 < A) (hC : 0 < C)
    (l : List (R × Option R))
    (hw : ∀ p ∈ l, 0 < p.1)
    (hout : ∀ p ∈ l, ∀ y, p.2 = some y → y ≤ a ∨ c ≤ y)
    (hforbid : ∀ p ∈ l, p.2 ≠ some c) :
    ¬ (∀ h0 h1 h2 : R, avg l (eval h0 h1 h2) =
      A*eval h0 h1 h2 (some a) + C*eval h0 h1 h2 (some c)) := by
  intro h
  have hz : avg l (gap a c) = 0 := by
    change avg l (eval (a*c) (-(a+c)) 1) = 0
    rw [h]
    change A*gap a c (some a) + C*gap a c (some c) = 0
    rw [gap_at_left,gap_at_right]
    grind
  have hs : ∀ p ∈ l, p.2 = some a := by
    intro p hp
    have hz' := avg_zero_support l (gap a c) hw
      (fun p hp => gap_nonneg a c hac p.2 (hout p hp)) hz p hp
    rcases gap_zero a c p.2 hz' with ha | hc
    · exact ha
    · exact False.elim (hforbid p hp hc)
  -- The homogeneous square (x-a)^2 is zero at a but positive at c.
  let q := eval (a*a) (-(a+a)) 1
  have he (x : R) : q (some x) = ((x-a)*(x-a))/den x := by
    unfold q eval quad
    congr 1
    grind
  have hqa : q (some a) = 0 := by
    rw [he,Field.div_eq_mul_inv]
    grind
  have hqc : 0 < q (some c) := by
    rw [he,Field.div_eq_mul_inv]
    have hd : 0 < c-a := by grind
    exact OrderedRing.mul_pos (OrderedRing.mul_pos hd hd) (Field.IsOrdered.inv_pos_iff.mpr (den_pos c))
  have hzero : avg l q = 0 := by
    apply avg_zero_of_zero
    intro p hp
    rw [hs p hp,hqa]
  have hh : avg l q = A*q (some a) + C*q (some c) := h _ _ _
  rw [hzero,hqa] at hh
  have := OrderedRing.mul_pos hC hqc
  grind

#print axioms second_moment_support
#print axioms four_contact_moment
#print axioms exposed_chord_not_common
end AubrunSection101
