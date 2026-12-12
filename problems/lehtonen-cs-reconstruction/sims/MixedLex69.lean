import Std

namespace MixedLex69

def Chain {X : Type} (E : X → X → Prop) (a : X) : List X → Prop
  | [] => True
  | b::bs => E a b ∧ Chain E b bs

-- A directed return with every internal vertex strictly below the start.
-- No finiteness of the value type, symmetry of edges or graph-connectivity assumption.
theorem path_return {X Y : Type} (F G : X → Y) (rank : X → Nat)
    (E : X → X → Prop) (hEdge : ∀ a b, E a b → F a = G b)
    (a : X) (hLow : ∀ b, rank b < rank a → F b = G b)
    (xs : List X) (hPath : Chain E a (xs ++ [a]))
    (hRank : ∀ b ∈ xs, rank b < rank a) : F a = G a := by
  have aux : ∀ (start : X) (ys : List X), Chain E start (ys ++ [a]) →
      (∀ b ∈ ys, rank b < rank a) → F start = G a := by
    intro start ys
    induction ys generalizing start with
    | nil =>
      intro hp hr
      exact hEdge _ _ (by simpa [Chain] using hp)
    | cons b ys ih =>
      intro hp hr
      have hh : E start b ∧ Chain E b (ys ++ [a]) := by
        simpa [Chain] using hp
      exact (hEdge _ _ hh.1).trans ((hLow b (hr b (by simp))).symm.trans
        (ih b hh.2 (fun c hc => hr c (by simp [hc]))))
  exact aux a xs hPath hRank

theorem rank_alignment {X Y : Type} (F G : X → Y) (rank : X → Nat)
    (E : X → X → Prop) (hEdge : ∀ a b, E a b → F a = G b)
    (hReturn : ∀ a, ∃ xs : List X, Chain E a (xs ++ [a]) ∧
      (∀ b ∈ xs, rank b < rank a)) : ∀ a, F a = G a := by
  intro a
  have go : ∀ n : Nat, ∀ b : X, rank b = n → F b = G b := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro b hb
      obtain ⟨xs,hp,hr⟩ := hReturn b
      exact path_return F G rank E hEdge b (fun c hc => ih (rank c) (by omega) c rfl) xs hp hr
  exact go (rank a) a rfl

-- Reserve one common unit for every positive label, then a prefix-packing
-- budget of B-1 common units at each of the q-1 earlier repeated labels.
theorem reserve_budget (B k s q l r m : Nat)
    (hB : 2 ≤ B) (hs : s = q+l) (hq : 1 ≤ q) (hk : s ≤ k)
    (hm : r+B*(k-1)+1 ≤ m) : s+(q-1)*(B-1) ≤ m-r := by
  have h1 : q-1 ≤ k-1 := by omega
  have h2 : (q-1)*(B-1) ≤ (k-1)*(B-1) := Nat.mul_le_mul_right _ h1
  have h3 : B*(k-1) = (B-1)*(k-1)+(k-1) := by
    calc
      B*(k-1) = ((B-1)+1)*(k-1) := by congr 1; omega
      _ = (B-1)*(k-1)+(k-1) := by simp [Nat.add_mul]
  rw [Nat.mul_comm (k-1) (B-1)] at h2
  omega

-- The available common slots suffice for the two-deletion order lemma.
theorem order_budget (B k r m : Nat) (hB : 2 ≤ B) (hk : 2 ≤ k)
    (hm : r+B*(k-1)+1 ≤ m) : k+1 ≤ m-r := by
  have h : 2*(k-1) ≤ B*(k-1) := Nat.mul_le_mul_right _ hB
  omega

-- With a nonempty unassigned pool, a maximal fitting prefix leaves
-- a residual strictly smaller than the next weight, hence ≤ B-1.
theorem prefix_residual (B cap used next : Nat) (hn : next ≤ B)
    (hFit : used ≤ cap) (hMax : cap < used+next) : cap-used ≤ B-1 := by omega

-- After reserves, if the first q-1 labels each spend at most B-1,
-- the last one can take every remaining weight; there is enough stock.
theorem residual_stock (B q C spent : Nat) (_hq : 1 ≤ q)
    (hC : (q-1)*(B-1) ≤ C) (hSpent : spent ≤ (q-1)*(B-1)) : spent ≤ C := by omega

#print axioms path_return
#print axioms rank_alignment
#print axioms reserve_budget
#print axioms order_budget
#print axioms prefix_residual
#print axioms residual_stock
end MixedLex69
