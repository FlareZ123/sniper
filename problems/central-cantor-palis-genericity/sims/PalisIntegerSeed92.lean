import Std

namespace PalisIntegerSeed92

-- A finite word's subset sums, with no restriction on multiplicities.
def Achieves : List Nat → Nat → Prop
  | [], t => t = 0
  | x :: xs, t => Achieves xs t ∨ ∃ u, Achieves xs u ∧ t=x+u

theorem achieves_le_sum (xs : List Nat) (t : Nat) (h : Achieves xs t) : t ≤ xs.sum := by
  induction xs generalizing t with
  | nil => simpa [Achieves] using h
  | cons x xs ih =>
    rcases h with h | ⟨u,hu,ht⟩
    · have h' := ih t h
      simp; omega
    · have h' := ih u hu
      simp; omega

-- The list is read largest first: each digit is at most one plus the
-- sum of the remaining smaller digits.
def Complete : List Nat → Prop
  | [] => True
  | x :: xs => x ≤ xs.sum+1 ∧ Complete xs

def completeDec : (xs : List Nat) → Decidable (Complete xs)
  | [] => isTrue trivial
  | x :: xs =>
    letI := completeDec xs
    inferInstanceAs (Decidable (x ≤ xs.sum+1 ∧ Complete xs))

instance (xs : List Nat) : Decidable (Complete xs) := completeDec xs

theorem complete_achieves (xs : List Nat) (h : Complete xs) (t : Nat)
    (ht : t ≤ xs.sum) : Achieves xs t := by
  induction xs generalizing t with
  | nil => simpa [Achieves] using ht
  | cons x xs ih =>
    obtain ⟨hx,hxs⟩ := h
    by_cases hsmall : t ≤ xs.sum
    · exact Or.inl (ih hxs t hsmall)
    · right
      have hxt : x ≤ t := by omega
      have hsub : t-x ≤ xs.sum := by simp at ht; omega
      exact ⟨t-x,ih hxs _ hsub,by omega⟩

theorem achieves_iff (xs : List Nat) (h : Complete xs) (t : Nat) :
    Achieves xs t ↔ t ≤ xs.sum := ⟨achieves_le_sum xs t,complete_achieves xs h t⟩

def powWord : Nat → List Nat
  | 0 => []
  | k+1 => 2^k :: powWord k

theorem powWord_sum (k : Nat) : (powWord k).sum+1=2^k := by
  induction k with
  | zero => decide
  | succ k ih => simp only [powWord,List.sum_cons,Nat.pow_succ]; omega

theorem powWord_complete (k : Nat) : Complete (powWord k) := by
  induction k with
  | zero => trivial
  | succ k ih => exact ⟨by simp [powWord_sum],ih⟩

-- Extra 1 is placed at the end of the decreasing powers-of-two word.
theorem append_one_complete (xs : List Nat) (h : Complete xs) : Complete (xs++[1]) := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    obtain ⟨hx,hxs⟩ := h
    exact ⟨by simp; omega,ih hxs⟩

theorem dyadic_digits (k t : Nat) :
    Achieves (powWord k ++ [1]) t ↔ t ≤ 2^k := by
  rw [achieves_iff _ (append_one_complete _ (powWord_complete k))]
  simp [powWord_sum]

-- Backward ratio inequalities, checked without approximations. The tail
-- width is N/D. Given preceding cumulative integer sum S and next x,
-- ratio is (N+D*S)/(N+D*(S+x)).
def legalWord (N D a b c d : Nat) : List Nat → Nat → Bool
  | [], _ => true
  | x :: xs, S =>
    (0 < x && a*(N+D*(S+x)) ≤ b*(N+D*S) &&
      d*(N+D*S) ≤ c*(N+D*(S+x))) && legalWord N D a b c d xs (S+x)

def w1 : List Nat := [1,2,4,9,18,37,75,153,312,637,1498,3639,8463,19681]
def w2 : List Nat := [1,3,13,69,350,1776,9017]
def merged : List Nat := [19681,9017,8463,3639,1776,1498,637,350,312,153,75,69,37,18,13,9,4,3,2,1,1]

theorem example_ratios : legalWord 43 57 43 100 49 100 w1 0 = true ∧
    legalWord 197 803 197 1000 1 3 w2 0 = true := by decide

theorem example_widths : w1.sum*57=45771*43 ∧ w2.sum*803=45771*197 ∧
    w1.sum+w2.sum=45758 := by decide

theorem example_permutation : merged.Perm (w1++w2) := by decide

theorem example_digits (t : Nat) : Achieves merged t ↔ t ≤ 45758 := by
  rw [achieves_iff merged (by decide)]
  have h : merged.sum=45758 := by decide
  rw [h]

#print axioms achieves_le_sum
#print axioms complete_achieves
#print axioms achieves_iff
#print axioms powWord_sum
#print axioms powWord_complete
#print axioms append_one_complete
#print axioms dyadic_digits
#print axioms example_ratios
#print axioms example_widths
#print axioms example_permutation
#print axioms example_digits
end PalisIntegerSeed92
