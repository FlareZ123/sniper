import Std

namespace BeattyExpansion46

-- A finite p-cycle in a prime-power factor: its integer indices sum exactly.
def lineSum (n v : Nat) : Nat → Nat
  | 0 => 0
  | p+1 => lineSum n v p + (v+p*n)

theorem lineSum_double (n v p : Nat) :
    2*lineSum n v p = 2*p*v+n*p*(p-1) := by
  induction p with
  | zero => simp [lineSum]
  | succ p ih =>
    cases p with
    | zero => simp [lineSum]
    | succ p =>
      simp only [lineSum] at ih ⊢
      grind

-- Cost bound in the circle averaging lemma, after normalizing measure.
theorem measure_growth (s x e loss : Rat) (p : Nat)
    (hs : 0 < s) (hlo : s ≤ x) (hhi : x ≤ 1-s)
    (he : e ≤ s/2) (havg : x*(1-x-e) ≤ 2*(p:Rat)*loss) :
    x*(1-x) ≤ 4*(p:Rat)*loss := by
  have hx : 0 ≤ x := by grind
  have hh : (1-x)/2 ≤ 1-x-e := by grind
  have hm := Rat.mul_le_mul_of_nonneg_left hh hx
  grind

-- An increase of c*x*(1-x) multiplies the odds by at least 1+c.
-- Cross-multiplied form avoids division by zero.
theorem odds_growth (x y c : Rat)
    (hx : 0 ≤ x) (hxy : x ≤ y) (hc : 0 ≤ c)
    (hy : x+c*x*(1-x) ≤ y) :
    (1+c)*x*(1-y) ≤ y*(1-x) := by
  have hc' : 0 ≤ c*x := Rat.mul_nonneg hc hx
  have h1 : 1-y ≤ 1-x := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_left h1 hc'
  grind

-- If 0<s<=1/2 and s<=x<=1-s, the logistic numerator never vanishes.
theorem logistic_floor (s x : Rat) (_hs : 0 ≤ s)
    (hlo : s ≤ x) (hhi : x ≤ 1-s) : s*(1-s) ≤ x*(1-x) := by
  have h1 : 0 ≤ x-s := by grind
  have h2 : 0 ≤ 1-s-x := by grind
  have h3 := Rat.mul_nonneg h1 h2
  grind

-- Integer-lift obstruction for the original A61 four-branch argument.
theorem four_branch (a b c d q : Rat) (z : Int)
    (hq : 3/8 < q) (ha : q<a ∧ a<1-q) (hb : q<b ∧ b<1-q)
    (hc : q<c ∧ c<1-q) (hd : q<d ∧ d<1-q)
    (he : a+c-b-d = (z:Rat)+1/2) : False := by
  have hl : -1/2 < a+c-b-d := by grind
  have hu : a+c-b-d < 1/2 := by grind
  have hzl : (-1:Rat) < (z:Rat) := by grind
  have hzu : (z:Rat) < 0 := by grind
  have h1 : -1 < z := by
    have hz : ((-1:Int):Rat) < (z:Rat) := by simpa using hzl
    exact_mod_cast hz
  have h2 : z < 0 := by exact_mod_cast hzu
  omega

#print axioms lineSum_double
#print axioms measure_growth
#print axioms odds_growth
#print axioms logistic_floor
#print axioms four_branch
end BeattyExpansion46
