import Std

namespace TrailParity21

-- A sign bit flips at an ordinary transition and remains at a marked one.
def propagate (s : Nat) (marks : List Nat) : Nat :=
  match marks with
  | [] => s % 2
  | a :: as => propagate ((s + 1 + a) % 2) as

theorem propagation_parity (marks : List Nat) (s : Nat) :
    propagate s marks = (s + marks.length + marks.sum) % 2 := by
  induction marks generalizing s with
  | nil => simp [propagate]
  | cons a as ih =>
    simp only [propagate, ih, List.length_cons, List.sum_cons]
    omega

-- Red-count parity from arbitrary transition pairs: unlike pairs have one
-- red incidence, while equal pairs have zero or two.
def redCount (pairs : List (Bool × Bool)) : Nat :=
  (pairs.map fun p => p.1.toNat + p.2.toNat).sum

def equalCount (pairs : List (Bool × Bool)) : Nat :=
  (pairs.map fun p => (p.1 == p.2).toNat).sum

theorem normal_parity (pairs : List (Bool × Bool)) :
    redCount pairs % 2 = (pairs.length + equalCount pairs) % 2 := by
  induction pairs with
  | nil => rfl
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    cases a <;> cases b <;>
      simp [redCount, equalCount] at ih ⊢ <;> omega

-- An unmatched root incidence with all paired incidences opposite.
theorem root_spin (pairs : List (Bool × Bool)) (b : Bool)
    (h : ∀ p ∈ pairs, p.1 ≠ p.2) :
    redCount pairs + b.toNat = pairs.length + b.toNat := by
  suffices hh : redCount pairs = pairs.length by omega
  induction pairs with
  | nil => rfl
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht : ∀ q ∈ ps, q.1 ≠ q.2 := by
      intro q hq
      exact h q (by simp [hq])
    have hr := ih ht
    rcases p with ⟨a,b⟩
    cases a <;> cases b <;> simp [redCount] at hp hr ⊢ <;> omega

-- Near-half spins distinguish all mixed B comparisons; same B comparisons
-- require precisely opposite root spins. The signed value 2d+s is W mod 8.
theorem mixed_safe (d e s t : Int)
    (hs : s = -1 ∨ s = 1) (ht : t = -1 ∨ t = 1)
    (hm : (d-e)%4=2) : (2*d+s)%8 ≠ (2*e+t)%8 := by
  rcases hs with rfl|rfl <;> rcases ht with rfl|rfl <;> omega

theorem same_safe_iff (d e s t : Int)
    (hs : s = -1 ∨ s = 1) (ht : t = -1 ∨ t = 1)
    (hm : (d-e)%4=0) : (2*d+s)%8 ≠ (2*e+t)%8 ↔ s ≠ t := by
  rcases hs with rfl|rfl <;> rcases ht with rfl|rfl <;> omega

-- Sum over a collection of constant-B classes. Odd exceptional sum
-- implies at least one class has odd cardinality.
theorem odd_weighted_has_odd (xs : List (Nat × Nat))
    (h : ((xs.map fun p => p.1*p.2).sum)%2=1) :
    ∃ p ∈ xs, p.2%2=1 := by
  induction xs with
  | nil => simp at h
  | cons p ps ih =>
    by_cases hp : p.2%2=1
    · exact ⟨p, by simp, hp⟩
    · have h0 : p.2%2=0 := by omega
      have hm : (p.1*p.2)%2=0 := by rw [Nat.mul_mod, h0]; simp
      simp only [List.map_cons,List.sum_cons] at h
      obtain ⟨q,hq,hqo⟩ := ih (by omega)
      exact ⟨q, by simp [hq], hqo⟩

-- A variable of odd coefficient can repair the sole parity equation.
theorem one_free_variable (a rhs : Nat) : ∃ x : Nat, x < 2 ∧ (a+x)%2=rhs%2 := by
  refine ⟨(rhs + a)%2, by omega, by omega⟩

#print axioms propagation_parity
#print axioms normal_parity
#print axioms root_spin
#print axioms mixed_safe
#print axioms same_safe_iff
#print axioms odd_weighted_has_odd
#print axioms one_free_variable
end TrailParity21
