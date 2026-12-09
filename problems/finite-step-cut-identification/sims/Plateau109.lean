import Std

namespace Plateau109

/-- The order-interval plateau formula, at two comparable points. The scalar
variables are rational; the analytic argument uses the identical ordered-field
calculation over the reals. -/
def score (p a b : Rat) : Rat := a*p + 1 - b*(1-p)

theorem score_mono (py px ay ax byy bx : Rat)
    (hp0 : 0 ≤ py) (hp1 : px ≤ 1) (hp : py ≤ px)
    (ha0 : 0 ≤ ay) (ha : ay ≤ ax)
    (hb0 : 0 ≤ bx) (hb : bx ≤ byy) :
    score py ay byy ≤ score px ax bx := by
  have hax : 0 ≤ ax := by grind
  have hby : 0 ≤ byy := by grind
  have hz : 0 ≤ 1-px := by grind
  have hdiff : 1-px ≤ 1-py := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right ha hp0
  have h2 := Rat.mul_le_mul_of_nonneg_left hp hax
  have h3 := Rat.mul_le_mul_of_nonneg_right hb hz
  have h4 := Rat.mul_le_mul_of_nonneg_left hdiff hby
  unfold score
  grind

theorem score_strict_iff (py px ay ax byy bx : Rat)
    (hp0 : 0 ≤ py) (hp1 : px ≤ 1) (hp : py < px)
    (ha0 : 0 ≤ ay) (ha : ay ≤ ax)
    (hb0 : 0 ≤ bx) (hb : bx ≤ byy) :
    score py ay byy < score px ax bx ↔ 0 < ax ∨ 0 < byy := by
  have hax : 0 ≤ ax := by grind
  have hby : 0 ≤ byy := by grind
  have hz : 0 ≤ 1-px := by grind
  have hdiff : 1-px < 1-py := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right ha hp0
  have h2 := Rat.mul_le_mul_of_nonneg_left (show py ≤ px by grind) hax
  have h3 := Rat.mul_le_mul_of_nonneg_right hb hz
  have h4 := Rat.mul_le_mul_of_nonneg_left (show 1-px ≤ 1-py by grind) hby
  constructor
  · intro hs
    by_cases hn : 0 < ax ∨ 0 < byy
    · exact hn
    ·
      have hxa : ax = 0 := by grind
      have hya : ay = 0 := by grind
      have hyb : byy = 0 := by grind
      have hxb : bx = 0 := by grind
      simp [score,hxa,hya,hyb,hxb] at hs
  · intro h
    rcases h with h | h
    · have h5 := Rat.mul_lt_mul_of_pos_left hp h
      unfold score
      grind
    · have h5 := Rat.mul_lt_mul_of_pos_left hdiff h
      unfold score
      grind

theorem score_equal_iff (py px ay ax byy bx : Rat)
    (hp0 : 0 ≤ py) (hp1 : px ≤ 1) (hp : py < px)
    (ha0 : 0 ≤ ay) (ha : ay ≤ ax)
    (hb0 : 0 ≤ bx) (hb : bx ≤ byy) :
    score py ay byy = score px ax bx ↔ ax = 0 ∧ byy = 0 := by
  have hm := score_mono py px ay ax byy bx hp0 hp1 (show py ≤ px by grind) ha0 ha hb0 hb
  have hs := score_strict_iff py px ay ax byy bx hp0 hp1 hp ha0 ha hb0 hb
  grind

/-- The midpoint-plus-vertices splitting removes exactly the mass min(p,q)
from two coordinates, preserving both barycentric means. -/
theorem midpoint_split (p q : Rat) (hp : 0 ≤ p) (hq : 0 ≤ q) :
    let m := if p ≤ q then p else q
    0 ≤ 2*m ∧ 0 ≤ p-m ∧ 0 ≤ q-m ∧
    (p-m) + (2*m)/2 = p ∧ (q-m) + (2*m)/2 = q ∧
    (p-m)+(q-m)+2*m = p+q := by
  dsimp
  by_cases h : p ≤ q
  · simp [h]
    grind
  · have h' : q ≤ p := by grind
    simp [h]
    grind

/-- Call-function strict curvature for a uniform [0,1] variable: the second
finite difference is strictly positive on any nonzero symmetric interval. -/
def callUniform (t : Rat) : Rat := (1-t)*(1-t)/2

theorem uniform_second_difference (t d : Rat) :
    callUniform (t-d) + callUniform (t+d) - 2*callUniform t = d*d := by
  unfold callUniform
  grind

theorem uniform_not_affine (t d : Rat) (hd : 0 < d) :
    callUniform (t-d) + callUniform (t+d) > 2*callUniform t := by
  have h := uniform_second_difference t d
  have hpos := Rat.mul_pos hd hd
  grind

/-- A finite atomic call curve is affine on any interval avoiding its atoms. -/
def atomCall (a t : Rat) : Rat := if t < a then a-t else 0

def finiteCall (xs : List (Rat × Rat)) (t : Rat) : Rat :=
  match xs with
  | [] => 0
  | z :: zs => z.2 * atomCall z.1 t + finiteCall zs t

theorem atom_call_affine (a t d : Rat) (hd : 0 ≤ d)
    (h : a ≤ t-d ∨ t+d ≤ a) :
    atomCall a (t-d) + atomCall a (t+d) = 2*atomCall a t := by
  rcases h with h | h
  · have h1 : ¬ t-d < a := by grind
    have h2 : ¬ t+d < a := by grind
    have h3 : ¬ t < a := by grind
    simp [atomCall,h1,h2,h3]; grind
  · unfold atomCall
    split <;> split <;> split <;> grind

theorem finite_call_affine (xs : List (Rat × Rat)) (t d : Rat)
    (hd : 0 ≤ d)
    (h : ∀ z ∈ xs, z.1 ≤ t-d ∨ t+d ≤ z.1) :
    finiteCall xs (t-d) + finiteCall xs (t+d) = 2*finiteCall xs t := by
  induction xs with
  | nil => simp [finiteCall]; grind
  | cons z zs ih =>
    have hz := atom_call_affine z.1 t d hd (h z (by simp))
    have hzs := ih (fun v hv => h v (by simp [hv]))
    simp only [finiteCall]
    grind

theorem finite_call_not_uniform (xs : List (Rat × Rat)) (t d : Rat)
    (hd : 0 < d)
    (h : ∀ z ∈ xs, z.1 ≤ t-d ∨ t+d ≤ z.1) :
    ¬ (finiteCall xs (t-d) = callUniform (t-d) ∧
       finiteCall xs t = callUniform t ∧
       finiteCall xs (t+d) = callUniform (t+d)) := by
  have ha := finite_call_affine xs t d (by grind) h
  have hu := uniform_not_affine t d hd
  grind

/-- The uniform variable and its upper-half conditional average have the
same call curve below one half. Integrals giving these formulas are analytic. -/
theorem half_average_call (t : Rat) :
    (1/2-t)*(1/2-t)/2 + (3/4-t)/2 = callUniform t := by
  unfold callUniform
  grind

theorem rank_one_norm_loss :
    (1/3 : Rat)^2 > (1/24 + 9/32)^2 := by grind

#print axioms score_mono
#print axioms score_strict_iff
#print axioms score_equal_iff
#print axioms midpoint_split
#print axioms uniform_second_difference
#print axioms uniform_not_affine
#print axioms atom_call_affine
#print axioms finite_call_affine
#print axioms finite_call_not_uniform
#print axioms half_average_call
#print axioms rank_one_norm_loss
end Plateau109
