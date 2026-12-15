import Lean

set_option warningAsError true

namespace RichProduct143

theorem phase_width (a b x : Rat) (h1 : a + 1 <= x) (h2 : x <= b - 1) :
    2 <= b - a := by grind

theorem phase_width_h (a b x h : Rat) (h1 : a + h <= x) (h2 : x <= b - h) :
    2*h <= b-a := by grind

theorem overlap_bound (d : Rat) (h : 2 <= d) : -2-d <= -4 := by grind

theorem triangle_mean (a b : Rat) (ha : a = 3/7) (hb : b = 2/7) :
    a + 2*b = 1 ∧ a - (3/2)*b = 0 := by grind

theorem invariant_orbit (k l : Nat) (hk : k % 2 = 0) (hl : l % 2 = 0) :
    k*l % 4 = 0 := by
  have h1 : k = 2*(k/2) := by omega
  have h2 : l = 2*(l/2) := by omega
  have h3 : k*l = 4*((k/2)*(l/2)) := by grind
  rw [h3]
  omega

theorem paired_orbit (k l : Nat) (hk : k % 2 = 0) : (2*k*l) % 4 = 0 := by
  have h1 : k = 2*(k/2) := by omega
  have h2 : 2*k*l = 4*((k/2)*l) := by grind
  rw [h2]
  omega

theorem odd_rank_not_four (r : Nat) (hr : r % 2 = 1) : (2*r)%4 ≠ 0 := by omega

theorem clifford_polarization (a b c d e f : Rat) :
    (a*d+b*f)+(d*a+e*c) = 2*a*d+b*f+e*c := by grind

#print axioms phase_width
#print axioms phase_width_h
#print axioms overlap_bound
#print axioms triangle_mean
#print axioms invariant_orbit
#print axioms paired_orbit
#print axioms odd_rank_not_four
#print axioms clifford_polarization
end RichProduct143
