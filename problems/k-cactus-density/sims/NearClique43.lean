import Std

/-! Core arithmetic and signed-sieve inequalities for the near-clique
k-cactus theorem. No Mathlib; Lean 4.36.0-rc2.
The graph/block enumeration and the marked-subset cover are analytic in
near-clique-agent43.md. This file checks the quantitative comparison,
including the geometric tail budget, not the full graph theorem. -/
namespace NearClique43

def permSum : Nat → Nat
  | 0 => 1
  | m+1 => 1 + (m+1)*permSum m

theorem permSum_pos (m : Nat) : 0 < permSum m := by
  cases m <;> simp [permSum] <;> omega

theorem permSum_ratio (m D : Nat) (h : D ≤ m+1) :
    D * permSum m ≤ permSum (m+1) := by
  have h' := Nat.mul_le_mul_right (permSum m) h
  simp [permSum]
  omega

def prefixSum (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => prefixSum f n + f n

theorem prefixSum_shift (f : Nat → Nat) (n : Nat) :
    prefixSum f (n+1) = f 0 + prefixSum (fun i => f (i+1)) n := by
  induction n with
  | zero => simp [prefixSum]
  | succ n ih =>
    simp only [prefixSum] at ⊢ ih
    omega

theorem prefixSum_mul_compare (f g : Nat → Nat) (D q n : Nat)
    (h : ∀ i, i < n → D * f i ≤ q * g i) :
    D * prefixSum f n ≤ q * prefixSum g n := by
  induction n with
  | zero => simp [prefixSum]
  | succ n ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hl := h n (by omega)
    simp only [prefixSum, Nat.mul_add]
    omega

/-- Finite geometric tail bound, with exact integer arithmetic. -/
theorem geometric_tail (f : Nat → Nat) (D q n : Nat)
    (hq : q ≤ D)
    (hstep : ∀ i, i < n → D * f (i+1) ≤ q * f i) :
    (D-q) * prefixSum f (n+1) ≤ D * f 0 := by
  have ht := prefixSum_mul_compare (fun i => f (i+1)) f D q n hstep
  have hs : prefixSum f n ≤ prefixSum f (n+1) := by simp [prefixSum]
  have hs' := Nat.mul_le_mul_left q hs
  have he : D * prefixSum f (n+1) ≤ D * f 0 + q * prefixSum f (n+1) := by
    rw [prefixSum_shift f n, Nat.mul_add]
    -- Keep the original sum in the right-hand comparison.
    have hq' := Nat.le_trans ht hs'
    rw [← prefixSum_shift f n] at *
    omega
  have hd : (D-q) + q = D := Nat.sub_add_cancel hq
  have heq : (D-q) * prefixSum f (n+1) + q * prefixSum f (n+1) = D * prefixSum f (n+1) := by
    rw [← Nat.add_mul, hd]
  omega

/-- Multiplying an intersection-bound sequence by powers of r changes
its step ratio from 2/D to 2r/D. -/
theorem weighted_step (u : Nat → Nat) (D r i : Nat)
    (h : D*u (i+1) ≤ 2*u i) :
    D*(r^(i+1)*u (i+1)) ≤ (2*r)*(r^i*u i) := by
  rw [Nat.pow_succ]
  calc
    D*(r^i*r*u (i+1)) = (r^i*r)*(D*u (i+1)) := by ac_rfl
    _ ≤ (r^i*r)*(2*u i) := Nat.mul_le_mul_left _ h
    _ = (2*r)*(r^i*u i) := by ac_rfl

/-- The factor 2^t from orienting non-anchor path components, combined
with the falling permutation recurrence, gives the required step bound. -/
theorem intersection_step (D m t : Nat) (hD : D ≤ m+1) :
    D * (2^(t+1) * permSum m) ≤ 2 * (2^t * permSum (m+1)) := by
  have h := permSum_ratio m D hD
  rw [Nat.pow_succ]
  calc
    D*(2^t*2*permSum m) = (2^t*2)*(D*permSum m) := by ac_rfl
    _ ≤ (2^t*2)*permSum (m+1) := Nat.mul_le_mul_left _ h
    _ = 2*(2^t*permSum (m+1)) := by ac_rfl

/-- Linear regime: the total error from b extra incident labels and
c conflict pairs is strictly smaller than the first-order advantage.
E1 and E2 are the per-marked-label and per-marked-pair tail budgets. -/
theorem linear_budget (r D b c A C E1 E2 err : Nat)
    (hr : 0 < r) (hb : 0 < b) (hD : 15*r ≤ D)
    (hc : c ≤ 2*r*b)
    (h1 : (D-2*r)*E1 ≤ 4*r*A)
    (h2 : (D-2*r)*E2 ≤ 4*A)
    (he : err ≤ b*E1 + c*E2)
    (hgap : 26*C < A) :
    err < b*(A-2*C) := by
  have hd : 13*r ≤ D-2*r := by omega
  have he1 : 13*E1 ≤ 4*A := by
    have h := Nat.le_trans (Nat.mul_le_mul_right E1 hd) h1
    apply Nat.le_of_mul_le_mul_left (c := r) _ hr
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h
  have he2 : (13*r)*E2 ≤ 4*A := Nat.le_trans (Nat.mul_le_mul_right E2 hd) h2
  have hE1 : 13*(b*E1) ≤ 4*(b*A) := by
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using Nat.mul_le_mul_left b he1
  have hE2 : 13*(c*E2) ≤ 8*(b*A) := by
    calc
      13*(c*E2) ≤ 13*((2*r*b)*E2) := Nat.mul_le_mul_left 13 (Nat.mul_le_mul_right E2 hc)
      _ = (2*b)*((13*r)*E2) := by ac_rfl
      _ ≤ (2*b)*(4*A) := Nat.mul_le_mul_left _ he2
      _ = 8*(b*A) := by simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
  have htotal : 13*err ≤ 12*(b*A) := by
    have h := Nat.mul_le_mul_left 13 he
    rw [Nat.mul_add] at h
    omega
  have hsub : A-2*C+2*C=A := by omega
  have hidentity : 13*(b*(A-2*C)) + 26*(b*C) = 13*(b*A) := by
    have h := congrArg (fun x => 13*(b*x)) hsub
    simp only [Nat.mul_add] at h
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h
  have hstrict : 26*(b*C) < b*A := by
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using Nat.mul_lt_mul_of_pos_left hgap hb
  have hlt : 13*err < 13*(b*(A-2*C)) := by omega
  exact Nat.lt_of_mul_lt_mul_left hlt

/-- Quadratic threshold, from the first two Bonferroni terms. -/
theorem quadratic_budget (A C p : Nat)
    (h : (2+4*p)*C < A) : 4*p*C < A-2*C := by
  rw [Nat.add_mul] at h
  omega

/-- The first-order edge penalty: one incident deletion costs A,
one disjoint deletion costs 2(A-C). -/
def penalty (r s : Nat) (A C : Int) : Int :=
  (2*(r : Int)-(s : Int))*A - 2*((r : Int)-(s : Int))*C

theorem penalty_step (r s : Nat) (A C : Int) :
    penalty r s A C - penalty r (s+1) A C = A-2*C := by
  simp [penalty, Int.sub_mul, Int.add_mul, Int.mul_sub, Int.mul_add]
  omega

/-- Signed higher-order terms cannot overcome a strictly larger
first-order contribution. -/
theorem signed_tail_compare (capH capM first tail : Int)
    (h : capH-capM=first+tail) (herr : -first < tail) : capM < capH := by
  omega

/-- Exact error estimate for two nonnegative intersection counts,
with the common upper bound U. -/
theorem intersection_difference (x y U : Nat) (hx : x ≤ U) (hy : y ≤ U) :
    ((x : Int)-(y : Int)).natAbs ≤ U := by
  omega

/-- Summing all signed subset differences costs at most the sum of
individual absolute errors. -/
theorem signed_sum_bound (xs : List Int) :
    xs.sum.natAbs ≤ (xs.map Int.natAbs).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.sum_cons, List.map_cons]
    exact Nat.le_trans (Int.natAbs_add_le x xs.sum) (Nat.add_le_add_left ih _)

#print axioms permSum_ratio
#print axioms geometric_tail
#print axioms weighted_step
#print axioms intersection_step
#print axioms linear_budget
#print axioms quadratic_budget
#print axioms penalty_step
#print axioms signed_tail_compare
#print axioms intersection_difference
#print axioms signed_sum_bound

end NearClique43
