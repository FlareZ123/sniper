import Std

namespace FourPhase18

-- Four ordered reflection-paired integer states are exactly a translated
-- two-atom indexed subset-sum set, with all four sums distinct.
theorem reflection_four (a b c d : Nat) (hab : a < b) (hbc : b < c)
    (hcd : c < d) (hs : a+d=b+c) :
    let u := b-a
    let v := c-a
    0 < u ∧ u < v ∧ a+u=b ∧ a+v=c ∧ a+u+v=d := by
  dsimp
  omega

def bunion (A B : α → Bool) : α → Bool := fun x => A x || B x

def single [DecidableEq α] (x : α) : α → Bool := fun y => decide (y=x)

def remove [DecidableEq α] (A : α → Bool) (x : α) : α → Bool :=
  fun y => if y=x then false else A y

theorem remove_disjoint [DecidableEq α] (A : α → Bool) (x : α) :
    ∀ y, remove A x y = true → single x y = false := by
  intro y h
  by_cases e : y=x
  · simp [remove,e] at h
  · simp [single,e]

theorem restore_removed [DecidableEq α] (A : α → Bool) (x : α) (hx : A x=true) :
    bunion (remove A x) (single x) = A := by
  funext y
  by_cases e : y=x
  · subst y
    simp [bunion,remove,single,hx]
  · simp [bunion,remove,single,e]

-- If t is the least collision of a positive finite sum functional,
-- distinct representations at t cannot have a common selected atom.
theorem minimal_collision_disjoint [DecidableEq α]
    (mass : (α → Bool) → Nat)
    (hadd : ∀ A B, (∀ x, A x=true → B x=false) →
      mass (bunion A B)=mass A+mass B)
    (hpos : ∀ x, 0 < mass (single x))
    (t : Nat) (hmin : ∀ A B, mass A=mass B → mass A<t → A=B)
    (A B : α → Bool) (hA : mass A=t) (hB : mass B=t) (hne : A≠B) :
    ∀ x, A x=true → B x=false := by
  intro x hx
  cases hBx : B x
  · rfl
  · have hAr := hadd (remove A x) (single x) (remove_disjoint A x)
    have hBr := hadd (remove B x) (single x) (remove_disjoint B x)
    rw [restore_removed A x hx,hA] at hAr
    rw [restore_removed B x hBx,hB] at hBr
    have he : mass (remove A x)=mass (remove B x) := by omega
    have hl : mass (remove A x)<t := by have hp := hpos x; omega
    have heq := hmin (remove A x) (remove B x) he hl
    have hu := congrArg (fun U => bunion U (single x)) heq
    rw [restore_removed A x hx, restore_removed B x hBx] at hu
    exact False.elim (hne hu)

-- Pair-union equality determines precisely which of the four nonempty
-- pairwise disjoint representations were used.
theorem pair_union_labels
    (A : Fin 4 → α → Bool)
    (hnonempty : ∀ i, ∃ x, A i x=true)
    (hdisj : ∀ i j, i≠j → ∀ x, A i x=true → A j x=false)
    (i j k l : Fin 4) (h : bunion (A i) (A j)=bunion (A k) (A l)) :
    ∀ r : Fin 4, (i=r ∨ j=r) ↔ (k=r ∨ l=r) := by
  intro r
  obtain ⟨x,hx⟩ := hnonempty r
  have ev : ∀ p : Fin 4, A p x=decide (p=r) := by
    intro p
    by_cases e : p=r
    · subst p
      simp [hx]
    · have hfalse := hdisj r p (Ne.symm e) x hx
      simp [e,hfalse]
  have he := congrFun h x
  unfold bunion at he
  rw [ev i,ev j,ev k,ev l] at he
  simp only [← Bool.decide_or] at he
  exact of_decide_eq_true (by simpa [he] using (show decide ((k=r ∨ l=r) ↔ (k=r ∨ l=r)) = true by simp))

def left (p : Fin 6) : Fin 4 := if p.val < 3 then 0 else if p.val < 5 then 1 else 2

def right (p : Fin 6) : Fin 4 :=
  if p.val=0 then 1 else if p.val=1 ∨ p.val=3 then 2 else 3

theorem pair_different : ∀ p : Fin 6, left p ≠ right p := by decide

theorem pair_labels_injective : ∀ p q : Fin 6,
    (∀ r : Fin 4, (left p=r ∨ right p=r) ↔ (left q=r ∨ right q=r)) → p=q := by decide

theorem six_union_witnesses
    (mass : (α → Bool) → Nat)
    (hadd : ∀ A B, (∀ x, A x=true → B x=false) →
      mass (bunion A B)=mass A+mass B)
    (A : Fin 4 → α → Bool) (t : Nat)
    (hA : ∀ i, mass (A i)=t)
    (hnonempty : ∀ i, ∃ x, A i x=true)
    (hdisj : ∀ i j, i≠j → ∀ x, A i x=true → A j x=false) :
    ∃ B : Fin 6 → α → Bool,
      (∀ p, mass (B p)=2*t) ∧ (∀ p q, B p=B q → p=q) := by
  let B : Fin 6 → α → Bool := fun p => bunion (A (left p)) (A (right p))
  refine ⟨B, ?_, ?_⟩
  · intro p
    change mass (bunion (A (left p)) (A (right p)))=2*t
    rw [hadd _ _ (hdisj _ _ (pair_different p)),hA,hA]
    omega
  · intro p q he
    exact pair_labels_injective p q (pair_union_labels A hnonempty hdisj _ _ _ _ he)

#print axioms reflection_four
#print axioms minimal_collision_disjoint
#print axioms pair_union_labels
#print axioms pair_labels_injective
#print axioms six_union_witnesses

end FourPhase18
