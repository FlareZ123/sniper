import Std

namespace CapacitaryBarrierAgent36

-- c_j is the normalized capacitary ball potential at the base point x.
-- The weight of ball j is R_j/2, with R_0=1 and R_{j+1}=R_j(1-c_j/2).
def residual (c : Nat → Rat) : Nat → Rat
  | 0 => 1
  | n+1 => residual c n * (1-c n/2)

def value (c : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => value c n + residual c n * c n/2

theorem telescopes (c : Nat → Rat) (n : Nat) :
    value c n + residual c n = 1 := by
  induction n with
  | zero => simp [value, residual]; grind
  | succ n ih =>
    simp only [value, residual]
    grind

theorem residual_nonneg (c : Nat → Rat) (hc : ∀ i, 0 ≤ c i ∧ c i ≤ 1) (n : Nat) :
    0 ≤ residual c n := by
  induction n with
  | zero => simp [residual]; grind
  | succ n ih =>
    have hb : 0 ≤ 1-c n/2 := by grind [hc n]
    exact Rat.mul_nonneg ih hb

theorem half_step (c : Nat → Rat) (hc : ∀ i, 0 ≤ c i ∧ c i ≤ 1) (j : Nat) :
    residual c j/2 ≤ residual c (j+1) := by
  have hr := residual_nonneg c hc j
  have hb : (1:Rat)/2 ≤ 1-c j/2 := by grind [hc j]
  have h := Rat.mul_le_mul_of_nonneg_left hb hr
  simp only [residual]
  grind

theorem step_le (c : Nat → Rat) (hc : ∀ i, 0 ≤ c i ∧ c i ≤ 1) (j : Nat) :
    residual c (j+1) ≤ residual c j := by
  have hr := residual_nonneg c hc j
  have hb : 1-c j/2 ≤ 1 := by grind [hc j]
  have h := Rat.mul_le_mul_of_nonneg_left hb hr
  simp only [residual]
  grind

-- earlier j = sum_{i<j} R_i q^(j-i), encoded by its exact recurrence.
def earlier (c : Nat → Rat) (q : Rat) : Nat → Rat
  | 0 => 0
  | j+1 => q*(earlier c q j+residual c j)

theorem earlier_bound (c : Nat → Rat) (hc : ∀ i, 0 ≤ c i ∧ c i ≤ 1)
    (q : Rat) (hq : 0 ≤ q) (hq4 : q ≤ 1/4) (j : Nat) :
    earlier c q j ≤ 4*q*residual c j := by
  induction j with
  | zero => simp [earlier, residual]; grind
  | succ j ih =>
    have hr := residual_nonneg c hc j
    have hs := half_step c hc j
    have h1 : earlier c q j + residual c j ≤ (4*q+1)*residual c j := by grind
    have h2 := Rat.mul_le_mul_of_nonneg_left h1 hq
    have h3 : 4*q+1 ≤ 2 := by grind
    have h4 := Rat.mul_le_mul_of_nonneg_right h3 hr
    have h5 := Rat.mul_le_mul_of_nonneg_left h4 hq
    have hq' : 0 ≤ 4*q := by grind
    have h6 := Rat.mul_le_mul_of_nonneg_left hs hq'
    simp only [earlier]
    grind

-- later j n = sum_{i=j+1}^{j+n} R_i v^(i-j).
def later (c : Nat → Rat) (v : Rat) (j : Nat) : Nat → Rat
  | 0 => 0
  | n+1 => v*(residual c (j+1)+later c v (j+1) n)

theorem later_bound (c : Nat → Rat) (hc : ∀ i, 0 ≤ c i ∧ c i ≤ 1)
    (v : Rat) (hv : 0 ≤ v) (hv2 : v ≤ 1/2) (j n : Nat) :
    later c v j n ≤ 2*v*residual c j := by
  induction n generalizing j with
  | zero =>
    simp only [later]
    have hr := residual_nonneg c hc j
    have hv' : 0 ≤ 2*v := by grind
    exact Rat.mul_nonneg hv' hr
  | succ n ih =>
    have hr := residual_nonneg c hc (j+1)
    have hs := step_le c hc j
    have h1 : residual c (j+1)+later c v (j+1) n ≤ (1+2*v)*residual c (j+1) := by grind [ih (j+1)]
    have h2 : 1+2*v ≤ 2 := by grind
    have h3 := Rat.mul_le_mul_of_nonneg_right h2 hr
    have h4 := Rat.mul_le_mul_of_nonneg_left (Rat.le_trans h1 h3) hv
    have hv' : 0 ≤ 2*v := by grind
    have h5 := Rat.mul_le_mul_of_nonneg_left hs hv'
    simp only [later]
    grind

-- The exact upper bound on the positive superposition at a point of ball j.
-- e and l are the geometric scale ratios q and q^beta respectively.
theorem barrier_le_one (c : Nat → Rat) (hc : ∀ i, 0 ≤ c i ∧ c i ≤ 1)
    (q v C : Rat) (hq : 0 ≤ q) (hq4 : q ≤ 1/4) (hv : 0 ≤ v)
    (hv2 : v ≤ 1/2) (hC : 0 ≤ C) (hsmall : C*(4*q+2*v) ≤ 1/2)
    (j n : Nat) :
    value c j + residual c j/2 + C*(earlier c q j+later c v j n) ≤ 1 := by
  have h0 := telescopes c j
  have hr := residual_nonneg c hc j
  have he := earlier_bound c hc q hq hq4 j
  have hl := later_bound c hc v hv hv2 j n
  have h1 : earlier c q j+later c v j n ≤ (4*q+2*v)*residual c j := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_left h1 hC
  have h3 := Rat.mul_le_mul_of_nonneg_right hsmall hr
  grind

-- Positive lower bound c_j >= m gives the residual contraction by 1-m/2.
theorem uniform_decay_step (c : Nat → Rat) (hc : ∀ i, 0 ≤ c i ∧ c i ≤ 1)
    (m : Rat) (hm : ∀ i, m ≤ c i) (j : Nat) :
    residual c (j+1) ≤ (1-m/2)*residual c j := by
  have hr := residual_nonneg c hc j
  have h : 1-c j/2 ≤ 1-m/2 := by grind [hm j]
  have h' := Rat.mul_le_mul_of_nonneg_right h hr
  simp only [residual]
  grind

-- All premises here refer to the scalar barrier; the geometry and Riesz
-- domination, capacity and Fourier/Sobolev estimates are proved on paper.
#print axioms telescopes
#print axioms residual_nonneg
#print axioms half_step
#print axioms step_le
#print axioms earlier_bound
#print axioms later_bound
#print axioms barrier_le_one
#print axioms uniform_decay_step

end CapacitaryBarrierAgent36
