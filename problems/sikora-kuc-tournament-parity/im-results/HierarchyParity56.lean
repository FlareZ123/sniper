import Std

namespace HierarchyParity56

/-- The sum of indegrees of an r-tournament is r(r-1)/2.
    If all indegrees have parity p, doubling the congruence gives this test. -/
def feasible (r p : Nat) : Prop :=
  (r * (r - 1)) % 4 = (2 * r * p) % 4

theorem residue_iff (r p : Nat) (hp : p < 2) :
    feasible r p ↔ r % 4 = 0 ∨ (r % 4 = 1 ∧ p = 0) ∨ (r % 4 = 3 ∧ p = 1) := by
  unfold feasible
  by_cases hr : r = 0
  · simp [hr]
  have hs : (r - 1) % 4 = (r % 4 + 3) % 4 := by omega
  rw [Nat.mul_mod r (r-1) 4, hs]
  have ht : (2 * r * p) % 4 = (2 * (r % 4) * p) % 4 := by
    rw [Nat.mul_mod (2*r) p 4, Nat.mul_mod 2 r 4]
    rw [Nat.mul_mod (2*(r%4)) p 4, Nat.mul_mod 2 (r%4) 4]
  rw [ht]
  have h : r % 4 < 4 := Nat.mod_lt _ (by decide)
  have hr4 : r%4=0 ∨ r%4=1 ∨ r%4=2 ∨ r%4=3 := by omega
  have hp2 : p=0 ∨ p=1 := by omega
  rcases hr4 with h0|h0|h0|h0 <;> rcases hp2 with hP|hP <;> simp [h0,hP]

/-- Each selected child contributes residue 1+2 p_i. The parity of the
    sum of internal required p_i is kp + binom(k,2) (mod 2).
    This implies the correct parent component without checking a second residue. -/
theorem root_residue (k p a : Nat) (hp : p < 2)
    (ha : (2*a) % 4 = (2*k*p + k*(k-1)) % 4) :
    (k+2*a) % 4 = if k%2=0 then 0 else 1+2*p := by
  have h1 : (k + 2*a) % 4 = (k + (2*a)%4) % 4 := by omega
  rw [h1, ha]
  by_cases hk : k = 0
  · simp [hk]
  have h : (k-1)%4 = (k%4+3)%4 := by omega
  have h2 : (2*k*p + k*(k-1))%4 = (2*(k%4)*p + (k%4)*((k%4+3)%4))%4 := by
    rw [Nat.add_mod, Nat.mul_mod k (k-1), h, Nat.mul_mod (2*k) p, Nat.mul_mod 2 k]
    rw [Nat.add_mod (2*(k%4)*p), Nat.mul_mod (2*(k%4)) p, Nat.mul_mod 2 (k%4), Nat.mul_mod (k%4) ((k%4+3)%4)]
  rw [h2]
  have h3 : k%2 = (k%4)%2 := by omega
  rw [h3]
  have h4 : k%4 < 4 := Nat.mod_lt _ (by decide)
  rw [Nat.add_mod k]
  have hk4 : k%4=0 ∨ k%4=1 ∨ k%4=2 ∨ k%4=3 := by omega
  have hp2 : p=0 ∨ p=1 := by omega
  rcases hk4 with h0|h0|h0|h0 <;> rcases hp2 with hP|hP <;> simp [h0,hP]

/-- Every mixed product in the envelope is bounded by the product of
    the individual maxima. This integer-scaled inequality is the norm step. -/
theorem bounded_sum (xs : List Nat) (U : Nat) (h : ∀ x ∈ xs, x ≤ U) :
    xs.sum ≤ xs.length * U := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x ≤ U := h x (by simp)
    have hxs : ∀ y ∈ xs, y ≤ U := by
      intro y hy
      exact h y (by simp [hy])
    simpa [Nat.add_mul, Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using Nat.add_le_add hx (ih hxs)

theorem norm_step (q U : Nat) (hq : 0 < q) (xs : List Nat)
    (hlen : xs.length = 2^(q-1)) (h : ∀ x ∈ xs, x ≤ U) :
    2 * xs.sum ≤ 2^q * U := by
  have hs := bounded_sum xs U h
  rw [hlen] at hs
  have hq' : q = (q-1)+1 := by omega
  calc
    2 * xs.sum ≤ 2 * (2^(q-1)*U) := Nat.mul_le_mul_left 2 hs
    _ = 2^q * U := by
      have he : 2^q = 2^(q-1)*2 := by
        calc
          2^q = 2^((q-1)+1) := congrArg (fun x : Nat => 2^x) hq'
          _ = 2^(q-1)*2 := Nat.pow_succ _ _
      rw [he]
      ac_rfl

/-- A coefficient-envelope induction eliminates the same-order terms.
    All quantities can be scaled to integers. -/
theorem eliminate_same_order (den q u mixed cap : Nat)
    (hq : q ≤ den) (h : den*u ≤ q*u+mixed)
    (hm : mixed ≤ (den-q)*cap) (hd : q < den) : u ≤ cap := by
  have h1 : den*u = q*u + (den-q)*u := by
    rw [← Nat.add_mul, Nat.add_sub_of_le hq]
  rw [h1] at h
  have h2 : (den-q)*u ≤ (den-q)*cap := by omega
  exact Nat.le_of_mul_le_mul_left h2 (by omega)

/-- Exact elementary upper tail certificate at z ≤ 150, truncating at 500. -/
def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

set_option maxRecDepth 10000 in
set_option exponentiation.threshold 1000 in
set_option maxHeartbeats 0 in
theorem tail_certificate :
    6 * 150^501 * 501 * 1000000 ≤ fact 500 * (501-150) := by decide

#print axioms residue_iff
#print axioms root_residue
#print axioms bounded_sum
#print axioms norm_step
#print axioms eliminate_same_order
#print axioms tail_certificate
end HierarchyParity56
