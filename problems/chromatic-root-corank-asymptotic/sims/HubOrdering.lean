import Std

namespace HubOrdering

/-- A partition is encoded by the minimum-index representative of each block. -/
def RepMap {h : Nat} (f : Fin h → Fin h) : Prop :=
  ∀ i, f i ≤ i ∧ f (f i) = f i

/-- The representative is the least element of its equivalence class. -/
theorem rep_le {h : Nat} {f : Fin h → Fin h} (hf : RepMap f)
    {i j : Fin h} (heq : f j = f i) : f i ≤ j := by
  rw [← heq]
  exact (hf j).1

/-- Two minimum-representative encodings of the same partition coincide. -/
theorem rep_unique {h : Nat} {f g : Fin h → Fin h}
    (hf : RepMap f) (hg : RepMap g)
    (same : ∀ i j, f i = f j ↔ g i = g j) : f = g := by
  funext i
  have a : g (f i) = g i := (same (f i) i).mp (hf i).2
  have b : f (g i) = f i := (same (g i) i).mpr (hg i).2
  have h₁ := (hg (f i)).1
  have h₂ := (hf (g i)).1
  rw [a] at h₁
  rw [b] at h₂
  exact Fin.le_antisymm h₂ h₁

/-- Only the pair of the first two indices can merge without any index >= 2 moving. -/
theorem only_top_pair {h : Nat} {f : Fin h → Fin h} (hf : RepMap f)
    (fixed : ∀ i, 2 ≤ i.val → f i = i)
    {i : Fin h} (moved : f i ≠ i) : i.val = 1 ∧ (f i).val = 0 := by
  have hl : (f i).val ≤ i.val := (hf i).1
  have hs : (f i).val ≠ i.val := fun e => moved (Fin.ext e)
  have hi : ¬ 2 ≤ i.val := fun h => moved (fixed i h)
  omega

/-- Third-largest excess degree cannot exceed one third of the entire budget. -/
theorem third_excess (k a b c rest : Nat) (hab : c ≤ a) (hbb : c ≤ b)
    (budget : a+b+c+rest ≤ 2*(k-1)) : 3*c ≤ 2*(k-1) := by omega

/-- Residual excess budget after deleting two hubs with c common neighbors. -/
theorem residual_budget (k c xonly yonly excess : Nat)
    (budget : 2*c+xonly+yonly+excess ≤ 2*(k+1)) :
    c ≤ k+1 ∧ xonly+yonly+excess ≤ 2*(k+1-c) := by omega

/-- Nonisolated common neighbors each cost one excess, while every y-only
    neighbor costs one y-only edge. Two list-membership changes per such vertex. -/
theorem membership_budget (k c xonly yonly excess nonisolated changed : Nat)
    (budget : 2*c+xonly+yonly+excess ≤ 2*(k+1))
    (hn : nonisolated ≤ excess) (hc : changed ≤ 2*(nonisolated+yonly)) :
    changed ≤ 4*(k+1-c) := by omega

/-- The ordered choice product, using integral weights with a common denominator.
    Each index either keeps itself, or chooses one of its earlier representatives. -/
def choiceSum : List (Nat × Nat × Nat) → Nat
  | [] => 1
  | (i,a,b)::xs => a * choiceSum xs + i*b * choiceSum xs

def choiceProduct : List (Nat × Nat × Nat) → Nat
  | [] => 1
  | (i,a,b)::xs => (a+i*b)*choiceProduct xs

theorem choice_sum_product (xs : List (Nat × Nat × Nat)) :
    choiceSum xs = choiceProduct xs := by
  induction xs with
  | nil => rfl
  | cons h t ih =>
    rcases h with ⟨i,a,b⟩
    simp [choiceSum,choiceProduct,ih,Nat.add_mul]

/-- After removing the identity assignment and the unique top-pair merge,
    the product of all remaining assignments factors as in the collision bound. -/
theorem exceptional_split (a b : Nat) : (1+a)*(1+b) = (1+a)+(1+a)*b := by
  rw [Nat.mul_add,Nat.mul_one]

#print axioms rep_le
#print axioms rep_unique
#print axioms only_top_pair
#print axioms third_excess
#print axioms residual_budget
#print axioms membership_budget
#print axioms choice_sum_product
#print axioms exceptional_split
end HubOrdering
