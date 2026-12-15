import Std

namespace MouadenCorners11

/-- The algebraic core of strict log-convexity of the old history integral.
    The integral/moment hypotheses are supplied by the analytic proof. -/
theorem history_moment_identity (nu m1 m2 : Rat) :
    (2+nu)*m2-(1+nu)*m1*m1 = (2+nu)*(m2-m1*m1)+m1*m1 := by grind

theorem positive_history_moment (nu m1 m2 : Rat)
    (hnu : 0 < nu) (hm : 0 < m1) (hv : m1*m1 ≤ m2) :
    0 < (2+nu)*m2-(1+nu)*m1*m1 := by
  have h2 : (0:Rat) ≤ 2+nu := by grind
  have h3 : 0 ≤ m2-m1*m1 := by grind
  have h4 := Rat.mul_nonneg h2 h3
  have h5 := Rat.mul_pos hm hm
  rw [history_moment_identity]
  grind

/-- Subtracting a nonnegative threshold from a log-concave positive ratio
    preserves the negative curvature numerator on its positive superlevel. -/
theorem shifted_logconcave (q qp qpp a : Rat)
    (ha : 0 ≤ a) (hq : a < q) (hc : q*qpp-qp*qp < 0) :
    (q-a)*qpp-qp*qp < 0 := by
  by_cases hn : 0 ≤ qpp
  · have hprod := Rat.mul_nonneg ha hn
    have he : (q-a)*qpp-qp*qp = q*qpp-qp*qp-a*qpp := by grind
    rw [he]
    grind
  · have h1 : 0 < q-a := by grind
    have h2 : 0 < -qpp := by grind
    have h3 := Rat.mul_pos h1 h2
    have he : (q-a)*qpp = -((q-a)*(-qpp)) := by grind
    have hsq : 0 ≤ qp*qp := by
      by_cases hp : 0 ≤ qp
      · exact Rat.mul_nonneg hp hp
      · have hm : 0 ≤ -qp := by grind
        have hh := Rat.mul_nonneg hm hm
        have he : (-qp)*(-qp)=qp*qp := by grind
        rwa [he] at hh
    rw [he]
    grind

/-- Rational algebra for the first-harmonic curvature after taking x=1/t.
    t*x=1 is the only reciprocal identity needed. -/
theorem leading_curvature (t x B C : Rat) (h : t*x=1) :
    (t*t/6-5*t/2+C-B*x)*(1/3-2*B*x^3)
      -(t/3-5/2+B*x^2)^2 =
    B^2*x^4-2*B*C*x^3-4*B*x/3+10*B*x^2+C/3-t^2/18+5*t/6-25/4 := by
  have hx : t*x^2=x := by
    calc
      t*x^2 = (t*x)*x := by grind
      _ = x := by rw [h]; grind
  have hxx : t*x^3=x^2 := by
    calc
      t*x^3 = (t*x)*x^2 := by grind
      _ = x^2 := by rw [h]; grind
  have htx : t^2*x^3=x := by
    calc
      t^2*x^3 = (t*x)*(t*x^2) := by grind
      _ = x := by rw [h,hx]; grind
  grind

/-- Upper curvature quadratic is decreasing after t=15, in positive-coefficient
    form; the remaining reciprocal powers are monotone in t analytically. -/
theorem tail_shift_identity (s : Rat) :
    -(15+s)^2/18+(15+s)^2/400+5*(15+s)/6 =
     225/400 - (191/3600)*s*s-(91/120)*s := by grind

theorem tail_shift_nonincrease (s : Rat) (hs : 0≤s) :
    -(15+s)^2/18+(15+s)^2/400+5*(15+s)/6 ≤ 225/400 := by
  rw [tail_shift_identity]
  have h1 := Rat.mul_nonneg (show (0:Rat) ≤ 191/3600 by grind) hs
  have h2 := Rat.mul_nonneg h1 hs
  have h3 := Rat.mul_nonneg (show (0:Rat) ≤ 91/120 by grind) hs
  grind

/-- All closed scalar comparisons used in the review are rational. -/
theorem shape_coefficient_bounds :
    (15:Rat)^2/6 + (7/4)*15 + 43/4 + 249/8 < 120 ∧
    (15:Rat)/3 + 7/4 + 249/8 < 120 ∧
    (1:Rat)/3 + 249/4 < 120 ∧
    (1:Rat)/6 + 7/(4*15) + 43/(4*15^2) + 249/(8*15^3) < 1/2 ∧
    (1:Rat)/3 + 7/(4*15) + 249/(8*15^3) < 1/2 ∧
    (1:Rat)/3 + 249/(4*15^3) < 1/2 ∧
    (30:Rat)^2/6 +(7/4)*30+43/4+249/8 < 300 := by grind

theorem tail_scalar_margins :
    (225:Rat)/400+53/12-25/4+250/225+625/15^4 < 0 ∧
    (8*15^2+16*15+(8:Rat)/3)/3000000+256*15^2/(3000000^2) < 1/400 ∧
    (3:Rat)/8*(42/41)^5 < 1/2 ∧
    (3:Rat)/8*(902/901)^3 < 1/2 := by grind

/-- Scalar interpolation summability through four derivatives. -/
theorem interpolation_ratios :
    ((209:Rat)/208)^0/(7/5)<1 ∧
    ((209:Rat)/208)^2/(7/5)<1 ∧
    ((209:Rat)/208)^4/(7/5)<1 ∧
    ((209:Rat)/208)^6/(7/5)<1 ∧
    ((209:Rat)/208)^8/(7/5)<1 := by grind

/-- Exact rational beta-moment coefficient recurrence in the order variable.
    Moment input identity from the beta integral is analytic. -/
theorem reciprocal_coeff_step (v m a b c : Rat) (h : (v+m)*a=m*b-c) :
    (v+m)*a+c=m*b := by grind

/-- Abstract uniqueness of a switch: no accidental replacement of the real
    order domain by a finite sample. Existence is via IVT in the proof. -/
theorem unique_switch {X : Type} (less : X → X → Prop)
    (trich : ∀ a b, less a b ∨ a=b ∨ less b a)
    (tie : X → Prop) (strict : ∀ a b, less a b → tie a → ¬tie b)
    (a b : X) (ha : tie a) (hb : tie b) : a=b := by
  rcases trich a b with h | h | h
  · exact False.elim (strict a b h ha hb)
  · exact h
  · exact False.elim (strict b a h hb ha)

#print axioms positive_history_moment
#print axioms shifted_logconcave
#print axioms leading_curvature
#print axioms tail_shift_nonincrease
#print axioms shape_coefficient_bounds
#print axioms tail_scalar_margins
#print axioms interpolation_ratios
#print axioms reciprocal_coeff_step
#print axioms unique_switch
end MouadenCorners11
