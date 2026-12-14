import Std

namespace UnionIntersections13

def S (α : Type) := α → Prop

def Sub {α : Type} (A B : S α) : Prop := ∀ x, A x → B x

def Inter {α : Type} (A B : S α) : S α := fun x => A x ∧ B x

theorem subRefl {α : Type} (A : S α) : Sub A A := fun _ h => h

theorem subTrans {α : Type} {A B C : S α} (h : Sub A B) (k : Sub B C) : Sub A C :=
  fun x hx => k x (h x hx)

theorem subAntisymm {α : Type} {A B : S α} (h : Sub A B) (k : Sub B A) : A = B := by
  funext x
  exact propext ⟨h x, k x⟩

-- A finite family always has a maximal element above any feasible starting set.
theorem listMax {α : Type} (L : List (S α)) (D C : S α)
    (hc : C ∈ L) (hd : Sub C D) :
    ∃ M, M ∈ L ∧ Sub C M ∧ Sub M D ∧
      (∀ N, N ∈ L → Sub N D → Sub M N → Sub N M) := by
  classical
  induction L generalizing C with
  | nil => simp at hc
  | cons a L ih =>
    rcases List.mem_cons.mp hc with he | ht
    · subst C
      by_cases ex : ∃ T, T ∈ L ∧ Sub a T ∧ Sub T D
      · obtain ⟨T, ht, hat, htd⟩ := ex
        obtain ⟨M, hm, htm, hmd, hmax⟩ := ih T ht htd
        refine ⟨M, List.mem_cons_of_mem _ hm, subTrans hat htm, hmd, ?_⟩
        intro N hn hnd hmn
        rcases List.mem_cons.mp hn with he | hn'
        · subst N
          exact subTrans hat htm
        · exact hmax N hn' hnd hmn
      · refine ⟨a, List.mem_cons_self, subRefl a, hd, ?_⟩
        intro N hn hnd han
        rcases List.mem_cons.mp hn with he | hn'
        · subst N
          exact subRefl a
        · exact False.elim (ex ⟨N, hn', han, hnd⟩)
    · obtain ⟨M, hm, hcm, hmd, hmax⟩ := ih C ht hd
      by_cases ha : Sub a D ∧ Sub M a
      · refine ⟨a, List.mem_cons_self, subTrans hcm ha.2, ha.1, ?_⟩
        intro N hn hnd han
        rcases List.mem_cons.mp hn with he | hn'
        · subst N
          exact subRefl a
        · exact subTrans (hmax N hn' hnd (subTrans ha.2 han)) ha.2
      · refine ⟨M, List.mem_cons_of_mem _ hm, hcm, hmd, ?_⟩
        intro N hn hnd hmn
        rcases List.mem_cons.mp hn with he | hn'
        · subst N
          exact False.elim (ha ⟨hnd, hmn⟩)
        · exact hmax N hn' hnd hmn

def MaxIn {α : Type} (L : List (S α)) (D M : S α) : Prop :=
  M ∈ L ∧ Sub M D ∧ ∀ N, N ∈ L → Sub N D → Sub M N → Sub N M

-- A pair of different maximal intersections inside D identifies D uniquely.
theorem maxPairUnique {α ι : Type} (F : ι → S α) (L : List (S α))
    (closed : ∀ i j, i ≠ j → Inter (F i) (F j) ∈ L)
    (i j : ι) (M N : S α)
    (hm : MaxIn L (F i) M) (hn : MaxIn L (F i) N)
    (different : M ≠ N) (hmj : Sub M (F j)) (hnj : Sub N (F j)) : i = j := by
  classical
  apply Classical.byContradiction
  intro hij
  have hC := closed i j hij
  have hCD : Sub (Inter (F i) (F j)) (F i) := fun _ h => h.1
  have hmC : Sub M (Inter (F i) (F j)) := fun x hx => ⟨hm.2.1 x hx, hmj x hx⟩
  have hnC : Sub N (Inter (F i) (F j)) := fun x hx => ⟨hn.2.1 x hx, hnj x hx⟩
  have hCm := hm.2.2 _ hC hCD hmC
  have hCn := hn.2.2 _ hC hCD hnC
  exact different (subAntisymm (subTrans hmC hCn) (subTrans hnC hCm))

-- Every pair of points of F i occurs together in some other member.
def PairCovered {α ι : Type} (F : ι → S α) (i : ι) : Prop :=
  ∀ x y, F i x → F i y → ∃ j, j ≠ i ∧ F j x ∧ F j y

theorem pairToMax {α ι : Type} (F : ι → S α) (L : List (S α))
    (closed : ∀ i j, i ≠ j → Inter (F i) (F j) ∈ L)
    (i : ι) (hp : PairCovered F i) (x y : α) (hx : F i x) (hy : F i y) :
    ∃ M, MaxIn L (F i) M ∧ M x ∧ M y := by
  obtain ⟨j, hji, hjx, hjy⟩ := hp x y hx hy
  have hC := closed i j (Ne.symm hji)
  obtain ⟨M, hm, hCM, hMD, hmax⟩ := listMax L (F i) (Inter (F i) (F j)) hC (fun _ h => h.1)
  exact ⟨M, ⟨hm, hMD, hmax⟩, hCM x ⟨hx, hjx⟩, hCM y ⟨hy, hjy⟩⟩

theorem properWitness {α : Type} (L : List (S α)) (D M : S α)
    (hD : D ∉ L) (hm : MaxIn L D M) : ∃ x, D x ∧ ¬ M x := by
  classical
  apply Classical.byContradiction
  intro h
  have hDM : Sub D M := by
    intro x hx
    apply Classical.byContradiction
    intro hnx
    exact h ⟨x, hx, hnx⟩
  have e := subAntisymm hDM hm.2.1
  exact hD (e.symm ▸ hm.1)

-- The non-intersection members have at least three different maximal intersections.
theorem threeMax {α ι : Type} (F : ι → S α) (L : List (S α))
    (closed : ∀ i j, i ≠ j → Inter (F i) (F j) ∈ L)
    (i : ι) (other : ∃ j, j ≠ i) (hp : PairCovered F i) (hD : F i ∉ L) :
    ∃ A B C, MaxIn L (F i) A ∧ MaxIn L (F i) B ∧ MaxIn L (F i) C ∧
      A ≠ B ∧ A ≠ C ∧ B ≠ C := by
  obtain ⟨j,hji⟩ := other
  obtain ⟨A,hA,hIA,hAD,hmaxA⟩ := listMax L (F i) (Inter (F i) (F j))
    (closed i j (Ne.symm hji)) (fun _ h => h.1)
  have ma : MaxIn L (F i) A := ⟨hA,hAD,hmaxA⟩
  obtain ⟨x,hx,hAx⟩ := properWitness L (F i) A hD ma
  obtain ⟨B,mb,hBx,_⟩ := pairToMax F L closed i hp x x hx hx
  obtain ⟨y,hy,hBy⟩ := properWitness L (F i) B hD mb
  obtain ⟨C,mc,hCx,hCy⟩ := pairToMax F L closed i hp x y hx hy
  refine ⟨A,B,C,ma,mb,mc,?_,?_,?_⟩
  · intro e; exact hAx (e.symm ▸ hBx)
  · intro e; exact hAx (e.symm ▸ hCx)
  · intro e; exact hBy (e.symm ▸ hCy)

-- Each of the three unordered pairs can identify only its original member.
theorem tripleCertificate {α ι : Type} (F : ι → S α) (L : List (S α))
    (closed : ∀ i j, i ≠ j → Inter (F i) (F j) ∈ L)
    (i : ι) (other : ∃ j, j ≠ i) (hp : PairCovered F i) (hD : F i ∉ L) :
    ∃ A B C, A ∈ L ∧ B ∈ L ∧ C ∈ L ∧ A ≠ B ∧ A ≠ C ∧ B ≠ C ∧
      (∀ j, Sub A (F j) → Sub B (F j) → j = i) ∧
      (∀ j, Sub A (F j) → Sub C (F j) → j = i) ∧
      (∀ j, Sub B (F j) → Sub C (F j) → j = i) := by
  obtain ⟨A,B,C,ma,mb,mc,hab,hac,hbc⟩ := threeMax F L closed i other hp hD
  exact ⟨A,B,C,ma.1,mb.1,mc.1,hab,hac,hbc,
    fun j ha hb => (maxPairUnique F L closed i j A B ma mb hab ha hb).symm,
    fun j ha hc => (maxPairUnique F L closed i j A C ma mc hac ha hc).symm,
    fun j hb hc => (maxPairUnique F L closed i j B C mb mc hbc hb hc).symm⟩

#print axioms listMax
#print axioms maxPairUnique
#print axioms pairToMax
#print axioms properWitness
#print axioms threeMax
#print axioms tripleCertificate
end UnionIntersections13
