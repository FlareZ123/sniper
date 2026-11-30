import Std

namespace DenseScales

def encode : List Nat → List Nat → Nat
  | b :: bs, x :: xs => x + b * encode bs xs
  | _, _ => 0

def Valid : List Nat → List Nat → Prop
  | [], [] => True
  | b :: bs, x :: xs => x < b ∧ Valid bs xs
  | _, _ => False

theorem encode_injective (bs xs ys : List Nat)
    (hx : Valid bs xs) (hy : Valid bs ys)
    (he : encode bs xs = encode bs ys) : xs = ys := by
  induction bs generalizing xs ys with
  | nil =>
    cases xs <;> cases ys <;> simp_all [Valid]
  | cons b bs ih =>
    cases xs with
    | nil => simp [Valid] at hx
    | cons x xs =>
      cases ys with
      | nil => simp [Valid] at hy
      | cons y ys =>
        simp only [Valid] at hx hy
        have hmod := congrArg (fun n : Nat => n % b) he
        simp only [encode, Nat.add_mod, Nat.mul_mod, Nat.mod_self, Nat.zero_mul,
          Nat.zero_mod, Nat.add_zero, Nat.mod_eq_of_lt hx.1,
          Nat.mod_eq_of_lt hy.1] at hmod
        subst y
        simp only [encode] at he
        have hmul : b * encode bs xs = b * encode bs ys := by omega
        have hb : b > 0 := by omega
        have htail : encode bs xs = encode bs ys := by
          exact Nat.eq_of_mul_eq_mul_left hb hmul
        exact congrArg (List.cons x) (ih xs ys hx.2 hy.2 htail)

-- A single digit of the sum of h legal input digits fits in radix h*b.
theorem digit_sum_bound (h b : Nat) (digits : List Nat)
    (hh : 0 < h) (hb : 0 < b) (hlen : digits.length ≤ h)
    (hd : ∀ x ∈ digits, x < b) : digits.sum < h * b := by
  have aux : digits.sum ≤ digits.length * (b - 1) := by
    induction digits with
    | nil => simp
    | cons x xs ih =>
      simp only [List.sum_cons, List.length_cons]
      have hx := hd x (by simp)
      have hxs : ∀ y ∈ xs, y < b := fun y hy => hd y (by simp [hy])
      have hl : xs.length ≤ h := by simp at hlen; omega
      have htail := ih hl hxs
      rw [Nat.add_mul]
      omega
  have hm := Nat.mul_le_mul_right (b-1) hlen
  have hbe : b-1+1=b := by omega
  calc
    digits.sum ≤ h*(b-1) := Nat.le_trans aux hm
    _ < h*(b-1)+h := by omega
    _ = h*b := by
      calc
        h*(b-1)+h = h*((b-1)+1) := by rw [Nat.mul_add, Nat.mul_one]
        _ = h*b := by rw [hbe]

-- The last digit cannot erase a nonzero truncated-sum difference.
theorem separated_tail (h p r : Nat) (_hh : 1 ≤ h) (hp : 1 ≤ p)
    (hr : r < h) (X Y u v : Nat) (hXY : X < Y)
    (hu : u ≤ r*(p-1)) (_hv : v ≤ r*(p-1)) :
    h*p*X+u+p ≤ h*p*Y+v := by
  have hm : r*p + p ≤ h*p := by
    calc
      r*p+p = (r+1)*p := by rw [Nat.add_mul]; simp
      _ ≤ h*p := Nat.mul_le_mul_right p (by omega)
  have hu' : u ≤ r*p := Nat.le_trans hu (Nat.mul_le_mul_left r (by omega))
  have hxy' : h*p*(X+1) ≤ h*p*Y := Nat.mul_le_mul_left _ (by omega)
  rw [Nat.mul_add, Nat.mul_one] at hxy'
  omega

theorem disjoint_blocks (h r D q n : Nat) (hr : r < h) (hq : h*n < q) :
    r*((h-1)*D+q+D)+(h-r)*n < (r+1)*((h-1)*D+q) := by
  have hm : r*D ≤ (h-1)*D := Nat.mul_le_mul_right D (by omega)
  have hn : (h-r)*n ≤ h*n := Nat.mul_le_mul_right n (by omega)
  rw [Nat.mul_add, Nat.add_mul, Nat.one_mul]
  omega

#print axioms encode_injective
#print axioms digit_sum_bound
#print axioms separated_tail
#print axioms disjoint_blocks
end DenseScales
