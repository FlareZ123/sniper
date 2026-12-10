import Std

/-! Finite integer core for the exact folded-rectangle packing proof.
The real interval/packing correspondence and alternating-path optimality
argument are separate analytic obligations in the manuscript. -/
namespace ExactRectangle103

def ramp (q j : Int) : Int :=
  if j <= q / 4 then 2*j
  else if j < q - q/4 then 2*j-q
  else 2*j-2*q

def negIdx (q j : Int) : Int := if j = 0 then 0 else q-j

def nextIdx (q j : Int) : Int := if j+1 = q then 0 else j+1

def prevIdx (q j : Int) : Int := if j = 0 then q-1 else j-1

abbrev jump (q j : Int) : Prop := j = q/4 ∨ j = q-1-q/4

theorem jump_distinct (q : Int) (hq : 2 <= q) :
    0 <= q/4 ∧ q/4 < q-1-q/4 ∧ q-1-q/4 < q := by omega

theorem ramp_zero (q : Int) (hq : 2 <= q) : ramp q 0 = 0 := by
  unfold ramp
  split <;> omega

theorem ramp_bound (q j : Int) (hq : 2 <= q) (hj : 0 <= j ∧ j < q) :
    -q <= 2*ramp q j ∧ 2*ramp q j <= q := by
  unfold ramp
  split <;> (try split) <;> omega

theorem ramp_anti (q j : Int) (hq : 2 <= q) (hj : 0 <= j ∧ j < q) :
    ramp q (negIdx q j) = - ramp q j := by
  unfold negIdx ramp
  split <;> (repeat' split) <;> omega

theorem ramp_step (q j : Int) (hq : 2 <= q) (hj : 0 <= j ∧ j < q) :
    ramp q (nextIdx q j)-ramp q j = if jump q j then 2-q else 2 := by
  unfold nextIdx ramp jump
  split <;> (repeat' split) <;> omega

theorem prev_range (q j : Int) (hq : 2 <= q) (hj : 0 <= j ∧ j < q) :
    0 <= prevIdx q j ∧ prevIdx q j < q ∧ nextIdx q (prevIdx q j) = j := by
  unfold prevIdx nextIdx
  split <;> (try split) <;> omega

theorem next_range (q j : Int) (hq : 2 <= q) (hj : 0 <= j ∧ j < q) :
    0 <= nextIdx q j ∧ nextIdx q j < q := by
  unfold nextIdx
  split <;> omega

theorem even_slack (q j : Int) (hq : 2 <= q) (hj : 0 <= j ∧ j < q) :
    ramp q j + ramp q (negIdx q (nextIdx q j)) + 2 =
      if jump q j then q else 0 := by
  rw [ramp_anti q _ hq (next_range q j hq hj)]
  have hs := ramp_step q j hq hj
  split <;> simp_all <;> omega

theorem odd_slack (q j : Int) (hq : 2 <= q) (hj : 0 <= j ∧ j < q) :
    -(ramp q j-1 + (ramp q (negIdx q (prevIdx q j))-1)) =
      if jump q (prevIdx q j) then q else 0 := by
  have hp := prev_range q j hq hj
  rw [ramp_anti q _ hq ⟨hp.1,hp.2.1⟩]
  have hs := ramp_step q (prevIdx q j) hq ⟨hp.1,hp.2.1⟩
  rw [hp.2.2] at hs
  split <;> simp_all <;> omega

theorem odd_target_tight (q j : Int) (hq : 2 <= q) (hj : 0 <= j ∧ j < q) :
    (ramp q j-1)+(ramp q (negIdx q j)-1) = -2 := by
  rw [ramp_anti q j hq hj]
  omega

theorem adjacent_drop_bound (q i j : Int) (hq : 2 <= q)
    (hi : 0 <= i ∧ i < q) (hj : 0 <= j ∧ j < q) :
    ramp q i - (ramp q j-1) <= q+1 ∧
    ramp q i-1-ramp q j <= q+1 := by
  have h1 := ramp_bound q i hq hi
  have h2 := ramp_bound q j hq hj
  omega

-- A positive integer scaling of 1/(2q)+(next-current)*epsilon/2.
-- The strict small-error premise is q*(q+1)*numerator < denominator.
theorem positive_spacing (q u v d : Int) (hq : 2 <= q) (hu : 0 <= u)
    (hd : d <= q+1) (hsmall : q*(q+1)*u < v) :
    0 < v-q*d*u := by
  have h : q*d <= q*(q+1) := Int.mul_le_mul_of_nonneg_left hd (by omega)
  have h' := Int.mul_le_mul_of_nonneg_right h hu
  omega

-- The two unequal endpoint-constraint components together fit in 2n.
theorem smaller_component (n a b : Nat) (hab : a+b <= 2*n) :
    a <= n ∨ b <= n := by omega

-- A component imbalance is bounded by the total unused mass on either axis.
theorem imbalance_le_defect (s t d : Int) (hs : 0 <= s) (ht : 0 <= t)
    (hsd : s <= d) (htd : t <= d) : -d <= s-t ∧ s-t <= d := by omega

#print axioms jump_distinct
#print axioms ramp_zero
#print axioms ramp_bound
#print axioms ramp_anti
#print axioms ramp_step
#print axioms prev_range
#print axioms next_range
#print axioms even_slack
#print axioms odd_slack
#print axioms odd_target_tight
#print axioms adjacent_drop_bound
#print axioms positive_spacing
#print axioms smaller_component
#print axioms imbalance_le_defect

end ExactRectangle103
