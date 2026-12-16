import Std
namespace ParityReview5
-- Counts in a selected ordered list: arcs go forward on equal colors,
-- backward otherwise. At a vertex, the incoming neighbors are exactly
-- the same-color prefix and opposite-color suffix.
def indeg (pre post : List Bool) (c : Bool) : Nat :=
  pre.count c + post.count (!c)

theorem counts (w : List Bool) : w.count false + w.count true = w.length := by
  induction w with
  | nil => rfl
  | cons x xs ih => cases x <;> simp <;> omega

-- A difference-free formulation of the adjacent parity identity:
-- d_r+d_(r+1) is odd for equal colors, and equals m-1 mod 2 otherwise.
theorem adjacent_sum (p q : List Bool) (c d : Bool) :
  (indeg p (d :: q) c + indeg (p ++ [c]) q d) % 2 =
    if c = d then 1 else (p.length + q.length + 1) % 2 := by
  have hp := counts p
  have hq := counts q
  cases c <;> cases d <;> simp [indeg, List.count_append] <;> omega

theorem adjacent_iff (p q : List Bool) (c d : Bool) :
  indeg p (d :: q) c % 2 = indeg (p ++ [c]) q d % 2 ↔
    (p.length + q.length) % 2 = 1 ∧ c ≠ d := by
  have h := adjacent_sum p q c d
  by_cases hc : c = d
  · simp [hc] at h ⊢
    omega
  · simp [hc] at h ⊢
    omega

-- Direct parity of adjacent degrees and opposite colors; correcting the
-- even/odd total convention is explicit (two adjacent vertices contribute 2).
-- For opposite colors, sum of the two degrees equals m-1.
end ParityReview5

namespace ParityReview5
-- Counts of odd and even nonempty alternating choices ending at the last
-- position and the penultimate position of the alternating base word.
-- o,e,p,q respectively mean O_j,E_j,O_(j-1),E_(j-1).
structure EndCounts where
  o : Nat
  e : Nat
  p : Nat
  q : Nat

def next (s : EndCounts) : EndCounts :=
  ⟨s.p + s.e, s.q + s.o, s.o, s.e⟩

-- The first position has exactly its singleton; the preceding fictitious
-- position is encoded by O_0=1,E_0=0 to handle the second-position base.
def ends : Nat → EndCounts
  | 0 => ⟨1,0,1,0⟩
  | n+1 => next (ends n)

def fib : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n+2 => fib (n+1) + fib n

theorem pair_form (r : Nat) :
  ends (2*r) = ⟨fib (2*r+1), fib (2*r),
                 (if r=0 then 1 else fib (2*r-1)), fib (2*r)⟩ ∧
  ends (2*r+1) = ⟨fib (2*r+1), fib (2*r+2), fib (2*r+1), fib (2*r)⟩ := by
  induction r with
  | zero => exact ⟨rfl,rfl⟩
  | succ r ih =>
    obtain ⟨_,h⟩ := ih
    have h1 : 2*(r+1) = (2*r+1)+1 := by omega
    have h2 : 2*(r+1)+1 = ((2*r+1)+1)+1 := by omega
    have hp : (2*r+1+1)-1 = 2*r+1 := by omega
    have hne : r+1 ≠ 0 := by omega
    constructor
    · rw [h1, ends, h]
      simp only [next, hne, ite_false, hp]
      congr 1 <;> simp only [fib] <;> omega
    · rw [h2, ends, ends, h, h1]
      simp only [next]
      congr 1 <;> simp only [fib] <;> omega

-- The sum of the O_j counts over the first n positions.
def total : Nat → Nat
  | 0 => 0
  | n+1 => total n + (ends n).o

theorem total_pair (r : Nat) :
  total (2*r) = 2 * fib (2*r) ∧
  total (2*r+1) = fib (2*r+2) + fib (2*r) := by
  induction r with
  | zero => exact ⟨rfl,rfl⟩
  | succ r ih =>
    obtain ⟨he,ho⟩ := ih
    have h1 : 2*(r+1) = (2*r+1)+1 := by omega
    have h2 : 2*(r+1)+1 = ((2*r+1)+1)+1 := by omega
    have h3 : 2*r+2 = 2*(r+1) := by omega
    have h4 : 2*r+3 = 2*(r+1)+1 := by omega
    have h5 : 2*r+4 = 2*(r+1)+2 := by omega
    have ha := congrArg EndCounts.o (pair_form r).2
    have hb := congrArg EndCounts.o (pair_form (r+1)).1
    simp only at ha hb
    constructor
    · rw [h1, total, ho, ha]
      simp only [fib]
      omega
    · rw [h2, total, total, ho, ha, ← h1, hb, ← h3]
      simp only [fib]
      omega

#print axioms total_pair
#print axioms adjacent_sum
#print axioms adjacent_iff
#print axioms pair_form
end ParityReview5
