import Std
set_option maxHeartbeats 0
set_option linter.unusedVariables false

namespace Resonance97

-- Adjacent strict increase implies an endpoint comparison on any interval.
theorem increase_between (B : Nat → Rat) (l : Nat) :
    ∀ k : Nat, 0 < k →
    (∀ j : Nat, j < k → B (l+j) < B (l+j+1)) →
    B l < B (l+k) := by
  intro k
  induction k with
  | zero => omega
  | succ k ih =>
    intro hk h
    by_cases hz : k = 0
    · subst k
      simpa using h 0 (by omega)
    · have hp : 0 < k := by omega
      have hl := ih hp (fun j hj => h j (by omega))
      have hr := h k (by omega)
      grind

theorem inc_interval (B : Nat → Rat) (l u : Nat) (hlu : l < u)
    (h : ∀ j, l ≤ j → j < u → B j < B (j+1)) :
    B l < B u := by
  have he : l+(u-l)=u := by omega
  have hh := increase_between B l (u-l) (by omega) (fun j hj => h (l+j) (by omega) (by omega))
  rwa [he] at hh

theorem dec_interval (B : Nat → Rat) (l u : Nat) (hlu : l < u)
    (h : ∀ j, l ≤ j → j < u → B (j+1) < B j) :
    B u < B l := by
  have hh := inc_interval (fun j => -B j) l u hlu (fun j hj hu => by
    have := h j hj hu
    grind)
  change -B l < -B u at hh
  grind

theorem peak_unique (B : Nat → Rat) (m0 m : Nat) (hm : m0 ≤ m)
    (hinc : ∀ j, m0 ≤ j → j < m → B j < B (j+1))
    (hdec : ∀ j, m ≤ j → B (j+1) < B j) :
    ∀ j, m0 ≤ j → j ≠ m → B j < B m := by
  intro j hj hneq
  by_cases hjm : j < m
  · exact inc_interval B j m hjm (fun i hi him => hinc i (by omega) him)
  · exact dec_interval B m j (by omega) (fun i hi _ => hdec i hi)

theorem peak_adjacent_tie (B : Nat → Rat) (m0 m : Nat) (hm : m0 ≤ m)
    (hinc : ∀ j, m0 ≤ j → j < m → B j < B (j+1))
    (htie : B m = B (m+1))
    (hdec : ∀ j, m+1 ≤ j → B (j+1) < B j) :
    ∀ j, m0 ≤ j → j ≠ m → j ≠ m+1 → B j < B m := by
  intro j hj h1 h2
  by_cases hjm : j < m
  · exact inc_interval B j m hjm (fun i hi him => hinc i (by omega) him)
  · have hh := dec_interval B (m+1) j (by omega) (fun i hi _ => hdec i hi)
    rwa [←htie] at hh

theorem switch_order (F G : Rat → Rat) (x y : Rat)
    (hF : F x = 0) (hG : G y = 0) (hFG : F x < G x)
    (hmono : ∀ a b, a ≤ b → G a ≤ G b) :
    y < x := by
  apply Rat.not_le.mp
  intro hxy
  have h := hmono x y hxy
  grind

-- Quadratic leading term: exact normalized adjacent difference and envelope.
theorem adjacent_quadratic (a b s y r : Rat) :
    (a*s*y-b*y*y) - (a*s*(r*y)-b*(r*y)*(r*y)) =
      (1-r)*y*(a*s-b*(1+r)*y) := by grind

theorem quadratic_lower (b v r x : Rat) (hb : 0 ≤ b)
    (hlo : r*v ≤ x) (hhi : x ≤ v) :
    b*r*v*v ≤ (b*v*(1+r))*x-b*x*x := by
  have hlo' : 0 ≤ x-r*v := by grind
  have hhi' : 0 ≤ v-x := by grind
  have h := Rat.mul_nonneg (Rat.mul_nonneg hb hlo') hhi'
  grind

theorem quadratic_upper (a b x : Rat) :
    4*b*(a*x-b*x*x) ≤ a*a := by
  have h : 0 ≤ (a-2*b*x)*(a-2*b*x) := by
    by_cases hz : 0 ≤ a-2*b*x
    · exact Rat.mul_nonneg hz hz
    · have hp : 0 ≤ -(a-2*b*x) := by grind
      have hh := Rat.mul_nonneg hp hp
      grind
  grind

theorem quadratic_tie (b v r : Rat) :
    (b*v*(1+r))*v-b*v*v = b*r*v*v ∧
    (b*v*(1+r))*(r*v)-b*(r*v)*(r*v) = b*r*v*v := by
  constructor <;> grind

-- Strict coefficient signs from the positive-denominator comparison.
-- du,dz are the CF derivatives multiplied by the first denominator.
theorem phase_coefficients (v r rho du dz : Rat)
    (hv : 0 < v) (hr0 : 0 ≤ r) (hr1 : r < 1)
    (hp0 : 0 ≤ rho) (hp1 : rho < 1)
    (hu0 : 0 ≤ du) (hu1 : du ≤ v*r)
    (hz0 : -v ≤ dz) (hz1 : dz ≤ 0) :
    0 < v-rho*du ∧ 0 < v+rho*dz := by
  have hrh : rho ≤ 1 := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hrh hu0
  have h2 := Rat.mul_lt_mul_of_pos_left hr1 hv
  have h3 := Rat.mul_le_mul_of_nonneg_left hz0 hp0
  have h4 := Rat.mul_lt_mul_of_pos_right hp1 hv
  grind

#print axioms increase_between
#print axioms inc_interval
#print axioms dec_interval
#print axioms peak_unique
#print axioms peak_adjacent_tie
#print axioms switch_order
#print axioms adjacent_quadratic
#print axioms quadratic_lower
#print axioms quadratic_upper
#print axioms quadratic_tie
#print axioms phase_coefficients
end Resonance97
