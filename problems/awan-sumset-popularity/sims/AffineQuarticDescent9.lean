import Lean
set_option maxHeartbeats 2000000
namespace AffineQuarticDescent9

-- All modular obstructions are in the indicated finite residue rings.
theorem cover_E5_mod8 : ∀ u v n : Fin 8,
    u.val % 2 = 1 ∨ v.val % 2 = 1 →
    n.val^2 % 8 ≠ (5*u.val^4+6*u.val^2*v.val^2+2*v.val^4) % 8 := by
  decide

theorem cover_Eprime5_mod5 : ∀ u v : Fin 5,
    u.val ≠ 0 ∨ v.val ≠ 0 →
    (u.val^4+4*u.val^2*v.val^2+v.val^4) % 5 ≠ 0 := by
  decide

theorem cover_Eprime10_mod5 : ∀ u v : Fin 5,
    u.val ≠ 0 ∨ v.val ≠ 0 →
    (u.val^4+2*u.val^2*v.val^2+4*v.val^4) % 5 ≠ 0 := by
  decide

theorem cover_Eprime2_step1 : ∀ u n : Fin 5,
    u.val ≠ 0 → n.val^2 % 5 ≠ (2*u.val^4) % 5 := by
  decide

theorem cover_Eprime2_step2 : ∀ v n : Fin 5,
    v.val ≠ 0 → n.val^2 % 5 ≠ (3*v.val^4) % 5 := by
  decide

theorem gaussian_nonresidue2 : ∀ a b : Fin 5,
    (a.val^2+2*b.val^2) % 5 = 0 → a.val = 0 ∧ b.val = 0 := by
  decide

theorem gaussian_nonresidue3 : ∀ a b : Fin 5,
    (a.val^2+3*b.val^2) % 5 = 0 → a.val = 0 ∧ b.val = 0 := by
  decide

-- Good reduction point counts, including the point at infinity.
def countE (p : Nat) : Nat :=
  1 + ((List.range p).flatMap fun x => (List.range p).map fun y => (x,y)).countP
    (fun (x,y) => ((Int.ofNat y)^2 - ((Int.ofNat x)^3 - 10*(Int.ofNat x)^2+50*(Int.ofNat x))) % Int.ofNat p == 0)

theorem countE3 : countE 3 = 2 := by decide
theorem countE7 : countE 7 = 4 := by decide

-- Coefficient-cleared scalar identities used in the descent and rotation proof.
theorem elliptic_substitution (t : Int) :
    (5*(1+t))^3 - 10*(5*(1+t))^2 + 50*(5*(1+t)) = 125*(1+t)*(1+t^2) := by grind

theorem half_angle_plus (t : Int) :
    ((1+t^2)-(1-t^2)+2*t)*(1+t) = 2*t*(1+t)^2 := by grind

theorem half_angle_sum (t : Int) :
    ((1-t^2)+2*t-(1+t^2))*(1+t) = 2*t*(1-t^2) := by grind

theorem half_angle_diff (t : Int) :
    ((1+t^2)+2*t-(1-t^2))*(1-t) = 2*t*(1-t^2) := by grind

theorem rank_one_det (c s a b e f : Int) :
    (c*a^2+s*e^2)*(c*b^2+s*f^2)-(c*a*b+s*e*f)^2 = c*s*(a*f-b*e)^2 := by grind

theorem rank_one_det_minus (c s a b e f : Int) :
    ((-s)*a^2+c*e^2)*((-s)*b^2+c*f^2)-((-s)*a*b+c*e*f)^2 = -c*s*(a*f-b*e)^2 := by grind

theorem Eprime2_div25 (u v : Int) :
    2*(5*u)^4+20*(5*u)^2*v^2-50*v^4 = 25*(50*u^4+20*u^2*v^2-2*v^4) := by grind

-- C = c*s*(c/e1-s/e2) = (1+t)/(1+t^2), after clearing denominators.
theorem half_angle_C (t : Int) :
    (1-t^2)*(2*t)*((1-t^2)*(-2*t*(1-t))-(2*t)*(2*t*(1+t))) =
    (1+t)*(1+t^2)*(2*t*(1+t))*(-2*t*(1-t)) := by grind

#print axioms cover_E5_mod8
#print axioms cover_Eprime5_mod5
#print axioms cover_Eprime10_mod5
#print axioms cover_Eprime2_step1
#print axioms cover_Eprime2_step2
#print axioms gaussian_nonresidue2
#print axioms gaussian_nonresidue3
#print axioms countE3
#print axioms countE7
#print axioms elliptic_substitution
#print axioms half_angle_plus
#print axioms half_angle_sum
#print axioms half_angle_diff
#print axioms rank_one_det
#print axioms rank_one_det_minus
#print axioms Eprime2_div25
#print axioms half_angle_C
end AffineQuarticDescent9
