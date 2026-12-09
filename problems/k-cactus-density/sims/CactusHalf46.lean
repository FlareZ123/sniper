import Std

namespace CactusHalf46

-- The suffix reversal is the Director's earlier one-ended rotation.
def rot (xs : List α) (i : Nat) := xs.take i ++ (xs.drop i).reverse
def shift (xs : List α) (r : Nat) := xs.drop r ++ xs.take r

theorem rot_len (xs : List α) (i : Nat) : (rot xs i).length = xs.length := by
  simp [rot, List.length_take, List.length_drop]
  omega

theorem rot_inv (xs : List α) (i : Nat) (hi : i ≤ xs.length) :
    rot (rot xs i) i = xs := by
  let a := xs.take i
  let b := xs.drop i
  have ha : a.length = i := by simp [a, List.length_take, Nat.min_eq_left hi]
  have ht : (a ++ b.reverse).take i = a := by rw [← ha]; exact List.take_left
  have hd : (a ++ b.reverse).drop i = b.reverse := by rw [← ha]; exact List.drop_left
  change (a ++ b.reverse).take i ++ ((a ++ b.reverse).drop i).reverse = xs
  rw [ht, hd, List.reverse_reverse]
  exact List.take_append_drop i xs

theorem shift_len (xs : List α) (r : Nat) : (shift xs r).length = xs.length := by
  simp [shift, List.length_take, List.length_drop]
  omega

theorem shift_inv (xs : List α) (r : Nat) :
    shift (shift xs r) (xs.length-r) = xs := by
  have h : (xs.drop r).length = xs.length-r := by simp
  unfold shift
  rw [← h, List.drop_left, List.take_left, List.take_append_drop]

theorem rot_perm (xs : List α) (i : Nat) : (rot xs i).Perm xs := by
  have h := (List.reverse_perm (xs.drop i)).append_left (xs.take i)
  rwa [List.take_append_drop] at h

theorem shift_perm (xs : List α) (r : Nat) : (shift xs r).Perm xs := by
  have h := List.perm_append_comm (l₁ := xs.drop r) (l₂ := xs.take r)
  rwa [List.take_append_drop] at h

-- The Critic's Walk and Join interface, reproduced with the two-ended extension.
def Walk (adj : α → α → Prop) : List α → Prop
  | [] => True
  | a::xs => (∀ b, xs.head? = some b → adj a b) ∧ Walk adj xs

def Join (adj : α → α → Prop) (xs ys : List α) : Prop :=
  ∀ a b, xs.getLast? = some a → ys.head? = some b → adj a b

def Closed (adj : α → α → Prop) (xs : List α) : Prop := Walk adj xs ∧ Join adj xs xs

theorem walk_append (adj : α → α → Prop) (xs ys : List α) :
    Walk adj (xs ++ ys) ↔ Walk adj xs ∧ Walk adj ys ∧ Join adj xs ys := by
  induction xs with
  | nil => simp [Walk, Join]
  | cons a xs ih =>
    cases xs with
    | nil =>
      simp [Walk, Join]
      constructor
      · intro h; refine ⟨h.2, ?_⟩; intro x y he hy; subst x; exact h.1 y hy
      · intro h; exact ⟨fun y hy => h.2 a y rfl hy, h.1⟩
    | cons b bs =>
      simp only [List.cons_append, Walk, List.head?_cons, Option.some.injEq,
        List.getLast?_cons_cons, Join] at ih ⊢
      simp only [forall_eq'] at ih ⊢
      rw [ih]
      exact ⟨fun h => ⟨⟨h.1,h.2.1⟩,h.2.2⟩, fun h => ⟨h.1.1,h.1.2,h.2.1,h.2.2⟩⟩

theorem walk_reverse (adj : α → α → Prop) (sym : ∀ a b, adj a b → adj b a)
    (xs : List α) (h : Walk adj xs) : Walk adj xs.reverse := by
  induction xs with
  | nil => simp [Walk]
  | cons a xs ih =>
    rw [List.reverse_cons, walk_append]
    refine ⟨ih h.2, by simp [Walk], ?_⟩
    intro x y hx hy
    rw [List.getLast?_reverse] at hx
    simp at hy
    subst y
    exact sym a x (h.1 x hx)

-- A path split into two nonempty lists can close by reversing the second
-- list when both cross chords exist. All interior adjacencies are preserved.
theorem close_two_chords (adj : α → α → Prop) (sym : ∀ a b, adj a b → adj b a)
    (p s : List α) (hp : p ≠ []) (hs : s ≠ []) (h : Walk adj (p ++ s))
    (chord1 : Join adj p s.reverse) (chord2 : Join adj s.reverse p) :
    Closed adj (p ++ s.reverse) := by
  have h0 := (walk_append adj p s).mp h
  refine ⟨(walk_append adj p s.reverse).mpr ⟨h0.1, walk_reverse adj sym s h0.2.1, chord1⟩, ?_⟩
  intro x y hx hy
  cases p with
  | nil => contradiction
  | cons a p =>
    cases s with
    | nil => contradiction
    | cons b s =>
      have hn : (b::s).reverse ≠ [] := by simp
      rw [List.getLast?_append] at hx
      simp [List.getLast?_reverse] at hx
      simp at hy
      apply chord2 x y
      · simpa [List.getLast?_reverse] using hx
      · simpa using hy

-- Cutting a closed path at a second place gives another valid path.
theorem shift_walk (adj : α → α → Prop) (p s : List α)
    (h : Closed adj (p ++ s)) : Walk adj (s ++ p) := by
  have h0 := (walk_append adj p s).mp h.1
  refine (walk_append adj s p).mpr ⟨h0.2.1, h0.1, ?_⟩
  intro a b ha hb
  apply h.2 a b
  · rw [List.getLast?_append, ha]; rfl
  · rw [List.head?_append, hb]; rfl

theorem shifted_extension (adj : α → α → Prop) (xs : List α) (r : Nat) (w : α)
    (h : Closed adj xs) (hn : xs.Nodup) (hw : w ∉ xs)
    (edge : Join adj (shift xs r) [w]) :
    Walk adj (shift xs r ++ [w]) ∧ (shift xs r ++ [w]).Nodup := by
  have hc : Closed adj (xs.take r ++ xs.drop r) := by simpa using h
  have hs : Walk adj (shift xs r) := shift_walk adj _ _ hc
  constructor
  · exact (walk_append adj _ _).mpr ⟨hs, by simp [Walk], edge⟩
  · rw [List.nodup_append]
    refine ⟨(shift_perm xs r).nodup_iff.mpr hn, by simp, ?_⟩
    intro a ha b hb he
    simp at hb
    subst b
    subst a
    exact hw ((shift_perm xs r).mem_iff.mp ha)

-- For a fixed suffix-reversal cut and cyclic shift index, the full original
-- oriented path and the appended vertex are determined by the output.
theorem inverse_indices (xs ys : List α) (i r : Nat) (v w : α)
    (hix : i ≤ xs.length) (hiy : i ≤ ys.length)
    (h : shift (rot xs i) r ++ [v] = shift (rot ys i) r ++ [w]) : xs = ys ∧ v = w := by
  have hv := congrArg List.getLast? h
  simp [List.getLast?_append] at hv
  have hp := congrArg List.dropLast h
  simp at hp
  have hl := congrArg List.length hp
  simp only [shift_len, rot_len] at hl
  have hr := congrArg (fun z => shift z (xs.length-r)) hp
  rw [← rot_len xs i, shift_inv] at hr
  have hlen : (rot xs i).length = (rot ys i).length := by simpa only [rot_len] using hl
  rw [hlen, shift_inv] at hr
  have he := congrArg (fun z => rot z i) hr
  rw [rot_inv xs i hix, rot_inv ys i hiy] at he
  exact ⟨he, hv⟩

-- Arithmetic after the two degree splits. S is path vertex count.
theorem reservoir_bounds (d L a b S A C N : Int)
    (ha : 0 < a) (hb : 0 < b) (hN : 2*d-1 ≤ N)
    (hS : S ≤ L) (hlarge : d-a+2 ≤ S) (hA : S-a+1 ≤ A)
    (hC : C ≤ b) (hspace : L+b < 2*d-1)
    (h1 : 2*a+b ≤ d) (h2 : a+3*b ≤ d)
    (hbudget : L+3*a+4*b ≤ 2*d) :
    0 < A ∧ 0 < N-S-C ∧ 0 ≤ d-2*a-b ∧ 0 ≤ d-a-3*b ∧
    L ≤ (d-2*a-b)+(d-a-3*b) := by omega

theorem chord_overlap (d a j x y z : Int)
    (h : j+3*a ≤ 2*d) (hx : d-a+1 ≤ x) (hy : d-a+1 ≤ y)
    (hz : x+y-j ≤ z) : a ≤ z := by omega

-- At most two direct inverses and L² cyclic inverses; no assumption that
-- the outputs of the two kinds are disjoint.
theorem growth (a g B D R Q : Nat) (hB : 0 < B)
    (h1 : 4*g ≤ a) (h2 : 2*g*B ≤ a*a*a)
    (hD : a*D ≤ 2*Q) (hR : a*a*a*R ≤ B*Q) : g*(D+R) ≤ Q := by
  have hd := Nat.le_trans (Nat.mul_le_mul_right D h1) hD
  have hr : 2*g*R ≤ Q := by
    apply Nat.le_of_mul_le_mul_left (c := B) _ hB
    calc
      B*(2*g*R) = (2*g*B)*R := by ac_rfl
      _ ≤ (a*a*a)*R := Nat.mul_le_mul_right R h2
      _ ≤ B*Q := hR
  rw [Nat.mul_assoc] at hd hr
  rw [Nat.mul_add]
  omega

#print axioms close_two_chords
#print axioms shifted_extension
#print axioms inverse_indices
#print axioms reservoir_bounds
#print axioms chord_overlap
#print axioms growth
end CactusHalf46
