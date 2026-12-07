import Std

namespace FractionalLowerTail19

-- A rational scale p/q is admissible whenever p >= 2q-1.
theorem ceiling_capacity (p q d : Nat) (hq : 0 < q)
    (hp : 2*q <= p+1) :
    q * ((p*d + q-1) / q + 1) <= p*(d+1) := by
  have h := Nat.div_mul_le_self (p*d + q-1) q
  rw [Nat.mul_add, Nat.mul_one, Nat.mul_add, Nat.mul_one]
  rw [Nat.mul_comm q ((p*d+q-1)/q)]
  omega

-- Difference of two floors is bounded by the ceiling of the difference.
theorem floor_difference (p q a d : Nat) (hq : 0 < q) :
    (p*(a+d))/q <= (p*a)/q + (p*d+q-1)/q := by
  have h1 := Nat.mod_add_div (p*a) q
  have h2 := Nat.mod_lt (p*a) hq
  have h3 := Nat.mod_add_div (p*d+q-1) q
  have h4 := Nat.mod_lt (p*d+q-1) hq
  have h5 : p*d <= q*((p*d+q-1)/q) := by omega
  have hh : p*(a+d) < (p*a/q + (p*d+q-1)/q + 1)*q := by
    rw [Nat.mul_add, Nat.add_mul, Nat.add_mul, Nat.one_mul]
    rw [Nat.mul_comm (p*a/q) q, Nat.mul_comm ((p*d+q-1)/q) q]
    omega
  have := (Nat.div_lt_iff_lt_mul hq).mpr hh
  omega

-- A greedy sequence of disjoint source intervals, each of length q.
def finish (q : Nat) (low : Nat → Nat) : Nat → Nat
  | 0 => 0
  | y+1 => max (finish q low y) (low (y+1)) + q

theorem finish_prefix (q p : Nat) (low : Nat → Nat) (hq : q ≤ p)
    (hl : ∀ t, low (t+1) ≤ p*t) (y : Nat) :
    finish q low y ≤ p*y := by
  induction y with
  | zero => simp [finish]
  | succ y ih =>
    simp only [finish, Nat.mul_succ]
    have h := hl y
    omega

theorem finish_suffix (q N P : Nat) (low : Nat → Nat)
    (hzero : q*N ≤ P)
    (hl : ∀ t, 1 ≤ t → t ≤ N → low t + q*(N+1-t) ≤ P) :
    ∀ y, y ≤ N → finish q low y + q*(N-y) ≤ P := by
  intro y
  induction y with
  | zero => simp [finish, hzero]
  | succ y ih =>
    intro hy
    have hy' : y ≤ N := by omega
    have hi := ih hy'
    have hj := hl (y+1) (by omega) hy
    have e : N-y = (N-(y+1))+1 := by omega
    have e' : N+1-(y+1) = N-y := by omega
    rw [e'] at hj
    rw [e, Nat.mul_add, Nat.mul_one] at hi hj
    simp only [finish]
    omega

-- Suffix capacity for each target lower-bound index a+1.
theorem suffix_capacity (p q x z a t : Nat) (hq : 0 < q)
    (hp : 2*q ≤ p+1) (ha : a ≤ x) (hz : z ≤ p*x/q)
    (ht : p*a/q < t) : q*(z+2-t) ≤ p*(x-a+1) := by
  have he : a+(x-a)=x := by omega
  have hf := floor_difference p q a (x-a) hq
  rw [he] at hf
  have hnonneg : 0 ≤ (p*(x-a)+q-1)/q := Nat.zero_le _
  have h : z+2-t ≤ (p*(x-a)+q-1)/q+1 := by omega
  exact Nat.le_trans (Nat.mul_le_mul_left q h) (ceiling_capacity p q (x-a) hq hp)

-- The scaled rational schedule is checked by natural cross-products.
structure Block where
  p : Nat
  q : Nat
  d : Nat
  deriving Repr

def blocks : List Block := [
  ⟨150,1,5⟩, ⟨36,1,2⟩, ⟨161,10,2⟩, ⟨19,2,2⟩,
  ⟨13,2,2⟩, ⟨49,10,2⟩, ⟨39,10,2⟩, ⟨33,10,2⟩,
  ⟨14,5,2⟩, ⟨13,5,1⟩, ⟨23,10,2⟩, ⟨37,19,3⟩,
  ⟨7,4,2⟩, ⟨3,2,3⟩]

def cert (num den h : Nat) : List Block → Bool
  | [] => h == 32
  | b::bs =>
    let n := num * b.p^b.d
    let d := den * (b.p-b.q)^b.d
    let i := h+b.d
    (b.q > 0) && (b.p > b.q) && (2*b.q ≤ b.p+1) &&
      (2*b.p ≥ 3*b.q) &&
      (n*b.p^i*5^32 ≤ d*b.q^i*11^32) && cert n d i bs

-- Use kernel reduction on finite exact integer certificates only.
theorem schedule_certificate : cert 1 1 0 blocks = true := by decide

#print axioms suffix_capacity
#print axioms schedule_certificate
#print axioms ceiling_capacity
#print axioms floor_difference
#print axioms finish_prefix
#print axioms finish_suffix

end FractionalLowerTail19
