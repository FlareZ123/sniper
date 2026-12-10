import Std

set_option warningAsError true
set_option linter.unusedVariables false

namespace IrrationalCardioid74

-- The one-child map has fixed points p and -1-p. Cross-ratio identity,
-- cleared of denominators; valid over any field by the same ring identity.
theorem cross_ratio_cleared (p z : Rat) :
  (p*(1+p)-p*(1+z))*(z+1+p)*(1+p) =
  (-p)*(z-p)*(p*(1+p)+(1+p)*(1+z)) := by grind

-- The affine inverse-averaging map has an explicitly centered contraction.
theorem affine_center (d w b : Rat) :
  (d-1)*w+b-d*b = (d-1)*(w-b) := by grind

def affineSeq (a b w : Rat) : Nat -> Rat
  | 0 => w
  | n+1 => a*affineSeq a b w n+(1-a)*b

theorem affine_iterate (a b w : Rat) (n : Nat) :
  affineSeq a b w n = b+a^n*(w-b) := by
  induction n with
  | zero => simp [affineSeq, Rat.pow_zero]; grind
  | succ n ih =>
    rw [affineSeq, ih, Rat.pow_succ]
    grind

-- A positive concave width on the entire real line must be constant.
-- Here is its rational ordered-field algebraic counterpart. Concavity
-- is expressed by the three-point slope inequality, without division.
theorem positive_concave_constant (W : Rat -> Rat)
    (pos : forall x, 0 < W x)
    (conc : forall a b c : Rat, a < b -> b < c ->
       (b-a)*(W c-W b) <= (c-b)*(W b-W a)) :
    forall a b, W a = W b := by
  have hnoninc : forall a b : Rat, a < b -> W b <= W a := by
    intro a b hab
    by_cases hn : W b <= W a
    · exact hn
    exfalso
    have hgap : 0 < W b-W a := by grind
    let k := (W a)/(W b-W a)+1
    have heq0 : W a/(W b-W a)*(W b-W a)=W a := Rat.div_mul_cancel (by grind)
    have hratio : 0 < W a/(W b-W a) := by
      by_cases h : 0 < W a/(W b-W a)
      · exact h
      · have hm := Rat.mul_le_mul_of_nonneg_right (show W a/(W b-W a) <= 0 by grind) (show 0 <= W b-W a by grind)
        have hp := pos a
        grind
    have hk : 0 < k := by dsimp [k]; grind
    let c := a-k*(b-a)
    have hp : 0 < k*(b-a) := Rat.mul_pos hk (by grind)
    have hca : c < a := by dsimp [c]; grind
    have hs := conc c a b hca hab
    have heq : k*(W b-W a) = W b := by
      dsimp [k]
      have hnz : W b-W a ≠ 0 := by grind
      have hm : W a/(W b-W a)*(W b-W a)=W a := by
        exact Rat.div_mul_cancel hnz
      grind
    have hfactor : (a-c)*(W b-W a)=(b-a)*W b := by dsimp [c]; grind
    rw [hfactor] at hs
    have hd : 0 < W b-W a+W c := by have hh := pos c; grind
    have hh := Rat.mul_pos (show 0 < b-a by grind) hd
    grind
  have hnondec : forall a b : Rat, a < b -> W a <= W b := by
    intro a b hab
    by_cases hn : W a <= W b
    · exact hn
    exfalso
    have hgap : 0 < W a-W b := by grind
    let k := W b/(W a-W b)+1
    have heq0 : W b/(W a-W b)*(W a-W b)=W b := Rat.div_mul_cancel (by grind)
    have hratio : 0 < W b/(W a-W b) := by
      by_cases h : 0 < W b/(W a-W b)
      · exact h
      · have hm := Rat.mul_le_mul_of_nonneg_right (show W b/(W a-W b) <= 0 by grind) (show 0 <= W a-W b by grind)
        have hp := pos b
        grind
    have hk : 0 < k := by dsimp [k]; grind
    let c := b+k*(b-a)
    have hp : 0 < k*(b-a) := Rat.mul_pos hk (by grind)
    have hbc : b < c := by dsimp [c]; grind
    have hs := conc a b c hab hbc
    have heq : k*(W a-W b) = W a := by
      dsimp [k]
      have hnz : W a-W b ≠ 0 := by grind
      have hm : W b/(W a-W b)*(W a-W b)=W b := by
        exact Rat.div_mul_cancel hnz
      grind
    have hfactor : (c-b)*(W b-W a)=-(b-a)*W a := by dsimp [c]; grind
    rw [hfactor] at hs
    have hd : 0 < W a-W b+W c := by have hh := pos c; grind
    have hh := Rat.mul_pos (show 0 < b-a by grind) hd
    grind
  intro a b
  by_cases hab : a < b
  · have h1 := hnoninc a b hab
    have h2 := hnondec a b hab
    grind
  · by_cases hba : b < a
    · have h1 := hnoninc b a hba
      have h2 := hnondec b a hba
      grind
    · have heq : a=b := by grind
      rw [heq]

-- A vertical segment of length delta can fit in a strip of width W,
-- yet its expansion by d cannot. Use an explicit division-free witness.
theorem strip_expansion (d W delta : Rat) (hd : 1 < d) (hW : 0 < W)
    (hdelta : 2*d*delta=(d+1)*W) : 0 < delta /\ delta < W /\ W < d*delta := by
  have h1 := Rat.mul_pos (show 0 < d+1 by grind) hW
  have h2 := Rat.mul_pos (show 0 < d-1 by grind) hW
  have h3 : 0 < 2*d := by grind
  constructor
  · by_cases hn : 0 < delta
    · exact hn
    · have h := Rat.mul_le_mul_of_nonneg_left (show delta <= 0 by grind) (show 0 <= 2*d by grind)
      grind
  constructor
  · by_cases hn : delta < W
    · exact hn
    · have h := Rat.mul_le_mul_of_nonneg_left (show W <= delta by grind) (show 0 <= 2*d by grind)
      grind
  · grind

-- Explicit center and slope of a two-Mobius composition, cleared of
-- denominators. A=(w+t)(1+b), B=b(1+w), H(z)=A(1+z)/(1+z+B).
theorem two_mobius_center (w t b : Rat) :
    (w+t)*(1+b)*(1+w) = (w+t)*(1+w+b*(1+w)) := by grind

theorem two_mobius_difference (A B z w : Rat) :
    A*(1+z)*(1+w+B)-A*(1+w)*(1+z+B)=A*B*(z-w) := by grind

-- Positive real numerator of mu*lambda'(mu)/lambda(mu) on the unit disk.
theorem starlike_numerator (d x r : Rat) (hd : 2 <= d) (hr : 0 <= r)
    (hr1 : r < 1) (hx : x <= r) : 0 < d-(d-1)*x-r*r := by
  have h1 := Rat.mul_pos (show 0 < 1-r by grind) (show 0 < d+r by grind)
  have h2 := Rat.mul_nonneg (show 0 <= d-1 by grind) (show 0 <= r-x by grind)
  grind

#print axioms cross_ratio_cleared
#print axioms affine_center
#print axioms affine_iterate
#print axioms positive_concave_constant
#print axioms strip_expansion
#print axioms two_mobius_center
#print axioms two_mobius_difference
#print axioms starlike_numerator

end IrrationalCardioid74
