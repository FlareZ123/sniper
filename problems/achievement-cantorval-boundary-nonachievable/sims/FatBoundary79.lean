import Std

namespace FatBoundary79

private def ds (a : List Nat) : List Nat :=
  a.foldl (fun u x => u ++ u.map (· + x)) [0]

private def D : List Nat := ds [1,6,8,12,16]
private def B : List Nat := [0,2,6,10,12]
private def h (c : Nat) : Nat := if D.contains (c+32) then 1 else 0
private def P (c t : Nat) : Nat :=
  if t = 0 then h c else if c = 0 then 1 else h (c-1)

set_option maxRecDepth 20000
set_option maxHeartbeats 0

theorem first_digits_distinct : D.Nodup := by decide

theorem first_digits_complete : ∀ c : Fin 32,
    ∃ d : Fin 44, d.val ∈ D ∧ d.val % 32 = c.val := by decide

theorem first_digits_bound : ∀ d ∈ D, d ≤ 43 := by decide

theorem first_carry : ∀ c : Fin 32, ∀ s t : Fin 2,
    (∃ d : Fin 44, d.val ∈ D ∧ 32*s.val+c.val=d.val+t.val) ↔
    s.val = P c.val t.val := by decide

theorem first_permutation : ∀ c : Fin 32,
    (P c.val 0 ≠ P c.val 1) ↔ c.val ∈ B := by decide

theorem first_reset_swap : P 8 0 = 0 ∧ P 8 1 = 0 ∧ P 2 0 = 1 ∧ P 2 1 = 0 := by decide

theorem first_center_trivial : ∀ t : Fin 13, 0 < t.val →
    ¬ (∀ x : Fin 13, x.val ∈ B →
      (x.val+t.val ∈ B ∨ (t.val ≤ x.val ∧ x.val-t.val ∈ B))) := by decide

private def fatDigit (q d : Nat) : Prop :=
  (d % 2 = 0 ∧ d ≤ q-2) ∨ (d % 2 = 1 ∧ q-1 ≤ d ∧ d ≤ 2*q-3)

private def fatP (q c t : Nat) : Nat :=
  if c = q-1 then 0 else if c % 2 = 0 then t else 1-t

theorem fat_carry (q c s t d : Nat) (hq : 4 ≤ q) (he : q % 2 = 0)
    (hc : c < q) (hs : s ≤ 1) (ht : t ≤ 1)
    (heq : q*s+c=d+t) : fatDigit q d ↔ s = fatP q c t := by
  have ss : s = 0 ∨ s = 1 := by omega
  have tt : t = 0 ∨ t = 1 := by omega
  rcases ss with h0 | h1 <;> rcases tt with k0 | k1 <;>
    subst s <;> subst t <;>
    by_cases hmax : c = q-1 <;> by_cases hpar : c % 2 = 0 <;>
    simp [fatDigit, fatP, hmax, hpar] <;> omega

theorem fat_permutation (q c : Nat) (hq : 4 ≤ q) (hc : c < q) :
    fatP q c 0 ≠ fatP q c 1 ↔ c < q-1 := by
  by_cases hmax : c = q-1 <;> by_cases hpar : c % 2 = 0 <;>
    simp [fatP, hmax, hpar] <;> omega

#print axioms first_digits_distinct
#print axioms first_digits_complete
#print axioms first_digits_bound
#print axioms first_carry
#print axioms first_permutation
#print axioms first_reset_swap
#print axioms first_center_trivial
#print axioms fat_carry
#print axioms fat_permutation

end FatBoundary79
