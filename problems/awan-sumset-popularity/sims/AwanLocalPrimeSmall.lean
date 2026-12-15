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

def localNonrigid (p : Nat) : Prop :=
  ∃ a b : Fin p,
    let x : Fin p := a * a + 5 * a + 5
    let y : Fin p := b * b + 5 * b + 5
    x * x + y * y = 2 ∧ (x * x ≠ 1 ∨ y * y ≠ 1)

theorem local_nonrigid_17 : localNonrigid 17 := by decide
theorem local_nonrigid_19 : localNonrigid 19 := by decide
theorem local_nonrigid_23 : localNonrigid 23 := by decide
theorem local_nonrigid_29 : localNonrigid 29 := by decide
theorem local_nonrigid_31 : localNonrigid 31 := by decide
theorem local_nonrigid_37 : localNonrigid 37 := by decide
theorem local_nonrigid_41 : localNonrigid 41 := by decide
theorem local_nonrigid_43 : localNonrigid 43 := by decide
theorem local_nonrigid_47 : localNonrigid 47 := by decide
theorem local_nonrigid_53 : localNonrigid 53 := by decide
theorem local_nonrigid_59 : localNonrigid 59 := by decide
theorem local_nonrigid_61 : localNonrigid 61 := by decide
theorem local_nonrigid_67 : localNonrigid 67 := by decide

-- CI checks both rigid and nonrigid finite prime cases.
