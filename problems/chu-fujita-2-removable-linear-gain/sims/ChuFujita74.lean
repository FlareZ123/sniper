import Std

namespace ChuFujita74

-- A four-neighbour operator, representing the line graph of a simple cubic graph.
def B {V : Type} (nb : V -> Fin 4 -> V) (w : V -> Int) (v : V) : Int :=
  w (nb v 0) + w (nb v 1) + w (nb v 2) + w (nb v 3)

def K {V : Type} (nb : V -> Fin 4 -> V) (w : V -> Int) (v : V) : Int :=
  4 * w v + 7 * B nb w v - 2 * B nb (B nb w) v

def L {V : Type} (nb : V -> Fin 4 -> V) (w : V -> Int) (v : V) : Int :=
  4 * w v - B nb w v

-- K = (I+2B)(4I-B), pointwise, without any spectral hypothesis.
theorem factor {V : Type} (nb : V -> Fin 4 -> V) (w : V -> Int) (v : V) :
    K nb w v = L nb w v + 2 * B nb (L nb w) v := by
  simp [K, L, B]
  omega

-- Even divisibility in all coordinates propagates to arbitrary powers of two.
theorem divisible_pow {V : Type} (nb : V -> Fin 4 -> V) (y : V -> Int)
    (h : forall v, y v + 2 * B nb y v = 0) :
    forall k : Nat, forall v, (2 : Int)^k ∣ y v := by
  intro k
  induction k with
  | zero => intro v; simp
  | succ k ih =>
    intro v
    obtain ⟨a, ha⟩ := ih (nb v 0)
    obtain ⟨b, hb⟩ := ih (nb v 1)
    obtain ⟨c, hc⟩ := ih (nb v 2)
    obtain ⟨d, hd⟩ := ih (nb v 3)
    refine ⟨-(a+b+c+d), ?_⟩
    have hv := h v
    simp only [B, ha, hb, hc, hd] at hv
    rw [Int.pow_succ]
    calc
      y v = -(2 * ((2:Int)^k*a+(2:Int)^k*b+(2:Int)^k*c+(2:Int)^k*d)) := by omega
      _ = ((2:Int)^k * 2) * (-(a+b+c+d)) := by
        grind

-- Any integer divisible by every power of two is zero.
theorem all_pow_two_zero (x : Int) (h : forall k : Nat, (2 : Int)^k ∣ x) : x = 0 := by
  by_cases hn : x = 0
  · exact hn
  · exfalso
    have hp : x.natAbs < 2 ^ (x.natAbs+1) := by
      have aux : forall n : Nat, n < 2^(n+1) := by
        intro n
        induction n with
        | zero => decide
        | succ n ih =>
          rw [Nat.pow_succ]
          omega
      exact aux _
    obtain ⟨z, hz⟩ := h (x.natAbs+1)
    have hz0 : z ≠ 0 := by intro hz'; simp [hz'] at hz; exact hn hz
    have hab : x.natAbs = 2^(x.natAbs+1) * z.natAbs := by
      have h := congrArg Int.natAbs hz
      simpa [Int.natAbs_mul, Int.natAbs_pow] using h
    have hzpos : 1 ≤ z.natAbs := by omega
    have hle : 2^(x.natAbs+1) ≤ 2^(x.natAbs+1)*z.natAbs := by
      conv => lhs; rw [← Nat.mul_one (2^(x.natAbs+1))]
      exact Nat.mul_le_mul_left _ hzpos
    omega

theorem integral_no_half_eigenvalue {V : Type} (nb : V -> Fin 4 -> V) (y : V -> Int)
    (h : forall v, y v + 2 * B nb y v = 0) : forall v, y v = 0 := by
  intro v
  exact all_pow_two_zero (y v) (fun k => divisible_pow nb y h k v)

theorem kernel_implies_harmonic {V : Type} (nb : V -> Fin 4 -> V) (w : V -> Int)
    (h : forall v, K nb w v = 0) : forall v, 4*w v = B nb w v := by
  have hz : forall v, L nb w v + 2 * B nb (L nb w) v = 0 := by
    intro v; rw [← factor]; exact h v
  intro v
  have hv := integral_no_half_eigenvalue nb (L nb w) hz v
  simp [L] at hv
  omega

-- At a maximum, each of four neighbours must have the same weight.
theorem max_propagation {V : Type} (nb : V -> Fin 4 -> V) (w : V -> Int)
    (v : V) (hm : forall a, w a ≤ w v) (hh : 4*w v = B nb w v) :
    forall i, w (nb v i) = w v := by
  have h0 := hm (nb v 0)
  have h1 := hm (nb v 1)
  have h2 := hm (nb v 2)
  have h3 := hm (nb v 3)
  simp [B] at hh
  intro i
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
  rcases hi with h|h|h|h <;> rw [h] <;> omega

inductive Reach {V : Type} (nb : V -> Fin 4 -> V) (a : V) : V -> Prop where
| refl : Reach nb a a
| step (v : V) (i : Fin 4) : Reach nb a v -> Reach nb a (nb v i)

theorem kernel_constant {V : Type} (nb : V -> Fin 4 -> V) (w : V -> Int)
    (a : V) (hm : forall v, w v ≤ w a)
    (hc : forall v, Reach nb a v) (hk : forall v, K nb w v = 0) :
    forall v, w v = w a := by
  have h := kernel_implies_harmonic nb w hk
  intro v
  have hr := hc v
  induction hr with
  | refl => rfl
  | step v i _ ih =>
    have hm' : forall b, w b ≤ w v := by intro b; rw [ih]; exact hm b
    exact (max_propagation nb w v hm' (h v) i).trans ih

-- Compound reduction saves at least 2/9 matching edges beyond the baseline.
theorem compound_gain (r p : Nat) (h : (r=4 ∧ p≤5) ∨ (r=3 ∧ p≤3)) :
    2*p + 2 ≤ 3*r := by omega

-- Atom-tree count: at least half the atoms have degree <= 2.
theorem low_degree_count (t a : Nat) (ht : 2 ≤ t)
    (h : 3*a + (t-a) ≤ 2*(t-1)) (ha : a ≤ t) : 2*a + 2 ≤ t := by omega

-- Final eligible atom count after the three exclusions (scaled by 200).
theorem eligible_count (t large prot highDegree : Nat)
    (hL : 8*large ≤ t) (hP : 100*prot ≤ t) (hD : 2*highDegree ≤ t) :
    4*(large+prot+highDegree) ≤ 3*t := by omega

-- Every elementary compound operation has 4p <= 5r, and sums preserve it.
theorem compound_ratio (r p : Nat) (h : (r=4 ∧ p≤5) ∨ (r=3 ∧ p≤3)) :
    4*p ≤ 5*r := by omega

theorem radius_seven_ball : 1 + 3 * (2^7 - 1) = (382 : Nat) := by decide

-- Integer mass quantization: a strict gain over the 2/9 baseline, when both
-- objectives are integral in units of 1/9, is at least one unit.
theorem quantized_gain (a q : Nat) (h : 2*q < a) : 2*q + 1 ≤ a := by omega

-- At termination, q is the number of eligible atoms, x the gain in units of 1/9.
-- n <= (10+2b)t + 2bp + 2r, with b=382.
theorem explicit_linear_gain (n t r p q x : Nat)
    (hrp : 4*p ≤ 5*r) (heligible : t ≤ 2*(q+p))
    (hn : n ≤ 774*t + 764*p + 2*r) (hx : x+2*p = 3*r+q) :
    n ≤ 5784*x := by omega

theorem final_denominator : 9 * 5784 = (52056 : Nat) := by decide

#print axioms factor
#print axioms integral_no_half_eigenvalue
#print axioms kernel_implies_harmonic
#print axioms kernel_constant
#print axioms compound_gain
#print axioms low_degree_count
#print axioms eligible_count
#print axioms compound_ratio
#print axioms radius_seven_ball
#print axioms quantized_gain
#print axioms explicit_linear_gain
#print axioms final_denominator
end ChuFujita74
