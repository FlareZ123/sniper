import Std
set_option autoImplicit false
namespace KernelPay96

theorem pow_dominates (a debt m k : Nat) (ha : 0 < a) (hm : debt ≤ m)
    (hk : 0 < k) : debt ≤ a * m ^ k := by
  have ha1 : 1 ≤ a := ha
  have hp : m ≤ m ^ k := by
    cases m with
    | zero => exact Nat.zero_le _
    | succ m =>
      have h : 1 ≤ m + 1 := by omega
      obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k-1, by omega⟩
      rw [Nat.pow_succ]
      have hpow : 1 ≤ (m+1)^j := Nat.one_le_pow j (m+1) h
      simpa using Nat.mul_le_mul_right (m+1) hpow
  exact Nat.le_trans hm (Nat.le_trans hp (by simpa using Nat.mul_le_mul_right (m^k) ha1))

theorem paid_linear (a debt m k : Nat) (ha : 0 < a) (hm : debt ≤ m)
    (hk : 0 < k) : (debt : Int) ≤ (a : Int) * (m : Int)^k := by
  exact_mod_cast pow_dominates a debt m k ha hm hk

theorem sum_distrib (xs : List Nat) (a : Nat) :
    (xs.map (fun x => a*x)).sum = a*xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.mul_add]

theorem sum_distrib_right (xs : List Nat) (a : Nat) :
    (xs.map (fun x => x*a)).sum = xs.sum*a := by
  simpa only [Nat.mul_comm] using sum_distrib xs a

theorem pair_kernel (xs ys : List Nat) :
    (xs.map (fun a => (ys.map (fun b => a*b)).sum)).sum = xs.sum * ys.sum := by
  simp only [sum_distrib, sum_distrib_right]

def tupleSum : List (List Nat) → Nat
| [] => 1
| xs :: rest => (xs.map (fun x => x * tupleSum rest)).sum

theorem tuple_kernel (families : List (List Nat)) :
    tupleSum families = (families.map List.sum).prod := by
  induction families with
  | nil => rfl
  | cons xs rest ih =>
    simp [tupleSum, sum_distrib_right, ih]

#print axioms pow_dominates
#print axioms paid_linear
#print axioms sum_distrib
#print axioms sum_distrib_right
#print axioms pair_kernel
#print axioms tuple_kernel
end KernelPay96
