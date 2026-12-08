import Std
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

/-! Ordered-field scalar certificates for the fivefold chord theorem.
Geometry, support-function interpretation and real trigonometry are analytic. -/
section
variable {R : Type} [Lean.Grind.Field R] [Lean.Grind.IsCharP R 0]

def fivefoldPoly (c x : R) : R :=
  (9/4-7*c/2)*x*x+(5*c-19/4)*x+c+1/2

theorem fivefold_rc (c : R) (h : c*c = c/2+1/4) : (c-1/2)*c = 1/4 := by
  grind

theorem fivefold_ss (c s : R) (hc : c*c = c/2+1/4) (hs : s*s = 1-c*c) :
    (2*s*c)*s = c-1/4 := by grind

theorem fivefold_L (c s x : R) (hc : c*c = c/2+1/4) (hs : s*s = 1-c*c) :
    (2*s*c)*s+(c-1/2)*(x-c)=(c-1/2)*(1+x) := by grind

theorem fivefold_basefactor (c x : R) (h : c*c = c/2+1/4) :
    (5/2-c)*x*x-7*x/4+c-1/2 =
    (x-c)*((5/2-c)*x-2*(1-c)) := by grind

theorem fivefold_quadratic (c x : R) (h : c*c = c/2+1/4) :
    2*(1+x)*((c-1)*x+1/2) - ((5/2-c)*x-2*(1-c))*((c-1/2)*(1+x)+(c-1)*x+1/2) =
    fivefoldPoly c x := by unfold fivefoldPoly; grind

theorem fivefold_endpoint1 (c : R) : fivefoldPoly c 1 = 5*c/2-2 := by
  unfold fivefoldPoly; grind

theorem fivefold_endpointc (c : R) (hc : c*c=c/2+1/4) :
    fivefoldPoly c c = 15*(1-c)/8 := by unfold fivefoldPoly; grind

theorem fivefold_decreasing_factor (c x : R) :
    fivefoldPoly c x - fivefoldPoly c 1 =
    (1-x)*((7*c/2-9/4)*(x+1)+19/4-5*c) := by
  unfold fivefoldPoly; grind

theorem fivefold_leg_difference (c s x a t C w S r m : R)
    (ht : t=x-c) (hw : w=(1-x)/2) (hC : C=1+x)
    (hm : S*m=x*r+w) (hsr : S*S+r*r=1) :
    C*((x+w*r)*(S*a+r*t)-S*(c*a+s*t+w*(r*a-S*t))) =
    C*t*S*(a-s+m) := by grind
end

section
variable {R : Type} [Lean.Grind.Field R] [Lean.Grind.IsCharP R 0]
  [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [Lean.Grind.OrderedRing R]

theorem fivefold_poly_positive (c x : R) (cl : 4/5<c) (cu : c<81/100)
    (xl : c<=x) (xu : x<=1) : 0<fivefoldPoly c x := by
  have h1 : 0 < 5*c/2-2 := by grind
  have h2 : 0 < 7*c/2-9/4 := by grind
  have h3 : 0 < x+1 := by grind
  have h4 : 0 < (7*c/2-9/4)*(x+1) := by
    have := Lean.Grind.OrderedRing.mul_lt_mul_of_pos_left h3 h2
    grind
  have h5 : 0 < (7*c/2-9/4)*(x+1)+19/4-5*c := by grind
  have h6 : 0 <= 1-x := by grind
  have h7 : 0 <= (1-x)*((7*c/2-9/4)*(x+1)+19/4-5*c) := by
    rcases (show 0=1-x ∨ 0<1-x by grind) with h | h
    · grind
    · have := Lean.Grind.OrderedRing.mul_lt_mul_of_pos_right h h5
      grind
  have h8 := fivefold_decreasing_factor c x
  have h9 := fivefold_endpoint1 c
  grind

theorem fivefold_kr (c : R) (hc : c*c=c/2+1/4) (cl : 4/5<c) (cu : c<81/100) :
    1 < (6*c-3/2)*(c-1/2) := by
  have he : (6*c-3/2)*(c-1/2)=9/4-3*c/2 := by grind
  grind

-- The elementary piecewise-linear lower bound, stated by its two branches.
theorem fivefold_piecewise_lower_le (K p z l : R) (hK : 0<=K) (hp : 0<=p)
    (hz : 0<=z) (hl : 0<=l) (hkp : K<=p) (hzl : z<=l) :
    K*l <= K*z+p*(l-z) := by
  have hmul : 0<=(p-K)*(l-z) := by
    by_cases h0 : p=K
    · grind
    by_cases h1 : l=z
    · grind
    have hh : 0<p-K := by grind
    have hh' : 0<l-z := by grind
    have := Lean.Grind.OrderedRing.mul_lt_mul_of_pos_left hh' hh
    grind
  grind

theorem fivefold_piecewise_lower_ge (K z l : R) (hK : 0<=K) (hlz : l<=z) :
    K*l <= K*z := by
  by_cases h0 : K=0
  · grind
  by_cases h1 : l=z
  · grind
  have hlt : 0<z-l := by grind
  have hk : 0<K := by grind
  have := Lean.Grind.OrderedRing.mul_lt_mul_of_pos_left hlt hk
  grind
end
#print axioms fivefold_quadratic
#print axioms fivefold_poly_positive
#print axioms fivefold_leg_difference
#print axioms fivefold_piecewise_lower_le
#print axioms fivefold_piecewise_lower_ge
