import Std
namespace CupTarget32

/-- A binary merge tree for the actual cup-stacking rule: A is gathered at
    u and B at v, then the whole first pile moves exactly |A| to v. A final
    Nodup support ensures the subtrees never share an original vertex. -/
inductive Gather {V : Type} (D : V → V → Nat) : List V → V → Prop where
  | single (v : V) : Gather D [v] v
  | merge {A B : List V} {u v : V} (ha : Gather D A u) (hb : Gather D B v)
      (hjump : D u v = A.length) : Gather D (A++B) v

def Stackable {V : Type} (D : V → V → Nat) (vertices : List V) (t : V) : Prop :=
  ∃ A, A.Perm vertices ∧ Gather D A t

theorem root_mem {V : Type} {D : V → V → Nat} {A : List V} {t : V} (h : Gather D A t) : t ∈ A := by
  induction h with
  | single => simp
  | merge ha hb hjump ia ib => exact List.mem_append.mpr (Or.inr ib)

theorem gather_nonempty {V : Type} {D : V → V → Nat} {A : List V} {t : V} (h : Gather D A t) : 0 < A.length := by
  have hm := root_mem h
  cases A <;> simp_all

theorem roots_ne {V : Type} {D : V → V → Nat} {A B : List V} {u v : V}
    (ha : Gather D A u) (hb : Gather D B v) (hd : (A++B).Nodup) : u ≠ v :=
  (List.nodup_append.mp hd).2.2 u (root_mem ha) v (root_mem hb)

abbrev Padded (V : Type) := Sum V Nat

/-- Exact graph-distance matrix when fresh pendant leaves are added only at r.
    The domain has indefinitely many leaf names; the vertex list selects M. -/
def padDist {V : Type} (D : V → V → Nat) (r : V) : Padded V → Padded V → Nat
  | .inl u,.inl v => D u v
  | .inl u,.inr _ => D u r + 1
  | .inr _,.inl v => 1 + D r v
  | .inr i,.inr j => if i=j then 0 else 2

def oldOpt {V : Type} : Padded V → Option V
  | .inl u => some u
  | .inr _ => none

def leafOpt {V : Type} : Padded V → Option Nat
  | .inl _ => none
  | .inr i => some i

def oldLabels {V : Type} (A : List (Padded V)) := A.filterMap oldOpt
def leafLabels {V : Type} (A : List (Padded V)) := A.filterMap leafOpt
def oldCount {V : Type} (A : List (Padded V)) := (oldLabels A).length
def leafCount {V : Type} (A : List (Padded V)) := (leafLabels A).length

theorem oldLabels_append {V : Type} (A B : List (Padded V)) : oldLabels (A++B) = oldLabels A ++ oldLabels B := by
  simp [oldLabels,List.filterMap_append]
theorem oldCount_append {V : Type} (A B : List (Padded V)) : oldCount (A++B) = oldCount A + oldCount B := by
  simp [oldCount,oldLabels_append]
theorem leafCount_append {V : Type} (A B : List (Padded V)) : leafCount (A++B) = leafCount A + leafCount B := by
  simp [leafCount,leafLabels,List.filterMap_append]
theorem count_total {V : Type} (A : List (Padded V)) : oldCount A + leafCount A = A.length := by
  induction A with
  | nil => rfl
  | cons a A ih => cases a <;> simp [oldCount,leafCount,oldLabels,leafLabels,oldOpt,leafOpt,List.filterMap_cons] at ih ⊢ <;> omega

theorem old_mem {V : Type} {A : List (Padded V)} {u : V} (hu : Sum.inl u ∈ A) : u ∈ oldLabels A := by
  apply List.mem_filterMap.mpr
  exact ⟨Sum.inl u,hu,rfl⟩

theorem old_count_pos {V : Type} {A : List (Padded V)} {u : V} (hu : Sum.inl u ∈ A) : 0 < oldCount A := by
  have hm := old_mem hu
  unfold oldCount
  cases h : oldLabels A <;> simp_all

theorem no_old_root {V : Type} {A : List (Padded V)} {t : Padded V} (ht : t ∈ A) (hzero : oldCount A=0) :
    ∃ i, t=Sum.inr i := by
  cases t with
  | inl v => have h := old_count_pos ht; omega
  | inr i => exact ⟨i,rfl⟩

/-- A pile made solely of fresh leaves has never made an internal merge:
    distinct fresh leaves are at distance two, not one. -/
theorem all_leaf_gather_singleton {V : Type} {D : V → V → Nat} {r : V}
    {A : List (Padded V)} {t : Padded V} (h : Gather (padDist D r) A t)
    (hd : A.Nodup) (hz : oldCount A=0) : A.length=1 := by
  induction h with
  | single => rfl
  | @merge A B u v ha hb hjump ia ib =>
    have hnd := List.nodup_append.mp hd
    have hsum := oldCount_append A B
    have hza : oldCount A=0 := by omega
    have hzb : oldCount B=0 := by omega
    have hla := ia hnd.1 hza
    obtain ⟨i,hi⟩ := no_old_root (root_mem ha) hza
    obtain ⟨j,hj⟩ := no_old_root (root_mem hb) hzb
    have hne := roots_ne ha hb hd
    rw [hi,hj] at hne hjump
    have hn : i≠j := by intro e; exact hne (congrArg Sum.inr e)
    simp [padDist,hn,hla] at hjump

/-- No target other than the attachment vertex can absorb more than
    B*number-of-old-labels + 1 leaves, if every distance is at most B.
    This induction examines all possible final root groups. -/
theorem leaf_bound {V : Type} {D : V → V → Nat} {r : V} {Bmax : Nat}
    (hmax : ∀ u v, padDist D r u v ≤ Bmax)
    (hpos : ∀ v, v≠r → 0 < D r v)
    {A : List (Padded V)} {t : Padded V} (h : Gather (padDist D r) A t)
    (hd : A.Nodup) (ht : t≠Sum.inl r) : leafCount A ≤ Bmax*oldCount A+1 := by
  induction h with
  | single v => cases v
                · change 0 ≤ Bmax*1+1; omega
                · change 1 ≤ Bmax*0+1; omega
  | @merge A B u v ha hb hjump ia ib =>
    have hnd := List.nodup_append.mp hd
    have hbound := ib hnd.2.1 ht
    have hnonzero : 0 < oldCount A := by
      by_cases hz : oldCount A=0
      · exfalso
        have he := all_leaf_gather_singleton ha hnd.1 (by omega)
        obtain ⟨i,hi⟩ := no_old_root (root_mem ha) (by omega)
        have hn := roots_ne ha hb hd
        cases v with
        | inl w =>
          have hwr : w≠r := by intro e; exact ht (congrArg Sum.inl e)
          have hp := hpos w hwr
          rw [hi,he] at hjump
          change 1+D r w=1 at hjump
          omega
        | inr j =>
          have hne : i≠j := by
            intro e
            apply hn
            rw [hi,e]
          rw [hi,he] at hjump
          simp [padDist,hne] at hjump
      · omega
    have hsize := hmax u v
    rw [hjump] at hsize
    have hleaves : leafCount A ≤ Bmax := by have hs := count_total A; omega
    have hm := Nat.mul_le_mul_left Bmax (show 1 ≤ oldCount A by omega)
    rw [Nat.mul_one] at hm
    rw [leafCount_append,oldCount_append,Nat.mul_add]
    omega

#print axioms all_leaf_gather_singleton
#print axioms leaf_bound

/-- A pile of at most two labels rooted at a fresh leaf, without r in
    its support, must be a singleton. -/
theorem small_leaf_root {V : Type} {D : V → V → Nat} {r : V}
    (hpos : ∀ v, v ≠ r → 0 < D v r)
    {A : List (Padded V)} {t : Padded V} (h : Gather (padDist D r) A t)
    (hd : A.Nodup) (hsize : A.length ≤ 2) (hr : Sum.inl r ∉ A)
    (ht : ∃ i, t = Sum.inr i) : A.length=1 := by
  cases h with
  | single => rfl
  | @merge A B u v ha hb hjump =>
    have hp := gather_nonempty ha
    have hq := gather_nonempty hb
    simp only [List.length_append] at hsize
    have hla : A.length=1 := by omega
    obtain ⟨i,hi⟩ := ht
    have hn := roots_ne ha hb hd
    cases u with
    | inl w =>
      have hwr : w ≠ r := by
        intro e
        apply hr
        exact List.mem_append.mpr (Or.inl (e ▸ root_mem ha))
      have hpr := hpos w hwr
      rw [hi,hla] at hjump
      change D w r+1=1 at hjump
      omega
    | inr j =>
      have hne : j ≠ i := by
        intro e
        apply hn
        rw [hi,e]
      rw [hi,hla] at hjump
      simp [padDist,hne] at hjump

/-- A group of size at most three rooted at an old vertex, excluding r,
    has no added leaves. -/
theorem small_old_gather {V : Type} {D : V → V → Nat} {r : V}
    (hposL : ∀ v, v ≠ r → 0 < D v r)
    (hposR : ∀ v, v ≠ r → 0 < D r v)
    {A : List (Padded V)} {t : Padded V} (h : Gather (padDist D r) A t)
    (hd : A.Nodup) (hsize : A.length ≤ 3) (hr : Sum.inl r ∉ A)
    (ht : ∃ u, t=Sum.inl u) : leafCount A=0 := by
  induction h with
  | single v =>
    obtain ⟨u,hu⟩ := ht
    subst v
    rfl
  | @merge A B u v ha hb hjump ia ib =>
    have hnd := List.nodup_append.mp hd
    have hpa := gather_nonempty ha
    have hpb := gather_nonempty hb
    simp only [List.length_append] at hsize
    have hra : Sum.inl r ∉ A := by intro hm; exact hr (List.mem_append.mpr (Or.inl hm))
    have hrb : Sum.inl r ∉ B := by intro hm; exact hr (List.mem_append.mpr (Or.inr hm))
    have hzB := ib hnd.2.1 (by omega) hrb ht
    rw [leafCount_append,hzB,Nat.add_zero]
    cases u with
    | inl w => exact ia hnd.1 (by omega) hra ⟨w,rfl⟩
    | inr i =>
      have hla := small_leaf_root hposL ha hnd.1 (by omega) hra ⟨i,rfl⟩
      obtain ⟨w,hw⟩ := ht
      have hwr : w ≠ r := by
        intro e; apply hrb; rw [← e,← hw]; exact root_mem hb
      have hp := hposR w hwr
      rw [hw,hla] at hjump
      change 1+D r w=1 at hjump
      omega

/-- Erase the tags from a pile having no fresh leaves. -/
theorem erase_all_old {V : Type} {D : V → V → Nat} {r : V}
    {A : List (Padded V)} {t : Padded V} (h : Gather (padDist D r) A t)
    (hz : leafCount A=0) : ∃ u, t=Sum.inl u ∧ Gather D (oldLabels A) u := by
  induction h with
  | single v =>
    cases v with
    | inl u => exact ⟨u,rfl,Gather.single u⟩
    | inr i => change 1=0 at hz; omega
  | @merge A B u v ha hb hjump ia ib =>
    rw [leafCount_append] at hz
    obtain ⟨u',hu',hgA⟩ := ia (by omega)
    obtain ⟨v',hv',hgB⟩ := ib (by omega)
    have hlen := count_total A
    have hlen' : (oldLabels A).length=A.length := by
      change oldCount A=A.length
      omega
    rw [hu',hv'] at hjump
    change D u' v'=A.length at hjump
    refine ⟨v',hv',?_⟩
    rw [oldLabels_append]
    exact Gather.merge hgA hgB (hjump.trans hlen'.symm)

/-- Fresh leaves cannot help a target of eccentricity at most three. -/
theorem erase_at_r {V : Type} {D : V → V → Nat} {r : V}
    (hdiag : D r r=0) (hecc : ∀ u, D u r≤3)
    (hposL : ∀ v, v ≠ r → 0 < D v r)
    (hposR : ∀ v, v ≠ r → 0 < D r v)
    {A : List (Padded V)} {t : Padded V} (h : Gather (padDist D r) A t)
    (hd : A.Nodup) (ht : t=Sum.inl r) : Gather D (oldLabels A) r := by
  induction h with
  | single v => subst v; exact Gather.single r
  | @merge A B u v ha hb hjump ia ib =>
    have hnd := List.nodup_append.mp hd
    have hgB := ib hnd.2.1 ht
    have hrA : Sum.inl r ∉ A := by
      intro hm
      have hv := root_mem hb
      rw [ht] at hv
      exact (hnd.2.2 _ hm _ hv) rfl
    rw [oldLabels_append]
    cases u with
    | inl w =>
      rw [ht] at hjump
      change D w r=A.length at hjump
      have hs := hecc w
      have hz := small_old_gather hposL hposR ha hnd.1 (by omega) hrA ⟨w,rfl⟩
      obtain ⟨w',hw',hgA⟩ := erase_all_old ha hz
      have he : w=w' := Sum.inl.inj hw'
      subst w'
      have hlen := count_total A
      have hlen' : (oldLabels A).length=A.length := by
        change oldCount A=A.length
        omega
      exact Gather.merge hgA hgB (hjump.trans hlen'.symm)
    | inr i =>
      rw [ht] at hjump
      change 1+D r r=A.length at hjump
      rw [hdiag] at hjump
      have hlen : A.length=1 := by omega
      have hmem := root_mem ha
      cases A with
      | nil => simp at hmem
      | cons a as =>
        have hnil : as=[] := by simpa using hlen
        subst as
        have he : a=Sum.inr i := by simpa [eq_comm] using hmem
        subst a
        change Gather D (oldLabels B) r
        exact hgB

#print axioms small_leaf_root
#print axioms small_old_gather
#print axioms erase_all_old
#print axioms erase_at_r

def paddedList {V : Type} (vertices : List V) (M : Nat) : List (Padded V) :=
  (List.range M).map Sum.inr ++ vertices.map Sum.inl

theorem oldLabels_old {V : Type} (A : List V) : oldLabels (A.map Sum.inl) = A := by
  induction A with
  | nil => rfl
  | cons a A ih => simp [oldLabels,List.filterMap_cons,oldOpt] at ih ⊢ <;> assumption

theorem oldLabels_fresh {V : Type} (I : List Nat) : oldLabels (I.map (Sum.inr : Nat → Padded V)) = [] := by
  induction I with
  | nil => rfl
  | cons i I ih => simp [oldLabels,List.filterMap_cons,oldOpt] at ih ⊢ <;> assumption

theorem leafLabels_old {V : Type} (A : List V) : leafLabels (A.map Sum.inl) = [] := by
  induction A with
  | nil => rfl
  | cons a A ih => simp [leafLabels,List.filterMap_cons,leafOpt] at ih ⊢ <;> assumption

theorem leafLabels_fresh {V : Type} (I : List Nat) : leafLabels (I.map (Sum.inr : Nat → Padded V)) = I := by
  induction I with
  | nil => rfl
  | cons i I ih => simp [leafLabels,List.filterMap_cons,leafOpt] at ih ⊢ <;> assumption

theorem oldLabels_padded {V : Type} (A : List V) (M : Nat) : oldLabels (paddedList A M) = A := by
  simp [paddedList,oldLabels_append,oldLabels_old,oldLabels_fresh]

theorem leafLabels_padded {V : Type} (A : List V) (M : Nat) : leafLabels (paddedList A M) = List.range M := by
  unfold paddedList leafLabels
  rw [List.filterMap_append]
  change leafLabels ((List.range M).map Sum.inr) ++ leafLabels (A.map Sum.inl) = List.range M
  simp [leafLabels_fresh,leafLabels_old]

theorem nodup_map_inj {U V : Type} (f : U → V) (hinj : ∀ a b, f a=f b → a=b)
    (A : List U) (hd : A.Nodup) : (A.map f).Nodup := by
  induction A with
  | nil => simp
  | cons a A ih =>
    have hp := List.nodup_cons.mp hd
    apply List.nodup_cons.mpr
    refine ⟨?_,ih hp.2⟩
    intro hm
    obtain ⟨a',hm',he⟩ := List.mem_map.mp hm
    have he' := hinj a' a he
    exact hp.1 (he' ▸ hm')

theorem padded_nodup {V : Type} (A : List V) (M : Nat) (hd : A.Nodup) : (paddedList A M).Nodup := by
  apply List.nodup_append.mpr
  refine ⟨nodup_map_inj Sum.inr (fun _ _ h => Sum.inr.inj h) _ List.nodup_range,
    nodup_map_inj Sum.inl (fun _ _ h => Sum.inl.inj h) _ hd,?_⟩
  intro a ha b hb he
  obtain ⟨i,hi,hia⟩ := List.mem_map.mp ha
  obtain ⟨u,hu,hub⟩ := List.mem_map.mp hb
  rw [← hia,← hub] at he
  contradiction

theorem lift_gather {V : Type} {D : V → V → Nat} (r : V) {A : List V} {t : V}
    (h : Gather D A t) : Gather (padDist D r) (A.map Sum.inl) (Sum.inl t) := by
  induction h with
  | single v => exact Gather.single _
  | @merge A B u v ha hb hjump ia ib =>
    rw [List.map_append]
    apply Gather.merge ia ib
    simpa [padDist] using hjump

theorem attach_leaves {V : Type} {D : V → V → Nat} {r : V}
    (hdiag : D r r=0) {A : List (Padded V)} (h : Gather (padDist D r) A (Sum.inl r))
    (I : List Nat) : Gather (padDist D r) (I.map Sum.inr ++ A) (Sum.inl r) := by
  induction I with
  | nil => exact h
  | cons i I ih =>
    change Gather (padDist D r) ([Sum.inr i] ++ (I.map Sum.inr ++ A)) (Sum.inl r)
    apply Gather.merge (Gather.single (Sum.inr i)) ih
    simp [padDist,hdiag]

theorem padded_dist_bound {V : Type} {D : V → V → Nat} {r : V} {B : Nat}
    (hB : 4 ≤ B) (hD : ∀ u v, D u v≤B) (heccL : ∀ u, D u r≤3) (heccR : ∀ v, D r v≤3) :
    ∀ u v, padDist D r u v≤B := by
  intro u v
  cases u with
  | inl a => cases v with
    | inl b => exact hD a b
    | inr i => have hh := heccL a; change D a r+1≤B; omega
  | inr i => cases v with
    | inl b => have hh := heccR b; change 1+D r b≤B; omega
    | inr j => simp [padDist]; split <;> omega

/-- Main reduction, universally quantified over graph-distance inputs.
    More than B*n+1 added pendant leaves force the only possible target r.
    Eccentricity <=3 ensures that successful stacking there is unchanged. -/
theorem some_stackable_iff {V : Type} {D : V → V → Nat} {r : V} {B M : Nat}
    (A : List V) (hd : A.Nodup) (hB : 4 ≤ B) (hD : ∀ u v, D u v≤B)
    (hdiag : D r r=0) (heccL : ∀ u, D u r≤3) (heccR : ∀ u, D r u≤3)
    (hposL : ∀ u, u≠r → 0<D u r) (hposR : ∀ u, u≠r → 0<D r u)
    (hM : B*A.length+1<M) :
    (∃ t, Stackable (padDist D r) (paddedList A M) t) ↔ Stackable D A r := by
  constructor
  · rintro ⟨t,L,hperm,hg⟩
    have hnd := hperm.nodup_iff.mpr (padded_nodup A M hd)
    have hold := hperm.filterMap oldOpt
    change (oldLabels L).Perm (oldLabels (paddedList A M)) at hold
    rw [oldLabels_padded] at hold
    have hleaf := hperm.filterMap leafOpt
    change (leafLabels L).Perm (leafLabels (paddedList A M)) at hleaf
    rw [leafLabels_padded] at hleaf
    have hcl : leafCount L=M := by
      change (leafLabels L).length=M
      simpa using hleaf.length_eq
    have hco : oldCount L=A.length := hold.length_eq
    have ht : t=Sum.inl r := by
      by_cases he : t=Sum.inl r
      · exact he
      · have hb := leaf_bound (padded_dist_bound hB hD heccL heccR) hposR hg hnd he
        rw [hcl,hco] at hb
        omega
    exact ⟨oldLabels L,hold,erase_at_r hdiag heccL hposL hposR hg hnd ht⟩
  · rintro ⟨L,hp,hg⟩
    refine ⟨Sum.inl r, (List.range M).map Sum.inr ++ L.map Sum.inl,?_,?_⟩
    · exact (hp.map Sum.inl).append_left _
    · exact attach_leaves hdiag (lift_gather r hg) (List.range M)

/-- Exact choice used in the reduction from the diameter-four hard class. -/
theorem diameter_four_reduction {V : Type} {D : V → V → Nat} {r : V}
    (A : List V) (hd : A.Nodup) (hD : ∀ u v, D u v≤4)
    (hdiag : D r r=0) (heccL : ∀ u, D u r≤3) (heccR : ∀ u, D r u≤3)
    (hposL : ∀ u, u≠r → 0<D u r) (hposR : ∀ u, u≠r → 0<D r u) :
    (∃ t, Stackable (padDist D r) (paddedList A (4*A.length+2)) t) ↔ Stackable D A r := by
  exact some_stackable_iff A hd (by decide : 4≤4) hD hdiag heccL heccR hposL hposR (by omega)

#print axioms some_stackable_iff
#print axioms diameter_four_reduction
end CupTarget32
