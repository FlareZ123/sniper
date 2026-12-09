import Std

/- Discrete core of the coupled persistent primal / local dual partition.
   The pseudoline zone theorem, geometry, and probability-space arguments
   are separate analytic proof obligations in the manuscript. -/
namespace CoupledPartitionAgent15

def unresolved (C D : Nat → Prop) (k : Nat) : Prop := C k ∧ D k

def primalExit (C D : Nat → Prop) (k : Nat) : Prop :=
  unresolved C D k ∧ ¬ C (k + 1)

def dualExit (C D : Nat → Prop) (k : Nat) : Prop :=
  unresolved C D k ∧ C (k + 1) ∧ ¬ D (k + 1)

def firstExit (C D : Nat → Prop) (k : Nat) : Prop :=
  primalExit C D k ∨ dualExit C D k

theorem exit_iff (C D : Nat → Prop) (k : Nat) :
    firstExit C D k ↔ unresolved C D k ∧ ¬ unresolved C D (k+1) := by
  classical
  unfold firstExit primalExit dualExit unresolved
  constructor
  · intro h
    rcases h with ⟨h0, hn⟩ | ⟨h0, _, hn⟩
    · exact ⟨h0, fun h1 => hn h1.1⟩
    · exact ⟨h0, fun h1 => hn h1.2⟩
  · intro ⟨h0, hn⟩
    by_cases hc : C (k+1)
    · exact Or.inr ⟨h0, hc, fun hd => hn ⟨hc, hd⟩⟩
    · exact Or.inl ⟨h0, hc⟩

theorem exits_disjoint (C D : Nat → Prop) (k : Nat) :
    ¬ (primalExit C D k ∧ dualExit C D k) := by
  intro h
  exact h.1.2 h.2.2.1

theorem unresolved_antitone (C D : Nat → Prop)
    (hc : ∀ k, C (k+1) → C k) (hd : ∀ k, D (k+1) → D k)
    {i j : Nat} (hij : i ≤ j) (hj : unresolved C D j) :
    unresolved C D i := by
  induction hij with
  | refl => exact hj
  | @step j h ih => exact ih ⟨hc j hj.1, hd j hj.2⟩

theorem exit_exists (C D : Nat → Prop) (K : Nat)
    (h0 : unresolved C D 0) (hK : ¬ unresolved C D K) :
    ∃ k, k < K ∧ firstExit C D k := by
  classical
  induction K with
  | zero => exact False.elim (hK h0)
  | succ K ih =>
    by_cases h : unresolved C D K
    · exact ⟨K, Nat.lt_succ_self K, (exit_iff C D K).2 ⟨h,hK⟩⟩
    · obtain ⟨k,hk,he⟩ := ih h
      exact ⟨k,by omega,he⟩

theorem exit_unique (C D : Nat → Prop)
    (hc : ∀ k, C (k+1) → C k) (hd : ∀ k, D (k+1) → D k)
    {i j : Nat} (hi : firstExit C D i) (hj : firstExit C D j) : i = j := by
  have hia := (exit_iff C D i).1 hi
  have hja := (exit_iff C D j).1 hj
  rcases Nat.lt_trichotomy i j with hij | hij | hji
  · exact False.elim (hia.2 (unresolved_antitone C D hc hd (by omega : i+1 ≤ j) hja.1))
  · exact hij
  · exact False.elim (hja.2 (unresolved_antitone C D hc hd (by omega : j+1 ≤ i) hia.1))

-- If the bit is positive, emit exactly once, in exactly one of the two rules;
-- a negative bit is never emitted. The geometric rules establish C,D and their
-- antitonicity; this theorem does not assume a particular geometry.
def emitted (bit : Bool) (C D : Nat → Prop) (k : Nat) : Prop :=
  bit = true ∧ firstExit C D k

theorem literal_first_resolution (bit : Bool) (C D : Nat → Prop) (K : Nat)
    (hc : ∀ k, C (k+1) → C k) (hd : ∀ k, D (k+1) → D k)
    (h0 : unresolved C D 0) (hK : ¬ unresolved C D K) :
    (bit = true ↔ ∃ k, k < K ∧ emitted bit C D k ∧
      ∀ j, emitted bit C D j → j = k) := by
  constructor
  · intro hb
    obtain ⟨k,hlt,he⟩ := exit_exists C D K h0 hK
    exact ⟨k,hlt,⟨hb,he⟩,fun j hj => exit_unique C D hc hd hj.2 he⟩
  · intro h
    obtain ⟨k,_,he,_⟩ := h
    exact he.1

-- Integer-scaled versions of the conditional retention inequalities.
-- Dividing by a positive difference of clipped rates yields theta >= 1/3
-- and theta >= 1/9 respectively.
theorem clipped_double (u cap : Nat) :
    min cap (4*u) + 2*min cap u ≤ 3*min cap (2*u) := by omega

theorem clipped_octuple (u cap : Nat) :
    min cap (64*u) + 8*min cap u ≤ 9*min cap (8*u) := by omega

theorem clipped_first_double (u cap : Nat) :
    min cap (2*u) ≤ 2*min cap u := by omega

theorem clipped_first_octuple (u cap : Nat) :
    min cap (8*u) ≤ 8*min cap u := by omega

-- The rational expected number of skipped wires in a one-direction gap scan
-- is gapNum/gapDen. Each pair (f,d) denotes the failure probability f/d.
-- A mandatory wire has f=0. The recurrence follows from conditioning on the
-- first independent failure: E = (f/d)*(1 + E_tail).
def gapDen : List (Nat × Nat) → Nat
  | [] => 1
  | (_,d)::xs => d * gapDen xs

def gapNum : List (Nat × Nat) → Nat
  | [] => 0
  | (f,_)::xs => f * (gapDen xs + gapNum xs)

theorem gap_scan_bound (xs : List (Nat × Nat))
    (h : ∀ z ∈ xs, 3*z.1 ≤ 2*z.2) : gapNum xs ≤ 2*gapDen xs := by
  induction xs with
  | nil => simp [gapNum,gapDen]
  | cons z xs ih =>
    have hz : 3*z.1 ≤ 2*z.2 := h z (by simp)
    have ht : gapNum xs ≤ 2*gapDen xs := ih (by intro y hy; exact h y (by simp [hy]))
    rcases z with ⟨f,d⟩
    simp only [gapNum,gapDen] at *
    calc
      f*(gapDen xs + gapNum xs) ≤ f*(3*gapDen xs) := Nat.mul_le_mul_left f (by omega)
      _ = (3*f)*gapDen xs := by simp [Nat.mul_comm,Nat.mul_left_comm]
      _ ≤ (2*d)*gapDen xs := Nat.mul_le_mul_right _ hz
      _ = 2*(d*gapDen xs) := by rw [Nat.mul_assoc]

-- Scalar factor in the mandatory-sample second-moment comparison.
theorem ratio_step (n : Nat) (hn : 8 ≤ n) :
    4*(n+2)^2 ≤ 5*(n+1)^2 := by
  have h : 9*(n+2) ≤ 10*(n+1) := by omega
  have hs := Nat.mul_le_mul h h
  have hs' : 81*(n+2)^2 ≤ 100*(n+1)^2 := by
    simpa [Nat.pow_succ,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using hs
  omega

theorem second_moment_scalar (n : Nat) :
    (n+1)^2 * 4^n ≤ 81 * 5^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    by_cases h : 8 ≤ n
    · calc
        (n+1+1)^2 * 4^(n+1) = (4*(n+2)^2)*4^n := by
          simp [Nat.pow_succ,Nat.mul_assoc,Nat.mul_comm]
        _ ≤ (5*(n+1)^2)*4^n := Nat.mul_le_mul_right _ (ratio_step n h)
        _ = 5*((n+1)^2*4^n) := by rw [Nat.mul_assoc]
        _ ≤ 5*(81*5^n) := Nat.mul_le_mul_left _ ih
        _ = 81*5^(n+1) := by simp [Nat.pow_succ,Nat.mul_assoc,Nat.mul_comm]
    · have hsmall : n+1+1 ≤ 9 := by omega
      have hs : (n+1+1)^2 ≤ 81 := by
        simpa using Nat.pow_le_pow_left hsmall 2
      exact Nat.mul_le_mul hs (Nat.pow_le_pow_left (by decide : 4 ≤ 5) (n+1))

-- Fine index bins refine coarse bins (the cap factor is four).
theorem nested_bins (x y A d : Nat) (h : x / A = y / A) :
    x / (A*d) = y / (A*d) := by
  rw [← Nat.div_div_eq_div_mul, ← Nat.div_div_eq_div_mul, h]

-- The dyadic cap identity is exact, with no ceiling replication factor.
theorem cap_identity (h k : Nat) (hk : k ≤ h) :
    4^(h-k) * (2^k)^2 = 4^h := by
  have hpow : (2^k)^2 = 4^k := by
    rw [← Nat.pow_mul, Nat.mul_comm k 2, Nat.pow_mul]
  rw [hpow, ← Nat.pow_add]
  congr 1
  omega

-- An occupied interval of h consecutive mark indices meets at most h/A+2 bins.
theorem occupied_bin_bound (L h A : Nat) (ha : 0 < A) :
    (L+h-1)/A - L/A + 1 ≤ h/A + 2 := by
  have hs : (L+h-1)/A ≤ (L+h)/A := Nat.div_le_div_right (by omega)
  have hnn : 0 ≤ h/A := Nat.zero_le _
  rw [Nat.add_div ha] at hs
  split at hs <;> omega

-- Exact rational first-moment comparison without exponential estimates.
-- Each (a,d) denotes the conflict-wire inclusion probability a/d.
-- The ratio of original to half-rate absence is r/(r+a), r=2(d-a).
def sumDen : List (Nat × Nat) → Nat
  | [] => 1
  | (_,d)::xs => d*sumDen xs

def sumNum : List (Nat × Nat) → Nat
  | [] => 0
  | (a,d)::xs => a*sumDen xs+d*sumNum xs

def ratioNum : List (Nat × Nat) → Nat
  | [] => 1
  | (a,d)::xs => (2*(d-a))*ratioNum xs

def ratioDen : List (Nat × Nat) → Nat
  | [] => 1
  | (a,d)::xs => (2*(d-a)+a)*ratioDen xs

theorem ratio_num_le_den (xs : List (Nat × Nat)) : ratioNum xs ≤ ratioDen xs := by
  induction xs with
  | nil => simp [ratioNum,ratioDen]
  | cons z xs ih =>
    rcases z with ⟨a,d⟩
    simp only [ratioNum,ratioDen]
    exact Nat.mul_le_mul (by omega) ih

theorem first_moment_strong (xs : List (Nat × Nat)) :
    (sumNum xs+2*sumDen xs)*ratioNum xs ≤ 2*sumDen xs*ratioDen xs := by
  induction xs with
  | nil => decide
  | cons z xs ih =>
    rcases z with ⟨a,d⟩
    let r := 2*(d-a)
    let D := sumDen xs
    let S := sumNum xs
    let R := ratioNum xs
    let T := ratioDen xs
    have hr : r ≤ 2*d := by dsimp [r]; omega
    have hRT : R ≤ T := ratio_num_le_den xs
    have h1 : a*D*r*R ≤ 2*d*D*a*T := by
      have hh := Nat.mul_le_mul (Nat.mul_le_mul_left (a*D) hr) hRT
      simpa [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using hh
    have h2 : d*r*((S+2*D)*R) ≤ d*r*(2*D*T) := Nat.mul_le_mul_left _ ih
    change (a*D+d*S+2*(d*D))*(r*R) ≤ 2*(d*D)*((r+a)*T)
    calc
      (a*D+d*S+2*(d*D))*(r*R) = a*D*r*R+d*r*((S+2*D)*R) := by
        simp only [Nat.add_mul,Nat.mul_add]
        ac_rfl
      _ ≤ 2*d*D*a*T+d*r*(2*D*T) := Nat.add_le_add h1 h2
      _ = 2*(d*D)*((r+a)*T) := by
        simp only [Nat.add_mul,Nat.mul_add]
        ac_rfl

theorem first_moment_scalar (xs : List (Nat × Nat)) :
    sumNum xs*ratioNum xs ≤ 2*sumDen xs*ratioDen xs := by
  calc
    sumNum xs*ratioNum xs ≤ (sumNum xs+2*sumDen xs)*ratioNum xs :=
      Nat.mul_le_mul_right _ (by omega)
    _ ≤ 2*sumDen xs*ratioDen xs := first_moment_strong xs

#print axioms literal_first_resolution
#print axioms exits_disjoint
#print axioms clipped_double
#print axioms clipped_octuple
#print axioms clipped_first_double
#print axioms clipped_first_octuple
#print axioms gap_scan_bound
#print axioms ratio_step
#print axioms second_moment_scalar
#print axioms nested_bins
#print axioms cap_identity
#print axioms occupied_bin_bound
#print axioms first_moment_scalar

end CoupledPartitionAgent15
