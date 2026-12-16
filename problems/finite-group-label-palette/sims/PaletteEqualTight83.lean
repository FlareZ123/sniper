import Std

set_option autoImplicit false
namespace PaletteEqualTight83

-- The four nonloop pairs are indexed 0,...,3.  A sign bit of 1 is
-- negative; an odd-shore bit of 1 means that flipping the shore toggles it.
def bit (m : Nat) (i : Fin 4) : Nat := if m.testBit i.val then 1 else 0
def wt (m : Nat) : Nat := (List.finRange 4).foldl (fun s i => s + bit m i) 0
def pureSigns (m : Nat) : Prop := wt m = 0 ∨ wt m = 4
instance (m : Nat) : Decidable (pureSigns m) := by unfold pureSigns; infer_instance

def toggled (m : Nat) (i : Fin 4) : Nat := m ^^^ (2^i.val)

-- If no single odd shore purifies a sign vector of odd weight, then
-- there are exactly two odd shores, both carrying the majority sign,
-- and the two even shores carry opposite signs.
theorem four_pair_reduction :
    ∀ m a : Fin 16,
      wt m.val % 2 = 1 → wt a.val > 0 → wt a.val % 2 = 0 →
      ((List.finRange 4).all fun i => bit a.val i == 0 || !decide (pureSigns (toggled m.val i))) = true →
      wt a.val = 2 ∧
      ((List.finRange 4).all fun i => bit a.val i == 0 || bit m.val i == (if wt m.val = 1 then 0 else 1)) = true ∧
      ((List.finRange 4).countP fun i => bit a.val i = 0 && bit m.val i = 1) = 1 := by
  decide

-- All-negative loops contribute zero.  The zero-middle root chooses
-- the same spin on all four incidences.  Toggling both odd shore signs
-- leaves exactly three equal signs M and one opposite sign E.
def spin (x : Fin 2) : Int := if x.val = 0 then 1 else -1
def pairSpin (m : Fin 2) (t : Int) : Int := if m.val = 0 then t else -t
def rootOne (M x : Fin 2) : Int :=
  3 * pairSpin M (spin x) - pairSpin M (spin x)
def weight (B : Fin 2) (s : Int) : Int := (4 * (B.val : Int) + s) % 8

theorem root_middle_and_majority : ∀ M x : Fin 2,
    (4 * spin x) % 4 = 0 ∧ rootOne M x % 4 = 2 ∧
    rootOne M x = 2 * pairSpin M (spin x) ∧
    rootOne M x = -2 * (-pairSpin M (spin x)) := by decide

-- Forced singleton on a defect: middle zero has spin zero, middle one
-- has twice the shared incidence spin.  These are the exact routing tests.
theorem zero_root_route : ∀ B beta x : Fin 2,
    (weight B (4 * spin x) ≠ weight beta 0) ↔ B = beta := by decide

theorem majority_one_route : ∀ B beta M x : Fin 2,
    (weight B (rootOne M x) ≠ weight beta (2 * pairSpin M (spin x))) ↔ B ≠ beta := by decide

theorem minority_one_route : ∀ B beta M x : Fin 2,
    (weight B (rootOne M x) ≠ weight beta (-2 * pairSpin M (spin x))) ↔ B = beta := by decide

theorem mixed_singleton_shared_spin : ∀ B beta : Fin 2, ∀ c x : Fin 2,
    B ≠ beta → weight B (2 * (c.val : Int) * spin x) ≠ weight beta (2 * (c.val : Int) * spin x) := by decide

-- Changing the bit of any free positive off-cycle loop changes the
-- spin by four modulo eight; no other vertex of the class is affected.
theorem positive_loop_toggle (s : Int) : (s+2)%8 ≠ (s-2)%8 := by omega

-- A singleton package has odd K-order if every off-cycle shore is even.
theorem sum_even_of_all_even (l : List Nat) (h : ∀ n ∈ l, n % 2 = 0) : l.sum % 2 = 0 := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have ha : a % 2 = 0 := h a (by simp)
    have ht : ∀ n ∈ t, n % 2 = 0 := by
      intro n hn
      exact h n (by simp [hn])
    have hh := ih ht
    simp only [List.sum_cons]
    omega

-- In an odd-length word of packages of even total order, at least one
-- package is even.  This is the parity step giving a flexible interior.
theorem sum_parity_of_all_odd (l : List Nat) (h : ∀ n ∈ l, n % 2 = 1) : l.sum % 2 = l.length % 2 := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have ha : a % 2 = 1 := h a (by simp)
    have ht : ∀ n ∈ t, n % 2 = 1 := by
      intro n hn
      exact h n (by simp [hn])
    have hh := ih ht
    simp only [List.sum_cons, List.length_cons]
    omega

theorem odd_word_even_sum_has_even (l : List Nat) (hl : l.length % 2 = 1)
    (hs : l.sum % 2 = 0) : ∃ n ∈ l, n % 2 = 0 := by
  by_cases h : ∃ n ∈ l, n % 2 = 0
  · exact h
  · have ho : ∀ n ∈ l, n % 2 = 1 := by
      intro n hn
      have he : n % 2 ≠ 0 := fun h0 => h ⟨n, hn, h0⟩
      omega
    have hp := sum_parity_of_all_odd l ho
    omega

-- One flipped root, two whole odd shores, and any collection of even
-- shore/prefix pieces give odd K-order, regardless of branch counts.
theorem routing_odd_order (a b : Nat) (h1 : a%2=1) (h2 : b%2=1)
    (l : List Nat) (he : ∀ n ∈ l, n%2=0) : (1+a+b+l.sum)%2=1 := by
  have hs := sum_even_of_all_even l he
  omega

#print axioms four_pair_reduction
#print axioms root_middle_and_majority
#print axioms zero_root_route
#print axioms majority_one_route
#print axioms minority_one_route
#print axioms mixed_singleton_shared_spin
#print axioms positive_loop_toggle
#print axioms odd_word_even_sum_has_even
#print axioms routing_odd_order
end PaletteEqualTight83
