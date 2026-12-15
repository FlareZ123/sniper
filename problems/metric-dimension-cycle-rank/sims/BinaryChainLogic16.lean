import Std
namespace BinaryChainLogic16
def AClause (x : Nat -> Bool) (i : Nat) : Prop := x 0 = true -> x i = true
def BClause (x : Nat -> Bool) (i : Nat) : Prop := x 0 = true \/ (Exists fun j => 1 <= j /\ j < i /\ x j = false) \/ x i = true
def CClause (x : Nat -> Bool) (k : Nat) : Prop := x 0 = true \/ Exists fun j => 1 <= j /\ j <= k /\ x j = false
theorem prefix_true_of_zero_false (k : Nat) (x : Nat -> Bool) (hx0 : x 0 = false)
    (hB : forall i, 1 <= i -> i <= k -> BClause x i) :
    forall i, 1 <= i -> i <= k -> x i = true := by
  induction k with
  | zero =>
      intro i hi1 hik
      exact False.elim (Nat.not_succ_le_zero 0 (Nat.le_trans hi1 hik))
  | succ k ih =>
      intro i hi1 hik
      by_cases hle : i <= k
      · have hp : forall j, 1 <= j -> j <= k -> BClause x j := by
          intro j hj1 hjk
          exact hB j hj1 (Nat.le_trans hjk (Nat.le_succ k))
        exact ih hp i hi1 hle
      · have hgt : k < i := Nat.lt_of_not_le hle
        have heq : i = Nat.succ k := Nat.le_antisymm hik (Nat.succ_le_of_lt hgt)
        subst i
        have hb := hB (Nat.succ k) (Nat.succ_le_succ (Nat.zero_le k)) hik
        rcases hb with hx | hmid | hlast
        · rw [hx0] at hx; cases hx
        · rcases hmid with ⟨j,hj1,hji,hjf⟩
          have hp : j <= k := Nat.le_of_lt_succ hji
          have hbprev : forall t, 1 <= t -> t <= k -> BClause x t := by
            intro t ht1 htk
            exact hB t ht1 (Nat.le_trans htk (Nat.le_succ k))
          have htrue := ih hbprev j hj1 hp
          rw [htrue] at hjf; cases hjf
        · exact hlast
theorem unique_solution (k : Nat) (x : Nat -> Bool)
    (hA : forall i, 1 <= i -> i <= k -> AClause x i)
    (hB : forall i, 1 <= i -> i <= k -> BClause x i)
    (hC : CClause x k) : forall i, i <= k -> x i = true := by
  have h0 : x 0 = true := by
    by_cases h0 : x 0 = true
    · exact h0
    · have hx0 : x 0 = false := by cases h : x 0 <;> simp_all
      have hp := prefix_true_of_zero_false k x hx0 hB
      rcases hC with hx | hbad
      · exact False.elim (h0 hx)
      · rcases hbad with ⟨j,hj1,hjk,hjf⟩
        have htrue := hp j hj1 hjk
        rw [htrue] at hjf; cases hjf
  intro i hik
  cases i with
  | zero => exact h0
  | succ j => exact hA (Nat.succ j) (Nat.succ_le_succ (Nat.zero_le j)) hik h0
end BinaryChainLogic16
#print axioms BinaryChainLogic16.prefix_true_of_zero_false
#print axioms BinaryChainLogic16.unique_solution


namespace BinaryChainLogic16
def allTrue : Nat -> Bool := fun _ => true

theorem all_true_satisfies (k : Nat) :
    (forall i, 1 <= i -> i <= k -> AClause allTrue i) /\
    (forall i, 1 <= i -> i <= k -> BClause allTrue i) /\
    CClause allTrue k := by
  constructor
  · intro i hi1 hik hx
    rfl
  constructor
  · intro i hi1 hik
    exact Or.inl rfl
  · exact Or.inl rfl

theorem exists_unique_solution (k : Nat) :
    Exists fun x =>
      (forall i, 1 <= i -> i <= k -> AClause x i) /\
      (forall i, 1 <= i -> i <= k -> BClause x i) /\
      CClause x k /\
      (forall i, i <= k -> x i = true) := by
  refine ⟨allTrue, ?_⟩
  rcases all_true_satisfies k with ⟨hA, hB, hC⟩
  refine ⟨hA, hB, hC, ?_⟩
  intro i hik
  rfl
end BinaryChainLogic16
#print axioms BinaryChainLogic16.all_true_satisfies
#print axioms BinaryChainLogic16.exists_unique_solution
