import Std
import FrasnayBridge22
namespace FrasnayLower22
open FrasnayBridge22

-- A chart is a list of every label but the omitted one, exactly once.
def Valid (N i : Nat) (L : List Nat) : Prop :=
  L.Nodup ∧ L.length = N-1 ∧ ∀ x, x ∈ L ↔ x < N ∧ x ≠ i

def pad (N i : Nat) (lo hi : List Nat) : List Nat :=
  lo ++ ((List.range N).filter (fun x => x != i && !(lo++hi).contains x)) ++ hi

theorem pad_valid (N i : Nat) (lo hi : List Nat) (hiN : i < N)
    (hn : (lo++hi).Nodup) (hs : ∀ x ∈ lo++hi, x < N ∧ x ≠ i) :
    Valid N i (pad N i lo hi) := by
  let mid := (List.range N).filter (fun x => x != i && !(lo++hi).contains x)
  have hm (x : Nat) : x ∈ mid ↔ x < N ∧ x ≠ i ∧ x ∉ lo++hi := by
    simp [mid]
  have hmem (x : Nat) : x ∈ pad N i lo hi ↔ x < N ∧ x ≠ i := by
    change x ∈ lo ++ mid ++ hi ↔ _
    simp only [List.mem_append, hm]
    constructor
    · rintro ((h|h)|h)
      · exact hs x (List.mem_append.mpr (Or.inl h))
      · exact ⟨h.1,h.2.1⟩
      · exact hs x (List.mem_append.mpr (Or.inr h))
    · intro h
      by_cases hl : x ∈ lo
      · exact Or.inl (Or.inl hl)
      by_cases hh : x ∈ hi
      · exact Or.inr hh
      · exact Or.inl (Or.inr ⟨h.1,h.2,by simp [hl,hh]⟩)
  have hnd := List.nodup_append.mp hn
  have hnodup : (pad N i lo hi).Nodup := by
    change (lo ++ mid ++ hi).Nodup
    apply List.nodup_append.mpr
    refine ⟨List.nodup_append.mpr ⟨hnd.1,List.nodup_range.filter _,?_⟩,hnd.2.1,?_⟩
    · intro x hx y hy he
      subst y; exact (hm x |>.mp hy).2.2 (List.mem_append.mpr (Or.inl hx))
    · intro x hx y hy he
      subst y
      rcases List.mem_append.mp hx with hx|hx
      · exact hnd.2.2 x hx x hy rfl
      · exact (hm x |>.mp hx).2.2 (List.mem_append.mpr (Or.inr hy))
  have hN : (i :: pad N i lo hi).Nodup := by
    simp [hnodup, hmem]
  have hsub1 : i :: pad N i lo hi ⊆ List.range N := by
    intro x hx; simp only [List.mem_cons, List.mem_range] at *
    rcases hx with rfl|hx
    · exact hiN
    · exact (hmem x |>.mp hx).1
  have hsub2 : List.range N ⊆ i :: pad N i lo hi := by
    intro x hx; simp only [List.mem_range] at hx
    simp only [List.mem_cons,hmem]; by_cases h : x=i <;> simp [h,hx]
  have h1 := hN.length_le_of_subset hsub1
  have h2 := List.nodup_range.length_le_of_subset hsub2
  simp only [List.length_cons,List.length_range] at h1 h2
  exact ⟨hnodup,by omega,hmem⟩

theorem no_m_overlap (m i j : Nat) (hij : i ≠ j) (hi : i < m+1) (hj : j < m+1)
    (S : List Nat) (hn : S.Nodup) (hs : ∀ x ∈ S, x < m+1 ∧ x ≠ i ∧ x ≠ j) :
    S.length ≠ m := by
  have hnd : (i::j::S).Nodup := by
    simp only [List.nodup_cons,List.mem_cons,not_or]
    refine ⟨⟨hij,?_⟩,?_,hn⟩
    · intro h; exact (hs i h).2.1 rfl
    · intro h; exact (hs j h).2.2 rfl
  have hsub : i::j::S ⊆ List.range (m+1) := by
    intro x hx; simp only [List.mem_cons,List.mem_range] at *
    rcases hx with rfl|rfl|hx
    · exact hi
    · exact hj
    · exact (hs x hx).1
  have h := hnd.length_le_of_subset hsub
  simp only [List.length_cons,List.length_range] at h
  omega

def goodI (p q : Nat) (L : List Nat) (g : Nat → Nat) : Prop :=
  FullI L.length p q (fun k => g L[k]!)
def goodJ (r : Nat) (L : List Nat) (g : Nat → Nat) : Prop :=
  FullJ L.length r (fun k => g L[k]!)

-- Padding respects the supplied end labels.
theorem pad_first (N i : Nat) (lo hi : List Nat) (k : Nat) (hk : k < lo.length) :
    (pad N i lo hi)[k]! = lo[k]! := by
  unfold pad
  simp [List.getElem!_eq_getElem?_getD,List.getElem?_append,hk]

theorem pad_last (N i : Nat) (lo hi : List Nat) (k : Nat) (_hk : k < hi.length) :
    (pad N i lo hi)[(pad N i lo hi).length-hi.length+k]! = hi[k]! := by
  let A := lo ++ (List.range N).filter (fun x => x != i && !(lo++hi).contains x)
  change (A++hi)[(A++hi).length-hi.length+k]! = hi[k]!
  have he : (A++hi).length-hi.length+k = A.length+k := by simp
  rw [he]
  simp only [List.getElem!_eq_getElem?_getD,List.getElem?_append_right (by omega : A.length ≤ A.length+k)]
  have hh : A.length+k-A.length = k := by omega
  rw [hh]

-- Two charts have incompatible extreme comparisons, except at m=2 where
-- the three 2-label charts form a directed 3-cycle.
def famI (m i : Nat) : List Nat :=
  if m = 2 then
    if i = 0 then [1,2] else if i = 1 then [2,0] else [0,1]
  else if i = m then pad (m+1) i [0] [1]
  else if i = m-1 then pad (m+1) i [1] [0]
  else pad (m+1) i [] []

theorem famI_valid (m i : Nat) (hm : 2 ≤ m) (hi : i < m+1) : Valid (m+1) i (famI m i) := by
  unfold famI
  split
  · rename_i h; subst m
    have : i = 0 ∨ i = 1 ∨ i = 2 := by omega
    rcases this with rfl|rfl|rfl <;> simp [Valid] <;> omega
  · rename_i h
    split
    · rename_i h'; apply pad_valid <;> simp_all <;> omega
    · split
      · rename_i h'; apply pad_valid <;> simp_all <;> omega
      · apply pad_valid <;> simp_all

theorem goodI_extreme (L : List Nat) (p q : Nat) (g : Nat → Nat)
    (hp : 0 < p) (hq : 0 < q) (hl : p+q ≤ L.length) (h : goodI p q L g) :
    g L[0]! < g L[L.length-1]! := by
  apply h 0 (L.length-1) <;> omega

theorem famI_no_glue (m p q : Nat) (hp : 0 < p) (hq : 0 < q) (hm : p+q ≤ m) :
    ¬ ∃ g : Nat → Nat, ∀ i < m+1, goodI p q (famI m i) g := by
  rintro ⟨g,hg⟩
  have h2 : 2 ≤ m := by omega
  by_cases he : m = 2
  · subst m
    have hp' : p = 1 := by omega
    have hq' : q = 1 := by omega
    subst p; subst q
    have h0 := hg 0 (by omega)
    have h1 := hg 1 (by omega)
    have h2 := hg 2 (by omega)
    have e0 := h0 0 1 (by decide) (by decide) (by decide) (by decide)
    have e1 := h1 0 1 (by decide) (by decide) (by decide) (by decide)
    have e2 := h2 0 1 (by decide) (by decide) (by decide) (by decide)
    change g 1 < g 2 at e0
    change g 2 < g 0 at e1
    change g 0 < g 1 at e2
    omega
  · have hA := hg m (by omega)
    have hB := hg (m-1) (by omega)
    have ha := (famI_valid m m h2 (by omega)).2.1
    have hb := (famI_valid m (m-1) h2 (by omega)).2.1
    have hm' : m-1 ≠ m := by omega
    simp [famI,he,hm'] at hA hB ha hb
    have ea := goodI_extreme _ p q g hp hq (by omega) hA
    have eb := goodI_extreme _ p q g hp hq (by omega) hB
    rw [pad_first (m+1) m [0] [1] 0 (by decide)] at ea
    rw [pad_first (m+1) (m-1) [1] [0] 0 (by decide)] at eb
    have eea := pad_last (m+1) m [0] [1] 0 (by decide)
    have eeb := pad_last (m+1) (m-1) [1] [0] 0 (by decide)
    simp only [List.length_cons,List.length_nil,Nat.zero_add,Nat.add_zero] at eea eeb
    rw [eea] at ea
    rw [eeb] at eb
    change g 0 < g 1 at ea
    change g 1 < g 0 at eb
    omega

-- For r>=2 and m>=5 two charts prescribe different unordered 2+2 cuts
-- of their four common extreme labels.
def famJ (m i : Nat) : List Nat :=
  if i = m then pad (m+1) i [0,1] [2,3]
  else if i = m-1 then pad (m+1) i [0,2] [1,3]
  else pad (m+1) i [] []

theorem famJ_valid (m i : Nat) (hm : 5 ≤ m) (hi : i < m+1) : Valid (m+1) i (famJ m i) := by
  unfold famJ
  split
  · apply pad_valid <;> simp_all <;> omega
  · split
    · apply pad_valid <;> simp_all <;> omega
    · apply pad_valid <;> simp_all

theorem goodJ_pairs (N i a b c d r : Nat) (g : Nat → Nat)
    (hr : 2 ≤ r) (hl : 2*r ≤ (pad N i [a,b] [c,d]).length)
    (h : goodJ r (pad N i [a,b] [c,d]) g) :
    (g a < g d ∧ g b < g c) ∨ (g d < g a ∧ g c < g b) := by
  let L := pad N i [a,b] [c,d]
  have h0 : L[0]! = a := pad_first _ _ _ _ _ (by simp)
  have h1 : L[1]! = b := pad_first _ _ _ _ _ (by simp)
  have h2 : L[L.length-2]! = c := by
    have hh := pad_last N i [a,b] [c,d] 0 (by simp)
    simpa [L] using hh
  have h3 : L[L.length-1]! = d := by
    have hh := pad_last N i [a,b] [c,d] 1 (by simp)
    have he : L.length-2+1 = L.length-1 := by dsimp [L] at *; omega
    simpa [L,he] using hh
  change goodJ r L g at h
  change 2*r ≤ L.length at hl
  rcases h with h|h
  · left
    have ha := h 0 (L.length-1) (by omega) (by omega) (by omega) (by omega)
    have hb := h 1 (L.length-2) (by omega) (by omega) (by omega) (by omega)
    dsimp only at ha hb
    rw [h0,h3] at ha; rw [h1,h2] at hb
    exact ⟨ha,hb⟩
  · right
    have ha := h 0 (L.length-1) (by omega) (by omega) (by omega) (by omega)
    have hb := h 1 (L.length-2) (by omega) (by omega) (by omega) (by omega)
    dsimp only at ha hb
    rw [h0,h3] at ha; rw [h1,h2] at hb
    exact ⟨ha,hb⟩

theorem famJ_no_glue (m r : Nat) (hr : 2 ≤ r) (hm : 5 ≤ m) (hrm : 2*r ≤ m) :
    ¬ ∃ g : Nat → Nat, ∀ i < m+1, goodJ r (famJ m i) g := by
  rintro ⟨g,hg⟩
  have hA := hg m (by omega)
  have hB := hg (m-1) (by omega)
  have ha := (famJ_valid m m hm (by omega)).2.1
  have hb := (famJ_valid m (m-1) hm (by omega)).2.1
  have hm' : m-1 ≠ m := by omega
  simp [famJ,hm'] at hA hB ha hb
  have ea := goodJ_pairs (m+1) m 0 1 2 3 r g hr (by omega) hA
  have eb := goodJ_pairs (m+1) (m-1) 0 2 1 3 r g hr (by omega) hB
  rcases ea with ea|ea <;> rcases eb with eb|eb <;> omega

-- The historical six-chart obstruction.  Restricting to the common four
-- labels leaves two unordered pairs: precisely membership in J^2_4.
def exc (i : Fin 6) : List (Fin 6) :=
  ([[1,2,3,4,5],[0,3,2,4,5],[0,3,1,4,5],
    [1,2,0,4,5],[1,2,5,0,3],[1,2,4,0,3]] : List (List (Fin 6)))[i.val]!

def cut (i j : Fin 6) : List (Fin 6) := (exc i).filter (fun x => x != j)
def cutEq (A B : List (Fin 6)) : Prop := ∀ x : Fin 6, x ∈ A ↔ x ∈ B
instance (A B : List (Fin 6)) : Decidable (cutEq A B) := by unfold cutEq; infer_instance

theorem exc_valid : ∀ i : Fin 6, (exc i).Nodup ∧ (exc i).length = 5 ∧
    ∀ x : Fin 6, x ∈ exc i ↔ x ≠ i := by decide

theorem exc_pair_compat : ∀ i j : Fin 6, i ≠ j →
    (cut i j).length = 4 ∧ (cut j i).length = 4 ∧
    ((cutEq ((cut i j).take 2) ((cut j i).take 2) ∧
      cutEq ((cut i j).drop 2) ((cut j i).drop 2)) ∨
     (cutEq ((cut i j).take 2) ((cut j i).drop 2) ∧
      cutEq ((cut i j).drop 2) ((cut j i).take 2))) := by decide

def goodE (i : Fin 6) (g : Fin 6 → Nat) : Prop :=
  FullJ (exc i).length 2 (fun k => g (exc i)[k]!)

theorem exc_no_glue : ¬ ∃ g : Fin 6 → Nat, ∀ i : Fin 6, goodE i g := by
  rintro ⟨g,hg⟩
  have h0 := hg 0
  have h1 := hg 1
  have h4 := hg 4
  have e0 : (g 2 < g 5 ∧ g 1 < g 3) ∨ (g 5 < g 2 ∧ g 3 < g 1) := by
    rcases h0 with h|h
    · left; exact ⟨h 1 4 (by decide) (by decide) (by decide) (by decide),
        h 0 2 (by decide) (by decide) (by decide) (by decide)⟩
    · right; exact ⟨h 1 4 (by decide) (by decide) (by decide) (by decide),
        h 0 2 (by decide) (by decide) (by decide) (by decide)⟩
  have e1 : (g 2 < g 5 ∧ g 3 < g 5) ∨ (g 5 < g 2 ∧ g 5 < g 3) := by
    rcases h1 with h|h
    · left; exact ⟨h 2 4 (by decide) (by decide) (by decide) (by decide),
        h 1 4 (by decide) (by decide) (by decide) (by decide)⟩
    · right; exact ⟨h 2 4 (by decide) (by decide) (by decide) (by decide),
        h 1 4 (by decide) (by decide) (by decide) (by decide)⟩
  have e4 : (g 1 < g 3 ∧ g 5 < g 3) ∨ (g 3 < g 1 ∧ g 3 < g 5) := by
    rcases h4 with h|h
    · left; exact ⟨h 0 4 (by decide) (by decide) (by decide) (by decide),
        h 2 4 (by decide) (by decide) (by decide) (by decide)⟩
    · right; exact ⟨h 0 4 (by decide) (by decide) (by decide) (by decide),
        h 2 4 (by decide) (by decide) (by decide) (by decide)⟩
  rcases e0 with h|h <;> rcases e1 with h'|h' <;> rcases e4 with h''|h'' <;> omega

#print axioms exc_valid
#print axioms exc_pair_compat
#print axioms exc_no_glue

#print axioms no_m_overlap
#print axioms famI_valid
#print axioms famI_no_glue
#print axioms famJ_valid
#print axioms famJ_no_glue
end FrasnayLower22
