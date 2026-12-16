import Std

/-! Abstract finite-block adjacent coherence and binary parity rigidity.
The analytic manuscript derives the coherence condition from literal L=1 cards.
This file does not assume the anchor conclusion or an exhaustive mark-map search. -/
namespace FiberRigidity118

structure Block (n b : Nat) where
  elems : List (Fin n)
  nodup : elems.Nodup
  length_eq : elems.length = b

instance {n b : Nat} : Membership (Fin n) (Block n b) :=
  ⟨fun I x => x ∈ I.elems⟩
instance {n b : Nat} (x : Fin n) (I : Block n b) : Decidable (x ∈ I) :=
  inferInstanceAs (Decidable (x ∈ I.elems))

-- J differs from I by at most one point. Both have b distinct points.
def Adjacent {n b : Nat} (I J : Block n b) : Prop :=
  ∃ x : Fin n, ∀ y, y ∈ J → y ∈ I ∨ y = x

def StrongLocal {n b : Nat} (q : Block n b → Fin n) : Prop :=
  ∀ I J, Adjacent I J →
    (((q I ∈ I ∨ q I ∈ J) ∧ (q J ∈ I ∨ q J ∈ J)) ∨
    ((q I ∉ I ∧ q I ∉ J) ∧ (q J ∉ I ∧ q J ∉ J) ∧ q I = q J))

private theorem subset_reverse {n b : Nat} {I J : Block n b}
    (h : ∀ x, x ∈ I → x ∈ J) : ∀ x, x ∈ J → x ∈ I := by
  intro x hx
  apply Classical.byContradiction
  intro hn
  have hnd : (x :: I.elems).Nodup := List.nodup_cons.mpr ⟨hn, I.nodup⟩
  have hs : x :: I.elems ⊆ J.elems := by
    intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · exact hx
    · exact h y hy
  have := hnd.length_le_of_subset hs
  simp [I.length_eq, J.length_eq] at this
  omega

private def replacePoint {n b : Nat} (I : Block n b) (a x : Fin n)
    (ha : a ∈ I) (hx : x ∉ I) : Block n b where
  elems := x :: I.elems.erase a
  nodup := List.nodup_cons.mpr ⟨fun h => hx (List.mem_of_mem_erase h), I.nodup.erase a⟩
  length_eq := by
    rw [List.length_cons, List.length_erase_of_mem ha, I.length_eq]
    have hb := List.length_pos_of_mem ha
    rw [I.length_eq] at hb
    omega

private theorem mem_replace {n b : Nat} (I : Block n b) (a x y : Fin n)
    (ha : a ∈ I) (hx : x ∉ I) :
    y ∈ replacePoint I a x ha hx ↔ y = x ∨ (y ≠ a ∧ y ∈ I) := by
  change y ∈ x :: I.elems.erase a ↔ _
  rw [List.mem_cons, I.nodup.mem_erase_iff]
  rfl

private theorem adjacent_replace {n b : Nat} (I : Block n b) (a x : Fin n)
    (ha : a ∈ I) (hx : x ∉ I) : Adjacent I (replacePoint I a x ha hx) := by
  refine ⟨x, ?_⟩
  intro y hy
  rcases (mem_replace I a x y ha hx).mp hy with rfl | h
  · exact Or.inr rfl
  · exact Or.inl h.2

private def difference {n b : Nat} (I J : Block n b) : List (Fin n) :=
  I.elems.filter (fun x => decide (x ∉ J))

private theorem mem_difference {n b : Nat} (I J : Block n b) (x : Fin n) :
    x ∈ difference I J ↔ x ∈ I ∧ x ∉ J := by
  change x ∈ I.elems.filter (fun y => decide (y ∉ J)) ↔ x ∈ I.elems ∧ x ∉ J
  simp [List.mem_filter]

private theorem difference_nodup {n b : Nat} (I J : Block n b) :
    (difference I J).Nodup := (List.filter_sublist).nodup I.nodup

private theorem difference_decrease {n b : Nat} (I J : Block n b) (a x : Fin n)
    (ha : a ∈ I) (hna : a ∉ J) (hx : x ∉ I) (hj : x ∈ J) :
    (difference (replacePoint I a x ha hx) J).length < (difference I J).length := by
  let K := replacePoint I a x ha hx
  have hnaK : a ∉ difference K J := by
    intro h
    have hk := ((mem_difference K J a).mp h).1
    rcases (mem_replace I a x a ha hx).mp hk with hax | hne
    · exact hx (hax ▸ ha)
    · exact hne.1 rfl
  have hnd : (a :: difference K J).Nodup :=
    List.nodup_cons.mpr ⟨hnaK, difference_nodup K J⟩
  have hs : a :: difference K J ⊆ difference I J := by
    intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · exact (mem_difference I J _).mpr ⟨ha,hna⟩
    · obtain ⟨hk, hnj⟩ := (mem_difference K J y).mp hy
      rcases (mem_replace I a x y ha hx).mp hk with rfl | h
      · exact False.elim (hnj hj)
      · exact (mem_difference I J y).mpr ⟨h.2,hnj⟩
  have hh := hnd.length_le_of_subset hs
  simp only [List.length_cons] at hh
  exact Nat.lt_of_succ_le hh

-- All blocks avoiding the anchor are reached by a decreasing-difference path.
theorem propagate {n b : Nat} (q : Block n b → Fin n) (hco : StrongLocal q)
    (I J : Block n b) (c : Fin n) (hi : q I = c) (hic : c ∉ I) (hjc : c ∉ J) :
    q J = c := by
  classical
  by_cases hs : ∀ x, x ∈ I → x ∈ J
  · have hrev := subset_reverse hs
    have hAdj : Adjacent I J := ⟨c, fun y hy => Or.inl (hrev y hy)⟩
    rcases hco I J hAdj with h | h
    · rw [hi] at h
      exact False.elim (h.1.elim hic hjc)
    · exact h.2.2.symm.trans hi
  · have he : ∃ a, a ∈ I ∧ a ∉ J := by
      apply Classical.byContradiction
      intro hn
      apply hs
      intro a ha
      apply Classical.byContradiction
      intro hna
      exact hn ⟨a,ha,hna⟩
    obtain ⟨a,ha,hna⟩ := he
    have he' : ∃ x, x ∈ J ∧ x ∉ I := by
      apply Classical.byContradiction
      intro hn
      have hs' : ∀ x, x ∈ J → x ∈ I := by
        intro x hx
        apply Classical.byContradiction
        intro hnx
        exact hn ⟨x,hx,hnx⟩
      exact hna (subset_reverse hs' a ha)
    obtain ⟨x,hx,hnx⟩ := he'
    let K := replacePoint I a x ha hnx
    have hkc : c ∉ K := by
      intro hc
      rcases (mem_replace I a x c ha hnx).mp hc with hcx | hc
      · exact hjc (hcx.symm ▸ hx)
      · exact hic hc.2
    have hAdj := adjacent_replace I a x ha hnx
    have hk : q K = c := by
      rcases hco I K hAdj with h | h
      · rw [hi] at h
        exact False.elim (h.1.elim hic hkc)
      · exact h.2.2.symm.trans hi
    have hlt : (difference K J).length < (difference I J).length :=
      difference_decrease I J a x ha hna hnx hx
    exact propagate q hco K J c hk hkc hjc
termination_by (difference I J).length

private theorem outside_pair {n b : Nat} (hn : b+2 ≤ n)
    (I : Block n b) (d : Fin n) (_hd : d ∉ I) :
    ∃ a : Fin n, a ∉ I ∧ a ≠ d := by
  classical
  apply Classical.byContradiction
  intro h
  have hsub : List.finRange n ⊆ d :: I.elems := by
    intro x _
    by_cases hx : x ∈ I
    · exact List.mem_cons.mpr (Or.inr hx)
    · have hxd : x = d := by
        apply Classical.byContradiction
        intro hne
        exact h ⟨x,hx,hne⟩
      exact List.mem_cons.mpr (Or.inl hxd)
  have hh := (List.nodup_finRange n).length_le_of_subset hsub
  simp only [List.length_finRange, List.length_cons, I.length_eq] at hh
  omega

/-- At every block, either the mark is good, or all marks are determined by
    one common anchor. No assumption on nonadjacent pairs is needed. -/
theorem adjacent_anchor {n b : Nat} (hn : b+2 ≤ n)
    (q : Block n b → Fin n) (hco : StrongLocal q)
    (I : Block n b) (hbad : q I ∉ I) :
    (∀ J, q I ∉ J → q J = q I) ∧ (∀ J, q I ∈ J → q J ∈ J) := by
  refine ⟨fun J hc => propagate q hco I J (q I) rfl hbad hc, ?_⟩
  intro J hc
  apply Classical.byContradiction
  intro hjbad
  obtain ⟨a,ha,had⟩ := outside_pair hn J (q J) hjbad
  let K := replacePoint J (q I) a hc ha
  have hkc : q I ∉ K := by
    intro h
    rcases (mem_replace J (q I) a (q I) hc ha).mp h with he | hne
    · exact ha (he ▸ hc)
    · exact hne.1 rfl
  have hk : q K = q I := propagate q hco I K (q I) rfl hbad hkc
  rcases hco J K (adjacent_replace J (q I) a hc ha) with h | h
  · rcases h.1 with hgood | hmem
    · exact hjbad hgood
    · rcases (mem_replace J (q I) a (q J) hc ha).mp hmem with he | he
      · exact had he.symm
      · exact hjbad he.2
  · exact h.2.1.1 (hk ▸ hc)

/-- If two distinct labels can be the heavy label, and a third label exists,
    nonconstancy is detectable outside at least one of the two heavy labels. -/
theorem complement_detect {A B : Type} (F : A → B) (a b x : A)
    (hab : a ≠ b) (hax : a ≠ x) (hbx : b ≠ x)
    (hnc : ∃ d e, F d ≠ F e) :
    (∃ d e, d ≠ a ∧ e ≠ a ∧ F d ≠ F e) ∨
    (∃ d e, d ≠ b ∧ e ≠ b ∧ F d ≠ F e) := by
  classical
  apply Classical.byContradiction
  intro hn
  have ha : ∀ d e, d ≠ a → e ≠ a → F d = F e := by
    intro d e hd he
    apply Classical.byContradiction
    intro hne
    exact hn (Or.inl ⟨d,e,hd,he,hne⟩)
  have hb : ∀ d e, d ≠ b → e ≠ b → F d = F e := by
    intro d e hd he
    apply Classical.byContradiction
    intro hne
    exact hn (Or.inr ⟨d,e,hd,he,hne⟩)
  have hconst : ∀ d, F d = F x := by
    intro d
    by_cases hd : d = a
    · subst d
      exact hb a x hab (Ne.symm hbx)
    · exact ha d x hd (Ne.symm hax)
  obtain ⟨d,e,hde⟩ := hnc
  exact hde ((hconst d).trans (hconst e).symm)

/- The hypotheses below are exactly the projections of literal card agreement
   obtained by filling the union of adjacent blocks with a legal heavy letter.
   The independent analytic proof establishes that these word assignments exist. -/
structure LocalTests {n b : Nat} {A B : Type} (q : Block n b → Fin n)
    (F : A → B) (heavy : A → Prop) : Prop where
  one : ∀ I J, Adjacent I J →
    ((q I ∈ I ∨ q I ∈ J) ∧ (q J ∉ I ∧ q J ∉ J) ∨
    (q J ∈ I ∨ q J ∈ J) ∧ (q I ∉ I ∧ q I ∉ J)) →
    ∀ a d, heavy a → d ≠ a → F a = F d
  two : ∀ I J, Adjacent I J →
    (q I ∉ I ∧ q I ∉ J) → (q J ∉ I ∧ q J ∉ J) → q I ≠ q J →
    ∀ a d e, heavy a → d ≠ a → e ≠ a → d ≠ e → F d = F e

theorem tests_force_coherence {n b : Nat} {A B : Type} (q : Block n b → Fin n)
    (F : A → B) (heavy : A → Prop) (tests : LocalTests q F heavy)
    (a b' x : A) (ha : heavy a) (hb : heavy b')
    (hab : a ≠ b') (hax : a ≠ x) (hbx : b' ≠ x)
    (hnc : ∃ d e, F d ≠ F e) : StrongLocal q := by
  classical
  intro I J hj
  by_cases hi : q I ∈ I ∨ q I ∈ J
  · by_cases hk : q J ∈ I ∨ q J ∈ J
    · exact Or.inl ⟨hi,hk⟩
    · have hnot : q J ∉ I ∧ q J ∉ J := ⟨fun h => hk (Or.inl h), fun h => hk (Or.inr h)⟩
      have he := tests.one I J hj (Or.inl ⟨hi,hnot⟩)
      have heq : ∀ d, F a = F d := by
        intro d
        by_cases hd : d = a
        · simp [hd]
        · exact he a d ha hd
      obtain ⟨d,e,hde⟩ := hnc
      exact False.elim (hde ((heq d).symm.trans (heq e)))
  · have hin : q I ∉ I ∧ q I ∉ J := ⟨fun h => hi (Or.inl h),fun h => hi (Or.inr h)⟩
    by_cases hk : q J ∈ I ∨ q J ∈ J
    · have he := tests.one I J hj (Or.inr ⟨hk,hin⟩)
      have heq : ∀ d, F a = F d := by
        intro d
        by_cases hd : d = a
        · simp [hd]
        · exact he a d ha hd
      obtain ⟨d,e,hde⟩ := hnc
      exact False.elim (hde ((heq d).symm.trans (heq e)))
    · have hkn : q J ∉ I ∧ q J ∉ J := ⟨fun h => hk (Or.inl h),fun h => hk (Or.inr h)⟩
      refine Or.inr ⟨hin,hkn,?_⟩
      apply Classical.byContradiction
      intro hne
      have hd := complement_detect F a b' x hab hax hbx hnc
      rcases hd with ⟨d,e,hd,he,hde⟩ | ⟨d,e,hd,he,hde⟩
      · have hde' : d ≠ e := fun h => hde (congrArg F h)
        exact hde (tests.two I J hj hin hkn hne a d e ha hd he hde')
      · have hde' : d ≠ e := fun h => hde (congrArg F h)
        exact hde (tests.two I J hj hin hkn hne b' d e hb hd he hde')

-- Rank interval arithmetic used in the anchored global-order argument.
-- An element at physical rank p can have selected rank q among j chosen
-- coordinates iff there are enough points on both sides of p.
def Attainable (d p j q : Nat) : Prop :=
  1 ≤ q ∧ q ≤ j ∧ q ≤ p ∧ j-q ≤ d-p

theorem middle_attains_all (d p j : Nat) (h1 : j ≤ p) (h2 : j-1 ≤ d-p) :
    ∀ q, 1 ≤ q → q ≤ j → Attainable d p j q := by
  intro q hq hq'
  unfold Attainable
  omega

theorem early_attainable (d p j q : Nat) (hd : j ≤ d-p+1) (hq : 1 ≤ q)
    (hp : q ≤ p) (hj : q ≤ j) : Attainable d p j q := by
  unfold Attainable
  omega

theorem forced_end (d p l e : Nat) (hp : 1 ≤ p) (hp' : p ≤ d)
    (he : 1 ≤ e) (he' : e ≤ l) (hd : 2*l ≤ d)
    (hna : ¬ Attainable d p l e) : p < e ∨ d-p < l-e := by
  unfold Attainable at hna
  omega

theorem late_has_room (d p l e : Nat) (he : 1 ≤ e) (he' : e ≤ l)
    (hd : 2*l ≤ d) (hp : p ≤ d) (hlate : d-p < l-e) : l+1 ≤ p-1 := by
  omega

theorem essential_rank_separated (l h q : Nat) (hl : 2*h ≤ l) (hq : 2 ≤ q)
    (hq' : q ≤ h) : l+1-(l-h+q) < l-h+q := by
  omega

/-- Triangle parity is exactly a cut of a complete graph. Missing edges
    are encoded by true. The labels of the cut are fixed relative to base. -/
theorem triangle_cut {A : Type} [DecidableEq A] (E : A → A → Bool) (base : A)
    (hs : ∀ x y, E x y = E y x)
    (ht : ∀ x y z, x ≠ y → x ≠ z → y ≠ z →
      Bool.xor (Bool.xor (E x y) (E y z)) (E x z) = false) :
    ∃ L : A → Bool, L base = false ∧ ∀ x y, x ≠ y → E x y = Bool.xor (L x) (L y) := by
  let L : A → Bool := fun x => if x = base then false else E base x
  refine ⟨L, by simp [L], ?_⟩
  intro x y hxy
  by_cases hx : x = base
  · subst x
    have hy : y ≠ base := Ne.symm hxy
    simp [L, hy]
  · by_cases hy : y = base
    · subst y
      simpa [L, hx] using hs x base
    · have hh := ht base x y (Ne.symm hx) (Ne.symm hy) hxy
      simp only [L, hx, hy, ite_false]
      cases h1 : E base x <;> cases h2 : E x y <;> cases h3 : E base y <;>
        simp_all

theorem cut_triangle {A : Type} (L : A → Bool) (x y z : A) :
    Bool.xor (Bool.xor (Bool.xor (L x) (L y)) (Bool.xor (L y) (L z)))
      (Bool.xor (L x) (L z)) = false := by
  cases L x <;> cases L y <;> cases L z <;> decide

#print axioms adjacent_anchor
#print axioms complement_detect
#print axioms tests_force_coherence
#print axioms middle_attains_all
#print axioms early_attainable
#print axioms forced_end
#print axioms late_has_room
#print axioms essential_rank_separated
#print axioms triangle_cut
#print axioms cut_triangle
end FiberRigidity118
