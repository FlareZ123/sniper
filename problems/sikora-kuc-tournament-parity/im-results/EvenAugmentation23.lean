import Std

/-! Finite algebra of the asymmetric-thinning augmentation theorem.
    A row is a list of (syndrome entry, switch bit, candidate count).
    This checks the group complement argument, not the Poisson analysis. -/
namespace EvenAugmentation23

structure Term where
  v : Bool
  x : Bool
  d : Nat
  deriving Repr

def complement (a : Term) : Term := {a with x := !a.x}

def syndrome : List Term -> Bool
  | [] => false
  | a :: l => (a.v && a.x) ^^ syndrome l

def columnSum : List Term -> Bool
  | [] => false
  | a :: l => a.v ^^ columnSum l

def selectedCount : List Term -> Nat
  | [] => 0
  | a :: l => (if a.x then a.d else 0) + selectedCount l

def totalCount : List Term -> Nat
  | [] => 0
  | a :: l => a.d + totalCount l

theorem complement_involutive (a : Term) : complement (complement a) = a := by
  cases a with
  | mk v x d => cases x <;> rfl

theorem syndrome_complement (l : List Term) :
    syndrome (l.map complement) = (syndrome l ^^ columnSum l) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [List.map_cons, syndrome, columnSum, ih, complement]
    cases a with
    | mk v x d =>
      cases v <;> cases x <;> cases syndrome l <;> cases columnSum l <;> rfl

theorem zero_sum_invariant (l : List Term) (h : columnSum l = false) :
    syndrome (l.map complement) = syndrome l := by
  rw [syndrome_complement, h]
  cases syndrome l <;> rfl

theorem complementary_count (l : List Term) :
    selectedCount l + selectedCount (l.map complement) = totalCount l := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [List.map_cons, selectedCount, totalCount, complement]
    cases a.x <;> simp_all <;> omega

theorem zero_word_count (l : List Term) (h : ∀ a ∈ l, a.x = false) :
    selectedCount l = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have hx : a.x = false := h a (by simp)
    have ht : ∀ b ∈ l, b.x = false := by
      intro b hb
      exact h b (by simp [hb])
    simp [selectedCount, hx, ih ht]

theorem zero_word_gap (l : List Term) (h : ∀ a ∈ l, a.x = false) :
    selectedCount (l.map complement) = totalCount l := by
  have hh := complementary_count l
  rw [zero_word_count l h, Nat.zero_add] at hh
  exact hh

theorem selected_le_total (l : List Term) : selectedCount l ≤ totalCount l := by
  have h := complementary_count l
  omega

-- Clearing denominators, both weights of an all-complement coset can be
-- expressed as powers of a fixed numerator and denominator with exponents
-- summing to the number of candidate labels.
theorem odds_complement_product (a b : Nat) (l : List Term) :
    (a^(selectedCount l) * b^(selectedCount (l.map complement))) *
    (a^(selectedCount (l.map complement)) * b^(selectedCount l)) =
    a^(totalCount l) * b^(totalCount l) := by
  rw [← complementary_count l]
  simp only [Nat.pow_add]
  ac_rfl

#print axioms complement_involutive
#print axioms syndrome_complement
#print axioms zero_sum_invariant
#print axioms complementary_count
#print axioms zero_word_count
#print axioms zero_word_gap
#print axioms selected_le_total
#print axioms odds_complement_product
end EvenAugmentation23
