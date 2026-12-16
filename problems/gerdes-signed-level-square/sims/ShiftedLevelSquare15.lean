import Std
open Lean.Grind Std
namespace ShiftedLevelSquare15

variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

def h (b x y : R) : R := (x+b)*(1-x*x-y*y)
def sq (x y : R) : R := x*x+y*y

def fits (x y p q : R) : Prop :=
  sq (x+p-q) (y+q+p) ≤ 1 ∧ sq (x+p+q) (y+q-p) ≤ 1 ∧
  sq (x-p-q) (y-q+p) ≤ 1 ∧ sq (x-p+q) (y-q-p) ≤ 1

def level (b x y p q : R) : Prop :=
  h b (x+p-q) (y+q+p) = h b (x+p+q) (y+q-p) ∧
  h b (x+p-q) (y+q+p) = h b (x-p-q) (y-q+p) ∧
  h b (x+p-q) (y+q+p) = h b (x-p+q) (y-q-p)

theorem level_coeff (b x y p q : R) (hl : level b x y p q) :
  p*(1-3*x*x-2*b*x-y*y-2*(p*p+q*q))-2*(x+b)*y*q=0 ∧
  -q*(1-3*x*x-2*b*x-y*y-2*(p*p+q*q))-2*(x+b)*y*p=0 ∧
  2*x*p*q+y*(q*q-p*p)=0 := by
  rcases hl with ⟨h1,h2,h3⟩
  unfold h at h1 h2 h3
  constructor
  · grind
  constructor <;> grind

theorem center_equations (b x y p q : R) (ht : 0 < p*p+q*q)
    (hl : level b x y p q) :
    1-3*x*x-2*b*x-y*y-2*(p*p+q*q)=0 ∧ (x+b)*y=0 ∧
    2*x*p*q+y*(q*q-p*p)=0 := by
  obtain ⟨h1,h2,h3⟩ := level_coeff b x y p q hl
  have ht0 : p*p+q*q ≠ 0 := by grind
  constructor
  · grind
  constructor
  · grind
  · exact h3

-- A strictly fitting nondegenerate square has positive mean slack.
theorem mean_slack_pos (x y p q : R) (ht : 0 < p*p+q*q)
    (hfit : 2*(p*p+q*q)<1) (hd : fits x y p q) :
    0 < 1-x*x-y*y-2*(p*p+q*q) := by
  rcases hd with ⟨h1,h2,h3,h4⟩
  unfold sq at h1 h2 h3 h4
  have hD : 0 ≤ 1-x*x-y*y-2*(p*p+q*q) := by grind
  by_cases hD0 : 1-x*x-y*y-2*(p*p+q*q)=0
  · have hA : x*p+y*q=0 := by grind
    have hB : -x*q+y*p=0 := by grind
    have hN : p*p+q*q ≠ 0 := by grind
    have hx : x=0 := by grind
    have hy : y=0 := by grind
    subst x
    subst y
    grind
  · grind

theorem shifted_rigidity (b x y p q : R) (ht : 0 < p*p+q*q)
    (hfit : 2*(p*p+q*q)<1) (hd : fits x y p q) (hl : level b x y p q) :
    0 < x*(x+b) ∧ y=0 ∧ p*q=0 ∧ 3*x*x+2*b*x+2*(p*p+q*q)=1 := by
  obtain ⟨hc,hy,hprod⟩ := center_equations b x y p q ht hl
  have hD := mean_slack_pos x y p q ht hfit hd
  have hp : 0 < x*(x+b) := by grind
  have hxb : x+b ≠ 0 := by
    intro hz
    rw [hz] at hp
    grind
  have hx : x ≠ 0 := by grind
  have hy0 : y=0 := by grind
  have hpq : p*q=0 := by grind
  exact ⟨hp,hy0,hpq,by grind⟩

-- The strict no-level region, written without square roots.
-- For half-side t>0 and b>=0, it is equivalent to b<2*t-sqrt(1-t*t).
theorem axis_shift_obstruction (b x t : R) (ht : 0<t) (hb : 0≤b) (hbt : b<t)
    (hsmall : 1-2*t*t < (t-b)*(t-b)+2*t*(t-b))
    (hp : 0 < x*(x+b)) (hc : 3*x*x+2*b*x+2*t*t=1)
    (hplus : (x+t)*(x+t)+t*t≤1) (hminus : (x-t)*(x-t)+t*t≤1) : False := by
  have h1 : 0 ≤ x*(x+b-t) := by grind
  have h2 : 0 ≤ x*(x+b+t) := by grind
  rcases OrderedRing.mul_pos_iff.mp hp with ⟨hx,hxb⟩ | ⟨hx,hxb⟩
  · have h3 : t-b≤x := by
      rcases OrderedRing.mul_nonneg_iff.mp h1 with ⟨_,ha⟩ | ⟨ha,_⟩ <;> grind
    have h4 : 0≤(x-(t-b))*(x+(t-b)+2*t) := by
      apply OrderedRing.mul_nonneg <;> grind
    grind
  · have h3 : x≤ -(t-b) := by
      rcases OrderedRing.mul_nonneg_iff.mp h2 with ⟨ha,_⟩ | ⟨_,ha⟩ <;> grind
    have h4 : 0≤(-x-(t-b))*(-x+(t-b)+2*t) := by
      apply OrderedRing.mul_nonneg <;> grind
    grind

theorem shift_obstruction (b x y p q t : R) (ht : 0<t) (hb : 0≤b) (hbt : b<t)
    (hs : p*p+q*q=t*t) (hfit : 2*t*t<1)
    (hsmall : 1-2*t*t < (t-b)*(t-b)+2*t*(t-b))
    (hd : fits x y p q) (hl : level b x y p q) : False := by
  have hts : 0 < p*p+q*q := by
    rw [hs]
    exact OrderedRing.mul_pos ht ht
  obtain ⟨hp,hy,hpq,hc⟩ := shifted_rigidity b x y p q hts (by grind) hd hl
  subst y
  rcases hd with ⟨h1,h2,h3,h4⟩
  unfold sq at h1 h2 h3 h4
  have hor : p=0 ∨ q=0 := by grind
  rcases hor with hz | hz
  · subst p
    have hsign : q=t ∨ q= -t := by grind
    rcases hsign with hh|hh <;> subst q <;>
      exact axis_shift_obstruction b x t ht hb hbt hsmall hp (by grind) (by grind) (by grind)
  · subst q
    have hsign : p=t ∨ p= -t := by grind
    rcases hsign with hh|hh <;> subst p <;>
      exact axis_shift_obstruction b x t ht hb hbt hsmall hp (by grind) (by grind) (by grind)

theorem shifted_unit_obstruction (x y p q : R) (hs : 4*(p*p+q*q)=1)
    (hd : fits x y p q) (hl : level (1/10) x y p q) : False := by
  exact shift_obstruction (1/10) x y p q (1/2) (by grind) (by grind) (by grind)
    (by grind) (by grind) (by grind) hd hl

-- Coordinate sufficiency: an axial square is level exactly by the center equation;
-- these inequalities also ensure that all four vertices lie in the closed disk.
theorem axis_suff (b x t : R) (hc : 3*x*x+2*b*x+2*t*t=1)
    (h1 : 0≤x*(x+b-t)) (h2 : 0≤x*(x+b+t)) :
    fits x 0 t 0 ∧ level b x 0 t 0 := by
  constructor
  · unfold fits sq
    constructor
    · grind
    constructor
    · grind
    constructor <;> grind
  · unfold level h
    constructor
    · grind
    constructor <;> grind

#print axioms level_coeff
#print axioms center_equations
#print axioms mean_slack_pos
#print axioms shifted_rigidity
#print axioms axis_shift_obstruction
#print axioms shift_obstruction
#print axioms shifted_unit_obstruction
#print axioms axis_suff
end ShiftedLevelSquare15
