import Std

namespace ClusterRank113

-- The high-carry budget used to pay for every weak-composition suffix choice.
theorem highCarryBudget (p e t r0 v k K : Nat)
    (hK : 1 <= K) (hp : p + e = 2*t+r0+v)
    (hk : k+t+r0 <= p+2) (hd : v+2*K+1 <= e+r0) :
    k+K-1 <= (p+1)/2 := by omega

theorem clusterBarsBudget (p t K b : Nat)
    (hK : 1 <= K) (hb : b <= t) (hp : t+2*(K-1) <= p) :
    min b (t-b)+K-1 <= (p+1)/2 := by omega

-- Shifts are exactly the insertion of two new parking endpoints.
def shift (a x : Nat) := if a <= x then x+2 else x

def shifts : List Nat -> Nat -> Nat
  | [], x => x
  | a::as, x => shifts as (shift a x)

theorem shift_ge (a x : Nat) : x <= shift a x := by
  unfold shift; split <;> omega

theorem shifts_ge (as : List Nat) (x : Nat) : x <= shifts as x := by
  induction as generalizing x with
  | nil => simp [shifts]
  | cons a as ih =>
    exact Nat.le_trans (shift_ge a x) (ih (shift a x))

theorem shifts_eq_iff (as : List Nat) (x : Nat) :
    shifts as x = x <-> forall a, a ∈ as -> x < a := by
  induction as generalizing x with
  | nil => simp [shifts]
  | cons a as ih =>
    constructor
    · intro he
      have hg := shifts_ge as (shift a x)
      have hx := shift_ge a x
      simp only [shifts] at he
      have hs : shift a x = x := by omega
      have ha : x < a := by unfold shift at hs; split at hs <;> omega
      rw [hs] at he
      intro y hy
      rcases List.mem_cons.mp hy with rfl | hy
      · exact ha
      · exact (ih x).mp he y hy
    · intro hall
      have ha : x < a := hall a (by simp)
      have hs : shift a x = x := by simp [shift, Nat.not_le.mpr ha]
      simp only [shifts, hs]
      exact (ih x).mpr (fun y hy => hall y (List.mem_cons_of_mem _ hy))

-- Local rank-one exclusion and adjacent-root contribution are arithmetic.
theorem higherNear (j i a : Nat) (h : j<i) (hr : a<=2) :
    i+a <= j+2 <-> (i=j+1 ∧ a<=1) ∨ (i=j+2 ∧ a=0) := by omega
theorem unitRootNear (j i a : Nat) (h : j<i) :
    i+a<=j+1 <-> i=j+1 ∧ a=0 := by omega

theorem rankBudget (A A0 x y z b u L q : Nat)
    (hA : A=x+y+z) (ha : A0<=A) (hz : z<=q)
    (hu : u<=b) (hy : y<=b-u) (hl : L=x+b-u) :
    A0<=L+q ∧ b-y<=u+(L+q-A0) := by omega

#print axioms highCarryBudget
#print axioms clusterBarsBudget
#print axioms shifts_eq_iff
#print axioms higherNear
#print axioms unitRootNear
#print axioms rankBudget
end ClusterRank113
