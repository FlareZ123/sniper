def localRigid (p : Nat) : Prop :=
  ∀ a b : Fin p,
    let x : Fin p := a * a + 5 * a + 5
    let y : Fin p := b * b + 5 * b + 5
    x * x + y * y = 2 → x * x = 1 ∧ y * y = 1

theorem local_rigid_3 : localRigid 3 := by decide
theorem local_rigid_5 : localRigid 5 := by decide
theorem local_rigid_7 : localRigid 7 := by decide
theorem local_rigid_11 : localRigid 11 := by decide
theorem local_rigid_13 : localRigid 13 := by decide

-- Trigger CI against the workflow with the Lean step after toolchain setup.
