import WeightedTree47

namespace WeightedTree25

/-- A marked spine node. The first group's leaves are split at the mark;
    each remaining list is the leaves of a subsequent group. -/
inductive Tree where
  | empty
  | node (lower : Tree) (r : Nat) (before after : List Nat) (later : List (List Nat))
  deriving Repr, DecidableEq

/-- Place the root at its marked original slot, preserving leaf order. -/
def Tree.decode : Tree → List (List Nat)
  | .empty => []
  | .node lower r before after later => lower.decode ++ (before ++ r :: after) :: later

/-- Top-to-bottom traversal: root, lower spine subtree, ordered leaves. -/
def Tree.preorder : Tree → List Nat
  | .empty => []
  | .node lower r before after later => r :: (lower.preorder ++ before ++ after ++ later.flatten)

/-- Positive group weights and distinct token labels. -/
def Good (w : List (List Nat)) : Prop :=
  (∀ g ∈ w, g ≠ []) ∧ w.flatten.Nodup

/-- Precisely the marked, root-minimum linear extensions with positive
    group sizes and distinct labels. Label orientation may be complemented. -/
def Tree.Valid : Tree → Prop
  | .empty => True
  | .node lower r before after later =>
      lower.Valid ∧ (∀ g ∈ later, g ≠ []) ∧
      (Tree.node lower r before after later).decode.flatten.Nodup ∧
      (Tree.node lower r before after later).decode.flatten.min? = some r

/-- Traversal and slot restoration use the same label multiset. -/
theorem preorder_perm (t : Tree) : t.preorder.Perm t.decode.flatten := by
  induction t with
  | empty => exact List.Perm.refl []
  | node lower r b a later ih =>
    simp only [Tree.preorder, Tree.decode, List.flatten_append, List.flatten_cons]
    have hp : (lower.preorder ++ b ++ a ++ later.flatten).Perm
        (lower.decode.flatten ++ b ++ (a ++ later.flatten)) := by
      simpa only [List.append_assoc] using ih.append_right (b ++ a ++ later.flatten)
    have h := List.perm_cons_append_cons r (l₁ := lower.decode.flatten ++ b)
        (l₂ := a ++ later.flatten) (by simpa only [List.append_assoc] using hp)
    simpa only [List.append_assoc, List.cons_append] using h

/-- In a valid node, root-minimality in restored slots is exactly
    strict root-minimality among all vertices below the root. -/
theorem node_strict_root (lower : Tree) (r : Nat) (b a : List Nat)
    (later : List (List Nat)) (hv : (Tree.node lower r b a later).Valid) :
    ∀ x ∈ lower.preorder ++ b ++ a ++ later.flatten, r < x := by
  have hn := (preorder_perm (.node lower r b a later)).nodup_iff.mpr hv.2.2.1
  have hmin := List.min?_eq_some_iff.mp hv.2.2.2
  intro x hx
  have hmem : x ∈ (Tree.node lower r b a later).preorder := by
    exact List.mem_cons.mpr (Or.inr hx)
  have hle := hmin.2 x ((preorder_perm (.node lower r b a later)).mem_iff.mp hmem)
  have hnot := (List.nodup_cons.mp hn).1
  have hne : r ≠ x := fun e => hnot (e ▸ hx)
  omega

/-- Conversely strict ancestor ordering plus distinctness gives exactly
    the decoded minimum condition. -/
theorem node_min_of_strict (lower : Tree) (r : Nat) (b a : List Nat)
    (later : List (List Nat))
    (h : ∀ x ∈ lower.preorder ++ b ++ a ++ later.flatten, r < x) :
    (Tree.node lower r b a later).decode.flatten.min? = some r := by
  apply List.min?_eq_some_iff.mpr
  constructor
  · apply (preorder_perm (.node lower r b a later)).mem_iff.mp
    simp [Tree.preorder]
  · intro x hx
    have hx' := (preorder_perm (.node lower r b a later)).mem_iff.mpr hx
    change x ∈ r :: (lower.preorder ++ b ++ a ++ later.flatten) at hx'
    rcases List.mem_cons.mp hx' with e | e
    · omega
    · have := h x e
      omega

/-- The decoded word has no empty group. -/
theorem valid_good (t : Tree) (hv : t.Valid) : Good t.decode := by
  induction t with
  | empty => simp [Tree.decode, Good]
  | node lower r b a later ih =>
    refine ⟨?_, hv.2.2.1⟩
    intro g hg
    change g ∈ lower.decode ++ (b ++ r :: a) :: later at hg
    rcases List.mem_append.mp hg with hp | hs
    · exact (ih hv.1).1 g hp
    · rcases List.mem_cons.mp hs with e | e
      · subst g
        simp
      · exact hv.2.1 g e

/-- A list can be split uniquely at its first element satisfying P. -/
theorem unique_first {α : Type} (P : α → Prop)
    (p p' : List α) (x x' : α) (s s' : List α)
    (hx : P x) (hx' : P x')
    (hp : ∀ a ∈ p, ¬ P a) (hp' : ∀ a ∈ p', ¬ P a)
    (he : p ++ x :: s = p' ++ x' :: s') : p = p' ∧ x = x' ∧ s = s' := by
  induction p generalizing p' with
  | nil =>
    cases p' with
    | nil => simpa using he
    | cons h t =>
      have hh : x = h := (List.cons.inj (by simpa using he : x :: s = h :: (t ++ x' :: s'))).1
      exact False.elim (hp' h (by simp) (hh ▸ hx))
  | cons h t ih =>
    cases p' with
    | nil =>
      have hh : h = x' := (List.cons.inj (by simpa using he : h :: (t ++ x :: s) = x' :: s')).1
      exact False.elim (hp h (by simp) (hh.symm ▸ hx'))
    | cons h' t' =>
      have he' : h :: (t ++ x :: s) = h' :: (t' ++ x' :: s') := he
      rcases List.cons.inj he' with ⟨hh, ht⟩
      have hi := ih t' (fun a ha => hp a (by simp [ha]))
        (fun a ha => hp' a (by simp [ha])) ht
      exact ⟨by rw [hh, hi.1], hi.2⟩

/-- Distinct labels force the marked group and marked token location. -/
theorem unique_marked_split (p p' : List (List Nat)) (b b' a a' : List Nat)
    (s s' : List (List Nat)) (r : Nat)
    (h : p ++ (b ++ r :: a) :: s = p' ++ (b' ++ r :: a') :: s')
    (hn : (p ++ (b ++ r :: a) :: s).flatten.Nodup) :
    p = p' ∧ b = b' ∧ a = a' ∧ s = s' := by
  have hn' : (p' ++ (b' ++ r :: a') :: s').flatten.Nodup := h ▸ hn
  have getAbsent (q : List (List Nat)) (l t : List Nat) (tail : List (List Nat))
      (hnd : (q ++ (l ++ r :: t) :: tail).flatten.Nodup) :
      (∀ g ∈ q, r ∉ g) ∧ (∀ x ∈ l, x ≠ r) := by
    simp only [List.flatten_append, List.flatten_cons] at hnd
    have hr : r ∈ (l ++ r :: t) ++ tail.flatten := by simp
    refine ⟨?_, ?_⟩
    · intro g hg hrg
      exact (List.nodup_append.mp hnd).2.2 r (List.mem_flatten.mpr ⟨g, hg, hrg⟩) r hr rfl
    · intro x hx e
      subst x
      have hg := (List.nodup_append.mp hnd).2.1
      have hnd2 := (List.nodup_append.mp hg).1
      exact (List.nodup_append.mp hnd2).2.2 r hx r (by simp) rfl
  have hp := getAbsent p b a s hn
  have hp' := getAbsent p' b' a' s' hn'
  have u := unique_first (fun g : List Nat => r ∈ g) p p' (b ++ r :: a) (b' ++ r :: a') s s'
      (by simp) (by simp) hp.1 hp'.1 h
  have v := unique_first (fun x : Nat => x = r) b b' r r a a' rfl rfl hp.2 hp'.2 u.2.1
  exact ⟨u.1, v.1, v.2.2, u.2.2⟩

/-- Every grouped permutation has an encoding, obtained by cutting at
    the owner of the unique minimum and recursively encoding its prefix. -/
theorem exists_tree (w : List (List Nat)) (hw : Good w) :
    ∃ t : Tree, t.Valid ∧ t.decode = w := by
  by_cases he : w = []
  · subst w
    exact ⟨.empty, trivial, rfl⟩
  have hf : w.flatten ≠ [] := by
    intro h
    have hh := List.flatten_eq_nil_iff.mp h
    cases w with
    | nil => exact he rfl
    | cons g gs => exact hw.1 g (by simp) (hh g (by simp))
  cases hm : w.flatten.min? with
  | none => exact False.elim (hf (List.min?_eq_none_iff.mp hm))
  | some r =>
    obtain ⟨g, hg, hrg⟩ := List.mem_flatten.mp (List.min?_eq_some_iff.mp hm).1
    obtain ⟨p, s, hps⟩ := List.mem_iff_append.mp hg
    obtain ⟨b, a, hba⟩ := List.mem_iff_append.mp hrg
    have hpw : w = p ++ (b ++ r :: a) :: s := hps.trans (by rw [hba])
    have hprefix : Good p := by
      refine ⟨?_, ?_⟩
      · intro x hx
        apply hw.1 x
        rw [hpw]
        exact List.mem_append.mpr (Or.inl hx)
      · have hh := hw.2
        rw [hpw, List.flatten_append] at hh
        exact (List.nodup_append.mp hh).1
    obtain ⟨t, ht, hd⟩ := exists_tree p hprefix
    refine ⟨.node t r b a s, ?_, ?_⟩
    · have hd' : (Tree.node t r b a s).decode = w := by simp only [Tree.decode, hd, hpw]
      refine ⟨ht, ?_, ?_, ?_⟩
      · intro x hx
        apply hw.1 x
        rw [hpw]
        exact List.mem_append.mpr (Or.inr (List.mem_cons.mpr (Or.inr hx)))
      · rw [hd']; exact hw.2
      · rw [hd']; exact hm
    · simp only [Tree.decode, hd, hpw]
termination_by w.length
decreasing_by rw [hpw, List.length_append, List.length_cons]; omega

/-- Two valid marked trees with the same restored word coincide.
    The root is fixed by the minimum and the split by distinctness. -/
theorem decode_injective (t u : Tree) (ht : t.Valid) (hu : u.Valid)
    (h : t.decode = u.decode) : t = u := by
  induction t generalizing u with
  | empty =>
    cases u with
    | empty => rfl
    | node l r b a s => simp [Tree.decode] at h
  | node l r b a s ih =>
    cases u with
    | empty => simp [Tree.decode] at h
    | node l' r' b' a' s' =>
      have hroot := ht.2.2.2
      rw [h, hu.2.2.2] at hroot
      have hrr : r = r' := Option.some.inj hroot.symm
      subst r'
      have split := unique_marked_split l.decode l'.decode b b' a a' s s' r h ht.2.2.1
      have hl := ih l' ht.1 hu.1 split.1
      rw [hl, split.2.1, split.2.2.1, split.2.2.2]

/-- All sizes, not a bounded census: exactly one valid marked tree
    restores each grouped permutation. -/
theorem bijection (w : List (List Nat)) (hw : Good w) :
    ∃ t : Tree, t.Valid ∧ t.decode = w ∧
      ∀ u : Tree, u.Valid → u.decode = w → u = t := by
  obtain ⟨t, ht, h⟩ := exists_tree w hw
  exact ⟨t, ht, h, fun u hu hh => decode_injective u t hu ht (hh.trans h.symm)⟩

/-- Composition of group weights, and first-group mark (zero based). -/
def Tree.blocks : Tree → List (List Nat)
  | .empty => []
  | .node lower _ b a s => lower.blocks ++ [[b.length + 1 + a.length] ++ s.map List.length]

def Tree.marks : Tree → List Nat
  | .empty => []
  | .node lower _ b _ _ => lower.marks ++ [b.length]

theorem blocks_flatten (t : Tree) : t.blocks.flatten = t.decode.map List.length := by
  induction t with
  | empty => rfl
  | node l r b a s ih =>
    simp [Tree.blocks, Tree.decode, ih, List.length_append]
    omega

theorem blocks_nonempty (t : Tree) : ∀ g ∈ t.blocks, g ≠ [] := by
  induction t with
  | empty => simp [Tree.blocks]
  | node l r b a s ih =>
    simp [Tree.blocks]
    intro g hg
    rcases hg with h | h
    · exact ih g h
    · subst g; simp

theorem mark_bounds (t : Tree) :
    (t.blocks.zip t.marks).length = t.blocks.length ∧
    ∀ p ∈ t.blocks.zip t.marks, p.2 < p.1.headD 0 := by
  induction t with
  | empty => simp [Tree.blocks, Tree.marks]
  | node l r b a s ih =>
    have hl : l.blocks.length = l.marks.length := by
      have h := ih.1
      rw [List.length_zip] at h
      have hle : l.blocks.length ≤ l.marks.length := by omega
      -- equality of lengths follows separately from recursive definitions
      clear h hle ih
      induction l with
      | empty => rfl
      | node l r b a s ih => simp [Tree.blocks, Tree.marks, ih]
    rw [Tree.blocks, Tree.marks, List.zip_append hl]
    constructor
    · simp [ih.1]
    · intro p hp
      rcases List.mem_append.mp hp with h | h
      · exact ih.2 p h
      · simp at h
        subst p
        simp
        omega

/-- Sum of original zero-based root positions in the residual prefixes. -/
def Tree.shift : Tree → Nat
  | .empty => 0
  | .node lower _ b _ _ => lower.shift + lower.decode.flatten.length + b.length

/-- The all-size global inversion shift, rather than only one peeling step. -/
theorem global_inv (t : Tree) (hv : t.Valid) :
    WeightedTree47.inv t.decode.flatten = WeightedTree47.inv t.preorder + t.shift := by
  induction t with
  | empty => rfl
  | node l r b a s ih =>
    have hp := preorder_perm l
    have hs := node_strict_root l r b a s hv
    have h : ∀ z ∈ l.decode.flatten ++ b ++ (a ++ s.flatten), r < z := by
      intro z hz
      apply hs z
      have pp := hp.append_right (b ++ (a ++ s.flatten))
      have hzm : z ∈ l.preorder ++ (b ++ (a ++ s.flatten)) := pp.mem_iff.mpr (by simpa only [List.append_assoc] using hz)
      simpa only [List.append_assoc] using hzm
    have he := WeightedTree47.peel_step_inv r l.decode.flatten l.preorder b (a ++ s.flatten) hp.symm h
    have hrec := ih hv.1
    simp only [Tree.decode, Tree.preorder, Tree.shift, List.flatten_append, List.flatten_cons]
    simp only [List.append_assoc, List.cons_append] at he ⊢
    omega

/-- Fixed-composition, fixed-label-set version. The literal input domain
    consists of positive grouped permutations of [1,...,n]. -/
theorem fixed_weight_bijection (w : List (List Nat)) (d : List Nat) (n : Nat)
    (hweights : w.map List.length = d)
    (hnonempty : ∀ g ∈ w, g ≠ [])
    (hp : w.flatten.Perm ((List.range n).map (·+1))) :
    ∃ t : Tree, t.Valid ∧ t.blocks.flatten = d ∧
      t.preorder.Perm ((List.range n).map (·+1)) ∧ t.decode = w ∧
      WeightedTree47.inv w.flatten = WeightedTree47.inv t.preorder + t.shift ∧
      ∀ u : Tree, u.Valid → u.decode = w → u = t := by
  have hnd : ((List.range n).map (·+1)).Nodup := by
    rw [List.nodup_iff_pairwise_ne, List.pairwise_map]
    exact (List.nodup_iff_pairwise_ne.mp (List.nodup_range (n := n))).imp (fun {a b} h => by omega)
  obtain ⟨t, ht, hd, hu⟩ := bijection w ⟨hnonempty, hp.nodup_iff.mpr hnd⟩
  refine ⟨t, ht, ?_, ?_, hd, ?_, hu⟩
  · rw [blocks_flatten, hd, hweights]
  · rw [← hd] at hp
    exact (preorder_perm t).trans hp
  · rw [← hd]
    exact global_inv t ht

/-- Executable first-hit split. -/
def splitFirst {α : Type} (P : α → Prop) [DecidablePred P] :
    List α → Option (List α × α × List α)
  | [] => none
  | x :: xs => if P x then some ([], x, xs) else
      (splitFirst P xs).map (fun (b,r,a) => (x::b,r,a))

theorem splitFirst_at {α : Type} (P : α → Prop) [DecidablePred P]
    (b a : List α) (r : α) (hr : P r) (hb : ∀ x ∈ b, ¬ P x) :
    splitFirst P (b ++ r::a) = some (b,r,a) := by
  induction b with
  | nil => simp [splitFirst, hr]
  | cons x xs ih =>
    have hx := hb x (by simp)
    have ht : ∀ y ∈ xs, ¬ P y := fun y hy => hb y (by simp [hy])
    simp [splitFirst, hx, ih ht]

/-- The actual minimum-owner algorithm; fuel is the number of groups.
    Bad inputs may return empty, but good inputs are proved exact. -/
def encodeFuel : Nat → List (List Nat) → Tree
  | 0, _ => .empty
  | n+1, w =>
    match w.flatten.min? with
    | none => .empty
    | some r =>
      match splitFirst (fun g : List Nat => r ∈ g) w with
      | none => .empty
      | some (p,g,s) =>
        match splitFirst (fun x : Nat => x = r) g with
        | none => .empty
        | some (b,_,a) => .node (encodeFuel n p) r b a s

def encode (w : List (List Nat)) : Tree := encodeFuel w.length w

/-- The executable algorithm is a left inverse on every valid marked tree. -/
theorem encodeFuel_decode (t : Tree) (hv : t.Valid) (n : Nat)
    (hn : t.decode.length ≤ n) : encodeFuel n t.decode = t := by
  induction t generalizing n with
  | empty => cases n <;> rfl
  | node l r b a s ih =>
    have hlen : l.decode.length < (Tree.node l r b a s).decode.length := by
      simp [Tree.decode]
    cases n with
    | zero => omega
    | succ n =>
      have hr := hv.2.2.2
      have hnd := hv.2.2.1
      simp only [Tree.decode, List.flatten_append, List.flatten_cons] at hnd
      have hprefix : ∀ g ∈ l.decode, r ∉ g := by
        intro g hg hrg
        exact (List.nodup_append.mp hnd).2.2 r (List.mem_flatten.mpr ⟨g,hg,hrg⟩) r (by simp) rfl
      have hbefore : ∀ x ∈ b, x ≠ r := by
        intro x hx e
        subst x
        have hg := (List.nodup_append.mp hnd).2.1
        have hg' := (List.nodup_append.mp hg).1
        exact (List.nodup_append.mp hg').2.2 r hx r (by simp) rfl
      have hgroup := splitFirst_at (fun g : List Nat => r ∈ g) l.decode s (b++r::a) (by simp) hprefix
      have hslot := splitFirst_at (fun x : Nat => x = r) b a r rfl hbefore
      have hrec := ih hv.1 n (by omega)
      change (l.decode ++ (b ++ r :: a) :: s).flatten.min? = some r at hr
      simp only [encodeFuel, Tree.decode, hr, hgroup, hslot, hrec]

theorem encode_decode (t : Tree) (hv : t.Valid) : encode t.decode = t :=
  encodeFuel_decode t hv t.decode.length (Nat.le_refl _)

theorem decode_encode (w : List (List Nat)) (hw : Good w) :
    (encode w).Valid ∧ (encode w).decode = w := by
  obtain ⟨t, hv, he⟩ := exists_tree w hw
  rw [← he, encode_decode t hv]
  exact ⟨hv, rfl⟩

/-- Fixed-composition input/output sets with the source label set. -/
def Inputs (d : List Nat) := {w : List (List Nat) //
    Good w ∧ w.map List.length = d ∧ w.flatten.Perm ((List.range d.sum).map (·+1))}

def Outputs (d : List Nat) := {t : Tree //
    t.Valid ∧ t.blocks.flatten = d ∧ t.preorder.Perm ((List.range d.sum).map (·+1))}

def forward (d : List Nat) (w : Inputs d) : Outputs d := by
  have h := decode_encode w.val w.property.1
  refine ⟨encode w.val, h.1, ?_, ?_⟩
  · rw [blocks_flatten, h.2, w.property.2.1]
  · apply (preorder_perm _).trans
    rw [h.2]
    exact w.property.2.2

def backward (d : List Nat) (t : Outputs d) : Inputs d := by
  refine ⟨t.val.decode, valid_good _ t.property.1, ?_, ?_⟩
  · rw [← blocks_flatten, t.property.2.1]
  · exact (preorder_perm _).symm.trans t.property.2.2

theorem fixed_left_inverse (d : List Nat) : Function.LeftInverse (backward d) (forward d) := by
  intro w
  apply Subtype.ext
  exact (decode_encode w.val w.property.1).2

theorem fixed_right_inverse (d : List Nat) : Function.RightInverse (backward d) (forward d) := by
  intro t
  apply Subtype.ext
  exact encode_decode t.val t.property.1

theorem fixed_inversion_shift (d : List Nat) (w : Inputs d) :
    WeightedTree47.inv w.val.flatten = WeightedTree47.inv (forward d w).val.preorder + (forward d w).val.shift := by
  have h := global_inv (forward d w).val (forward d w).property.1
  have he : (forward d w).val.decode = w.val := (decode_encode w.val w.property.1).2
  rw [he] at h
  exact h

end WeightedTree25

#print axioms WeightedTree25.bijection
#print axioms WeightedTree25.node_strict_root
#print axioms WeightedTree25.node_min_of_strict
#print axioms WeightedTree25.preorder_perm
#print axioms WeightedTree25.blocks_flatten
#print axioms WeightedTree25.blocks_nonempty
#print axioms WeightedTree25.mark_bounds

#print axioms WeightedTree25.global_inv
#print axioms WeightedTree25.fixed_weight_bijection

#print axioms WeightedTree25.encode_decode
#print axioms WeightedTree25.decode_encode
#print axioms WeightedTree25.fixed_left_inverse
#print axioms WeightedTree25.fixed_right_inverse
#print axioms WeightedTree25.fixed_inversion_shift
