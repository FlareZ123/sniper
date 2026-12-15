import Std
namespace EqualDiameter65

/-- A point on a horizontal support segment separated horizontally from the
    other endpoint of a width-realizing chord gives strictly greater distance. -/
theorem support_witness (x x0 w : Rat) (hx : x ≠ x0) :
    w^2 < (x-x0)^2+w^2 := by
  have h : 0 < (x-x0)^2 := by
    by_cases h' : x0 < x
    · exact Rat.pow_pos (show 0 < x-x0 by grind)
    · have h'' := Rat.pow_pos (n := 2) (show 0 < x0-x by grind)
      grind
  grind

/-- Perturbing any monotone interval cost by positive length gives strong
    increase in the right endpoint and strong decrease in the left endpoint. -/
def reg (F : Rat → Rat → Rat) (e a b : Rat) : Rat := F a b+e*(b-a)

theorem reg_right (F : Rat → Rat → Rat) (e a b c : Rat)
    (hF : F a b ≤ F a c) : e*(c-b) ≤ reg F e a c-reg F e a b := by
  unfold reg; grind

theorem reg_left (F : Rat → Rat → Rat) (e a b c : Rat)
    (hF : F b c ≤ F a c) : e*(b-a) ≤ reg F e a c-reg F e b c := by
  unfold reg; grind

theorem reg_strict (F : Rat → Rat → Rat) (e a b c : Rat)
    (he : 0 < e) (hbc : b < c) (hF : F a b ≤ F a c) :
    reg F e a b < reg F e a c := by
  have h := reg_right F e a b c hF
  have hp := Rat.mul_pos he (show 0 < c-b by grind)
  grind

/-- Greedy reach dominates every feasible cut chain when the reach map is
    monotone and each comparison chain step is at most the reach. -/
def iter (g : Rat → Rat) (a : Rat) : Nat → Rat
  | 0 => a
  | n+1 => g (iter g a n)

theorem greedy_dominates (g : Rat → Rat) (a : Rat) (x : Nat → Rat)
    (hg : ∀ s t, s ≤ t → g s ≤ g t)
    (hx : x 0 = a) (hstep : ∀ k, x (k+1) ≤ g (x k)) :
    ∀ k, x k ≤ iter g a k := by
  intro k
  induction k with
  | zero => simp [iter, hx]
  | succ k ih =>
    change x (k+1) ≤ g (iter g a k)
    exact Rat.le_trans (hstep k) (hg _ _ ih)

/-- Reach is also monotone in the diameter threshold if each step is. -/
theorem iter_compare (g h : Rat → Rat) (a : Rat)
    (hm : ∀ x y, x ≤ y → h x ≤ h y) (hgh : ∀ x, g x ≤ h x) :
    ∀ k, iter g a k ≤ iter h a k := by
  intro k
  induction k with
  | zero => simp [iter]
  | succ k ih =>
    change g (iter g a k) ≤ h (iter h a k)
    exact Rat.le_trans (hgh _) (hm _ _ ih)

/-- If the remaining interval cost decreases as the shooting threshold
    increases, subtracting the threshold makes its residual strongly decrease. -/
def residual (cost cut : Rat → Rat) (d : Rat) : Rat := cost (cut d)-d

theorem residual_decrease (cost cut : Rat → Rat) (d1 d2 : Rat)
    (h : cost (cut d2) ≤ cost (cut d1)) :
    residual cost cut d2 ≤ residual cost cut d1-(d2-d1) := by
  unfold residual; grind

theorem residual_root_bound (cost cut : Rat → Rat) (d r k : Rat)
    (hanti : ∀ a b, a ≤ b → cost (cut b) ≤ cost (cut a))
    (hr : residual cost cut r = 0)
    (hlo : -k ≤ residual cost cut d) (hhi : residual cost cut d ≤ k) :
    r-k ≤ d ∧ d ≤ r+k := by
  by_cases h : d ≤ r
  · have hh := residual_decrease cost cut d r (hanti d r h)
    grind
  · have hh := residual_decrease cost cut r d (hanti r d (by grind))
    grind

/-- The equal perturbed costs have true costs within e*L of each other. -/
theorem cost_error (f1 f2 l1 l2 e L : Rat)
    (he : 0 ≤ e) (h1 : 0 ≤ l1) (h2 : 0 ≤ l2)
    (h1L : l1 ≤ L) (h2L : l2 ≤ L)
    (heq : f1+e*l1=f2+e*l2) :
    -(e*L) ≤ f1-f2 ∧ f1-f2 ≤ e*L := by
  have h3 := Rat.mul_nonneg he h1
  have h4 := Rat.mul_nonneg he h2
  have h5 := Rat.mul_nonneg he (show 0 ≤ L-l1 by grind)
  have h6 := Rat.mul_nonneg he (show 0 ≤ L-l2 by grind)
  grind

/-- Convex combination with a strictly increasing uniform chain removes
    possible coincident approximate cut locations. -/
theorem perturb_strict (x y u v l : Rat)
    (hxy : x ≤ y) (huv : u < v) (hl : 0 < l) (hl1 : l ≤ 1) :
    (1-l)*x+l*u < (1-l)*y+l*v := by
  have h1 := Rat.mul_nonneg (show 0 ≤ 1-l by grind) (show 0 ≤ y-x by grind)
  have h2 := Rat.mul_pos hl (show 0 < v-u by grind)
  grind

/-- Strong monotonicity turns cost residual error into endpoint error. -/
theorem strong_inverse_bound (e x y d1 d2 : Rat)
    (he : 0 < e) (h : e*(y-x) ≤ d2-d1) : y-x ≤ (d2-d1)/e := by
  have hp : e ≠ 0 := by grind
  have heq := Rat.div_mul_cancel (a := d2-d1) hp
  by_cases hn : y-x ≤ (d2-d1)/e
  · exact hn
  · have hlt : 0 < (y-x)-(d2-d1)/e := by grind
    have hpos := Rat.mul_pos he hlt
    grind

#print axioms support_witness
#print axioms reg_right
#print axioms reg_left
#print axioms reg_strict
#print axioms greedy_dominates
#print axioms iter_compare
#print axioms residual_decrease
#print axioms residual_root_bound
#print axioms cost_error
#print axioms perturb_strict
#print axioms strong_inverse_bound
end EqualDiameter65
