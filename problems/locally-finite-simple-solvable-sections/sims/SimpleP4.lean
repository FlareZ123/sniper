import Std
namespace Agent42P4

def V (n : Nat) := Fin n → Bool
def zz (n : Nat) : V n := fun _ => false
def add {n : Nat} (x y : V n) : V n := fun i => Bool.xor (x i) (y i)

def rankOne {n : Nat} (i : Fin n) (y : V n) : V n → V n :=
  fun x j => x i && y j

theorem rankOne_add {n : Nat} (i : Fin n) (y x z : V n) :
    rankOne i y (add x z) = add (rankOne i y x) (rankOne i y z) := by
  funext j
  change (Bool.xor (x i) (z i) && y j) = Bool.xor (x i && y j) (z i && y j)
  cases x i <;> cases z i <;> cases y j <;> decide

theorem rankOne_hits {n : Nat} (x y : V n) (hx : x ≠ zz n) :
    ∃ T : V n → V n, (∀ a b, T (add a b) = add (T a) (T b)) ∧ T x = y := by
  classical
  have hi : ∃ i, x i = true := by
    by_cases h : ∃ i, x i = true
    · exact h
    · exfalso
      apply hx
      funext i
      cases hh : x i with
      | false => rfl
      | true => exact False.elim (h ⟨i,hh⟩)
  obtain ⟨i,hi⟩ := hi
  refine ⟨rankOne i y, rankOne_add i y, ?_⟩
  funext j
  change (x i && y j) = y j
  rw [hi]
  rfl

theorem simple_from_product_surjectivity {A : Type} (z : A) (mul : A → A → A)
    (reach : ∀ x, x ≠ z → ∀ y, ∃ t, mul t x = y)
    (I : A → Prop) (closed : ∀ t x, I x → I (mul t x))
    (x : A) (hx : x ≠ z) (hI : I x) : ∀ y, I y := by
  intro y
  obtain ⟨t,ht⟩ := reach x hx y
  rw [← ht]
  exact closed t x hI

end Agent42P4
#print axioms Agent42P4.rankOne_add
#print axioms Agent42P4.rankOne_hits
#print axioms Agent42P4.simple_from_product_surjectivity
