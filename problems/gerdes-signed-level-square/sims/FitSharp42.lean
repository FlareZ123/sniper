import Std
open Lean.Grind Std
namespace FitSharp42
variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]
def ns (x y : R) : R := x*x+y*y
def fit (x y : R) : Prop :=
  ns (x+1) (y+1) ≤ 4 ∧ ns (x+1) (y-1) ≤ 4 ∧
  ns (x-1) (y+1) ≤ 4 ∧ ns (x-1) (y-1) ≤ 4

theorem fit_radius_sharp (x y : R) (hf : fit x y) : 10000*ns x y ≤ 5359 := by
  classical
  obtain ⟨hpp,hpm,hmp,hmm⟩ := hf
  let X : R := if 0 ≤ x then x else -x
  let Y : R := if 0 ≤ y then y else -y
  have hX : 0 ≤ X := by dsimp [X]; split <;> grind
  have hY : 0 ≤ Y := by dsimp [Y]; split <;> grind
  have hXsq : X*X=x*x := by dsimp [X]; split <;> grind
  have hYsq : Y*Y=y*y := by dsimp [Y]; split <;> grind
  have hcorner : ns (X+1) (Y+1) ≤ 4 := by
    by_cases hx : 0 ≤ x
    · by_cases hy : 0 ≤ y
      · simpa [X,Y,hx,hy] using hpp
      · have he : ns (x+1) (-y+1)=ns (x+1) (y-1) := by unfold ns; grind
        rw [show X=x by simp [X,hx], show Y=-y by simp [Y,hy], he]
        exact hpm
    · by_cases hy : 0 ≤ y
      · have he : ns (-x+1) (y+1)=ns (x-1) (y+1) := by unfold ns; grind
        rw [show X=-x by simp [X,hx], show Y=y by simp [Y,hy], he]
        exact hmp
      · have he : ns (-x+1) (-y+1)=ns (x-1) (y-1) := by unfold ns; grind
        rw [show X=-x by simp [X,hx], show Y=-y by simp [Y,hy], he]
        exact hmm
  have hcorner' : ns x y + 2*(X+Y) ≤ 2 := by
    unfold ns at *
    have he : X*X + 2*X + 1 + (Y*Y + 2*Y + 1) ≤ 4 := by grind
    rw [hXsq,hYsq] at he
    grind
  have hq : ns x y ≤ (X+Y)*(X+Y) := by
    unfold ns
    rw [← hXsq, ← hYsq]
    have hxy := OrderedRing.mul_nonneg hX hY
    grind
  apply Classical.byContradiction
  intro hn
  have hqgt : (5359/10000:R) < ns x y := by grind
  have hs : (73205/100000:R) < X+Y := by
    apply Classical.byContradiction
    intro hs
    have hsle : X+Y ≤ 73205/100000 := by grind
    have hsqle : (X+Y)*(X+Y) ≤ (73205/100000)*(73205/100000) := by
      have hsum : 0 ≤ X+Y := by grind
      have hfirst := OrderedRing.mul_le_mul_of_nonneg_left hsle hsum
      have hsecond := OrderedRing.mul_le_mul_of_nonneg_right hsle (show 0 ≤ (73205/100000:R) by grind)
      exact le_trans hfirst hsecond
    have hfrac : (73205/100000:R)*(73205/100000:R) < 5359/10000 := by grind
    grind
  have hgt : (5359/10000:R)+2*(73205/100000:R) < ns x y + 2*(X+Y) := by grind
  have heq : (5359/10000:R)+2*(73205/100000:R)=2 := by grind
  rw [heq] at hgt
  grind

def lin (a b x y : R) : R := a*x+b*y
def ca (a b x y : R) : R := (2-ns x y)*a-2*lin a b x y*x
def cb (a b x y : R) : R := (2-ns x y)*b-2*lin a b x y*y

theorem cauchy_unit (a b x y : R) (hu : a*a+b*b=1) :
    lin a b x y * lin a b x y ≤ ns x y := by
  have hcross : 0 ≤ (a*y-b*x)*(a*y-b*x) := by
    have hs := OrderedRing.sq_nonneg (a := a*y-b*x)
    simpa [Semiring.pow_two] using hs
  have hid : (a*x+b*y)*(a*x+b*y)+(a*y-b*x)*(a*y-b*x) =
      (a*a+b*b)*(x*x+y*y) := by grind
  rw [hu] at hid
  unfold lin ns
  grind

theorem coeff_lower_sharp (a b x y : R) (hu : a*a+b*b=1)
    (hf : fit x y) : 3923/10000 ≤ a*ca a b x y+b*cb a b x y := by
  have hlin := cauchy_unit a b x y hu
  have hrad := fit_radius_sharp x y hf
  have he : a*ca a b x y+b*cb a b x y =
      2-ns x y-2*(lin a b x y)*(lin a b x y) := by
    unfold ca cb lin
    unfold ns
    grind
  rw [he]
  have hq : ns x y ≤ (5359/10000:R) := by grind
  calc
    (3923/10000:R) ≤ 2-3*ns x y := by grind
    _ ≤ 2-ns x y-2*(lin a b x y)*(lin a b x y) := by grind

#print axioms fit_radius_sharp
#print axioms cauchy_unit
#print axioms coeff_lower_sharp
end FitSharp42
