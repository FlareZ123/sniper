import Lean

namespace SplitMatroidExchangeDistance
namespace OrderedPairSwapCount

def perm3 (code i : Nat) : Nat :=
  match code with
  | 0 => i
  | 1 => if i == 0 then 0 else if i == 1 then 2 else 1
  | 2 => if i == 0 then 1 else if i == 1 then 0 else 2
  | 3 => if i == 0 then 1 else if i == 1 then 2 else 0
  | 4 => if i == 0 then 2 else if i == 1 then 0 else 1
  | _ => if i == 0 then 2 else if i == 1 then 1 else 0

/-- A sequence is encoded by a matching permutation and an order permutation. -/
def blocked (m c s : Nat) : Bool :=
  let sigma := s / 6
  let order := s % 6
  let firstB := perm3 order 0
  let lastB := perm3 order 2
  let firstC := perm3 sigma firstB
  let lastC := perm3 sigma lastB
  (firstB == m && firstC == c) || (lastB == m && lastC == c)

def blockedCount (m c : Nat) : Nat :=
  ((List.range 36).filter (fun s => blocked m c s)).length

theorem blocked_count_le_eight (m c : Nat) (hm : m < 3) (hc : c < 3) :
    blockedCount m c <= 8 := by
  have hmCases : m = 0 ∨ m = 1 ∨ m = 2 := by omega
  have hcCases : c = 0 ∨ c = 1 ∨ c = 2 := by omega
  rcases hmCases with rfl | rfl | rfl <;>
  rcases hcCases with rfl | rfl | rfl <;>
  decide

inductive ForbiddenTriple where
  | twoBOneC (missingB : Fin 3) (c : Fin 3)
  | oneBTwoC (b : Fin 3) (missingC : Fin 3)
  deriving DecidableEq

def blocksForbidden (h : ForbiddenTriple) (s : Nat) : Bool :=
  match h with
  | .twoBOneC missingB c => blocked missingB.val c.val s
  | .oneBTwoC b missingC => blocked b.val missingC.val s

def blockedByAny (hs : List ForbiddenTriple) (s : Nat) : Bool :=
  hs.any (fun h => blocksForbidden h s)

theorem filter_or_length_le (xs : List Nat) (p q : Nat → Bool) :
    ((xs.filter (fun x => p x || q x)).length) <=
      (xs.filter p).length + (xs.filter q).length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    cases hp : p x <;> cases hq : q x <;>
      simp [hp, hq, List.filter_cons] at * <;> omega

theorem blocked_total_le (hs : List ForbiddenTriple) :
    ((List.range 36).filter (blockedByAny hs)).length <= 8 * hs.length := by
  induction hs with
  | nil => simp [blockedByAny]
  | cons h hs ih =>
    have hUnion := filter_or_length_le (List.range 36)
      (fun s => blocksForbidden h s) (blockedByAny hs)
    have hOne : ((List.range 36).filter (fun s => blocksForbidden h s)).length <= 8 := by
      cases h with
      | twoBOneC m c =>
        simpa [blocksForbidden, blockedCount] using blocked_count_le_eight m.val c.val m.isLt c.isLt
      | oneBTwoC b m =>
        simpa [blocksForbidden, blockedCount] using blocked_count_le_eight b.val m.val b.isLt m.isLt
    have hMany : ((List.range 36).filter (blockedByAny hs)).length <= 8 * hs.length := ih
    calc
      ((List.range 36).filter (blockedByAny (h :: hs))).length
          = ((List.range 36).filter (fun s => blocksForbidden h s || blockedByAny hs s)).length := by
              simp [blockedByAny]
      _ <= ((List.range 36).filter (fun s => blocksForbidden h s)).length +
            ((List.range 36).filter (blockedByAny hs)).length := hUnion
      _ <= 8 + 8 * hs.length := by omega
      _ = 8 * (h :: hs).length := by simp; omega

theorem exists_unblocked_in_list (xs : List Nat) (p : Nat → Bool)
    (hlt : (xs.filter p).length < xs.length) :
    ∃ x, x ∈ xs ∧ p x = false := by
  induction xs with
  | nil => simp at hlt
  | cons x xs ih =>
    by_cases hp : p x = true
    · have hlt' : (xs.filter p).length < xs.length := by
        simpa [List.filter_cons, hp] using hlt
      obtain ⟨y, hy, hpy⟩ := ih hlt'
      exact ⟨y, by simp [hy], hpy⟩
    · exact ⟨x, by simp, hp⟩

/-- Given at most four forbidden intermediate triples, at least one of the
36 ordered three-exchange sequences avoids every forbidden triple. -/
theorem exists_unblocked (hs : List ForbiddenTriple) (hLen : hs.length <= 4) :
    ∃ s, s < 36 ∧ blockedByAny hs s = false := by
  have hBlocked := blocked_total_le hs
  have hLess : ((List.range 36).filter (blockedByAny hs)).length < (List.range 36).length := by
    have hLen' : 8 * hs.length <= 32 := by omega
    have hRange : (List.range 36).length = 36 := by simp
    omega
  obtain ⟨s, hsMem, hsFree⟩ := exists_unblocked_in_list (List.range 36) (blockedByAny hs) hLess
  have hsLt : s < 36 := by simpa using hsMem
  exact ⟨s, hsLt, hsFree⟩

end OrderedPairSwapCount
end SplitMatroidExchangeDistance
