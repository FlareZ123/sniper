import Std

namespace ActiveFiber49

abbrev V (w k : Nat) := Sum (Fin w) (Fin k)
abbrev A (k q : Nat) := Sum (Fin k) (Fin q)
abbrev Mat (w k q : Nat) := A k q → V w k → Bool
abbrev Form (w k : Nat) := V w k → V w k → Bool
abbrev Tri (k : Nat) := {ij : Fin k × Fin k // ij.1 ≤ ij.2}

-- B has a k-by-k identity on the bottom rows, and vanishes on the top rows.
def out {w k q : Nat} (F : Mat w k q) : Form w k
  | .inl _, .inl _ => false
  | .inl i, .inr j => F (.inl j) (.inl i)
  | .inr i, .inl j => F (.inl i) (.inl j)
  | .inr i, .inr j => Bool.xor (F (.inl i) (.inr j)) (F (.inl j) (.inr i))

def admissible {w k : Nat} (T : Form w k) : Prop :=
  (∀ i j, T i j = T j i) ∧ (∀ i, T i i = false) ∧
  (∀ i j, T (.inl i) (.inl j) = false)

def freeRows {w k q : Nat} (F : Mat w k q) : Fin q → V w k → Bool :=
  fun i j => F (.inr i) j

def freeTri {w k q : Nat} (F : Mat w k q) : Tri k → Bool :=
  fun ij => F (.inl ij.val.1) (.inr ij.val.2)

def lift {w k q : Nat} (T : Form w k) (R : Fin q → V w k → Bool)
    (D : Tri k → Bool) : Mat w k q
  | .inr i, j => R i j
  | .inl i, .inl j => T (.inr i) (.inl j)
  | .inl i, .inr j =>
    if h : i ≤ j then D ⟨(i,j),h⟩
    else Bool.xor (T (.inr i) (.inr j)) (D ⟨(j,i), by change j ≤ i; omega⟩)

theorem out_admissible {w k q : Nat} (F : Mat w k q) : admissible (out F) := by
  constructor
  · intro i j
    cases i <;> cases j <;> simp [out, Bool.xor_comm]
  constructor
  · intro i
    cases i <;> simp [out]
  · intro i j
    rfl

-- Every alternating target vanishing on the top block is attained.
theorem lift_out {w k q : Nat} (T : Form w k) (hT : admissible T)
    (R : Fin q → V w k → Bool) (D : Tri k → Bool) : out (lift T R D) = T := by
  funext i j
  cases i with
  | inl i =>
    cases j with
    | inl j => exact (hT.2.2 i j).symm
    | inr j => exact hT.1 (.inr j) (.inl i)
  | inr i =>
    cases j with
    | inl j => rfl
    | inr j =>
      by_cases he : i = j
      · subst j
        simpa [out] using (hT.2.1 (.inr i)).symm
      · by_cases hij : i ≤ j
        · have hji : ¬ j ≤ i := by omega
          simp only [out, lift, dite_eq_left hij, dite_eq_right hji]
          rw [hT.1 (.inr j) (.inr i)]
          cases D ⟨(i,j),hij⟩ <;> cases T (.inr i) (.inr j) <;> rfl
        · have hji : j ≤ i := by omega
          simp only [out, lift, dite_eq_right hij, dite_eq_left hji]
          cases D ⟨(j,i),hji⟩ <;> cases T (.inr i) (.inr j) <;> rfl

-- Read back precisely the free q-by-(w+k) rectangle and upper triangle.
theorem lift_freeRows {w k q : Nat} (T : Form w k)
    (R : Fin q → V w k → Bool) (D : Tri k → Bool) : freeRows (lift T R D) = R := rfl

theorem lift_freeTri {w k q : Nat} (T : Form w k)
    (R : Fin q → V w k → Bool) (D : Tri k → Bool) : freeTri (lift T R D) = D := by
  funext ij
  rcases ij with ⟨⟨i,j⟩,h⟩
  simp [freeTri, lift, h]

-- Every preimage is reconstructed from those free coordinates alone.
theorem reconstruct {w k q : Nat} (F : Mat w k q) :
    lift (out F) (freeRows F) (freeTri F) = F := by
  funext i j
  cases i with
  | inr i => rfl
  | inl i =>
    cases j with
    | inl j => rfl
    | inr j =>
      by_cases hij : i ≤ j
      · simp [lift, freeTri, hij]
      · simp only [lift, dite_eq_right hij, out, freeTri]
        cases F (.inl i) (.inr j) <;> cases F (.inl j) (.inr i) <;> rfl

-- The exact affine fiber is in bijection with independent binary choices.
def fiber {w k q : Nat} (T : Form w k) := {F : Mat w k q // out F = T}

def param {w k q : Nat} (T : Form w k) (hT : admissible T)
    (X : (Fin q → V w k → Bool) × (Tri k → Bool)) : fiber (q:=q) T :=
  ⟨lift T X.1 X.2, lift_out T hT X.1 X.2⟩

def coords {w k q : Nat} {T : Form w k} (F : fiber (q:=q) T) :=
  (freeRows F.val, freeTri F.val)

theorem coords_param {w k q : Nat} (T : Form w k) (hT : admissible T)
    (X : (Fin q → V w k → Bool) × (Tri k → Bool)) : coords (param T hT X) = X := by
  rcases X with ⟨R,D⟩
  simp [coords, param, lift_freeRows, lift_freeTri]

theorem param_coords {w k q : Nat} (T : Form w k) (hT : admissible T)
    (F : fiber (q:=q) T) : param T hT (coords F) = F := by
  apply Subtype.ext
  change lift T (freeRows F.val) (freeTri F.val) = F.val
  calc
    _ = lift (out F.val) (freeRows F.val) (freeTri F.val) :=
      congrArg (fun S => lift S (freeRows F.val) (freeTri F.val)) F.property.symm
    _ = F.val := reconstruct F.val

-- The number of free positions is q*(w+k)+k*(k+1)/2;
-- q=b'-k and v=w+k give the exponent b'v-kv+k(k+1)/2.
theorem exponent_identity (w k q : Nat) :
    q*(w+k)+k*(k+1)/2 = (q+k)*(w+k)-k*(w+k)+k*(k+1)/2 := by
  rw [Nat.add_mul, Nat.add_sub_cancel]

#print axioms out_admissible
#print axioms lift_out
#print axioms lift_freeRows
#print axioms lift_freeTri
#print axioms reconstruct
#print axioms coords_param
#print axioms param_coords
#print axioms exponent_identity

end ActiveFiber49
