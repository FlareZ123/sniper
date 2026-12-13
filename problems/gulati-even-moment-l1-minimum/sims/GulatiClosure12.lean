import Std

namespace GulatiClosure12

-- Exact local algebra for the moment proof.  The real-analysis portions
-- (compactness, integrals, generalized powers, IFT) are not represented here.

theorem powMono (x y : Rat) (hx : 0 <= x) (hxy : x <= y) (k : Nat) :
    x^k <= y^k := by
  have hy : 0 <= y := by grind
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Rat.pow_succ, Rat.pow_succ]
    have h1 := Rat.mul_le_mul_of_nonneg_right ih hx
    have h2 := Rat.mul_le_mul_of_nonneg_left hxy (Rat.pow_nonneg (n := k) hy)
    grind

theorem tailBound (c x delta : Rat) (hc : 0 <= c) (hx : 0 <= x)
    (hxd : x <= delta) (k : Nat) : c*x^(k+1) <= (c*x)*delta^k := by
  have hp := powMono x delta hx hxd k
  have hcx := Rat.mul_nonneg hc hx
  have hm := Rat.mul_le_mul_of_nonneg_left hp hcx
  rw [Rat.pow_succ]
  grind

theorem dustIdentity (c x mass : Rat) (h : c*x = mass) (k : Nat) :
    c*x^(k+1) = mass*x^k := by
  rw [Rat.pow_succ]
  grind

-- The two columns of the original tail-moment Jacobian, powers 4 and 6.
theorem jacobian46 (x y : Rat) :
    (4*x^3)*(6*y^5)-(4*y^3)*(6*x^5) = 24*x^3*y^3*(y^2-x^2) := by
  grind

theorem jacobian46Pos (x y : Rat) (hx : 0 < x) (hxy : x < y) :
    0 < (4*x^3)*(6*y^5)-(4*y^3)*(6*x^5) := by
  rw [jacobian46]
  have hy : 0 < y := by grind
  have hdiff : 0 < y-x := by grind
  have hsum : 0 < y+x := by grind
  have hsq := Rat.mul_pos hdiff hsum
  have hsq' : 0 < y^2-x^2 := by grind
  have hx3 : 0 < x^3 := Rat.pow_pos hx
  have hy3 : 0 < y^3 := Rat.pow_pos hy
  exact Rat.mul_pos (Rat.mul_pos (Rat.mul_pos (by decide) hx3) hy3) hsq'

-- Fixed counts, identically ordered nodes: opposite-oriented intervals
-- cannot overlap (the other orientation is obtained by swapping x and y).
theorem oppositeIntervalsDisjoint (x1 x2 y1 y2 t : Rat)
    (hx : x2 < x1) (hy : y2 < y1) :
    ¬ ((y1 < t ∧ t < x1) ∧ (x2 < t ∧ t < y2)) ∧
    ¬ ((x1 < t ∧ t < y1) ∧ (y2 < t ∧ t < x2)) := by grind

def countAbove (nodes : List (Rat × Rat)) (t : Rat) : Rat :=
  (nodes.map (fun p => if t < p.1 then p.2 else 0)).sum

def countTotal (nodes : List (Rat × Rat)) : Rat := (nodes.map Prod.snd).sum

theorem cumulativeBounds (nodes : List (Rat × Rat)) (t : Rat)
    (h : ∀ p ∈ nodes, 0 <= p.2) : 0 <= countAbove nodes t ∧ countAbove nodes t <= countTotal nodes := by
  induction nodes with
  | nil => simp [countAbove, countTotal]
  | cons p ps ih =>
    have hp : 0 <= p.2 := h p (by simp)
    have hps : ∀ q ∈ ps, 0 <= q.2 := by
      intro q hq
      exact h q (by simp [hq])
    have ih' := ih hps
    unfold countAbove countTotal at *
    simp only [List.map_cons, List.sum_cons]
    split <;> grind

def clusterDifference (nodes : List (Rat × Rat)) (y t : Rat) : Rat :=
  countAbove nodes t - (if t < y then countTotal nodes else 0)

theorem clusterSign (nodes : List (Rat × Rat)) (y t : Rat)
    (h : ∀ p ∈ nodes, 0 <= p.2) :
    (t < y → clusterDifference nodes y t <= 0) ∧
    (y <= t → 0 <= clusterDifference nodes y t) := by
  have hb := cumulativeBounds nodes t h
  unfold clusterDifference
  constructor
  · intro ht
    simp [ht]
    grind
  · intro ht
    have hn : ¬ t < y := by grind
    simp [hn]
    grind

theorem singleClusterSign (x y c t : Rat) (hc : 0 <= c) :
    (x <= y → clusterDifference [(x,c)] y t <= 0) ∧
    (y <= x → 0 <= clusterDifference [(x,c)] y t) := by
  simp [clusterDifference, countAbove, countTotal]
  constructor <;> intro h <;> split <;> split <;> grind

-- If a separator test has nonnegative contributions and a positive one,
-- the finite sum cannot vanish.  This is the discrete algebraic analogue
-- of the strict integral step, not a formalization of real integration.
theorem sumNonneg (xs : List Rat) (h : ∀ x ∈ xs, 0 <= x) : 0 <= xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 0 <= y := by
      intro y hy
      exact h y (by simp [hy])
    simp only [List.sum_cons]
    have := ih ht
    grind

theorem separatorStrict (xs : List Rat) (h : ∀ x ∈ xs, 0 <= x)
    (hp : ∃ x ∈ xs, 0 < x) : 0 < xs.sum := by
  induction xs with
  | nil => simp at hp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 0 <= y := by
      intro y hy
      exact h y (by simp [hy])
    obtain ⟨y, hy, hypos⟩ := hp
    simp only [List.mem_cons] at hy
    rw [List.sum_cons]
    cases hy with
    | inl he =>
      have hn := sumNonneg xs ht
      grind
    | inr hm =>
      have hs := ih ht ⟨y, hm, hypos⟩
      grind

-- An exact algebraic realization of the four-root perturbation in the
-- first-three-moment case: two repeated interior values can be replaced
-- by four symmetric values with the same first three power sums.
theorem quartetFirst (u d a b : Rat) :
    (u+a+b)+(u+a-b)+(u-a+b)+(u-a-b) = 2*(u+d)+2*(u-d) := by grind

theorem quartetSecond (u d a b : Rat) (h : a^2+b^2=d^2) :
    (u+a+b)^2+(u+a-b)^2+(u-a+b)^2+(u-a-b)^2 =
      2*(u+d)^2+2*(u-d)^2 := by grind

theorem quartetThird (u d a b : Rat) (h : a^2+b^2=d^2) :
    (u+a+b)^3+(u+a-b)^3+(u-a+b)^3+(u-a-b)^3 =
      2*(u+d)^3+2*(u-d)^3 := by grind

-- A strict algebraic midpoint inequality for H(z)=sqrt(2u+2sqrt(u^2-z)),
-- with both square roots specified by their equations and signs.  Thus it
-- holds for rational instances of the square-root cost comparison.
theorem midpointNestedSqrt (u p0 p1 p2 q0 q1 q2 : Rat)
    (hp0 : 0 <= p0)
    (hneq : p1 ≠ p2) (hp : 2*p0^2=p1^2+p2^2)
    (hq0 : 0 <= q0)
    (he0 : q0^2=2*u+2*p0) (he1 : q1^2=2*u+2*p1)
    (he2 : q2^2=2*u+2*p2) : q1+q2 < 2*q0 := by
  have hdiff : 0 < (p1-p2)^2 := by
    by_cases h : p1 < p2
    · have hpos : 0 < p2-p1 := by grind
      have := Rat.mul_pos hpos hpos
      grind
    · have hpos : 0 < p1-p2 := by grind
      have := Rat.mul_pos hpos hpos
      grind
  have hs : (p1+p2)^2 < (2*p0)^2 := by grind
  have hpstrict : p1+p2 < 2*p0 := by
    by_cases h : p1+p2 < 2*p0
    · exact h
    · have hle : 2*p0 <= p1+p2 := by grind
      have h0 : 0 <= 2*p0 := by grind
      have := powMono (2*p0) (p1+p2) h0 hle 2
      grind
  have hqdiff : 0 <= (q1-q2)^2 := by
    by_cases h : q1 <= q2
    · have hpos : 0 <= q2-q1 := by grind
      have := Rat.mul_nonneg hpos hpos
      grind
    · have hpos : 0 <= q1-q2 := by grind
      have := Rat.mul_nonneg hpos hpos
      grind
  have hqs : (q1+q2)^2 < (2*q0)^2 := by grind
  by_cases h : q1+q2 < 2*q0
  · exact h
  · have hle : 2*q0 <= q1+q2 := by grind
    have h0 : 0 <= 2*q0 := by grind
    have := powMono (2*q0) (q1+q2) h0 hle 2
    grind

#print axioms powMono
#print axioms tailBound
#print axioms dustIdentity
#print axioms jacobian46
#print axioms jacobian46Pos
#print axioms oppositeIntervalsDisjoint
#print axioms cumulativeBounds
#print axioms clusterSign
#print axioms singleClusterSign
#print axioms sumNonneg
#print axioms separatorStrict
#print axioms quartetFirst
#print axioms quartetSecond
#print axioms quartetThird
#print axioms midpointNestedSqrt

end GulatiClosure12
