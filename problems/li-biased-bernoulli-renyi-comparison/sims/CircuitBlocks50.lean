import Std

namespace CircuitBlocks50

theorem corner_identity (x y p : Int) :
    5*p*y - (p-y+x)*(6*y-x) = (y-x)*(6*y-x-p) := by grind

theorem corner_compare (x y p : Int) (h1 : x ≤ y) (h2 : p ≤ 6*y-x) :
    (p-y+x)*(6*y-x) ≤ 5*p*y := by
  have h := Int.mul_nonneg (by omega : 0 ≤ y-x) (by omega : 0 ≤ 6*y-x-p)
  have he := corner_identity x y p
  omega

theorem type_a_identity (x y : Int) :
    (6*y-x)^2*(3*y-x) - 32*(3*y-2*x)*y^2 =
      4*y^2*(3*y-2*x) + x^2*(15*y-x) := by grind

theorem type_a_positive (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) (hc : 2*x ≤ y) :
    32*(3*y-2*x)*y^2 ≤ (6*y-x)^2*(3*y-x) := by
  have h1 : 0 ≤ 4*y^2*(3*y-2*x) := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hy)) (by omega)
  have h2 : 0 ≤ x^2*(15*y-x) := Int.mul_nonneg (Int.pow_nonneg hx) (by omega)
  have he := type_a_identity x y
  omega

theorem type_b_identity (x y : Int) :
    8*(6*y-x)*(3*y-x)^2 - 128*(3*y-2*x)*y^2 =
      19*y^3 + 7*y^2*(y-2*x) + 21*y*(y-2*x)^2 + (y-2*x)^3 := by grind

theorem type_b_positive (x y : Int) (_hx : 0 ≤ x) (hy : 0 ≤ y) (hc : 2*x ≤ y) :
    128*(3*y-2*x)*y^2 ≤ 8*(6*y-x)*(3*y-x)^2 := by
  have hz : 0 ≤ y-2*x := by omega
  have h1 : 0 ≤ 19*y^3 := Int.mul_nonneg (by decide) (Int.pow_nonneg hy)
  have h2 : 0 ≤ 7*y^2*(y-2*x) := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hy)) hz
  have h3 : 0 ≤ 21*y*(y-2*x)^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) hy) (Int.pow_nonneg hz)
  have h4 : 0 ≤ (y-2*x)^3 := Int.pow_nonneg hz
  have he := type_b_identity x y
  omega

theorem coarse_all (k : Nat) (hk : 3 ≤ k) : k*3^(k+1) ≤ 4^(k+1) := by
  obtain ⟨j,rfl⟩ : ∃ j, k = j+3 := ⟨k-3,by omega⟩
  induction j with
  | zero => decide
  | succ j ih =>
    have h : (j+1+3)*3 ≤ 4*(j+3) := by omega
    have hh := Nat.mul_le_mul_right (3^(j+3+1)) h
    have hi := Nat.mul_le_mul_left 4 (ih (by omega))
    rw [show j+1+3+1 = (j+3+1)+1 by omega, Nat.pow_succ, Nat.pow_succ]
    calc
      (j+1+3)*(3^(j+3+1)*3) = ((j+1+3)*3)*3^(j+3+1) := by grind
      _ ≤ (4*(j+3))*3^(j+3+1) := hh
      _ = 4*((j+3)*3^(j+3+1)) := by grind
      _ ≤ 4*4^(j+3+1) := hi
      _ = 4^(j+3+1)*4 := by grind

theorem coarse_singleton (k : Nat) (hk : 7 ≤ k) : k*3^k ≤ 4^k := by
  obtain ⟨j,rfl⟩ : ∃ j, k = j+7 := ⟨k-7,by omega⟩
  induction j with
  | zero => decide
  | succ j ih =>
    have h : (j+1+7)*3 ≤ 4*(j+7) := by omega
    have hh := Nat.mul_le_mul_right (3^(j+7)) h
    have hi := Nat.mul_le_mul_left 4 (ih (by omega))
    rw [show j+1+7 = (j+7)+1 by omega, Nat.pow_succ, Nat.pow_succ]
    calc
      (j+1+7)*(3^(j+7)*3) = ((j+1+7)*3)*3^(j+7) := by grind
      _ ≤ (4*(j+7))*3^(j+7) := hh
      _ = 4*((j+7)*3^(j+7)) := by grind
      _ ≤ 4*4^(j+7) := hi
      _ = 4^(j+7)*4 := by grind

#print axioms corner_identity
#print axioms corner_compare
#print axioms type_a_identity
#print axioms type_a_positive
#print axioms type_b_identity
#print axioms type_b_positive
#print axioms coarse_all
#print axioms coarse_singleton
end CircuitBlocks50
