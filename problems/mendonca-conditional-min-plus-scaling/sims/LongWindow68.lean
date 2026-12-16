import Std

/-! Finite rational identities and arbitrary-list inequalities for the long
signed min-plus window. Analytic asymptotic estimates are not formalized. -/
namespace LongWindow68

/-- The probability coordinate update for the first positive integer atom,
where `a=(1+b)/2` and `b=a*t` is the stationary equation. -/
def atomStep (a b R u : Rat) : Rat := u + b*R*u - a*R*u*u

theorem stationaryFactor (a b R u t : Rat) (h : b=a*t) :
    atomStep a b R u - t = (u-t)*(1-a*R*u) := by
  unfold atomStep
  grind

theorem relativeFactor (a b R u t : Rat) (h : b=a*t) :
    atomStep a b R u = u*(1-a*R*(u-t)) := by
  unfold atomStep
  grind

theorem stationaryInterval (a b R u t : Rat)
    (ha : 0 <= a) (ha1 : a <= 1) (hR : 0 <= R) (hR1 : R <= 1)
    (ht : 0 <= t) (htu : t <= u) (hu : u <= 1) (h : b=a*t) :
    t <= atomStep a b R u ∧ atomStep a b R u <= u := by
  have hu0 : 0 <= u := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right ha1 hR
  have h2 := Rat.mul_nonneg ha hR
  have h3 := Rat.mul_le_mul_of_nonneg_right hR1 hu0
  have h4 := Rat.mul_le_mul_of_nonneg_right h1 hu0
  have h5 : 0 <= 1-a*R*u := by grind
  have h6 := Rat.mul_nonneg (show 0 <= u-t by grind) h5
  have h7 := Rat.mul_nonneg (Rat.mul_nonneg h2 hu0) (show 0 <= u-t by grind)
  have hf := stationaryFactor a b R u t h
  have hg := relativeFactor a b R u t h
  grind

/-- The exact multiplicative correction to the stationary-relative coordinate
w = 1-t/u, cleared of its positive denominator. -/
theorem stationaryRelative (a b R u t w wp up : Rat)
    (h : b=a*t) (hs : up=atomStep a b R u)
    (hw : w*u=u-t) (hwp : wp*up=up-t) (hu : u != 0) :
    wp*(1-a*R*(u-t)) = w*(1-a*R*u) := by
  have hf := stationaryFactor a b R u t h
  have hg := relativeFactor a b R u t h
  have hprod : u*(wp*(1-a*R*(u-t))-w*(1-a*R*u))=0 := by grind
  exact by grind

/-- For x=bR and y=Rv, the residual h=x*y/((1-x)(1-y))
is exact; this avoids taking differences of almost equal probabilities. -/
theorem transientCorrection (x y h w wp : Rat)
    (hh : h*(1-x)*(1-y)=x*y)
    (hw : wp*(1-y)=w*(1-x-y)) (hy : y != 1) :
    wp = w*(1-x)*(1-h) := by
  have hf : (wp-w*(1-x)*(1-h))*(1-y)=0 := by grind
  grind

theorem relativeContraction (x y w wp : Rat)
    (hx : 0 <= x) (hy : 0 <= y) (hy1 : y < 1)
    (hw0 : 0 <= w) (hxy : x+y <= 1)
    (hw : wp*(1-y)=w*(1-x-y)) :
    0 <= wp ∧ wp <= w*(1-x) := by
  have hz : 0 < 1-y := by grind
  have h1 := Rat.mul_nonneg hw0 (show 0 <= 1-x-y by grind)
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg hw0 hx) hy
  constructor
  · apply Rat.le_of_mul_le_mul_left (c:=1-y) _ hz
    grind
  · apply Rat.le_of_mul_le_mul_left (c:=1-y) _ hz
    grind

/-- Positive- and negative-bias clocks are controlled by telescoping the
linear multiplier. This is a one-step induction invariant. -/
theorem clockPositiveStep (b A B R xi : Rat)
    (hb : 0 <= b) (hA : 0 <= A) (hR : 0 <= R) (hR1 : R <= 1)
    (h : xi*(1+b*R)=(1+b)*R*A)
    (hlo : A-1 <= b*B) (hhi : b*B <= (1+b)*(A-1)) :
    A*(1+b*R)-1 <= b*(B+xi) ∧
      b*(B+xi) <= (1+b)*(A*(1+b*R)-1) := by
  have hbr := Rat.mul_nonneg hb hR
  have hden : 0 < 1+b*R := by grind
  have h1 := Rat.mul_nonneg (Rat.mul_nonneg hb hR) (show 0 <= 1-R by grind)
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg hA hb) h1
  have h3 := Rat.mul_nonneg (Rat.mul_nonneg hA hR) hbr
  have hlow : R*A <= xi := by
    apply Rat.le_of_mul_le_mul_left (c:=1+b*R) _ hden
    have h4 := Rat.mul_nonneg (Rat.mul_nonneg hA hR) (show 0 <= b-b*R by
      have := Rat.mul_le_mul_of_nonneg_left hR1 hb
      grind)
    grind
  have hhigh : xi <= (1+b)*R*A := by
    apply Rat.le_of_mul_le_mul_left (c:=1+b*R) _ hden
    have h5 := Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= 1+b by grind) hR) hA
    have := Rat.mul_nonneg h5 hbr
    grind
  have hl := Rat.mul_le_mul_of_nonneg_left hlow hb
  have hh := Rat.mul_le_mul_of_nonneg_left hhigh hb
  grind

theorem clockNegativeStep (b A B R xi : Rat)
    (hb : 0 <= b) (hb1 : b < 1) (hA : 0 <= A)
    (hR : 0 <= R) (hR1 : R <= 1)
    (h : xi*(1-b*R)=(1-b)*R*A)
    (hlo : (1-b)*(1-A) <= b*B) (hhi : b*B <= 1-A) :
    (1-b)*(1-A*(1-b*R)) <= b*(B+xi) ∧
      b*(B+xi) <= 1-A*(1-b*R) := by
  have hbr := Rat.mul_nonneg hb hR
  have hbr1 := Rat.mul_le_mul_of_nonneg_left hR1 hb
  have hden : 0 < 1-b*R := by grind
  have hRA := Rat.mul_nonneg hR hA
  have hm := Rat.mul_nonneg (show 0 <= 1-b by grind) hRA
  have hl : (1-b)*R*A <= xi := by
    apply Rat.le_of_mul_le_mul_left (c:=1-b*R) _ hden
    have := Rat.mul_nonneg hm hbr
    grind
  have hh : xi <= R*A := by
    apply Rat.le_of_mul_le_mul_left (c:=1-b*R) _ hden
    have := Rat.mul_nonneg hRA (show 0 <= b-b*R by grind)
    grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hl hb
  have h2 := Rat.mul_le_mul_of_nonneg_left hh hb
  grind

/-- Uniform inverse-square comparison: alpha^2*gamma >= 1 when each
x=bR lies in [0,1/2], independently of the number of layers. -/
theorem multiplierOne (x : Rat) (hx : 0 <= x) (hx1 : x <= 1/2) :
    1 <= (1+x)*(1+x)*(1-x) := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hx1 hx
  have h2 : 0 <= 1-x-x*x := by grind
  have h3 := Rat.mul_nonneg hx h2
  grind

def alpha (xs : List Rat) : Rat := (xs.map (fun x => 1+x)).prod
def gamma (xs : List Rat) : Rat := (xs.map (fun x => 1-x)).prod

theorem inverseSquareProduct (xs : List Rat)
    (h : ∀ x ∈ xs, 0 <= x ∧ x <= 1/2) :
    1 <= alpha xs * alpha xs * gamma xs := by
  induction xs with
  | nil => simp [alpha, gamma]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs : ∀ y ∈ xs, 0 <= y ∧ y <= 1/2 := by
      intro y hy
      exact h y (by simp [hy])
    have hi := ih hs
    have hm := multiplierOne x hx.1 hx.2
    have hp : 0 <= alpha xs * alpha xs * gamma xs := by grind
    have hprod := Rat.mul_le_mul_of_nonneg_right hm hp
    simp only [alpha, gamma, List.map_cons, List.prod_cons] at *
    grind

/-- Exact reciprocal residual when the clock is shifted by its mesh term. -/
theorem reciprocalRemainder (r u v L : Rat)
    (hu : r*u=1) (hv : (r+L)*v=1) :
    r*r*(v-u)+L = L*L*v := by
  grind

#print axioms stationaryFactor
#print axioms relativeFactor
#print axioms stationaryInterval
#print axioms stationaryRelative
#print axioms transientCorrection
#print axioms relativeContraction
#print axioms clockPositiveStep
#print axioms clockNegativeStep
#print axioms multiplierOne
#print axioms inverseSquareProduct
#print axioms reciprocalRemainder
end LongWindow68
