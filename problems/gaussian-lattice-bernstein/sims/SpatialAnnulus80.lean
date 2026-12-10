import Std

namespace SpatialAnnulus80

theorem shell_area (U C rho innerThickness exteriorArea : Nat)
    (hr : rho ≤ C*U^4) (ht : innerThickness ≤ C*U^3)
    (he : exteriorArea ≤ C^2*U^7) :
    rho*innerThickness + exteriorArea ≤ 2*C^2*U^7 := by
  have h := Nat.mul_le_mul hr ht
  calc
    rho*innerThickness + exteriorArea ≤ (C*U^4)*(C*U^3) + C^2*U^7 :=
      Nat.add_le_add h he
    _ = 2*C^2*U^7 := by
      have hp : U^4*U^3 = U^7 := by rw [← Nat.pow_add]
      calc
        (C*U^4)*(C*U^3) + C^2*U^7 = (C*C)*(U^4*U^3) + C^2*U^7 := by ac_rfl
        _ = 2*C^2*U^7 := by
          rw [hp, ← Nat.pow_two, ← Nat.add_mul]
          congr 1
          omega

theorem joint_budget (U C n spatial frequencySquared : Nat)
    (hs : spatial ≤ C*U^7) (hf : frequencySquared ≤ C*U^7)
    (hn : U^8 ≤ n) : spatial*frequencySquared ≤ C^2*n*U^6 := by
  calc
    spatial*frequencySquared ≤ (C*U^7)*(C*U^7) := Nat.mul_le_mul hs hf
    _ = C^2*(U^8*U^6) := by
      calc
        (C*U^7)*(C*U^7) = (C*C)*(U^7*U^7) := by ac_rfl
        _ = C^2*(U^8*U^6) := by rw [← Nat.pow_two, ← Nat.pow_add, ← Nat.pow_add]
    _ ≤ C^2*(n*U^6) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hn)
    _ = C^2*n*U^6 := by ac_rfl

theorem convolution_tail_budget (U : Nat) (hu : 1 ≤ U) : U^7 ≤ U^18 := by
  have h11 : 1 ≤ U^11 := Nat.one_le_pow _ _ hu
  calc
    U^7 = U^7*1 := by simp
    _ ≤ U^7*U^11 := Nat.mul_le_mul_left _ h11
    _ = U^18 := by rw [← Nat.pow_add]

#print axioms shell_area
#print axioms joint_budget
#print axioms convolution_tail_budget

end SpatialAnnulus80
