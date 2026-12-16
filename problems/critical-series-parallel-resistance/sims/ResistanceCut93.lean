import Std
set_option maxHeartbeats 1000000

/-! Independent finite-algebra certificate for critical series-parallel resistance
    and the quantitative dyadic minimum-cut bound. No probability-library claims. -/
namespace ResistanceCut93

-- A fair OR/AND gate sends first moment p and second moment b to these moments.
theorem moment_recurrence (p b : Rat) :
    (b*b + (2*b+2*p*p-4*p*b+b*b))/2 = b+(p-b)*(p-b) := by grind

theorem error_recurrence (p b : Rat) :
    p - (b+(p-b)*(p-b)) = (p-b)-(p-b)*(p-b) := by grind

-- Conditional winning configurations have probabilities p/2,p/2,1-p.
theorem conditional_weights (p : Rat) : p/2+p/2+(1-p)=1 := by grind

theorem limiting_cut_equation (p a : Rat) (hp : 0 < p) (ha : 0 ≤ a)
    (h : a = (1-p)*a+(p/2)*(2*a-a*a)) : a=0 := by
  by_cases hn : a=0
  · exact hn
  have hap : 0 < a := by grind
  have hpp : 0 < p*a := (Rat.mul_pos_iff_of_pos_left hp).2 hap
  have hppp : 0 < (p*a)*a := (Rat.mul_pos_iff_of_pos_left hpp).2 hap
  have hz : (p*a)*a = 0 := by grind
  grind

-- For conditional cut cdf x=P(C<=m), y=P(C<=floor(m/2)),
-- b=P(C+C'<=m) <= 2*x*y-y^2. The exact next cdf is
-- (1-p)*x+(p/2)*(2*x-x*x+b).
theorem cdf_tail_step (p x y b : Rat) (hp : 0 ≤ p)
    (hb : b ≤ 2*x*y-y*y) :
    (1-p)*x+(p/2)*(2*x-x*x+b) ≤ x-(p/2)*(x-y)*(x-y) := by
  have hp2 : 0 ≤ p/2 := by grind
  have hh := Rat.mul_le_mul_of_nonneg_left hb hp2
  grind

def gap (x y : Rat) : Rat := if y ≤ x then x-y else 0

def step (c x y : Rat) : Rat := x-c*gap x y*gap x y

private theorem gap_nonneg (x y : Rat) : 0 ≤ gap x y := by
  unfold gap; split <;> grind

private theorem gap_le (x y : Rat) (hx : 0 ≤ x) (hy : 0 ≤ y) : gap x y ≤ x := by
  unfold gap; split <;> grind

private theorem gap_antitone (x y Y : Rat) (h : y ≤ Y) : gap x Y ≤ gap x y := by
  unfold gap; split <;> split <;> grind

theorem step_monotone_y (c x y Y : Rat) (hc : 0 ≤ c) (h : y ≤ Y) :
    step c x y ≤ step c x Y := by
  have hg := gap_antitone x y Y h
  have hn := gap_nonneg x y
  have hN := gap_nonneg x Y
  have h1 := Rat.mul_le_mul_of_nonneg_left hg hN
  have h2 := Rat.mul_le_mul_of_nonneg_right hg hn
  have h3 : gap x Y * gap x Y ≤ gap x y * gap x y := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_left h3 hc
  unfold step
  grind

theorem step_monotone_x (c x X y : Rat) (hc : 0 ≤ c) (hC : c ≤ 1/2)
    (hx : 0 ≤ x) (hXX : X ≤ 1) (hy : 0 ≤ y) (h : x ≤ X) :
    step c x y ≤ step c X y := by
  unfold step gap
  by_cases hxy : y ≤ x
  · have hXy : y ≤ X := by grind
    simp only [hxy,hXy,ite_true]
    have ht : 0 ≤ X+x-2*y := by grind
    have ht2 : X+x-2*y ≤ 2 := by grind
    have h1 := Rat.mul_le_mul_of_nonneg_left ht2 hc
    have h2 : c*2 ≤ 1 := by grind
    have hp : 0 ≤ 1-c*(X+x-2*y) := by grind
    have hdx : 0 ≤ X-x := by grind
    have hm := Rat.mul_nonneg hdx hp
    have hid : (X-c*(X-y)*(X-y))-(x-c*(x-y)*(x-y)) =
        (X-x)*(1-c*(X+x-2*y)) := by grind
    grind
  · simp only [hxy,ite_false,Rat.mul_zero]
    by_cases hXy : y ≤ X
    · simp only [hXy,ite_true]
      have ht : 0 ≤ X-y := by grind
      have ht2 : X-y ≤ 1 := by grind
      have h1 := Rat.mul_le_mul_of_nonneg_left ht2 hc
      have hp : 0 ≤ 1-c*(X-y) := by grind
      have hm := Rat.mul_nonneg ht hp
      have hid : (X-c*(X-y)*(X-y))-y = (X-y)*(1-c*(X-y)) := by grind
      grind
    · simp only [hXy,ite_false,Rat.mul_zero]; grind

theorem step_monotone (c x X y Y : Rat) (hc : 0 ≤ c) (hC : c ≤ 1/2)
    (hx : 0 ≤ x) (hXX : X ≤ 1) (hy : 0 ≤ y) (hxX : x ≤ X) (hyY : y ≤ Y) :
    step c x y ≤ step c X Y := by
  have h1 := step_monotone_x c x X y hc hC hx hXX hy hxX
  have h2 := step_monotone_y c X y Y hc hyY
  grind

-- Scalar division order, using only Std rational arithmetic.
private theorem div_nonneg' (x n : Rat) (hx : 0 ≤ x) (hn : 0 < n) : 0 ≤ x/n := by
  have hn0 : n ≠ 0 := by grind
  have hh := Rat.div_mul_cancel (a:=x) hn0
  by_cases h : 0 ≤ x/n
  · exact h
  · have hn' : x/n < 0 := Rat.not_le.mp h
    have hl := Rat.mul_lt_mul_of_pos_right hn' hn
    grind

private theorem div_le_iff_mul (x y n : Rat) (hn : 0 < n) : x/n ≤ y ↔ x ≤ y*n := by
  have hn0 : n ≠ 0 := by grind
  have hh := Rat.div_mul_cancel (a:=x) hn0
  constructor
  · intro h
    have hm := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hn)
    grind
  · intro h
    apply Rat.le_of_mul_le_mul_right (c:=n) _ hn
    grind

private theorem le_div_iff_mul (x y n : Rat) (hn : 0 < n) : x ≤ y/n ↔ x*n ≤ y := by
  have hn0 : n ≠ 0 := by grind
  have hh := Rat.div_mul_cancel (a:=y) hn0
  constructor
  · intro h
    have hm := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hn)
    grind
  · intro h
    apply Rat.le_of_mul_le_mul_right (c:=n) _ hn
    grind

private theorem square_mono (x y : Rat) (hx : 0 ≤ x) (hxy : x ≤ y) : x*x ≤ y*y := by
  have hy : 0 ≤ y := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hxy hx
  have h2 := Rat.mul_le_mul_of_nonneg_right hxy hy
  grind

-- Exact scalar verification of the untruncated barrier with A >= 1/c.
theorem barrier_unclipped (c A n j : Rat) (hc : 0 ≤ c) (hA : 0 ≤ A)
    (hCA : 1 ≤ c*A) (hn : 0 < n) (hj : 0 ≤ j) :
    step c (A*(j+1)*(j+1)/n) (A*j*j/n) ≤ A*(j+1)*(j+1)/(n+1) := by
  let u := A*(j+1)*(j+1)/n
  let v := A*j*j/n
  let w := A*(j+1)*(j+1)/(n+1)
  change step c u v ≤ w
  have hn' : 0 ≤ n := Rat.le_of_lt hn
  have hnp : 0 < n+1 := by grind
  have hn0 : n ≠ 0 := by grind
  have hnp0 : n+1 ≠ 0 := by grind
  have hu : u*n=A*(j+1)*(j+1) := Rat.div_mul_cancel hn0
  have hv : v*n=A*j*j := Rat.div_mul_cancel hn0
  have hw : w*(n+1)=A*(j+1)*(j+1) := Rat.div_mul_cancel hnp0
  have hj1 : 0 ≤ j+1 := by grind
  have hu0 : 0 ≤ u := div_nonneg' _ _ (Rat.mul_nonneg (Rat.mul_nonneg hA hj1) hj1) hn
  have hv0 : 0 ≤ v := div_nonneg' _ _ (Rat.mul_nonneg (Rat.mul_nonneg hA hj) hj) hn
  have hw0 : 0 ≤ w := div_nonneg' _ _ (Rat.mul_nonneg (Rat.mul_nonneg hA hj1) hj1) hnp
  have hjj : j*j ≤ (j+1)*(j+1) := square_mono j (j+1) hj (by grind)
  have hA2 := Rat.mul_le_mul_of_nonneg_left hjj hA
  have hvu : v ≤ u := Rat.le_of_mul_le_mul_right (c:=n) (by grind) hn
  have hwu : w ≤ u := by
    apply Rat.le_of_mul_le_mul_right (c:=n) _ hn
    grind
  have hdiff : (u-w)*n=w := by grind
  have hleft := Rat.mul_le_mul_of_nonneg_right hwu hn'
  have hleft' : (u-w)*n*n ≤ A*(j+1)*(j+1) := by grind
  have hgap : (u-v)*n=A*(2*j+1) := by grind
  have hJ : 0 ≤ A*(j+1) := Rat.mul_nonneg hA hj1
  have hJ2 : A*(j+1) ≤ (u-v)*n := by
    have hmul := Rat.mul_le_mul_of_nonneg_left (a:=j+1) (b:=2*j+1) (by grind) hA
    grind
  have hsquare := square_mono (A*(j+1)) ((u-v)*n) hJ hJ2
  have hright := Rat.mul_le_mul_of_nonneg_left hsquare hc
  have hright' : A*(j+1)*(j+1) ≤ c*((u-v)*n)*((u-v)*n) := by
    have hK : 0 ≤ A*(j+1)*(j+1) := Rat.mul_nonneg hJ hj1
    have hmult := Rat.mul_le_mul_of_nonneg_right hCA hK
    grind
  unfold step gap
  simp only [hvu,ite_true]
  apply Rat.le_of_mul_le_mul_right (c:=n) _ hn
  apply Rat.le_of_mul_le_mul_right (c:=n) _ hn
  grind

-- A is an integer; hence a clipped value cannot drop in a step crossing
-- the clipping threshold without the preceding value already being exactly
-- the untruncated fraction. This avoids a boundary gap in induction.
def numerator (A j : Nat) : Nat := A*j*j

def barrier (A n j : Nat) : Rat :=
  if numerator A j ≤ n+1 then ((numerator A j : Nat) : Rat)/((n+1 : Nat) : Rat) else 1

private theorem numerator_mono (A i j : Nat) (h : i ≤ j) : numerator A i ≤ numerator A j := by
  unfold numerator
  exact Nat.mul_le_mul (Nat.mul_le_mul_left A h) h

private theorem cast_pos (n : Nat) : 0 < ((n+1 : Nat) : Rat) := by
  change ((0 : Nat) : Rat) < ((n+1 : Nat) : Rat)
  exact Rat.natCast_lt_natCast.mpr (by omega)

private theorem cast_nonneg (n : Nat) : 0 ≤ (n : Rat) := by
  change ((0 : Nat) : Rat) ≤ (n : Rat)
  exact Rat.natCast_le_natCast.mpr (Nat.zero_le n)

theorem barrier_nonneg (A n j : Nat) : 0 ≤ barrier A n j := by
  unfold barrier
  split
  · exact div_nonneg' _ _ (cast_nonneg _) (cast_pos n)
  · decide

theorem barrier_le_one (A n j : Nat) : barrier A n j ≤ 1 := by
  unfold barrier
  split
  · rename_i h
    apply (div_le_iff_mul _ _ _ (cast_pos n)).2
    rw [Rat.one_mul]
    exact Rat.natCast_le_natCast.mpr h
  · decide

theorem barrier_zero (A n : Nat) : barrier A n 0 = 0 := by
  simp [barrier,numerator,Rat.div_def]

private theorem barrier_eq_one (A n j : Nat) (h : n+1 ≤ numerator A j) : barrier A n j = 1 := by
  unfold barrier
  split
  · rename_i h'
    have he : numerator A j = n+1 := by omega
    rw [he]
    have hn0 : ((n+1 : Nat) : Rat) ≠ 0 := by
      have hp := cast_pos n
      grind
    have hh := Rat.div_mul_cancel (a:=((n+1 : Nat):Rat)) hn0
    exact Rat.le_antisymm (Rat.le_of_mul_le_mul_right (by grind) (cast_pos n))
      (Rat.le_of_mul_le_mul_right (by grind) (cast_pos n))
  · rfl

theorem barrier_initial (A j : Nat) (hA : 1 ≤ A) : barrier A 0 (j+1) = 1 := by
  apply barrier_eq_one
  have h := numerator_mono A 1 (j+1) (by omega)
  simp only [numerator,Nat.mul_one] at h
  exact Nat.le_trans hA h

theorem step_le_x (c x y : Rat) (hc : 0 ≤ c) : step c x y ≤ x := by
  have hg := gap_nonneg x y
  have hp := Rat.mul_nonneg (Rat.mul_nonneg hc hg) hg
  unfold step
  grind

theorem barrier_step (c : Rat) (A n j : Nat) (hc : 0 ≤ c)
    (hCA : 1 ≤ c*(A : Rat)) :
    step c (barrier A n (j+1)) (barrier A n j) ≤ barrier A (n+1) (j+1) := by
  by_cases h : numerator A (j+1) ≤ n+1
  · have hprev : numerator A j ≤ n+1 := Nat.le_trans (numerator_mono A j (j+1) (by omega)) h
    have hnext : numerator A (j+1) ≤ n+1+1 := by omega
    unfold barrier
    rw [ite_eq_left h, ite_eq_left hprev, ite_eq_left hnext]
    simp only [numerator,Rat.natCast_mul,Rat.natCast_add]
    exact barrier_unclipped c (A:Rat) ((n:Rat)+1) (j:Rat) hc (cast_nonneg A) hCA
      (by have hp := cast_pos n; simpa [Rat.natCast_add] using hp) (cast_nonneg j)
  · have hone := barrier_eq_one A (n+1) (j+1) (by omega)
    rw [hone]
    exact Rat.le_trans (step_le_x _ _ _ hc) (barrier_le_one _ _ _)

/-- Complete dyadic barrier induction for every rational probability law
    satisfying the exact cut-tail step. Index j+1 denotes m=2^j. -/
theorem dyadic_cut_bound (a : Nat → Nat → Rat) (c : Rat) (A : Nat)
    (hc : 0 ≤ c) (hC : c ≤ 1/2) (hA : 1 ≤ A) (hCA : 1 ≤ c*(A:Rat))
    (h0 : ∀ n, a n 0 = 0)
    (hprob : ∀ n j, 0 ≤ a n j ∧ a n j ≤ 1)
    (hrec : ∀ n j, a (n+1) (j+1) ≤ step c (a n (j+1)) (a n j)) :
    ∀ n j, a n j ≤ barrier A n j := by
  intro n
  induction n with
  | zero =>
    intro j
    cases j with
    | zero => rw [h0,barrier_zero]; decide
    | succ j => rw [barrier_initial A j hA]; exact (hprob 0 (j+1)).2
  | succ n ih =>
    intro j
    cases j with
    | zero => rw [h0,barrier_zero]; decide
    | succ j =>
      have hm := step_monotone c (a n (j+1)) (barrier A n (j+1)) (a n j) (barrier A n j)
        hc hC (hprob n (j+1)).1 (barrier_le_one A n (j+1)) (hprob n j).1 (ih (j+1)) (ih j)
      exact Rat.le_trans (hrec n j) (Rat.le_trans hm (barrier_step c A n j hc hCA))

#print axioms moment_recurrence
#print axioms error_recurrence
#print axioms conditional_weights
#print axioms limiting_cut_equation
#print axioms cdf_tail_step
#print axioms step_monotone
#print axioms barrier_unclipped
#print axioms barrier_initial
#print axioms barrier_step
#print axioms dyadic_cut_bound
end ResistanceCut93
