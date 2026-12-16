import Std

namespace FullSignatureAgent21

structure Span where
  lo : Nat
  hi : Nat

def Within (s : Span) (p : Nat) : Prop := s.lo < p ∧ p < s.hi

def StrictInside (a b : Span) : Prop := b.lo < a.lo ∧ a.hi < b.hi

def Contained (a b : Span) : Prop := b.lo ≤ a.lo ∧ a.hi ≤ b.hi
def Separated (a b : Span) : Prop := a.hi < b.lo ∨ b.hi < a.lo

-- Exactly the condition that at most one of b's two endpoints and
-- its possible (single) interior marker is in a's open span.
def SafePair (a b : Span) (mark : Option Nat) : Prop :=
  ¬ (Within a b.lo ∧ Within a b.hi) ∧
  ∀ p, mark = some p → Within a p → ¬ Within a b.lo ∧ ¬ Within a b.hi

theorem no_endpoints_of_container (a b : Span) (h : StrictInside a b) :
    ¬ Within a b.lo ∧ ¬ Within a b.hi := by
  simp [Within, StrictInside] at *
  omega

theorem nested_ancestor_safe (a b : Span) (mark : Option Nat)
    (h : StrictInside a b) : SafePair a b mark := by
  obtain ⟨hl, hr⟩ := no_endpoints_of_container a b h
  exact ⟨fun h => hl h.1, fun _ _ _ => ⟨hl, hr⟩⟩

theorem separated_point (a b : Span) (p : Nat) (hs : Separated a b)
    (hp : b.lo ≤ p ∧ p ≤ b.hi) : ¬ Within a p := by
  simp [Separated, Within] at *
  omega

theorem disjoint_chunks_safe (a b A B : Span) (mark : Option Nat)
    (ha : Contained a A) (hb : Contained b B)
    (hord : b.lo < b.hi) (hs : Separated A B) (hm : ∀ p, mark = some p → B.lo ≤ p ∧ p ≤ B.hi) :
    SafePair a b mark := by
  have hab : Separated a B := by
    simp [Separated, Contained] at *
    omega
  have hbl : B.lo ≤ b.lo ∧ b.lo ≤ B.hi := by
    simp [Contained] at hb
    omega
  exact ⟨fun h => separated_point a B b.lo hab hbl h.1,
    fun p hp hin => False.elim (separated_point a B p hab (hm p hp) hin)⟩

theorem no_two_max_endpoints (a A B : Span) (ha : StrictInside a A)
    (hn : ¬ StrictInside B A) : ¬ (Within a B.lo ∧ Within a B.hi) := by
  simp [StrictInside, Within] at *
  omega

theorem root_pair_safe (A B : Span) (mark : Option Nat)
    (hn : ¬ StrictInside B A) (hm : ∀ p, mark = some p → ¬ Within A p) :
    SafePair A B mark := by
  constructor
  · simp [StrictInside, Within] at *
    omega
  · intro p hp hi
    exact False.elim (hm p hp hi)

theorem root_other_chunk_safe (a A B : Span) (mark : Option Nat)
    (ha : StrictInside a A)
    (hn : ¬ StrictInside B A)
    (hm : ∀ p, mark = some p → ¬ Within a p) : SafePair a B mark := by
  exact ⟨no_two_max_endpoints a A B ha hn,
    fun p hp hi => False.elim (hm p hp hi)⟩

def round3 (n : Nat) : Nat := n - n % 3

theorem round3_bounds (n : Nat) : round3 n ≤ n ∧ n ≤ round3 n + 2 := by
  have h := Nat.mod_lt n (by decide : 0 < 3)
  unfold round3
  omega

theorem round3_divisible (n : Nat) : round3 n % 3 = 0 := by
  have h := Nat.mod_add_div n 3
  unfold round3
  omega

theorem fresh_after_rounding (a b : Nat) (h : a + 5 ≤ b) : a + 3 ≤ round3 b := by
  have hh := round3_bounds b
  omega

theorem overlap_count (d H i j : Nat) (hh : H = 2*d+2)
    (_hij : i ≤ j) (hstep : j-i ≤ d+1) : d ≤ H-(j-i)-1 := by
  omega

theorem signature_budget (k r s M O : Nat)
    (hr : r+s ≤ k) (hm : M ≤ k-r-s)
    (ho : O = 2*(k-r)-s+M) : O ≤ 3*(k-r) := by
  omega

#print axioms no_endpoints_of_container
#print axioms nested_ancestor_safe
#print axioms separated_point
#print axioms disjoint_chunks_safe
#print axioms no_two_max_endpoints
#print axioms root_pair_safe
#print axioms root_other_chunk_safe
#print axioms round3_bounds
#print axioms round3_divisible
#print axioms fresh_after_rounding
#print axioms overlap_count
#print axioms signature_budget
end FullSignatureAgent21
