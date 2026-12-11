import Std
namespace WeightedTree47

def inv : List Nat → Nat
  | [] => 0
  | a::as => (as.filter (fun b => b < a)).length + inv as

theorem filter_min_empty (x : Nat) (l : List Nat)
    (h : ∀ a ∈ l, x ≤ a) : l.filter (fun a => a < x) = [] := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have ha := h a (by simp)
    have ht : ∀ b ∈ l, x ≤ b := by
      intro b hb
      exact h b (by simp [hb])
    simp [Nat.not_lt_of_ge ha, ih ht]

theorem move_min_head (x : Nat) (l : List Nat)
    (h : ∀ a ∈ l, x ≤ a) : inv (x::l) = inv l := by
  simp [inv, filter_min_empty x l h]

theorem remove_min_inversions (x : Nat) (a b : List Nat)
    (ha : ∀ z ∈ a, x < z) (hb : ∀ z ∈ b, x ≤ z) :
    inv (a ++ x::b) = inv (a++b) + a.length := by
  induction a with
  | nil => simp [move_min_head x b hb]
  | cons z zs ih =>
    have hz : x < z := ha z (by simp)
    have ht : ∀ y ∈ zs, x < y := by
      intro y hy
      exact ha y (by simp [hy])
    have hrec := ih ht
    simp only [List.cons_append, inv, List.filter_append, List.filter_cons,
      decide_eq_true_eq.mpr hz, List.length_append, List.length_cons,
      ite_true]
    rw [hrec]
    omega

def cross : List Nat → List Nat → Nat
  | [], _ => 0
  | a::as, b => (b.filter (fun z => z < a)).length + cross as b

theorem inv_append (a b : List Nat) :
    inv (a++b) = inv a + inv b + cross a b := by
  induction a with
  | nil => simp [inv, cross]
  | cons x xs ih =>
    simp only [List.cons_append, inv, cross, List.filter_append, List.length_append]
    rw [ih]
    omega

theorem cross_perm_left (a a' b : List Nat) (hp : a.Perm a') :
    cross a b = cross a' b := by
  induction hp with
  | nil => rfl
  | cons x h ih => simp [cross, ih]
  | swap x y l => simp only [cross]; omega
  | trans _ _ ih ih' => exact ih.trans ih'

theorem perm_prefix_inv_balance (a a' b : List Nat) (hp : a.Perm a') :
    inv (a++b) + inv a' = inv (a'++b) + inv a := by
  rw [inv_append, inv_append, cross_perm_left a a' b hp]
  omega

theorem member_append (a b : List Nat) (x : Nat)
    (h : x ∈ a++b) : x ∈ a ∨ x ∈ b := by simpa using h

/-- The actual weighted chain encoding step: remove the unique minimum x
    from the marked position after pre and before; recursively replace
    pre by a permutation pre'. Serialize x first, then encoded pre,
    then the remaining leaves. The inversion shift is the original position
    (zero-indexed) of the marked root. -/
theorem peel_step_inv (x : Nat) (pre pre' before after : List Nat)
    (hp : pre.Perm pre')
    (h : ∀ z ∈ pre++before++after, x < z) :
    inv (pre++before++x::after) + inv pre' =
      inv (x::(pre'++before++after)) + inv pre + pre.length + before.length := by
  have ha : ∀ z ∈ pre++before, x < z := by
    intro z hz
    exact h z (List.mem_append_left _ hz)
  have hb : ∀ z ∈ after, x ≤ z := by
    intro z hz
    exact Nat.le_of_lt (h z (List.mem_append_right _ hz))
  have hmin : ∀ z ∈ pre'++before++after, x ≤ z := by
    intro z hz
    rcases member_append (pre'++before) after z hz with hz | hz
    · rcases member_append pre' before z hz with hz | hz
      · have hz' := hp.mem_iff.mpr hz
        exact Nat.le_of_lt (ha z (List.mem_append_left _ hz'))
      · exact Nat.le_of_lt (ha z (List.mem_append_right _ hz))
    · exact hb z hz
  rw [remove_min_inversions x (pre++before) after ha hb,
      move_min_head x (pre'++before++after) hmin]
  have he := perm_prefix_inv_balance pre pre' (before++after) hp
  rw [← List.append_assoc, ← List.append_assoc] at he
  simp only [List.length_append]
  omega

theorem restore_removed (x : Nat) (before after : List Nat) :
    (before++after).take before.length ++ x :: (before++after).drop before.length =
      before++x::after := by simp

#print axioms filter_min_empty
#print axioms move_min_head
#print axioms remove_min_inversions
#print axioms inv_append
#print axioms cross_perm_left
#print axioms perm_prefix_inv_balance
#print axioms peel_step_inv
#print axioms restore_removed
end WeightedTree47
