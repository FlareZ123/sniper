import Std

namespace VirtualInternal45

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

theorem fact_step (n : Nat) : fact n ≤ fact (n+1) := by
  have h := Nat.mul_le_mul_right (fact n) (show 1 ≤ n+1 by omega)
  simpa [fact] using h

theorem fact_mono {a b : Nat} (hab : a ≤ b) : fact a ≤ fact b := by
  induction b with
  | zero =>
    have ha : a=0 := by omega
    simp [ha]
  | succ b ih =>
    by_cases h : a≤b
    · exact Nat.le_trans (ih h) (fact_step b)
    · have ha : a=b+1 := by omega
      simp [ha]

theorem twice_pred {u h : Nat} (hh : 2≤h) (hu : u<h) : 2*fact u ≤ fact h := by
  cases h with
  | zero => omega
  | succ k =>
    have h1 := Nat.mul_le_mul_left 2 (fact_mono (show u≤k by omega))
    have h2 := Nat.mul_le_mul_right (fact k) (show 2≤k+1 by omega)
    exact Nat.le_trans h1 (by simpa [fact] using h2)

theorem zero_internal (N u z h : Nat) (hs : u+z≤2*h+1)
    (hu : N≤fact u) (hz : N≤fact z) : N≤fact h := by
  by_cases hx : u≤h
  · exact Nat.le_trans hu (fact_mono hx)
  · exact Nat.le_trans hz (fact_mono (show z≤h by omega))

theorem one_internal (N u z h : Nat) (hh : 2≤h) (hs : u+z≤2*h)
    (hu : N≤2*fact u) (hz : N≤2*fact z)
    (sharp : N≤fact u ∨ N≤fact z) : N≤fact h := by
  rcases sharp with hu' | hz'
  · by_cases hx : u≤h
    · exact Nat.le_trans hu' (fact_mono hx)
    · exact Nat.le_trans hz (twice_pred hh (show z<h by omega))
  · by_cases hx : z≤h
    · exact Nat.le_trans hz' (fact_mono hx)
    · exact Nat.le_trans hu (twice_pred hh (show u<h by omega))

theorem reserve_balance (u z m h : Nat) (hs : u+z+m≤2*h+1) :
    u≤h-m/2 ∨ z≤h-m/2 := by omega

theorem general_reserve (N u z m h C : Nat) (hs : u+z+m≤2*h+1)
    (hu : N≤C*fact u) (hz : N≤C*fact z)
    (pay : C*fact (h-m/2)≤fact h) : N≤fact h := by
  rcases reserve_balance u z m h hs with h1 | h2
  · exact Nat.le_trans hu (Nat.le_trans (Nat.mul_le_mul_left C (fact_mono h1)) pay)
  · exact Nat.le_trans hz (Nat.le_trans (Nat.mul_le_mul_left C (fact_mono h2)) pay)

def binProd : List Nat → Nat
  | [] => 1
  | x::xs => (x+1)*binProd xs

theorem succ_le_pow_two (x : Nat) : x+1≤2^x := by
  induction x with
  | zero => decide
  | succ x ih =>
    simp only [Nat.pow_succ]
    omega

theorem bin_product_bound (xs : List Nat) : binProd xs≤2^xs.sum := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    simp only [binProd, List.sum_cons, Nat.pow_add]
    exact Nat.mul_le_mul (succ_le_pow_two x) ih

theorem swapped_length (a b d e : Nat) (h1 : a+d=b) (h2 : a+e=b) : d=e := by omega

theorem internal_before_exterior (ai ae di n : Nat)
    (hi : ai+di<n) (he : n≤ae+di) (nonadj : ai+1≠ae) : ai+1<ae := by omega

theorem marked_time_order (X Z Y : Nat) (hXY : X<Y) (_hZY : Z<Y)
    (different : X≠Z) (block : ¬(Z<X ∧ X<Y)) : X<Z := by omega

theorem common_zero_impossible (X Z Y R : Nat) (_hXZ : X<Z) (hZY : Z<Y)
    (pClose : R<Z) (qClose : Y<R) : False := by omega

-- Exact scalar thresholds for several fixed internal-positive counts.
theorem thresholds :
  2^2*fact 2*fact (8-2/2)≤fact 8 ∧
  2^3*fact 3*fact (48-3/2)≤fact 48 ∧
  2^4*fact 4*fact (21-4/2)≤fact 21 ∧
  2^5*fact 5*fact (63-5/2)≤fact 63 ∧
  2^6*fact 6*fact (37-6/2)≤fact 37 := by decide

#print axioms fact_step
#print axioms fact_mono
#print axioms twice_pred
#print axioms zero_internal
#print axioms one_internal
#print axioms reserve_balance
#print axioms general_reserve
#print axioms bin_product_bound
#print axioms swapped_length
#print axioms internal_before_exterior
#print axioms marked_time_order
#print axioms common_zero_impossible
#print axioms thresholds
end VirtualInternal45
