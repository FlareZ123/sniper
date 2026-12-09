import Std
namespace BoundedTorsionRainbow
-- Integer bounds behind the deliberately generous constants.
theorem structural_series (k : Nat) (hk : k ≥ 32) : 61440*k < 2^k := by
  obtain ⟨j,hj⟩ : ∃ j, k = 32+j := ⟨k-32, by omega⟩
  subst k
  induction j with
  | zero => decide
  | succ j ih =>
    rw [show 32+(j+1) = (32+j)+1 by omega, Nat.pow_succ]
    omega

theorem robust_union (m : Nat) (hm : m ≥ 128) :
    4*2^26*(m+1) < 2^m := by
  obtain ⟨j,hj⟩ : ∃ j, m = 128+j := ⟨m-128, by omega⟩
  subst m
  induction j with
  | zero => decide
  | succ j ih =>
    rw [show 128+(j+1) = (128+j)+1 by omega, Nat.pow_succ]
    omega

theorem repair_tail (m : Nat) (hm : m ≥ 128) :
    8*2^35*(m+1) < 2^m := by
  obtain ⟨j,hj⟩ : ∃ j, m = 128+j := ⟨m-128, by omega⟩
  subst m
  induction j with
  | zero => decide
  | succ j ih =>
    rw [show 128+(j+1) = (128+j)+1 by omega, Nat.pow_succ]
    omega
#print axioms structural_series
#print axioms robust_union
#print axioms repair_tail
end BoundedTorsionRainbow
