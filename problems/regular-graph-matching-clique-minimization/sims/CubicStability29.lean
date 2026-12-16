import CubicThreshold29

namespace CubicStability29
open CubicThreshold29

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem strictCerts :
  check (psub X (scale 1536000 (ppow Z 18))) 18 = true ∧
  check (psub deltaPoly (scale 6007746138553733244518400000 (ppow Z 32))) 32 = true ∧
  check (psub noSingletonPoly (scale 524128256 (ppow Z 24))) 24 = true := by decide +kernel

theorem strict_of_cert (P : Poly) (n : Nat) (c : Int) (hc : 0 < c)
    (h : check (psub P (scale c (ppow Z n))) n = true)
    (z : Rat) (hz : 0 < z) (hz1 : z ≤ 1) : 0 < peval P z := by
  have hz0 : 0 ≤ z := Rat.le_of_lt hz
  have hzpos : peval Z z = z := by simp [Z, peval]; grind
  have hh := check_sound _ _ h z hz0 hz1
  simp only [eval_sub, eval_scale, eval_pow, hzpos] at hh
  have hpos : 0 < (c : Rat) * z ^ n :=
    Rat.mul_pos (Rat.intCast_pos.mpr hc) (Rat.pow_pos hz)
  have hle : (c : Rat) * z ^ n ≤ peval P z := (Rat.le_iff_sub_nonneg _ _).mpr hh
  grind

theorem strict_scalars (z : Rat) (hz : 0 < z) (hz1 : z ≤ 1) :
  0 < peval X z ∧ 0 < peval deltaPoly z ∧ 0 < peval noSingletonPoly z := by
  exact ⟨strict_of_cert _ _ _ (by decide) strictCerts.1 z hz hz1,
    strict_of_cert _ _ _ (by decide) strictCerts.2.1 z hz hz1,
    strict_of_cert _ _ _ (by decide) strictCerts.2.2 z hz hz1⟩

#print axioms strictCerts
#print axioms strict_of_cert
#print axioms strict_scalars
end CubicStability29
