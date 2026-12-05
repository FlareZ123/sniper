import Std

namespace DaoLiteralFullnessAgent44

variable {A J : Type} (F : Nat → A → Prop) (act : J → A → A) (b : A → A)

def Weak (n : Nat) : Prop :=
  ∀ a, (∀ j, F (n + 1) (act j a)) ↔ F n a

def Strong (n : Nat) : Prop :=
  ∀ a, F (n + 1) (b a) ↔ F n a

def Full (n : Nat) : Prop :=
  ∀ a, F n (b a) ↔ (∀ j, F n (act j a))

-- Filtration multiplication raises the index; b is one of its multipliers.
-- These are exactly the elementary colon-composition statements used below.
theorem strong_step (n : Nat)
    (raises : ∀ k j a, F k a → F (k + 1) (act j a))
    (bRaises : ∀ k a, F k a → F (k + 1) (b a))
    (commute : ∀ j a, act j (b a) = b (act j a))
    (weak : Weak F act n) (next : Strong F b (n + 1)) :
    Strong F b n := by
  intro a
  constructor
  · intro h
    apply (weak a).mp
    intro j
    apply (next (act j a)).mp
    rw [← commute]
    exact raises (n + 1) j (b a) h
  · exact bRaises n a

theorem full_of_strong (n : Nat)
    (raises : ∀ k j a, F k a → F (k + 1) (act j a))
    (isMultiplier : ∃ j, ∀ a, b a = act j a)
    (commute : ∀ j a, act j (b a) = b (act j a))
    (strong : Strong F b n) : Full F act b n := by
  intro a
  constructor
  · intro h j
    apply (strong (act j a)).mp
    rw [← commute]
    exact raises n j (b a) h
  · intro h
    obtain ⟨j, hj⟩ := isMultiplier
    rw [hj]
    exact h j

theorem full_next_iff_strong (n : Nat) (weak : Weak F act n) :
    Full F act b (n + 1) ↔ Strong F b n := by
  constructor
  · intro full a
    exact (full a).trans (weak a)
  · intro strong a
    exact (strong a).trans (weak a).symm

theorem common_tester_tail (d : Nat)
    (raises : ∀ k j a, F k a → F (k + 1) (act j a))
    (bRaises : ∀ k a, F k a → F (k + 1) (b a))
    (commute : ∀ j a, act j (b a) = b (act j a))
    (weakTail : ∀ k, d ≤ k → Weak F act k)
    (eventual : ∃ N, ∀ k, N ≤ k → Strong F b k) :
    ∀ k, d ≤ k → Strong F b k := by
  intro k hk
  obtain ⟨N, hN⟩ := eventual
  have descend (t : Nat) : Strong F b (k + t) → Strong F b k := by
    induction t with
    | zero => simp
    | succ t ih =>
      intro hs
      apply ih
      exact strong_step F act b (k + t) raises bRaises commute
        (weakTail (k + t) (by omega)) (by simpa [Nat.add_assoc] using hs)
  apply descend N
  exact hN (k + N) (by omega)

-- Cardinality core for the union of at most q proper subspaces of F_q^v.
-- All contain zero, so their union is at most 1 + q*(q^(v-1)-1).
theorem q_proper_subspaces_cannot_cover (q v : Nat)
    (hq : 2 ≤ q) (hv : 1 ≤ v) :
    1 + q * (q ^ (v - 1) - 1) < q ^ v := by
  have hpos : 1 ≤ q ^ (v - 1) := by
    exact Nat.one_le_pow _ _ (by omega)
  have heq : v = (v - 1) + 1 := by omega
  have hpow : q ^ v = q ^ (v - 1) * q := by
    calc
      q ^ v = q ^ ((v - 1) + 1) := congrArg (fun x => q ^ x) heq
      _ = q ^ (v - 1) * q := Nat.pow_succ _ _
  rw [hpow, Nat.mul_sub_left_distrib, Nat.mul_one, Nat.mul_comm q (q ^ (v - 1))]
  have hm : q ≤ q ^ (v - 1) * q := by
    simpa using Nat.mul_le_mul_right q hpos
  omega

#print axioms strong_step
#print axioms full_of_strong
#print axioms full_next_iff_strong
#print axioms common_tester_tail
#print axioms q_proper_subspaces_cannot_cover

end DaoLiteralFullnessAgent44
