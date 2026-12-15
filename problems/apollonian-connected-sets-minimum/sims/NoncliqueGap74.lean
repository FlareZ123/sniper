import Std

set_option warningAsError true

namespace NoncliqueGap74

/-- In a saturated parent-deleted prefix, any vertex with fewer than k
parents has every surviving earlier vertex as parent. A common-parent
witness forces the first alternative; an earlier surviving nonneighbor
rules it out. -/
theorem no_overlap_of_surviving_nonneighbor
    {k retained remaining : Nat}
    (hsat : retained = min k remaining)
    (hmissing : retained < remaining) : retained = k := by omega

theorem overlap_count_zero
    {k retained remaining overlap : Nat}
    (hcount : retained + overlap = k)
    (hsat : retained = min k remaining)
    (hmissing : retained < remaining) : overlap = 0 := by omega

/-- A k-window and k marks have equally many unmarked inside positions
and marked outside positions. Two outside marks guarantee two anchors. -/
theorem window_count {k insideMark insideFree outsideMark : Nat}
    (hwindow : insideMark + insideFree = k)
    (hmarks : insideMark + outsideMark = k)
    (htwo : 2 ≤ outsideMark) : insideFree = outsideMark ∧ 2 ≤ insideFree := by omega

/-- The gap separating the two sides of an empty window is > k. -/
theorem empty_window_separates {a b lo k : Nat}
    (ha : a < lo) (hb : lo+k ≤ b) : k < b-a := by omega

/-- Reflection in a contiguous interval, with the endpoints included. -/
def reflect (l r x : Nat) : Nat := l+r-x

theorem reflect_bounds {l r x : Nat} (hl : l ≤ x) (hr : x ≤ r) :
    l ≤ reflect l r x ∧ reflect l r x ≤ r := by
  unfold reflect
  omega

theorem reflect_involution {l r x : Nat} (hl : l ≤ x) (hr : x ≤ r) :
    reflect l r (reflect l r x) = x := by
  unfold reflect
  omega

theorem reflect_gap {l r x y : Nat}
    (_hl : l ≤ x) (hxy : x ≤ y) (hr : y ≤ r) :
    reflect l r x - reflect l r y = y-x := by
  unfold reflect
  omega

/-- Left suffix immediately before the window: a selected vertex within
k of a window anchor reflects to a selected vertex within k of the mark. -/
theorem reflect_left_attachment {a lo x anchor k : Nat}
    (_ha : a < x) (hx : x < lo) (hanchor : lo ≤ anchor)
    (hgap : anchor-x ≤ k) : reflect (a+1) (lo-1) x-a ≤ k := by
  unfold reflect
  omega

/-- Right prefix immediately after the window, mirrored toward its mark. -/
theorem reflect_right_attachment {hi b x anchor k : Nat}
    (hx : hi < x) (hb : x < b) (hanchor : anchor ≤ hi)
    (hgap : x-anchor ≤ k) : b-reflect (hi+1) (b-1) x ≤ k := by
  unfold reflect
  omega

theorem earlier_left_attaches {x a y k : Nat}
    (hxa : x < a) (hay : a < y) (hgap : y-x ≤ k) : a-x ≤ k := by omega

theorem later_right_attaches {x b y k : Nat}
    (hxb : x < b) (hby : b < y) (hgap : y-x ≤ k) : y-b ≤ k := by omega

/-- Graph reachability inside the selected set, without any cardinality bound. -/
inductive Reach (E : Nat → Nat → Prop) (S : Nat → Prop) : Nat → Nat → Prop where
  | refl {u} : S u → Reach E S u u
  | step {u w x} : Reach E S u w → S x → E w x → Reach E S u x

def Expand (T : Nat → Prop) (b v x : Nat) : Prop := T x ∨ x=b ∨ x=v

def NearW (E : Nat → Nat → Prop) (a b v i : Nat) : Prop :=
  E a i ∨ E b i ∨ E v i

/-- A selected set is good for an ordered parent relation when every
vertex other than its minimum has an earlier selected parent. -/
def Good (P : Nat → Nat → Prop) (T : Nat → Prop) (m : Nat) : Prop :=
  T m ∧ (∀ i, T i → m ≤ i) ∧
  (∀ i, T i → i ≠ m → ∃ j, T j ∧ j < i ∧ P i j)

/-- The graph-semantic expansion: only late vertices adjacent to the
wedge are permitted to have artificial parents. The earlier selected
prefix is connected using real parents; adjoining the wedge and then
traversing the remaining selected vertices gives actual connectivity.
This lemma does not assume any finite search or any graph theorem. -/
theorem expand_good_connected
    (E P : Nat → Nat → Prop) (T : Nat → Prop) (a b v m : Nat)
    (hab : a < b) (_hbv : b < v) (ha : T a) (hnoB : ¬ T b)
    (hgood : Good P T m)
    (hav : E a v) (hvb : E v b)
    (hprefix : ∀ i j, i < b → P i j → E j i)
    (hlate : ∀ i j, b < i → ¬ NearW E a b v i → P i j → E j i) :
    ∀ x, Expand T b v x → Reach E (Expand T b v) m x := by
  obtain ⟨hm, hmin, hparents⟩ := hgood
  have hm_lt : m < b := Nat.lt_of_le_of_lt (hmin a ha) hab
  have pref : ∀ i, i < b → T i → Reach E (Expand T b v) m i := by
    intro i
    induction i using Nat.strongRecOn with
    | ind i ih =>
      intro hib hi
      by_cases heq : i = m
      · subst i
        exact Reach.refl (Or.inl hm)
      · obtain ⟨j, hj, hji, hp⟩ := hparents i hi heq
        exact Reach.step (ih j hji (Nat.lt_trans hji hib) hj) (Or.inl hi) (hprefix i j hib hp)
  have ra := pref a hab ha
  have rv : Reach E (Expand T b v) m v := Reach.step ra (Or.inr (Or.inr rfl)) hav
  have rb : Reach E (Expand T b v) m b := Reach.step rv (Or.inr (Or.inl rfl)) hvb
  have allT : ∀ i, T i → Reach E (Expand T b v) m i := by
    intro i
    induction i using Nat.strongRecOn with
    | ind i ih =>
      intro hi
      by_cases hib : i < b
      · exact pref i hib hi
      · have hbi : b < i := by
          by_cases hbi : b < i
          · exact hbi
          · have he : i=b := by omega
            exact False.elim (hnoB (he ▸ hi))
        by_cases hn : NearW E a b v i
        · rcases hn with h | h | h
          · exact Reach.step ra (Or.inl hi) h
          · exact Reach.step rb (Or.inl hi) h
          · exact Reach.step rv (Or.inl hi) h
        · have hne : i ≠ m := by omega
          obtain ⟨j, hj, hji, hp⟩ := hparents i hi hne
          exact Reach.step (ih j hji hj) (Or.inl hi) (hlate i j hbi hn hp)
  intro x hx
  rcases hx with h | h | h
  · exact allT x h
  · subst x
    exact rb
  · subst x
    exact rv

def Source (P : Nat → Nat → Prop) (S : Nat → Prop) (x : Nat) : Prop :=
  S x ∧ ∀ y, S y → y < x → ¬ P x y

/-- The expansion still contains two distinct sources in the actual order:
the minimum and b. Every earlier selected actual parent of b is excluded. -/
theorem expand_two_sources
    (P : Nat → Nat → Prop) (T : Nat → Prop) (a b v m : Nat)
    (hab : a < b) (hbv : b < v) (ha : T a) (hm : T m)
    (hmin : ∀ i, T i → m ≤ i)
    (havoid : ∀ i, T i → i < b → ¬ P b i) :
    m ≠ b ∧ Source P (Expand T b v) m ∧ Source P (Expand T b v) b := by
  have hmb : m < b := Nat.lt_of_le_of_lt (hmin a ha) hab
  refine ⟨by omega, ⟨Or.inl hm, ?_⟩, ⟨Or.inr (Or.inl rfl), ?_⟩⟩
  · intro y hy hym
    rcases hy with h | h | h
    · have hmy := hmin y h
      omega
    · omega
    · omega
  · intro y hy hyb
    rcases hy with h | h | h
    · exact havoid y h hyb
    · omega
    · omega

/-- The actual component count is no larger than the source count;
if at least two sources merge, the difference is at least one. -/
theorem forced_merge_surplus {sources components : Nat}
    (h : components + 1 ≤ sources) : 1 ≤ sources-components := by omega

theorem rooted_degree_shift {n k j : Nat}
    (h : k+3 ≤ n) (hj : 3 ≤ j) (hjn : j ≤ n-k) :
    j-3 ≤ n-k-3 ∧ (j-2)-1 = j-3 ∧ (n-k-2)-1 = n-k-3 := by omega

#print axioms no_overlap_of_surviving_nonneighbor
#print axioms overlap_count_zero
#print axioms window_count
#print axioms empty_window_separates
#print axioms reflect_bounds
#print axioms reflect_involution
#print axioms reflect_gap
#print axioms reflect_left_attachment
#print axioms reflect_right_attachment
#print axioms earlier_left_attaches
#print axioms later_right_attaches
#print axioms expand_good_connected
#print axioms expand_two_sources
#print axioms forced_merge_surplus
#print axioms rooted_degree_shift

end NoncliqueGap74
