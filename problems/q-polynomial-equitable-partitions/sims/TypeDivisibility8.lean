import Std

namespace TypeDivisibility8

def sumRange : Nat → (Nat → Nat) → Nat
  | 0, _ => 0
  | n+1, f => sumRange n f + f n

theorem sumRange_constant (n a : Nat) :
    sumRange n (fun _ => a) = n * a := by
  induction n with
  | zero => simp [sumRange]
  | succ n ih =>
      simp [sumRange, ih, Nat.succ_mul]

theorem sumRange_mul_left (n m : Nat) (f : Nat → Nat) :
    sumRange m (fun j => n * f j) = n * sumRange m f := by
  induction m with
  | zero => simp [sumRange]
  | succ m ih =>
      simp [sumRange, ih, Nat.mul_add]

theorem invariant_coordinate_sum (n m : Nat) (f : Nat → Nat → Nat)
    (hinv : ∀ i j, i < n → f i j = f 0 j) :
    sumRange m (fun j => sumRange n (fun i => f i j)) =
      n * sumRange m (fun j => f 0 j) := by
  have hinner : ∀ j, sumRange n (fun i => f i j) = n * f 0 j := by
    intro j
    induction n with
    | zero => simp [sumRange]
    | succ n ih =>
        have hsmall : ∀ i, i < n → f i j = f 0 j := by
          intro i hi
          exact hinv i j (by omega)
        have hlast : f n j = f 0 j := hinv n j (by omega)
        simp [sumRange, ih hsmall, hlast, Nat.succ_mul]
  calc
    sumRange m (fun j => sumRange n (fun i => f i j)) =
        sumRange m (fun j => n * f 0 j) := by
          apply congrArg (sumRange m)
          funext j
          exact hinner j
    _ = n * sumRange m (fun j => f 0 j) := sumRange_mul_left n m (fun j => f 0 j)

end TypeDivisibility8
