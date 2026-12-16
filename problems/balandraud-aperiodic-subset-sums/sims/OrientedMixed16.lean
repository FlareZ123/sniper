import Std.Tactic

namespace OrientedMixed16

def threshold (m : Nat) : Nat := (m+1)*(m+1)/4+1

/-- Integer conclusion from the exact rational BGGH threshold. -/
theorem threshold_of_fourfold (m s : Nat) (hs : m*m+2*m+4 ≤ 4*s) :
    threshold m ≤ s := by
  unfold threshold
  rw [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  omega

/-- Fourfold rational threshold difference after lifting a period. -/
theorem lift_identity (h c d : Int) :
    4*h+c*c+2*h*c-((c+d)*(c+d)+2*(c+d)+4) =
    2*c*(h-d-1)+4*h-d*d-2*d-4 := by grind

/-- The sharp subgroup-spread identity (x and y stand for square roots). -/
theorem spread_identity (x y : Int) :
    y*y+(x-y)*(x-y)+y*y*(x-y)-x*x=(y*y-2*y)*(x-y) := by grind

theorem two_element_period_identity (x : Int) :
    8+(2*x-1)*(2*x-1)+4*(2*x-1)-4*x*x = 4*x+5 := by grind

theorem three_element_period_identity (x : Int) :
    12+(2*x-2)*(2*x-2)+6*(2*x-2)-4*x*x = 4*x+4 := by grind

/-- Maximal oriented matching: inject a fiber minus an anchor into used differences. -/
theorem residual_cap {α β : Type} (remaining : List α) (used : List β)
    (difference : α → β) (hnd : (remaining.map difference).Nodup)
    (hused : remaining.map difference ⊆ used) :
    remaining.length ≤ used.length := by
  have h := hnd.length_le_of_subset hused
  simpa only [List.length_map] using h

/-- Generic affine-coset extraction payment. -/
theorem cheap_delta (h c d : Nat) (hd : 1 ≤ d) (hh : 5*d ≤ h)
    (hc : d ≤ 8*c) :
    d*d+2*d+4 ≤ 2*c*(h-d-1)+4*h := by
  have ht : 4*d-1 ≤ h-d-1 := by omega
  have hp := Nat.mul_le_mul hc ht
  have he : d*(4*d-1)+d = 4*(d*d) := by
    rw [Nat.mul_sub_left_distrib, Nat.mul_one]
    have h : d ≤ d*(4*d) := Nat.le_mul_of_pos_right d (by omega)
    have heq : d*(4*d)=4*(d*d) := by ac_rfl
    omega
  have hmul : 4*(2*c*(h-d-1)) = (8*c)*(h-d-1) := by
    simp only [← Nat.mul_assoc]
  omega

/-- A full binary 3-dimensional affine coset on six endpoints. -/
theorem binary_three_delta (h c : Nat) (hh : 8 ≤ h) (hc : 10 ≤ c) :
    6*6+2*6+4 ≤ 2*c*(h-6-1)+4*h := by
  have h1 : 1 ≤ h-6-1 := by omega
  have h2 := Nat.mul_le_mul_left (2*c) h1
  omega

/-- Smaller-prime origin-aware affine-line extraction. -/
theorem half_delta (h c d : Nat) (hd : 1 ≤ d) (hh : 2*d ≤ h)
    (hc : d ≤ c) : d*d+2*d+4 ≤ 2*c*(h-d-1)+4*h := by
  have ht : d-1 ≤ h-d-1 := by omega
  have hp := Nat.mul_le_mul hc ht
  have he : d*(d-1)+d=d*d := by
    rw [Nat.mul_sub_left_distrib, Nat.mul_one]
    have h := Nat.le_mul_of_pos_right d hd
    omega
  have hsq : 1 ≤ d*d := Nat.mul_le_mul hd hd
  have heq : 2*c*(h-d-1)=2*(c*(h-d-1)) := by ac_rfl
  omega

theorem third_delta (h c d : Nat) (hd : 1 ≤ d) (hh : 3*d ≤ h)
    (hc : d ≤ 2*c) : d*d+2*d+4 ≤ 2*c*(h-d-1)+4*h := by
  have ht : 2*d-1 ≤ h-d-1 := by omega
  have hp := Nat.mul_le_mul hc ht
  have he : d*(2*d-1)+d=2*(d*d) := by
    rw [Nat.mul_sub_left_distrib, Nat.mul_one]
    have h : d ≤ d*(2*d) := Nat.le_mul_of_pos_right d (by omega)
    have h' : d*(2*d)=2*(d*d) := by ac_rfl
    omega
  omega

/-- Low binary rank: prime-line coset extraction payment. -/
theorem line_low_delta (h c d : Nat) (hd : 1 ≤ d) (hh : 32768 ≤ h)
    (hh' : 5*d ≤ 3*h) (hc : 2*d ≤ c) :
    d*d+2*d+4 ≤ 2*c*(h-d-1)+4*h := by
  by_cases hs : d ≤ 1
  · have he : d=1 := by omega
    subst d
    omega
  · have hd2 : 2 ≤ d := by omega
    have ht : 5*d-3 ≤ 3*(h-d-1)+3*d := by omega
    have h1 : 5*d ≤ 3*h := hh'
    have h2 := Nat.mul_le_mul_left d h1
    have h3 := Nat.mul_le_mul_right (h-d-1) hc
    have h4 : d*(h-d-1)+d*d+d=d*h := by
      have he : (h-d-1)+d+1=h := by omega
      calc
        d*(h-d-1)+d*d+d = d*((h-d-1)+d+1) := by simp [Nat.mul_add]
        _ = d*h := by rw [he]
    have h5 : 2*d ≤ d*d := by
      have h := Nat.mul_le_mul_left d hd2
      simpa [Nat.mul_comm] using h
    grind

/-- High binary rank: larger prime-line extraction payment. -/
theorem line_high_delta (h c d : Nat) (hd : 1 ≤ d) (hh : 32768 ≤ h)
    (hh' : 8*d ≤ 7*h) (hc : 7*d ≤ c) :
    d*d+2*d+4 ≤ 2*c*(h-d-1)+4*h := by
  by_cases hs : d ≤ 11
  · have h1 : d*d ≤ 11*11 := Nat.mul_le_mul hs hs
    omega
  · have hd12 : 12 ≤ d := by omega
    have h2 := Nat.mul_le_mul_left d hh'
    have h3 := Nat.mul_le_mul_right (h-d-1) hc
    have h4 : d*(h-d-1)+d*d+d=d*h := by
      have he : (h-d-1)+d+1=h := by omega
      calc
        d*(h-d-1)+d*d+d = d*((h-d-1)+d+1) := by simp [Nat.mul_add]
        _ = d*h := by rw [he]
    have h5 : 12*d ≤ d*d := by
      have h := Nat.mul_le_mul_left d hd12
      simpa [Nat.mul_comm] using h
    grind

/-- Layer cardinalities: fourfold threshold includes the linear term. -/
theorem restricted_weight (n : Nat) : n*(n-1) ≤ 4*(n*n/4) := by
  by_cases hs : n ≤ 2
  · have h : n = 0 ∨ n = 1 ∨ n = 2 := by omega
    rcases h with h | h | h <;> subst n <;> decide
  · have ht : 3 ≤ n := by omega
    have he : n*(n-1)+n = n*n := by
      have h : n-1+1=n := by omega
      calc
        n*(n-1)+n = n*(n-1+1) := by simp [Nat.mul_add]
        _ = n*n := by rw [h]
    omega

/-- The converse threshold rounding; a square has remainder 0 or 1 modulo 4. -/
theorem threshold_ge (m : Nat) : m*m+2*m+4 ≤ 4*threshold m := by
  have hsq : (m+1)*(m+1)%4 ≤ 1 := by
    rw [Nat.mul_mod]
    have h : (m+1)%4 = 0 ∨ (m+1)%4 = 1 ∨ (m+1)%4 = 2 ∨ (m+1)%4 = 3 := by omega
    rcases h with h | h | h | h <;> rw [h] <;> decide
  unfold threshold
  have hp : (m+1)*(m+1)=m*m+2*m+1 := by grind
  rw [hp] at hsq ⊢
  omega

/-- The sharp cubic packing estimate, after the closest-bin filling bound.
    Here n=(2r+1)C+s, and A is three times the packed energy. -/
theorem packed_moment (C r s E : Int) (hC : 0 ≤ C) (hr : 0 ≤ r)
    (hs : 0 ≤ s) (hsc : s ≤ 2*C)
    (hE : C*r*(r+1)*(2*r+1)+3*(r+1)*(r+1)*s ≤ 3*E) :
    let n := C*(2*r+1)+s
    n*n*n ≤ 12*C*C*E+C*C*n := by
  dsimp
  have hp : 0 ≤ s*(2*C-s)*(6*C*r+5*C+s) := by
    apply Int.mul_nonneg (Int.mul_nonneg hs (by omega))
    have h := Int.mul_nonneg hC hr
    grind
  have hid :
      4*C*C*(C*r*(r+1)*(2*r+1)+3*(r+1)*(r+1)*s) +
          C*C*(C*(2*r+1)+s)-(C*(2*r+1)+s)^3 =
        s*(2*C-s)*(6*C*r+5*C+s) := by grind
  have hCC : 0 ≤ 4*C*C := by
    exact Int.mul_nonneg (Int.mul_nonneg (by decide) hC) hC
  have hb := Int.mul_le_mul_of_nonneg_left hE hCC
  grind

/-- A bin of at least five elements pays for its extraction cost. -/
theorem weight_large_five (n : Nat) (hn : 5 ≤ n) :
    6*n ≤ 5*(n*n/4) := by
  by_cases h : n=5
  · subst n; decide
  · have h6 : 6 ≤ n := by omega
    have h5 : 5 ≤ n-1 := by omega
    have hmul := Nat.mul_le_mul_left n h5
    have hw := restricted_weight n
    grind

theorem weight_large_ten (n : Nat) (hn : 10 ≤ n) :
    9*n ≤ 4*(n*n/4) := by
  have h9 : 9 ≤ n-1 := by omega
  have hmul := Nat.mul_le_mul_left n h9
  have hw := restricted_weight n
  grind

/-- Rational comparisons for the p>=2^15 energy constants, cross-multiplied. -/
theorem energy_constants :
    256 * (12*29*29*50^3*32768 : Nat) <
      625*11*(49^3*20^2*32768-29^2*50^3) ∧
    128 * (12*107*107*50^3*32768 : Nat) <
      625 * (3*(49^3*100^2*32768-107^2*50^3)) := by decide

/-- Other rational constants in the proof, with positive denominators cleared. -/
theorem endpoint_constants :
    101^2*49 < (2*100^2*25 : Nat) ∧
    4*101^2*361 < (15*100^2*100 : Nat) ∧
    20*50 < 7*181 ∧ 40*50 < 19*181 ∧
    20*(10*181+7) ≤ 29*7*181 ∧
    100*(20*181+19) ≤ 107*19*181 ∧
    10*(128*12)^2 < (375*13)^2 ∧
    275*46*7 < 181*49*10 ∧
    11*60^2 < 2*32768 ∧
    13^2*6*33*7 < 10*32768 ∧
    17*181*5*10 > 23*20*46*7 ∧
    16*361*10*400 > 17*49*25*100*11 ∧
    8*(17*1267+10*152) < 152*1267 ∧
    3*(13*1267+10*50) < 50*1267 ∧
    8*(17*181+40) < 7*20*181 ∧
    5*(181+4) < 3*2*181 := by decide

theorem terminal_budget (x : Nat) (hx : 181 ≤ x) :
    60*(2*x+1) ≤ x*x := by
  have h := Nat.mul_le_mul_right x hx
  omega

theorem matching_budget (x : Nat) (hx : 181 ≤ x) :
    6*(4*x+2) ≤ x*x := by
  have h := Nat.mul_le_mul_right x hx
  omega

end OrientedMixed16

#print axioms OrientedMixed16.threshold_of_fourfold
#print axioms OrientedMixed16.threshold_ge
#print axioms OrientedMixed16.lift_identity
#print axioms OrientedMixed16.spread_identity
#print axioms OrientedMixed16.two_element_period_identity
#print axioms OrientedMixed16.three_element_period_identity
#print axioms OrientedMixed16.residual_cap
#print axioms OrientedMixed16.cheap_delta
#print axioms OrientedMixed16.binary_three_delta
#print axioms OrientedMixed16.half_delta
#print axioms OrientedMixed16.third_delta
#print axioms OrientedMixed16.line_low_delta
#print axioms OrientedMixed16.line_high_delta
#print axioms OrientedMixed16.packed_moment
#print axioms OrientedMixed16.restricted_weight
#print axioms OrientedMixed16.weight_large_five
#print axioms OrientedMixed16.weight_large_ten
#print axioms OrientedMixed16.energy_constants
#print axioms OrientedMixed16.endpoint_constants
#print axioms OrientedMixed16.terminal_budget
#print axioms OrientedMixed16.matching_budget

