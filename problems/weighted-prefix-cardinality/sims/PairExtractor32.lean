import Std

namespace PairExtractor32

/-- Read one fair orientation bit from every mixed consecutive pair. -/
def bits : List Bool → List Bool
  | a :: b :: xs => if a = b then bits xs else a :: bits xs
  | _ => []

theorem bits_prefix_append : ∀ (xs ys : List Bool), bits xs <+: bits (xs ++ ys)
  | [], ys => ⟨bits ys, rfl⟩
  | [_], ys => ⟨bits (_ :: ys), rfl⟩
  | a :: b :: xs, ys => by
    obtain ⟨z, hz⟩ := bits_prefix_append xs ys
    refine ⟨z, ?_⟩
    by_cases h : a = b <;> simp [bits, h, hz]

theorem bits_monotone {xs ys : List Bool} (h : xs <+: ys) : bits xs <+: bits ys := by
  obtain ⟨z, rfl⟩ := h
  exact bits_prefix_append xs z

/-- Incomparable fair-bit tags give incomparable physical words. -/
theorem tags_separate {s t x y : List Bool} (hs : s <+: bits x)
    (ht : t <+: bits y) (hst : ¬ s <+: t) (hts : ¬ t <+: s) :
    ¬ x <+: y ∧ ¬ y <+: x := by
  constructor
  · intro h
    have hs' := hs.trans (bits_monotone h)
    exact (List.prefix_or_prefix_of_prefix hs' ht).elim hst hts
  · intro h
    have ht' := ht.trans (bits_monotone h)
    exact (List.prefix_or_prefix_of_prefix hs ht').elim hst hts

/-- The fair bits do not depend on the locations of the unmixed pairs. -/
inductive PairStatus where
  | aa | bb | mixed
  deriving DecidableEq, Repr

def statuses : List Bool → List PairStatus
  | a :: b :: xs =>
    (if a = b then (if a then .aa else .bb) else .mixed) :: statuses xs
  | _ => []

def mixedCount : List PairStatus → Nat
  | [] => 0
  | .mixed :: xs => 1 + mixedCount xs
  | _ :: xs => mixedCount xs

theorem bits_length : ∀ xs, (bits xs).length = mixedCount (statuses xs)
  | [] => rfl
  | [_] => rfl
  | a :: b :: xs => by
    cases a <;> cases b <;> simp [bits, statuses, mixedCount, bits_length xs, Nat.add_comm]

def restore : List PairStatus → List Bool → List Bool
  | [], _ => []
  | .aa :: ss, bs => true :: true :: restore ss bs
  | .bb :: ss, bs => false :: false :: restore ss bs
  | .mixed :: ss, [] => false :: true :: restore ss []
  | .mixed :: ss, b :: bs => b :: (!b) :: restore ss bs

theorem restore_statuses : ∀ ss bs, statuses (restore ss bs) = ss
  | [], _ => rfl
  | .aa :: ss, bs => by simp [restore, statuses, restore_statuses ss bs]
  | .bb :: ss, bs => by simp [restore, statuses, restore_statuses ss bs]
  | .mixed :: ss, [] => by simp [restore, statuses, restore_statuses ss []]
  | .mixed :: ss, b :: bs => by
    cases b <;> simp [restore, statuses, restore_statuses ss bs]

theorem restore_bits : ∀ ss bs, bs.length = mixedCount ss → bits (restore ss bs) = bs
  | [], bs, h => by
    cases bs with
    | nil => rfl
    | cons b bs => simp [mixedCount] at h
  | .aa :: ss, bs, h => by
    simpa [restore, bits] using restore_bits ss bs h
  | .bb :: ss, bs, h => by
    simpa [restore, bits] using restore_bits ss bs h
  | .mixed :: ss, [], h => by
    simp [mixedCount] at h
    omega
  | .mixed :: ss, b :: bs, h => by
    have hl : bs.length = mixedCount ss := by
      simp [mixedCount] at h
      omega
    cases b <;> simp [restore, bits, restore_bits ss bs hl]

def aCount : List Bool → Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + aCount bs

def statusA : List PairStatus → Nat
  | [] => 0
  | .aa :: ss => 2 + statusA ss
  | .bb :: ss => statusA ss
  | .mixed :: ss => 1 + statusA ss

theorem restore_aCount : ∀ ss bs, aCount (restore ss bs) = statusA ss
  | [], _ => rfl
  | .aa :: ss, bs => by simp [restore, aCount, statusA, restore_aCount ss bs]; omega
  | .bb :: ss, bs => by simp [restore, aCount, statusA, restore_aCount ss bs]
  | .mixed :: ss, [] => by simp [restore, aCount, statusA, restore_aCount ss []]
  | .mixed :: ss, b :: bs => by
    cases b <;> simp [restore, aCount, statusA, restore_aCount ss bs]

#print axioms bits_prefix_append
#print axioms bits_monotone
#print axioms tags_separate
#print axioms bits_length
#print axioms restore_statuses
#print axioms restore_bits
#print axioms restore_aCount
end PairExtractor32
