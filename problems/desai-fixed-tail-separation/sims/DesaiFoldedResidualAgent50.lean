import Std

namespace DesaiFoldedResidualAgent50

-- All final numerical margins of the large-R exclusion, expressed in t=1/R.
theorem singletonPairBudget (t m : Rat) (ht : 0 ≤ t) (ht' : t ≤ 1/128)
    (hm : 2 ≤ m) :
    1 + 2*m*t + 12*m*t^2 + 23*t + 74*t^2 < m := by
  have hm0 : 0 ≤ m := by grind
  have hsq : t^2 ≤ (1/128)*t := by
    rw [Rat.pow_succ, Rat.pow_one]
    exact Rat.mul_le_mul_of_nonneg_right ht' ht
  have hsq' : t^2 ≤ 1/16384 := by
    have h := Rat.mul_le_mul_of_nonneg_left ht' (show (0:Rat) ≤ 1/128 by grind)
    grind
  have hmt := Rat.mul_le_mul_of_nonneg_left ht' hm0
  have hms := Rat.mul_le_mul_of_nonneg_left hsq' hm0
  grind

theorem noNextLength (t : Rat) (ht : 0 ≤ t) (ht' : t ≤ 1/128) :
    4*t + 239*t^2 < 1 := by
  have hsq : t^2 ≤ (1/128)*t := by
    rw [Rat.pow_succ, Rat.pow_one]
    exact Rat.mul_le_mul_of_nonneg_right ht' ht
  have hsq' : t^2 ≤ 1/16384 := by
    have h := Rat.mul_le_mul_of_nonneg_left ht' (show (0:Rat) ≤ 1/128 by grind)
    grind
  grind

-- The uniform defect bound after isolating the L+1 singleton term.
theorem defectBudget (l t : Rat) (hl : 2 ≤ l) (ht : 0 ≤ t) :
    (l+1)*(1+2*t)+239*l*t ≤ l+1+242*l*t := by
  have h := Rat.mul_le_mul_of_nonneg_right hl ht
  grind

theorem atMostOneExtra (l t : Rat) (hl : 2 ≤ l) (ht : 0 ≤ t) (ht' : t ≤ 1/256) :
    l+1+242*l*t < 2*(l+2) := by
  have h := Rat.mul_le_mul_of_nonneg_left ht' (show 0 ≤ l by grind)
  grind

theorem noExtra (l t : Rat) (hl : 2 ≤ l) (ht : 0 ≤ t)
    (h : 243*l*t ≤ 1) : l+1+242*l*t < l+2 := by
  have hpos : 0 ≤ l*t := Rat.mul_nonneg (by grind) ht
  grind

-- For R>=128, central binomial-envelope terms beyond floor(R/4)
-- are at most C3/R in total: R^2 <= 2^(floor(R/4)-1).
theorem fourBlockSquare (k : Nat) (hk : 32 ≤ k) :
    (4*k+3)^2 ≤ 2^(k-1) := by
  obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le hk
  rw [hd]
  clear hd hk k
  induction d with
  | zero => decide
  | succ d ih =>
    have hp : (32+(d+1)-1 : Nat) = (32+d-1)+1 := by omega
    rw [hp, Nat.pow_succ]
    have hA : 4*(32+(d+1))+3 ≤ 4*(32+d)+7 := by omega
    have hB : 4*(32+d)+7 ≤ 2*(4*(32+d)+3) := by omega
    have hC : (4*(32+(d+1))+3)^2 ≤ 2*(4*(32+d)+3)^2 := by
      have hx : 16 ≤ 4*(32+d)+3 := by omega
      have h1 : 4*(4*(32+(d+1))+3) ≤ 5*(4*(32+d)+3) := by omega
      have h2 := Nat.mul_le_mul h1 h1
      simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
      grind
    exact Nat.le_trans hC (by simpa [Nat.pow_succ, Nat.mul_comm] using Nat.mul_le_mul_left 2 ih)

theorem centralTail (r : Nat) (hr : 128 ≤ r) :
    r^2 ≤ 2^(r/4-1) := by
  have hk : 32 ≤ r/4 := by omega
  have hb : r ≤ 4*(r/4)+3 := by omega
  have h1 := Nat.mul_le_mul hb hb
  have h2 := fourBlockSquare (r/4) hk
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul] at h2 ⊢
  exact Nat.le_trans h1 h2

-- Cleared elementary comparison of the baseline factorial ratios.
theorem baseR2 (r : Rat) (hr : 128 ≤ r) :
    12*r^2 ≤ 4*(2*r-2)*(2*r-3) := by
  have h : 0 ≤ (r-128)*(r-128) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem baseR3 (r : Rat) (hr : 128 ≤ r) :
    60*r^3 ≤ 10*(2*r-2)*(2*r-3)*(2*r-4) := by
  have h : 0 ≤ r-128 := by grind
  have h2 : 0 ≤ (r-128)*(r-128) := Rat.mul_nonneg h h
  have h3 : 0 ≤ (r-128)*(r-128)*(r-128) := Rat.mul_nonneg h2 h
  grind

theorem tripleBase (r : Rat) (hr : 128 ≤ r) :
    30*r^2 ≤ 9*(2*r-3)*(2*r-5) := by
  have h : 0 ≤ (r-128)*(r-128) := Rat.mul_nonneg (by grind) (by grind)
  grind

-- An additional common mass >=3L improves the leading singleton
-- ratio by using the beta-prime exponent N+2L.
theorem commonMassBudget (t : Rat) (ht : 0 < t) (ht' : t ≤ 1/1024) :
    (151/100)*t + 239*t^2 + 16385*t^3 < (199/100)*t := by
  have h0 : 0 ≤ t := by grind
  have hs : t^2 ≤ (1/1024)*t := by
    rw [Rat.pow_succ, Rat.pow_one]
    exact Rat.mul_le_mul_of_nonneg_right ht' h0
  have hc : t^3 ≤ (1/1048576)*t := by
    rw [Rat.pow_succ]
    have h := Rat.mul_le_mul_of_nonneg_right hs h0
    have h2 := Rat.mul_le_mul_of_nonneg_left hs (show (0:Rat) ≤ 1/1024 by grind)
    grind
  grind

theorem exponentialTail (r : Nat) (hr : 128 ≤ r) :
    r^4 ≤ 2^(2*r-6) := by
  have h := centralTail r hr
  have h2 := Nat.mul_le_mul h h
  have hx : (r/4-1)+(r/4-1) ≤ 2*r-6 := by omega
  have h3 := Nat.pow_le_pow_right (by decide : 0 < (2:Nat)) hx
  simp only [Nat.pow_add] at h3
  have he : r^4=r^2*r^2 := by rw [← Nat.pow_add]
  rw [he]
  exact Nat.le_trans h2 h3

end DesaiFoldedResidualAgent50

#print axioms DesaiFoldedResidualAgent50.singletonPairBudget
#print axioms DesaiFoldedResidualAgent50.noNextLength
#print axioms DesaiFoldedResidualAgent50.defectBudget
#print axioms DesaiFoldedResidualAgent50.atMostOneExtra
#print axioms DesaiFoldedResidualAgent50.noExtra
#print axioms DesaiFoldedResidualAgent50.centralTail
#print axioms DesaiFoldedResidualAgent50.baseR2
#print axioms DesaiFoldedResidualAgent50.baseR3
#print axioms DesaiFoldedResidualAgent50.tripleBase
#print axioms DesaiFoldedResidualAgent50.commonMassBudget
#print axioms DesaiFoldedResidualAgent50.exponentialTail
