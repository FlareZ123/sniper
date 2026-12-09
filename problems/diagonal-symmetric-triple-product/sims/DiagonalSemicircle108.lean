import Lean

namespace Semicircle108

def bit : Bool → Nat
  | false => 0
  | true => 1

def ones : List (Bool × Bool) → Nat
  | [] => 0
  | (a,b)::xs => bit a + bit b + ones xs

def countMatches : List (Bool × Bool) → Nat
  | [] => 0
  | (a,b)::xs => (if a = b then 1 else 0) + countMatches xs

theorem antipodal_parity (xs : List (Bool × Bool)) :
    (ones xs + countMatches xs) % 2 = xs.length % 2 := by
  induction xs with
  | nil => rfl
  | cons p xs ih =>
    rcases p with ⟨a,b⟩
    cases a <;> cases b <;> simp [ones,countMatches,bit] at * <;> omega

theorem positive_match (xs : List (Bool × Bool)) (h : 0 < countMatches xs) :
    ∃ p ∈ xs, p.1 = p.2 := by
  induction xs with
  | nil => simp [countMatches] at h
  | cons p xs ih =>
    rcases p with ⟨a,b⟩
    by_cases hab : a = b
    · exact ⟨(a,b), by simp, hab⟩
    · have h' : 0 < countMatches xs := by simpa [countMatches,hab] using h
      obtain ⟨p,hp,he⟩ := ih h'
      exact ⟨p, by simp [hp], he⟩

theorem odd_antipodal_equal (xs : List (Bool × Bool))
    (hl : xs.length % 2 = 1) (ho : ones xs % 2 = 0) :
    ∃ p ∈ xs, p.1 = p.2 := by
  apply positive_match
  have h := antipodal_parity xs
  omega

-- At least four nonempty runs and two long runs force the other two to be singletons.
theorem two_long_runs (m a b c d rest : Nat)
    (hm : 3 ≤ m) (ha : m-1 ≤ a) (hb : m-1 ≤ b)
    (hc : 1 ≤ c) (hd : 1 ≤ d)
    (hs : a+b+c+d+rest = 2*m) :
    a = m-1 ∧ b = m-1 ∧ c = 1 ∧ d = 1 ∧ rest = 0 := by omega

-- Opposite-color long runs in the extremal four-run configuration violate even weight.
theorem opposite_long_runs_odd (m a c : Nat)
    (hm : m % 2 = 1) (ha : a = m-1) (hc : c = 1) (_hm' : 1 ≤ m) :
    (a+c) % 2 = 1 := by omega

-- When both colors occur among at least three long-cycle partners, one can delete
-- a majority-color partner and retain both color classes.
theorem delete_majority (a b : Nat) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (h : 3 ≤ a+b) :
    (1 ≤ a-1 ∧ 1 ≤ b) ∨ (1 ≤ a ∧ 1 ≤ b-1) := by omega

-- A long cycle through one singleton and k paired fibers, with t double visits,
-- has length k+1+t and k-t fixed points. The cycle sign is controlled by that count.
theorem path_cycle_arithmetic (k t : Nat) (h : t ≤ k) :
    (k+1+t)+(k-t)=2*k+1 ∧ (k+t)%2=(k-t)%2 := by omega

theorem paired_path_lengths (m : Nat) (hm : 1 ≤ m) :
    m+m=2*m ∧ (1+(m-1))+(1+(m-1))=2*m := by omega

#print axioms antipodal_parity
#print axioms positive_match
#print axioms odd_antipodal_equal
#print axioms two_long_runs
#print axioms opposite_long_runs_odd
#print axioms delete_majority
#print axioms path_cycle_arithmetic
#print axioms paired_path_lengths
end Semicircle108
