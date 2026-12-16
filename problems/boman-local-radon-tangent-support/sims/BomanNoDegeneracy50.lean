import Std
namespace BomanNoDegeneracy50

def barrier (x y : Rat) : Rat := x*x-y*y+2*y

theorem diameter (x : Rat) : 0 ≤ barrier x 0 := by
  unfold barrier
  by_cases h : 0 ≤ x
  · have hs := Rat.mul_nonneg h h
    grind
  · have hn : 0 ≤ -x := by grind
    have hs := Rat.mul_nonneg hn hn
    grind

theorem semicircle (x y : Rat) (h0 : 0 ≤ y) (h1 : y ≤ 1)
    (hc : x*x+y*y=1) : 1 ≤ barrier x y := by
  unfold barrier
  have h : 0 ≤ y*(1-y) := Rat.mul_nonneg h0 (by grind)
  grind

theorem smallImag (y : Rat) (h0 : 0 ≤ y) (h1 : y ≤ 1/8) :
    0 ≤ barrier 0 y ∧ barrier 0 y ≤ 1/4 := by
  unfold barrier
  have h := Rat.mul_nonneg h0 h0
  have h2 : 0 ≤ y*(2-y) := Rat.mul_nonneg h0 (by grind)
  grind

theorem expBudget (d M u : Rat) (hd : 0 < d) (hM : 0 ≤ M)
    (hMd : M ≤ d) (_hu : 0 ≤ u) (hu1 : u ≤ 1/4) :
    -d+(d+M)*u ≤ -d/2 := by
  have h := Rat.mul_nonneg (show 0 ≤ d+M by grind) (show 0 ≤ 1/4-u by grind)
  grind

theorem positiveGap (t : Rat) (h0 : 0 ≤ t) (h1 : t < 1)
    (n : Nat) (hn : 0 < n) : t^n < 1 := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [Rat.pow_succ]
    cases n with
    | zero => grind
    | succ k =>
      have h := ih (by omega)
      have hp : 0 ≤ t^(k+1) := Rat.pow_nonneg h0
      have h2 : 0 ≤ t^(k+1)*(1-t) := Rat.mul_nonneg hp (by grind)
      grind

theorem forbiddenRealPart (c r t : Rat) (hc : 0<c) (hr : 0<r)
    (h0 : 0≤t) (h1 : t<1) (k : Nat) (hk : 0<k) :
    -c*r^(2*k) < -c*r^(2*k)*t^k := by
  have ht := positiveGap t h0 h1 k hk
  have hp : 0<r^(2*k) := Rat.pow_pos hr
  have h := Rat.mul_pos (Rat.mul_pos hc hp) (show 0<1-t^k by grind)
  grind

def qmul (z w : Rat × Rat) : Rat × Rat :=
  (z.1*w.1-z.2*w.2,z.1*w.2+z.2*w.1)

theorem quarticAxis (b : Rat) (hb : b ≠ 0) :
    -(qmul (qmul (0,b) (0,b)) (qmul (0,b) (0,b))).1/4 < 0 := by
  unfold qmul
  simp
  have h : 0 < b*b := by
    by_cases h : 0 < b
    · exact Rat.mul_pos h h
    · have h' : 0 < -b := by grind
      have hs := Rat.mul_pos h' h'
      grind
  have h' := Rat.mul_pos h h
  grind

theorem quarticContact (a : Rat) : 3/4*a^4-a*a^3 = -a^4/4 := by grind

theorem subtractGap (x y a h e : Rat) (hs : y-a*x≥h+e) (he : 0<e) :
    h<y-a*x := by grind

#print axioms diameter
#print axioms semicircle
#print axioms smallImag
#print axioms expBudget
#print axioms positiveGap
#print axioms forbiddenRealPart
#print axioms quarticAxis
#print axioms quarticContact
#print axioms subtractGap
end BomanNoDegeneracy50
