import Std

namespace DirectCoupled24

-- A dyadic point cap N/r^2 remains integral at the first simultaneous
-- stopping level. Integer arithmetic avoids any floating-point decisions.
theorem dyadicStop (N m r s : Nat)
    (hs : 1 ≤ s) (hm : m ≤ N)
    (hdiv : r^2 ∣ N) (hprev : r^2*s < m) :
    r^2 < N ∧ (r^2 ∣ N) := by
  have h1 : r^2 ≤ r^2*s := by
    simpa using Nat.mul_le_mul_left (r^2) hs
  exact ⟨by omega, hdiv⟩

-- If powers of four describe N and r^2, strict inequality means the
-- next doubled r still divides N.
theorem nextCap (h j : Nat) (hlt : 4^j < 4^h) :
    j+1 ≤ h ∧ 4^(j+1) ∣ 4^h := by
  have hj : j < h := by
    by_cases hj : j < h
    · exact hj
    · have hle : h ≤ j := by omega
      have hp : 4^h ≤ 4^j := Nat.pow_le_pow_right (by decide : 0 < 4) hle
      omega
  have hj' : j+1 ≤ h := by omega
  refine ⟨hj', ?_⟩
  refine ⟨4^(h-(j+1)), ?_⟩
  rw [← Nat.pow_add]
  congr 1
  omega

-- The exact stop is within the factor eight of a simultaneous doubling.
theorem stopOvershoot (m r s : Nat) (h : r^2*s < m) :
    (2*r)^2*(2*s) < 8*m := by
  have hi : (2*r)^2*(2*s) = 8*(r^2*s) := by
    simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
  rw [hi]
  omega

-- Product and ratio equations for two independently initialized clocks.
theorem clockIdentity (r s k : Nat) :
    (r*2^k)^2*(s*2^k) = r^2*s*8^k := by
  have h8 : (2^k)^3 = 8^k := by
    rw [← Nat.pow_mul, Nat.mul_comm k 3, Nat.pow_mul]
  calc
    (r*2^k)^2*(s*2^k) = r^2*s*(2^k)^3 := by
      simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
    _ = r^2*s*8^k := by rw [h8]

theorem balanceRetained (P Q r s k : Nat)
    (h₁ : P*s ≤ 2*(Q*r)) (h₂ : Q*r ≤ 2*(P*s)) :
    P*(s*2^k) ≤ 2*(Q*(r*2^k)) ∧
      Q*(r*2^k) ≤ 2*(P*(s*2^k)) := by
  constructor
  · simpa [Nat.mul_assoc] using Nat.mul_le_mul_right (2^k) h₁
  · simpa [Nat.mul_assoc] using Nat.mul_le_mul_right (2^k) h₂

-- The cubic interaction bound is an exact consequence of the product cap
-- and a factor-two mass balance. No real cube-root arithmetic is needed.
theorem interactionCubed (P Q m r s : Nat)
    (hcap : r^2*s ≤ 8*m)
    (h₁ : P*s ≤ 2*(Q*r)) (h₂ : Q*r ≤ 2*(P*s)) :
    (Q*r)^3 ≤ 16*(P*Q^2*m) ∧
    (P*s)^3 ≤ 32*(P*Q^2*m) := by
  have h3 : (Q*r)^2*(P*s) ≤ 8*(P*Q^2*m) := by
    have hh := Nat.mul_le_mul_left (P*Q^2) hcap
    simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hh
  constructor
  · calc
      (Q*r)^3 = (Q*r)^2*(Q*r) := by rw [Nat.pow_succ]
      _ ≤ (Q*r)^2*(2*(P*s)) := Nat.mul_le_mul_left _ h₂
      _ = 2*((Q*r)^2*(P*s)) := by ac_rfl
      _ ≤ 16*(P*Q^2*m) := by omega
  · have hs : (P*s)^2 ≤ (2*(Q*r))^2 := Nat.pow_le_pow_left h₁ 2
    calc
      (P*s)^3 = (P*s)^2*(P*s) := by rw [Nat.pow_succ]
      _ ≤ (2*(Q*r))^2*(P*s) := Nat.mul_le_mul_right _ hs
      _ = 4*((Q*r)^2*(P*s)) := by
        simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      _ ≤ 32*(P*Q^2*m) := by omega

-- The conditional retention factors in the nonidentical clipped clocks.
theorem retainedPrimal (u cap : Nat) :
    min cap (4*u) + 2*min cap u ≤ 3*min cap (2*u) := by omega

theorem retainedDual (u cap : Nat) :
    min cap (64*u) + 8*min cap u ≤ 9*min cap (8*u) := by omega

#print axioms dyadicStop
#print axioms nextCap
#print axioms stopOvershoot
#print axioms clockIdentity
#print axioms balanceRetained
#print axioms interactionCubed
#print axioms retainedPrimal
#print axioms retainedDual
end DirectCoupled24

namespace StableOrder24

-- false means that the earlier matrix row starts BELOW the later row.
-- At a 10 column it must be above; at 01 it must be below; ties are stable.
def step (s : Bool) (z : Bool × Bool) : Bool :=
  if z.1 = z.2 then s else z.1

def scan (s : Bool) : List (Bool × Bool) → Bool
  | [] => s
  | z::zs => scan (step s z) zs

def safe : List (Bool × Bool) → Prop
  | [] => True
  | z::zs => (z = (true,false) → (false,true) ∉ zs) ∧ safe zs

theorem scanTrue (xs : List (Bool × Bool))
    (h : (false,true) ∉ xs) : scan true xs = true := by
  induction xs with
  | nil => rfl
  | cons z zs ih =>
    rcases z with ⟨a,b⟩
    cases a <;> cases b <;> simp_all [scan,step]

theorem scanFalse (xs : List (Bool × Bool)) (h : safe xs) :
    scan false xs = true ↔ (true,false) ∈ xs := by
  induction xs with
  | nil => simp [scan]
  | cons z zs ih =>
    rcases z with ⟨a,b⟩
    cases a <;> cases b <;> simp_all [safe,scan,step,scanTrue]

theorem safeSuffix (xs ys : List (Bool × Bool)) (h : safe (xs++ys))
    (hi : (true,false) ∈ xs) : (false,true) ∉ ys := by
  induction xs with
  | nil => simp at hi
  | cons z zs ih =>
    simp only [List.cons_append,safe,List.mem_cons] at h hi
    rcases hi with hz | hz
    · have hnot := h.1 hz.symm
      intro hy
      exact hnot (List.mem_append_right _ hy)
    · exact ih h.2 hz

theorem safePrefix (xs ys : List (Bool × Bool)) (h : safe (xs++ys)) : safe xs := by
  induction xs with
  | nil => trivial
  | cons z zs ih =>
    simp only [List.cons_append,safe] at h ⊢
    exact ⟨fun hz hy => h.1 hz (List.mem_append_left _ hy), ih h.2⟩

theorem scanAppend (s : Bool) (xs ys : List (Bool × Bool)) :
    scan s (xs++ys) = scan (scan s xs) ys := by
  induction xs generalizing s with
  | nil => rfl
  | cons z zs ih => exact ih (step s z)

-- Monotonic orientation at every pair of prefix times. A 10 column can
-- cause the unique reversal, and a later 01 is forbidden by safe.
theorem noSecondReversal (xs ys : List (Bool × Bool))
    (h : safe (xs++ys)) (hs : scan false xs = true) :
    scan false (xs++ys) = true := by
  have hm := (scanFalse xs (safePrefix xs ys h)).1 hs
  rw [scanAppend,hs]
  exact scanTrue ys (safeSuffix xs ys h hm)

#print axioms scanTrue
#print axioms scanFalse
#print axioms safeSuffix
#print axioms safePrefix
#print axioms scanAppend
#print axioms noSecondReversal
end StableOrder24
