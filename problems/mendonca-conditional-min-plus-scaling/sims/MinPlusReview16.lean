import Std

namespace MinPlusReview16

-- Exact finite weighted-pair model of the clipping estimate. The indices can
-- represent all atoms below the given finite threshold, with c the crossing
-- indicator. No probability normalization is assumed until the last lemma.
def mass (w : Nat → Rat) : List Nat → Rat
  | [] => 0
  | i::xs => w i + mass w xs

def row (c : Nat → Nat → Bool) (w : Nat → Rat) (i : Nat) : List Nat → Rat
  | [] => 0
  | j::ys => (if c i j then w j else 0) + row c w i ys

def cross (c : Nat → Nat → Bool) (w : Nat → Rat) : List Nat → List Nat → Rat
  | [], _ => 0
  | i::xs, ys => w i * row c w i ys + cross c w xs ys

def retained (w v : Nat → Rat) : Prop := ∀ i, 0 ≤ v i ∧ v i ≤ w i

theorem mass_bounds (w v : Nat → Rat) (h : retained w v) (xs : List Nat) :
    0 ≤ mass v xs ∧ mass v xs ≤ mass w xs := by
  induction xs with
  | nil => simp [mass] <;> grind
  | cons i xs ih =>
    have hi := h i
    simp only [mass]
    grind

theorem row_bounds (c : Nat → Nat → Bool) (w v : Nat → Rat)
    (h : retained w v) (i : Nat) (ys : List Nat) :
    0 ≤ row c v i ys ∧ row c v i ys ≤ mass v ys ∧
      0 ≤ row c w i ys - row c v i ys ∧
      row c w i ys - row c v i ys ≤ mass w ys - mass v ys := by
  induction ys with
  | nil => simp [row, mass] <;> grind
  | cons j ys ih =>
    have hj := h j
    simp only [row, mass]
    cases c i j <;> simp <;> grind

theorem cross_loss (c : Nat → Nat → Bool) (w v : Nat → Rat)
    (h : retained w v) (xs ys : List Nat) :
    0 ≤ cross c w xs ys - cross c v xs ys ∧
    cross c w xs ys - cross c v xs ys ≤ mass w xs * mass w ys - mass v xs * mass v ys := by
  induction xs with
  | nil => simp [cross, mass] <;> grind
  | cons i xs ih =>
    have hi := h i
    have hwi : 0 ≤ w i := by grind
    have hb := row_bounds c w v h i ys
    have h1 := Rat.mul_nonneg (by grind : 0 ≤ w i-v i) hb.1
    have h2 := Rat.mul_nonneg hwi hb.2.2.1
    have h3 := Rat.mul_le_mul_of_nonneg_left hb.2.1 (by grind : 0 ≤ w i-v i)
    have h4 := Rat.mul_le_mul_of_nonneg_left hb.2.2.2 hwi
    simp only [cross, mass]
    grind

theorem clipped_crossing (c : Nat → Nat → Bool) (w v : Nat → Rat)
    (h : retained w v) (xs : List Nat) (delta : Rat)
    (hprob : mass w xs ≤ 1) (hdelta : mass w xs - mass v xs ≤ delta) :
    0 ≤ cross c w xs xs - cross c v xs xs ∧
      cross c w xs xs - cross c v xs xs ≤ 2*delta := by
  have hb := mass_bounds w v h xs
  have hd : 0 ≤ mass w xs-mass v xs := by grind
  have he : 0 ≤ delta := by grind
  have hf := cross_loss c w v h xs xs
  have hm := Rat.mul_le_mul_of_nonneg_left (by grind : mass w xs+mass v xs ≤ 2) hd
  grind

-- Reaction term and scalar stability with an arbitrary nonnegative bound b
-- on |1-2p| (the actual bound used by the paper is equality).
def reaction (x : Rat) := x*(1-x)

def step (R p x D : Rat) := x+R*(1-2*p)*reaction x-R*p*D

theorem reaction_lipschitz (x y : Rat) (hx : 0 ≤ x) (hxy : x ≤ y) (hy : y ≤ 1) :
    -(y-x) ≤ reaction y-reaction x ∧ reaction y-reaction x ≤ y-x := by
  have h1 := Rat.mul_nonneg (by grind : 0 ≤ y-x) (by grind : 0 ≤ x+y)
  have h2 := Rat.mul_nonneg (by grind : 0 ≤ y-x) (by grind : 0 ≤ 2-x-y)
  unfold reaction
  grind

theorem reaction_signed (x y p b : Rat) (hx : 0 ≤ x) (hxy : x ≤ y) (hy : y ≤ 1)
    (hb1 : 1-2*p ≤ b) (hb2 : -(1-2*p) ≤ b) :
    (1-2*p)*(reaction y-reaction x) ≤ b*(y-x) := by
  have h := reaction_lipschitz x y hx hxy hy
  have hd : 0 ≤ y-x := by grind
  by_cases hp : 0 ≤ 1-2*p
  · have h1 := Rat.mul_le_mul_of_nonneg_left h.2 hp
    have h2 := Rat.mul_le_mul_of_nonneg_right hb1 hd
    grind
  · have hp' : 0 ≤ -(1-2*p) := by grind
    have h1 := Rat.mul_le_mul_of_nonneg_left h.1 hp'
    have h2 := Rat.mul_le_mul_of_nonneg_right hb2 hd
    grind

theorem clipped_stability (R p b G H eta delta Dg Dh : Rat)
    (hR0 : 0 ≤ R) (hR1 : R ≤ 1) (hp0 : 0 ≤ p) (_hp1 : p ≤ 1)
    (hb1 : 1-2*p ≤ b) (hb2 : 2*p-1 ≤ b)
    (hG : 0 ≤ G) (hGH : G ≤ H) (hH : H ≤ 1)
    (hd : 0 ≤ delta) (hclip : H-G = eta-delta) (hcross : Dg-Dh ≤ 2*delta) :
    step R p H Dh - step R p G Dg ≤ (1+R*b)*eta := by
  have hb2' : -(1-2*p) ≤ b := by grind
  have hr := reaction_signed G H p b hG hGH hH hb1 hb2'
  have hr2 := Rat.mul_le_mul_of_nonneg_left hr hR0
  have hRp := Rat.mul_nonneg hR0 hp0
  have hc := Rat.mul_le_mul_of_nonneg_left hcross hRp
  have hcoef := Rat.mul_le_mul_of_nonneg_left (by grind : 2*p-b ≤ 1) hR0
  have hlast := Rat.mul_nonneg (by grind : 0 ≤ 1+R*b-2*R*p) hd
  have hclip2 := congrArg (fun z : Rat => R*b*z) hclip
  unfold step
  grind

-- The positivity probability and the conditional mixture weights of a
-- binary min-plus recursion, before division by the new positivity mass.
def positive (p r : Rat) := r*r+2*p*r*(1-r)

theorem logistic_identity (p r : Rat) :
    positive p r = r-(1-2*p)*r*(1-r) := by
  unfold positive
  grind

theorem positive_bounds (p r : Rat) (hp0 : 0 ≤ p) (hp1 : p ≤ 1)
    (hr0 : 0 < r) (hr1 : r ≤ 1) : 0 < positive p r ∧ r*r ≤ positive p r ∧ positive p r ≤ 1 := by
  have h1 := Rat.mul_pos hr0 hr0
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg (by grind : 0 ≤ 2*p) (by grind : 0 ≤ r)) (by grind : 0 ≤ 1-r)
  have h3 := Rat.mul_nonneg (Rat.mul_nonneg (by grind : 0 ≤ 2*(1-p)) (by grind : 0 ≤ r)) (by grind : 0 ≤ 1-r)
  have h4 := Rat.mul_nonneg (by grind : 0 ≤ 1-r) (by grind : 0 ≤ 1-r)
  unfold positive
  grind

-- If the sum/min mixture uses the same p after conditioning on both children
-- positive, then the remaining positive events act as the identity (unary).
theorem conditional_weights (p r R q : Rat)
    (hq : q = positive p r) (hR : q*R = r*r) :
    q*(1-R)=2*p*r*(1-r) ∧ q*R*p=p*r*r ∧ q*R*(1-p)=(1-p)*r*r := by
  unfold positive at hq
  grind

-- Uniform Gamma barrier: the algebraic part of the one-step scale estimate.
-- z is sigma^2; t and u are 1+s and 1+s+R. The hypotheses imply
-- 10/z <= 1/(8u), expressed without divisions.
theorem gamma_scale (z t u : Rat) (ht : 0 < t) (_hu : 0 < u)
    (hz : 256*t ≤ z) (hu2 : u ≤ 2*t) : 0 < z ∧ 80*u ≤ z := by
  grind

theorem gamma_domination (R p beta h y e z u : Rat)
    (hR : 0 ≤ R) (_hp0 : 0 ≤ p) (hp1 : p ≤ 1) (_hb : 0 ≤ beta)
    (_hh : 0 ≤ h) (he0 : 0 ≤ e) (he1 : e ≤ 1)
    (hz : 0 < z) (hu : 0 < u) (hscale : 80*u ≤ z) :
    (8*u*z)*(R*y*y*e*(2*beta*h+1/(8*u)) -
      (R*beta*h*2*y*y*e+R*p*10*y*y*e*e/z)) ≥ 0 := by
  have hy : 0 ≤ y*y := by
    rcases (Rat.le_total (a:=0) (b:=y)) with h0|h0
    · exact Rat.mul_nonneg h0 h0
    · have h1 := Rat.mul_nonneg (by grind : 0 ≤ -y) (by grind : 0 ≤ -y)
      grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hp1 he0
  have h2 := Rat.mul_le_mul_of_nonneg_left (by grind : p*e ≤ 1) (by grind : 0 ≤ 80*u)
  have h3 := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hR hy) he0) (by grind : 0 ≤ z-80*u*p*e)
  have hzu : (8*u)*(1/(8*u))=1 := by
    grind
  have hzi : z*(1/z)=1 := by
    grind
  have hzz : z/z=1 := by grind
  grind

-- Separated PDE identity: no calculus in this lemma. The derivative data
-- supplied by the analytic sine/sinh formulas are exactly the hypotheses.
theorem separated_pde (a lambda f g fp gp : Rat)
    (hg : gp=lambda*(1-g)) (hf : a*fp*fp=lambda*f*(1-f)) :
    -f*gp = lambda*f*(g-f)-a*fp*fp := by grind

-- Independently checked first-order amplitude integrals for the scaled
-- quantile expansion. Here a denotes sqrt(pi^2/12); integral values are
-- elementary analytic inputs.
theorem amplitude_slope (a i1 i2 : Rat) (h1 : i1=2/3) (h2 : i2=2/5) :
    -2*a*(i1/2-i2/3) = -2*a/5 := by grind

#print axioms mass_bounds
#print axioms row_bounds
#print axioms cross_loss
#print axioms clipped_crossing
#print axioms reaction_lipschitz
#print axioms reaction_signed
#print axioms clipped_stability
#print axioms logistic_identity
#print axioms positive_bounds
#print axioms conditional_weights
#print axioms gamma_scale
#print axioms gamma_domination
#print axioms separated_pde
#print axioms amplitude_slope
end MinPlusReview16
