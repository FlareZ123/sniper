import Std.Tactic

namespace LiouvilleResonance76

/-- Finite sum, indexed from zero. -/
def isum (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => isum f n + f n

/-- Every block floor change bounded by a consecutive increment gives a
    telescoping global upper bound. No sign or continuity of the phase is needed. -/
theorem isum_le (f g : Nat → Int) (h : ∀ i, f i ≤ g i) :
    ∀ n, isum f n ≤ isum g n := by
  intro n
  induction n with
  | zero => simp [isum]
  | succ n ih =>
    simp only [isum]
    have hi := h n
    omega

theorem isum_telescopes (f : Nat → Int) :
    ∀ n, isum (fun i => f (i+1)-f i) n = f n-f 0 := by
  intro n
  induction n with
  | zero => simp [isum]
  | succ n ih => simp only [isum, ih]; omega

theorem telescope_upper (actual f : Nat → Int)
    (h : ∀ i, actual i ≤ f (i+1)-f i) (n : Nat) :
    isum actual n ≤ f n-f 0 := by
  rw [← isum_telescopes f n]
  exact isum_le actual _ h n

theorem telescope_lower (actual f : Nat → Int)
    (h : ∀ i, f (i+1)-f i ≤ actual i) (n : Nat) :
    f n-f 0 ≤ isum actual n := by
  rw [← isum_telescopes f n]
  exact isum_le _ actual h n

/-- The signed floor changes are squeezed by shifting every point to the
    end of the block. The lemma holds even at rational jump points. -/
theorem floor_shift_positive (x u d : Rat) (h0 : 0 ≤ u) (h1 : u ≤ d) :
    0 ≤ (x+u).floor-x.floor ∧ (x+u).floor-x.floor ≤ (x+d).floor-x.floor := by
  have hxu : x ≤ x+u := by
    have h := (Rat.add_le_add_left (c := x)).2 h0
    simpa only [Rat.add_zero] using h
  have hud := (Rat.add_le_add_left (c := x)).2 h1
  have h2 := Rat.floor_monotone hxu
  have h3 := Rat.floor_monotone hud
  omega

theorem floor_shift_negative (x u d : Rat) (h0 : u ≤ 0) (h1 : d ≤ u) :
    0 ≤ x.floor-(x+u).floor ∧ x.floor-(x+u).floor ≤ x.floor-(x+d).floor := by
  have hxu : x+u ≤ x := by
    have h := (Rat.add_le_add_left (c := x)).2 h0
    simpa only [Rat.add_zero] using h
  have hud := (Rat.add_le_add_left (c := x)).2 h1
  have h2 := Rat.floor_monotone hxu
  have h3 := Rat.floor_monotone hud
  omega

theorem rat_mul_left_comm (a b c : Rat) : a*(b*c)=b*(a*c) := by
  rw [← Rat.mul_assoc, Rat.mul_comm a b, Rat.mul_assoc]

/-- Frozen phases of the two resonant periods coincide exactly. -/
theorem matched_frozen_phase (h lam s theta delta l : Rat)
    (hm : h*lam=s) :
    h*(lam*theta + lam*lam*delta*l*h) = s*(theta+delta*l*s) := by
  rw [← hm]
  simp only [Rat.mul_add]
  simp only [Rat.mul_comm, rat_mul_left_comm]

/-- The phase relation is preserved after removing matched complete blocks. -/
theorem matched_remainder_phase (alpha lam ell ell' l theta : Rat)
    (hm : lam*ell'=ell) :
    lam*theta + lam*lam*alpha*l*ell' = lam*(theta+alpha*l*ell) := by
  rw [← hm]
  simp only [Rat.mul_add]
  simp only [Rat.mul_comm, rat_mul_left_comm]

#print axioms isum_le
#print axioms isum_telescopes
#print axioms telescope_upper
#print axioms telescope_lower
#print axioms floor_shift_positive
#print axioms floor_shift_negative
#print axioms matched_frozen_phase
#print axioms matched_remainder_phase

end LiouvilleResonance76
