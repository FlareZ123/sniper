import Lean

namespace PerimeterStrips144

-- Rational arithmetic underlying the real-plane construction. Existence of
-- the real parameters and Euclidean convexity are proved in the manuscript.
def sumN (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => sumN f n + f n

def delta (z : Nat → Rat) (i : Nat) : Rat := z (i+1) - z i

def avg (g : Nat → Rat) (i : Nat) : Rat := (g i + g (i+1))/2

def lower (z g : Nat → Rat) (i : Nat) : Rat := avg g i - delta z i/2

def upper (z g : Nat → Rat) (i : Nat) : Rat := avg g i + delta z i/2

theorem width_pos (z g : Nat → Rat) (i : Nat)
    (h1 : -(g i + g (i+1)) < delta z i)
    (h2 : delta z i < g i + g (i+1)) :
    0 < lower z g i ∧ 0 < upper z g i := by
  unfold lower upper avg
  grind

theorem local_widths (z g : Nat → Rat) (i : Nat) :
    lower z g i + upper z g i = g i + g (i+1) ∧
    upper z g i - lower z g i = delta z i := by
  unfold lower upper avg
  grind

theorem global_widths (z g : Nat → Rat) (n : Nat) :
    sumN (lower z g) n = sumN (avg g) n - (z n-z 0)/2 ∧
    sumN (upper z g) n = sumN (avg g) n + (z n-z 0)/2 := by
  induction n with
  | zero => simp [sumN] <;> grind
  | succ n ih =>
    rcases ih with ⟨hl,hu⟩
    simp only [sumN,hl,hu,lower,upper,delta]
    grind

theorem endpoints (z g : Nat → Rat) (n : Nat)
    (hz : z n = z 0) (hg : sumN (avg g) n = 1) :
    sumN (lower z g) n = 1 ∧ sumN (upper z g) n = 1 := by
  have h := global_widths z g n
  grind

theorem side_shift (z g : Nat → Rat) (n : Nat) :
    sumN (upper z g) n - sumN (lower z g) n = z n - z 0 := by
  have h := global_widths z g n
  grind

theorem perimeter_identity (A P : Rat) (z g f : Nat → Rat) (i : Nat)
    (h1 : A*g i = P/2-f i) (h2 : A*g (i+1) = P/2-f (i+1)) :
    A*(lower z g i+upper z g i)+f i+f (i+1)=P := by
  have h := (local_widths z g i).1
  rw [h]
  grind

-- Climb recurrence: a strictly increasing displacement step has size
-- k times the sum of deficits at its two endpoints.
theorem climb_budget (k : Rat) (z g : Nat → Rat) (n : Nat)
    (h : ∀ i, i < n → delta z i = k*(g i+g (i+1))) :
    2*k*sumN (avg g) n = z n-z 0 := by
  induction n with
  | zero => simp [sumN] <;> grind
  | succ n ih =>
    have hp : ∀ i, i < n → delta z i = k*(g i+g (i+1)) := by
      intro i hi
      exact h i (by omega)
    have hh := ih hp
    have hs := h n (by omega)
    simp only [sumN,avg,delta] at *
    grind

theorem climb_admissible (k u v d : Rat) (hk0 : 0 < k) (hk1 : k < 1)
    (huv : 0 < u+v) (hd : d = k*(u+v)) :
    0 < d ∧ d < u+v := by
  have h0 := Rat.mul_pos hk0 huv
  have h1 := Rat.mul_pos (a := 1-k) (b := u+v) (by grind) huv
  grind

-- Budget after a mirrored ascent. The odd case has one plateau of cost g.
-- zStar/k < 1 is the key uniform bound; no convergence is needed.
theorem mirrored_budget (k zStar z g S : Rat)
    (hk0 : 0 < k) (hk1 : k < 1) (hs : zStar < k) (hz : z <= zStar)
    (hg : g <= zStar-z) (hcost : 2*k*S=z) :
    2*S < 1 ∧ 2*S+g < 1 := by
  have he : k*(2*S) = z := by grind
  have hm := Rat.mul_nonneg (a := 1-k) (b := zStar-z) (by grind) (by grind)
  have hgg := Rat.mul_nonneg (a := k) (b := zStar-z-g) (by grind) (by grind)
  have hb : k*(2*S+g) <= zStar := by grind
  constructor
  · by_cases hp : 2*S < 1
    · exact hp
    · have h := Rat.mul_nonneg (a := k) (b := 2*S-1) (by grind) (by grind)
      grind
  · by_cases hp : 2*S+g < 1
    · exact hp
    · have h := Rat.mul_nonneg (a := k) (b := 2*S+g-1) (by grind) (by grind)
      grind

-- Scaling the shifts toward zero shrinks their differences and does not
-- decrease the deficits; these two inequalities preserve positivity.
theorem scaled_admissible (l d a b ap bp : Rat)
    (hl0 : 0 <= l) (hl1 : l <= 1)
    (h1 : -(a+b) < d) (h2 : d < a+b) (ha : a <= ap) (hb : b <= bp) :
    -(ap+bp) < l*d ∧ l*d < ap+bp := by
  have hp : 0 < a+b := by grind
  have hm1 := Rat.mul_nonneg (a := 1-l) (b := a+b) (by grind) (by grind)
  by_cases hz : l = 0
  · subst l
    grind
  · have hl : 0 < l := by grind
    have hlow := Rat.mul_pos (a := l) (b := d+a+b) hl (by grind)
    have hhigh := Rat.mul_pos (a := l) (b := a+b-d) hl (by grind)
    grind

-- The t(s) formula balancing the two outer perimeter cells of a triangle.
-- a,b,c are the original side lengths. We avoid division by writing the
-- defining linear equality in t, and prove that the numerator/denominator
-- force a parameter strictly between 0 and 1 under triangle inequalities.
theorem balance_parameter (a b c s t : Rat)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hs : 0 <= s)
    (htri1 : a < b+c) (htri2 : b < a+c)
    (ht : 2*(c+s*(a+b))*t = c+b-a+2*s*a) :
    0 < t ∧ t < 1 := by
  have hsa := Rat.mul_nonneg hs (by grind : 0 <= a)
  have hsb := Rat.mul_nonneg hs (by grind : 0 <= b)
  have hsab := Rat.mul_nonneg hs (by grind : 0 <= a+b)
  have hd : 0 < 2*(c+s*(a+b)) := by grind
  constructor
  · by_cases hp : 0 < t
    · exact hp
    · have hh := Rat.mul_nonneg (a := 2*(c+s*(a+b))) (b := -t) (by grind) (by grind)
      grind
  · by_cases hp : t < 1
    · exact hp
    · have hh := Rat.mul_nonneg (a := 2*(c+s*(a+b))) (b := t-1) (by grind) (by grind)
      grind

theorem balance_outer (a b c s t r : Rat)
    (ht : 2*(c+s*(a+b))*t = c+b-a+2*s*a) :
    let p := s*(1-t)
    let q := s*t
    let PA := t*c+(1-s)*r+q*b+(1-p)*a
    let PB := (1-t)*c+(1-s)*r+p*a+(1-q)*b
    PA = PB ∧ PA = (a+b+c)/2+(1-s)*r := by
  dsimp
  grind

#print axioms width_pos
#print axioms local_widths
#print axioms global_widths
#print axioms endpoints
#print axioms side_shift
#print axioms perimeter_identity
#print axioms climb_budget
#print axioms climb_admissible
#print axioms mirrored_budget
#print axioms scaled_admissible
#print axioms balance_parameter
#print axioms balance_outer

end PerimeterStrips144
