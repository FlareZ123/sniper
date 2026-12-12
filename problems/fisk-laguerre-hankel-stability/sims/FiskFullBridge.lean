import FiskOrder6Bulk22
import FiskOrder6Bulk22CleanNamespace
set_option maxRecDepth 20000
set_option maxHeartbeats 5000000
namespace FiskAxiomCleanup

theorem getD_bridge {α : Type} (xs : List α) (n : Nat) (d : α) :
    xs.sniperGetD n d = xs.getD n d := by
  induction xs generalizing n with
  | nil => simp [List.sniperGetD]
  | cons x xs ih =>
    cases n with
    | zero => simp [List.sniperGetD]
    | succ n => simp [List.sniperGetD, ih]

theorem int_beq_bridge (a b : Int) :
    (a == b) = @decide (a = b) (Int.decEq a b) := by
  apply Bool.eq_iff_iff.mpr
  rw [beq_iff_eq]
  rw [decide_eq_true_eq]

theorem instance_bridge :
  FiskOrder6Bulk22Clean.instBEqInt_fiskOrder6Bulk22CleanNamespace = Int.instLinearOrderPackage.toBEq := by
  change BEq.mk (fun a b : Int => @decide (a = b) (Int.decEq a b)) = BEq.mk (fun a b : Int => a == b)
  exact congrArg BEq.mk (funext fun a => funext fun b => (int_beq_bridge a b).symm)

theorem trim_bridge : FiskOrder6Bulk22Clean.trim = FiskOrder6Bulk22.trim := by
  unfold FiskOrder6Bulk22Clean.trim FiskOrder6Bulk22.trim
  rfl

theorem pa_bridge : FiskOrder6Bulk22Clean.pa = FiskOrder6Bulk22.pa := by
  unfold FiskOrder6Bulk22Clean.pa FiskOrder6Bulk22.pa
  simp only [trim_bridge, getD_bridge]

theorem ps_bridge : FiskOrder6Bulk22Clean.ps = FiskOrder6Bulk22.ps := by
  unfold FiskOrder6Bulk22Clean.ps FiskOrder6Bulk22.ps
  simp only [trim_bridge]

theorem pm_bridge : FiskOrder6Bulk22Clean.pm = FiskOrder6Bulk22.pm := by
  unfold FiskOrder6Bulk22Clean.pm FiskOrder6Bulk22.pm
  simp only [trim_bridge, getD_bridge]

theorem pd_bridge : FiskOrder6Bulk22Clean.pd = FiskOrder6Bulk22.pd := by
  unfold FiskOrder6Bulk22Clean.pd FiskOrder6Bulk22.pd
  simp only [trim_bridge, getD_bridge]

theorem p2_bridge : FiskOrder6Bulk22Clean.p2 = FiskOrder6Bulk22.p2 := by
  unfold FiskOrder6Bulk22Clean.p2 FiskOrder6Bulk22.p2
  simp only [trim_bridge]

theorem pp_bridge (p : List Int) (n : Nat) : FiskOrder6Bulk22Clean.pp p n = FiskOrder6Bulk22.pp p n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [FiskOrder6Bulk22Clean.pp, FiskOrder6Bulk22.pp, pm_bridge, ih]

theorem br_bridge (n : Nat) : FiskOrder6Bulk22Clean.br n = FiskOrder6Bulk22.br n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [FiskOrder6Bulk22Clean.br, FiskOrder6Bulk22.br, pa_bridge, pm_bridge, pd_bridge, ih]

theorem fact_bridge : FiskOrder6Bulk22Clean.fact = FiskOrder6Bulk22.fact := by
  funext n
  induction n with
  | zero => rfl
  | succ n ih => simp only [FiskOrder6Bulk22Clean.fact, FiskOrder6Bulk22.fact, ih]

theorem d_bridge : FiskOrder6Bulk22Clean.d = FiskOrder6Bulk22.d := by
  unfold FiskOrder6Bulk22Clean.d FiskOrder6Bulk22.d
  rw [fact_bridge]

theorem T_bridge : FiskOrder6Bulk22Clean.T = FiskOrder6Bulk22.T := rfl

theorem Z0_bridge : FiskOrder6Bulk22Clean.Z0 = FiskOrder6Bulk22.Z0 := rfl

theorem R10_bridge : FiskOrder6Bulk22Clean.R10 = FiskOrder6Bulk22.R10 := rfl

theorem q8_bridge : FiskOrder6Bulk22Clean.q8 = FiskOrder6Bulk22.q8 := rfl

theorem Ru_bridge (i : Nat) : FiskOrder6Bulk22Clean.Ru i = FiskOrder6Bulk22.Ru i := by
  cases i with
  | zero => rfl
  | succ i =>
    cases i with
    | zero => rfl
    | succ i => simp only [FiskOrder6Bulk22Clean.Ru, FiskOrder6Bulk22.Ru, pa_bridge, pm_bridge, ps_bridge, Z0_bridge, R10_bridge, T_bridge]

theorem coeff_bridge : FiskOrder6Bulk22Clean.coeff = FiskOrder6Bulk22.coeff := by
  unfold FiskOrder6Bulk22Clean.coeff FiskOrder6Bulk22.coeff
  simp only [getD_bridge, Ru_bridge, pm_bridge, pa_bridge]

theorem V_bridge : FiskOrder6Bulk22Clean.V = FiskOrder6Bulk22.V := by
  unfold FiskOrder6Bulk22Clean.V FiskOrder6Bulk22.V
  simp only [d_bridge, ps_bridge, pm_bridge, coeff_bridge, p2_bridge, br_bridge, pa_bridge]

theorem checkPoly_bridge (i j : Nat) : FiskOrder6Bulk22Clean.checkPoly i j = FiskOrder6Bulk22.checkPoly i j := by
  unfold FiskOrder6Bulk22Clean.checkPoly FiskOrder6Bulk22.checkPoly
  simp only [pm_bridge, ps_bridge, d_bridge, q8_bridge, T_bridge, pp_bridge, V_bridge]

theorem exact_coefficients :
  FiskOrder6Bulk22.checkPoly 0 0 = true ∧ FiskOrder6Bulk22.checkPoly 0 1 = true ∧ FiskOrder6Bulk22.checkPoly 0 2 = true ∧
  FiskOrder6Bulk22.checkPoly 1 1 = true ∧ FiskOrder6Bulk22.checkPoly 1 2 = true ∧ FiskOrder6Bulk22.checkPoly 2 2 = true := by
  simpa only [checkPoly_bridge] using FiskOrder6Bulk22Clean.second_correction_coefficients
#print axioms checkPoly_bridge
#print axioms exact_coefficients
end FiskAxiomCleanup
