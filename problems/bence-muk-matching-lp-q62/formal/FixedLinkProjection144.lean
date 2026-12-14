import Std

namespace FixedLinkProjection144

/-- Prefix-count order on finite subsets of a linearly ordered ground set.
For equal-cardinality increasing enumerations this is the usual
componentwise (shift) order. -/
def prefixCount (xs : List Nat) (t : Nat) : Nat :=
  (xs.filter (fun x => x <= t)).length

def PrefixDom (xs ys : List Nat) : Prop :=
  ∀ t, prefixCount ys t <= prefixCount xs t

theorem prefixDom_cons {xs ys : List Nat} {a c : Nat}
    (h : PrefixDom xs ys) (hac : a <= c) :
    PrefixDom (a :: xs) (c :: ys) := by
  intro t
  have ht := h t
  unfold prefixCount at ht
  simp only [prefixCount, List.filter_cons]
  by_cases ha : a <= t
  · by_cases hc : c <= t
    · simp [ha, hc]
      omega
    · simp [ha, hc]
      omega
  · by_cases hc : c <= t
    · have : False := by omega
      contradiction
    · simpa [ha, hc] using ht

/-- Directed disjointness of list representations of finite sets. -/
def DisjointLists (xs ys : List Nat) : Prop :=
  ∀ x, x ∈ xs → x ∉ ys

theorem disjoint_cons_fresh {xs ys : List Nat} {a b : Nat}
    (hxy : DisjointLists xs ys)
    (ha : a ∉ ys) (hb : b ∉ xs) (hab : a ≠ b) :
    DisjointLists (a :: xs) (b :: ys) := by
  intro x hx
  rcases List.mem_cons.mp hx with hxa | hxs
  · subst x
    intro hmem
    rcases List.mem_cons.mp hmem with hba | hys
    · exact hab hba
    · exact ha hys
  · intro hmem
    rcases List.mem_cons.mp hmem with hbx | hys
    · have hbin : b ∈ xs := by simpa [hbx] using hxs
      exact hb hbin
    · exact hxy x hxs hys

theorem disjoint_triple_cons_fresh
    (A B C : List Nat) (a b c : Nat)
    (hAB : DisjointLists A B) (hAC : DisjointLists A C)
    (hBC : DisjointLists B C)
    (haB : a ∉ B) (haC : a ∉ C)
    (hbA : b ∉ A) (hbC : b ∉ C)
    (hcA : c ∉ A) (hcB : c ∉ B)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    DisjointLists (a :: A) (b :: B) ∧
    DisjointLists (a :: A) (c :: C) ∧
    DisjointLists (b :: B) (c :: C) := by
  exact ⟨disjoint_cons_fresh hAB haB hbA hab,
    disjoint_cons_fresh hAC haC hcA hac,
    disjoint_cons_fresh hBC hbC hcB hbc⟩

theorem nodup_cons_fresh {xs : List Nat} {a : Nat}
    (hnd : xs.Nodup) (ha : a ∉ xs) : (a :: xs).Nodup := by
  exact List.nodup_cons.mpr ⟨ha, hnd⟩

/-- Prefix excess correction caused by deleting a<b<c and adjoining the
largest deleted point c. -/
def deletedCorrection (a b c t : Nat) : Int :=
  (if a <= t then 1 else 0) + (if b <= t then 1 else 0) +
    (if c <= t then 1 else 0) - (if c <= t then 3 else 0)

theorem deletedCorrection_nonneg {a b c t : Nat}
    (hab : a < b) (hbc : b < c) :
    0 <= deletedCorrection a b c t := by
  unfold deletedCorrection
  by_cases hc : c <= t
  · have ha : a <= t := by omega
    have hb : b <= t := by omega
    simp [ha, hb, hc]
  · simp [hc] <;> omega

/-- Lift three disjoint lower-rank predecessor sets by a,b,c. -/
theorem triple_witness_transport
    (A B C E F : List Nat) (a b c : Nat)
    (hAE : PrefixDom A E) (hBE : PrefixDom B E)
    (hCF : PrefixDom C F)
    (hAB : DisjointLists A B) (hAC : DisjointLists A C)
    (hBC : DisjointLists B C)
    (haB : a ∉ B) (haC : a ∉ C)
    (hbA : b ∉ A) (hbC : b ∉ C)
    (hcA : c ∉ A) (hcB : c ∉ B)
    (hab : a < b) (hbc : b < c) :
    PrefixDom (a :: A) (c :: E) ∧
    PrefixDom (b :: B) (c :: E) ∧
    PrefixDom (c :: C) (c :: F) ∧
    DisjointLists (a :: A) (b :: B) ∧
    DisjointLists (a :: A) (c :: C) ∧
    DisjointLists (b :: B) (c :: C) := by
  have hdis := disjoint_triple_cons_fresh A B C a b c
    hAB hAC hBC haB haC hbA hbC hcA hcB
    (by omega) (by omega) (by omega)
  exact ⟨prefixDom_cons hAE (by omega),
    prefixDom_cons hBE (by omega),
    prefixDom_cons hCF (by omega),
    hdis.1, hdis.2.1, hdis.2.2⟩

/-- Exact P-row transport. The source P constraint has two disjoint
predecessors A,B of E, and both A and B must also be disjoint from the
actual endpoint F. There is no third predecessor of F. -/
theorem pair_witness_transport
    (A B E F : List Nat) (a b c : Nat)
    (hAE : PrefixDom A E) (hBE : PrefixDom B E)
    (hAB : DisjointLists A B) (hAF : DisjointLists A F)
    (hBF : DisjointLists B F)
    (haB : a ∉ B) (haF : a ∉ F)
    (hbA : b ∉ A) (hbF : b ∉ F)
    (hcA : c ∉ A) (hcB : c ∉ B)
    (hab : a < b) (hbc : b < c) :
    PrefixDom (a :: A) (c :: E) ∧
    PrefixDom (b :: B) (c :: E) ∧
    DisjointLists (a :: A) (b :: B) ∧
    DisjointLists (a :: A) (c :: F) ∧
    DisjointLists (b :: B) (c :: F) := by
  exact ⟨prefixDom_cons hAE (by omega),
    prefixDom_cons hBE (by omega),
    disjoint_cons_fresh hAB haB hbA (by omega),
    disjoint_cons_fresh hAF haF hcA (by omega),
    disjoint_cons_fresh hBF hbF hcB (by omega)⟩

/-- LP constraint templates in the prefix-count encoding. Lists are required
to be nodup, so they represent finite subsets. -/
def BoxValid (x : List Nat → Int) : Prop :=
  ∀ E, 0 <= x E ∧ x E <= 1

def ShiftValid (x : List Nat → Int) : Prop :=
  ∀ E F, PrefixDom E F → x F <= x E

def MatchingValid (x : List Nat → Int) : Prop :=
  ∀ E F G, E.Nodup → F.Nodup → G.Nodup →
    DisjointLists E F → DisjointLists E G → DisjointLists F G →
    x E + x F + x G <= 2

def PairValid (x : List Nat → Int) : Prop :=
  ∀ E F A B, E.Nodup → F.Nodup → A.Nodup → B.Nodup →
    DisjointLists A B → DisjointLists A F → DisjointLists B F →
    PrefixDom A E → PrefixDom B E →
    x E + x F <= 1

def ThresholdValid (x : List Nat → Int) : Prop :=
  ∀ E A B C, E.Nodup → A.Nodup → B.Nodup → C.Nodup →
    DisjointLists A B → DisjointLists A C → DisjointLists B C →
    PrefixDom A E → PrefixDom B E → PrefixDom C E →
    x E = 0

def link (x : List Nat → Int) (c : Nat) (E : List Nat) : Int := x (c :: E)

theorem fixed_link_preserves_box
    (x : List Nat → Int) (c : Nat) (hbox : BoxValid x)
    (E : List Nat) :
    0 <= link x c E ∧ link x c E <= 1 := by
  exact hbox (c :: E)

theorem fixed_link_preserves_shift
    (x : List Nat → Int) (c : Nat) (hshift : ShiftValid x)
    (E F : List Nat) (hEF : PrefixDom E F) :
    link x c F <= link x c E := by
  exact hshift (c :: E) (c :: F) (prefixDom_cons hEF (Nat.le_refl c))

theorem fixed_link_preserves_matching
    (x : List Nat → Int) (a b c : Nat)
    (hab : a < b) (hbc : b < c)
    (hshift : ShiftValid x) (hmatch : MatchingValid x)
    (E F G : List Nat)
    (hndE : E.Nodup) (hndF : F.Nodup) (hndG : G.Nodup)
    (hEF : DisjointLists E F) (hEG : DisjointLists E G)
    (hFG : DisjointLists F G)
    (haE : a ∉ E) (haF : a ∉ F) (haG : a ∉ G)
    (hbE : b ∉ E) (hbF : b ∉ F) (hbG : b ∉ G)
    (hcE : c ∉ E) (hcF : c ∉ F) (hcG : c ∉ G) :
    link x c E + link x c F + link x c G <= 2 := by
  have hdis := disjoint_triple_cons_fresh E F G a b c
    hEF hEG hFG haF haG hbE hbG hcE hcF
    (by omega) (by omega) (by omega)
  have hm := hmatch (a :: E) (b :: F) (c :: G)
    (nodup_cons_fresh hndE haE) (nodup_cons_fresh hndF hbF)
    (nodup_cons_fresh hndG hcG) hdis.1 hdis.2.1 hdis.2.2
  have hEself : PrefixDom E E := by intro t; exact Nat.le_refl _
  have hFself : PrefixDom F F := by intro t; exact Nat.le_refl _
  have hsE := hshift (a :: E) (c :: E) (prefixDom_cons hEself (by omega))
  have hsF := hshift (b :: F) (c :: F) (prefixDom_cons hFself (by omega))
  dsimp [link]
  omega

theorem fixed_link_preserves_pair
    (x : List Nat → Int) (a b c : Nat)
    (hab : a < b) (hbc : b < c)
    (hpair : PairValid x)
    (A B E F : List Nat)
    (hndA : A.Nodup) (hndB : B.Nodup)
    (hndE : E.Nodup) (hndF : F.Nodup)
    (hAB : DisjointLists A B) (hAF : DisjointLists A F)
    (hBF : DisjointLists B F)
    (hAE : PrefixDom A E) (hBE : PrefixDom B E)
    (haA : a ∉ A) (haB : a ∉ B) (haF : a ∉ F)
    (hbA : b ∉ A) (hbB : b ∉ B) (hbF : b ∉ F)
    (hcA : c ∉ A) (hcB : c ∉ B) (hcF : c ∉ F)
    (hcE : c ∉ E) :
    link x c E + link x c F <= 1 := by
  have hw := pair_witness_transport A B E F a b c
    hAE hBE hAB hAF hBF haB haF hbA hbF hcA hcB hab hbc
  rcases hw with ⟨hA, hB, hAB', hAF', hBF'⟩
  have hp := hpair (c :: E) (c :: F) (a :: A) (b :: B)
    (nodup_cons_fresh hndE hcE) (nodup_cons_fresh hndF hcF)
    (nodup_cons_fresh hndA haA) (nodup_cons_fresh hndB hbB)
    hAB' hAF' hBF' hA hB
  dsimp [link]
  exact hp

theorem fixed_link_preserves_threshold
    (x : List Nat → Int) (a b c : Nat)
    (hab : a < b) (hbc : b < c)
    (hthreshold : ThresholdValid x)
    (A B C E : List Nat)
    (hndA : A.Nodup) (hndB : B.Nodup) (hndC : C.Nodup)
    (hndE : E.Nodup)
    (hAB : DisjointLists A B) (hAC : DisjointLists A C)
    (hBC : DisjointLists B C)
    (hAE : PrefixDom A E) (hBE : PrefixDom B E)
    (hCE : PrefixDom C E)
    (haA : a ∉ A) (haB : a ∉ B) (haC : a ∉ C)
    (hbA : b ∉ A) (hbB : b ∉ B) (hbC : b ∉ C)
    (hcA : c ∉ A) (hcB : c ∉ B) (hcC : c ∉ C) (hcE : c ∉ E) :
    link x c E = 0 := by
  have hw := triple_witness_transport A B C E E a b c
    hAE hBE hCE hAB hAC hBC haB haC hbA hbC hcA hcB hab hbc
  rcases hw with ⟨hA, hB, hC, hAB', hAC', hBC'⟩
  have ht := hthreshold (c :: E) (a :: A) (b :: B) (c :: C)
    (nodup_cons_fresh hndE hcE)
    (nodup_cons_fresh hndA haA) (nodup_cons_fresh hndB hbB)
    (nodup_cons_fresh hndC hcC) hAB' hAC' hBC' hA hB hC
  dsimp [link]
  exact ht

#print axioms fixed_link_preserves_box
#print axioms fixed_link_preserves_shift
#print axioms fixed_link_preserves_matching
#print axioms fixed_link_preserves_pair
#print axioms fixed_link_preserves_threshold
#print axioms pair_witness_transport
#print axioms triple_witness_transport
end FixedLinkProjection144
