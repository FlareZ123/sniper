import Scalar39SelectionSemantics

namespace Scalar39Agent50
set_option maxHeartbeats 0

/-- A subset represented by an arbitrary nodup list can be sorted in the
    ambient enumeration without changing the multiplicities. -/
theorem sortSubset_perm {I : Type} [DecidableEq I] (U L : List I)
    (hu:U.Nodup) (hl:L.Nodup) (hs:L⊆U) : (U.filter (fun i => decide (i∈L))).Perm L := by
  have hn := hu.sublist (List.filter_sublist (p:=fun i => decide (i∈L)) (l:=U))
  apply List.perm_iff_count.mpr
  intro i
  rw [hn.count,hl.count]
  simp only [List.mem_filter,decide_eq_true_eq]
  by_cases hm:i∈L
  · simp [hm,hs hm]
  · simp [hm]

theorem sumIn_append {G : Type} (z : G) (a : G → G → G)
    (ha:∀ x y w,a (a x y) w=a x (a y w)) (hz:∀ x,a z x=x) (L M : List G) :
    sumIn z a (L++M)=a (sumIn z a L) (sumIn z a M) := by
  induction L with
  | nil => simp [sumIn,hz]
  | cons x L ih => simp [sumIn,ih,ha]

theorem sumIn_perm {G : Type} (z : G) (a : G → G → G)
    (ha:∀ x y w,a (a x y) w=a x (a y w)) (hc:∀ x y,a x y=a y x)
    {L M : List G} (hp:L.Perm M) : sumIn z a L=sumIn z a M := by
  induction hp with
  | nil => rfl
  | cons x hp ih => simp [sumIn,ih]
  | swap x y l => simp only [sumIn]; rw [← ha,← ha,hc y x]
  | trans hp hq ihp ihq => exact ihp.trans ihq

/-- If all r-subsets have distinct sums, then distinct k-subsets with
    k<=r and r+k<=|U| cannot collide. The proof constructs a common
    disjoint padding and sorts both padded sets in the ambient list. -/
theorem smallSubsetSum_injective {I G : Type} [DecidableEq I]
    (U : List I) (hu:U.Nodup) (v : I → G) (z : G) (a : G → G → G)
    (ha:∀ x y w,a (a x y) w=a x (a y w)) (hz:∀ x,a z x=x) (hc:∀ x y,a x y=a y x)
    (r k : Nat) (hkr:k≤r) (hcap:r+k≤U.length)
    (hinj:∀ A B : List I,A.Sublist U → B.Sublist U → A.length=r → B.length=r →
      sumIn z a (A.map v)=sumIn z a (B.map v) → A=B)
    (A B : List I) (hA:A.Sublist U) (hB:B.Sublist U) (hAk:A.length=k) (hBk:B.length=k)
    (hdiff:∃ i,i∈A ∧ i∉B) : sumIn z a (A.map v)≠sumIn z a (B.map v) := by
  intro he
  let p := fun i : I => decide (i∈A ∨ i∈B)
  let W := U.filter p
  let C := U.filter (fun i => !p i)
  have hWn : W.Nodup := hu.sublist List.filter_sublist
  have hWsub : W⊆A++B := by
    intro i hi
    have hp := (List.mem_filter.mp hi).2
    exact List.mem_append.mpr (of_decide_eq_true hp)
  have hWlen := hWn.length_le_of_subset hWsub
  rw [List.length_append,hAk,hBk] at hWlen
  have hparts := (List.filter_append_perm p U).length_eq
  change (W++C).length=U.length at hparts
  rw [List.length_append] at hparts
  have hClen : r-k≤C.length := by omega
  let P := C.take (r-k)
  have hPsub : P.Sublist U := (List.take_sublist _ _).trans List.filter_sublist
  have hPsize : P.length=r-k := by simp [P,List.length_take,Nat.min_eq_left hClen]
  have hdis : ∀ i∈P,i∉A ∧ i∉B := by
    intro i hi
    have hp := (List.take_sublist (r-k) C).subset hi
    have hq := (List.mem_filter.mp hp).2
    change (!decide (i∈A ∨ i∈B))=true at hq
    simpa using hq
  have hAPn : (A++P).Nodup := List.nodup_append.mpr ⟨hA.nodup hu,hPsub.nodup hu,by
    intro i hi j hj heq; subst j; exact (hdis i hj).1 hi⟩
  have hBPn : (B++P).Nodup := List.nodup_append.mpr ⟨hB.nodup hu,hPsub.nodup hu,by
    intro i hi j hj heq; subst j; exact (hdis i hj).2 hi⟩
  have hAPsub : A++P⊆U := by
    intro i hi; rcases List.mem_append.mp hi with h|h
    · exact hA.subset h
    · exact hPsub.subset h
  have hBPsub : B++P⊆U := by
    intro i hi; rcases List.mem_append.mp hi with h|h
    · exact hB.subset h
    · exact hPsub.subset h
  let A' := U.filter (fun i => decide (i∈A++P))
  let B' := U.filter (fun i => decide (i∈B++P))
  have hAp : A'.Perm (A++P) := sortSubset_perm U _ hu hAPn hAPsub
  have hBp : B'.Perm (B++P) := sortSubset_perm U _ hu hBPn hBPsub
  have hAl := hAp.length_eq
  have hBl := hBp.length_eq
  simp only [List.length_append,hAk,hBk,hPsize] at hAl hBl
  have hAs := sumIn_perm z a ha hc (hAp.map v)
  have hBs := sumIn_perm z a ha hc (hBp.map v)
  simp only [List.map_append,sumIn_append z a ha hz,he] at hAs hBs
  have hEq := hinj A' B' List.filter_sublist List.filter_sublist (by omega) (by omega) (hAs.trans hBs.symm)
  obtain ⟨i,hiA,hiB⟩ := hdiff
  have hi : i∈A' := hAp.mem_iff.mpr (List.mem_append_left _ hiA)
  rw [hEq] at hi
  rcases List.mem_append.mp (hBp.mem_iff.mp hi) with h|h
  · exact hiB h
  · exact (hdis i h).1 hiA

theorem sublists_same_members {I : Type} (U A B : List I) (hu:U.Nodup)
    (hA:A.Sublist U) (hB:B.Sublist U) (hm:∀ i,i∈A ↔ i∈B) : A=B := by
  induction U generalizing A B with
  | nil => simp at hA hB; rw [hA,hB]
  | cons x U ih =>
    obtain ⟨hx,hn⟩ := List.nodup_cons.mp hu
    rcases List.sublist_cons_iff.mp hA with hsA|⟨A',rfl,hsA⟩ <;>
      rcases List.sublist_cons_iff.mp hB with hsB|⟨B',rfl,hsB⟩
    · exact ih A B hn hsA hsB hm
    · exact False.elim (hx (hsA.subset ((hm x).mpr (by simp))))
    · exact False.elim (hx (hsB.subset ((hm x).mp (by simp))))
    · congr 1
      apply ih A' B' hn hsA hsB
      intro i
      by_cases he:i=x
      · subst i; have h1:x∉A' := fun h => hx (hsA.subset h)
        have h2:x∉B' := fun h => hx (hsB.subset h)
        simp [h1,h2]
      · simpa [List.mem_cons,he] using hm i

/-- The full smaller-radius injectivity implication, with no auxiliary
    distinct-membership witness assumed. -/
theorem allSmallSubsetSums_injective {I G : Type} [DecidableEq I]
    (U : List I) (hu:U.Nodup) (v : I → G) (z : G) (a : G → G → G)
    (ha:∀ x y w,a (a x y) w=a x (a y w)) (hz:∀ x,a z x=x) (hc:∀ x y,a x y=a y x)
    (r k : Nat) (hkr:k≤r) (hcap:r+k≤U.length)
    (hinj:∀ A B : List I,A.Sublist U → B.Sublist U → A.length=r → B.length=r →
      sumIn z a (A.map v)=sumIn z a (B.map v) → A=B)
    (A B : List I) (hA:A.Sublist U) (hB:B.Sublist U) (hAk:A.length=k) (hBk:B.length=k)
    (he:sumIn z a (A.map v)=sumIn z a (B.map v)) : A=B := by
  classical
  apply sublists_same_members U A B hu hA hB
  intro i
  constructor
  · intro hm
    by_cases hn : i∈B
    · exact hn
    · exfalso
      exact smallSubsetSum_injective U hu v z a ha hz hc r k hkr hcap hinj A B hA hB hAk hBk ⟨i,hm,hn⟩ he
  · intro hm
    by_cases hn : i∈A
    · exact hn
    · exfalso
      exact smallSubsetSum_injective U hu v z a ha hz hc r k hkr hcap hinj B A hB hA hBk hAk ⟨i,hm,hn⟩ he.symm

/-- Any family of distinct smaller subsets with sums confined to an allowed
    list has size at most that list's size. This is the packing principle
    used for five triples in one coset of a group of order four. -/
theorem smallSubsetPacking_bound {I G : Type} [DecidableEq I]
    (U : List I) (hu:U.Nodup) (v : I → G) (z : G) (a : G → G → G)
    (ha:∀ x y w,a (a x y) w=a x (a y w)) (hz:∀ x,a z x=x) (hc:∀ x y,a x y=a y x)
    (r k : Nat) (hkr:k≤r) (hcap:r+k≤U.length)
    (hinj:∀ A B : List I,A.Sublist U → B.Sublist U → A.length=r → B.length=r →
      sumIn z a (A.map v)=sumIn z a (B.map v) → A=B)
    (family : List (List I)) (hn:family.Nodup)
    (hF:∀ A∈family,A.Sublist U ∧ A.length=k)
    (allowed : List G) (hallowed:∀ A∈family,sumIn z a (A.map v)∈allowed) : family.length≤allowed.length := by
  let f := fun A : List I => sumIn z a (A.map v)
  have hf : (family.map f).Nodup := by
    induction family with
    | nil => simp
    | cons A L ih =>
      obtain ⟨hAn,hLn⟩ := List.nodup_cons.mp hn
      rw [List.map_cons,List.nodup_cons]
      constructor
      · intro hm
        obtain ⟨B,hB,he⟩ := List.mem_map.mp hm
        obtain ⟨hAs,hAl⟩ := hF A (by simp)
        obtain ⟨hBs,hBl⟩ := hF B (by simp [hB])
        have hEq := allSmallSubsetSums_injective U hu v z a ha hz hc r k hkr hcap hinj B A hBs hAs hBl hAl he
        exact hAn (hEq ▸ hB)
      · exact ih hLn (fun A h => hF A (by simp [h])) (fun A h => hallowed A (by simp [h]))
  have hs : family.map f⊆allowed := by
    intro x hx
    obtain ⟨A,hA,rfl⟩ := List.mem_map.mp hx
    exact hallowed A hA
  simpa using hf.length_le_of_subset hs

#print axioms smallSubsetPacking_bound
#print axioms allSmallSubsetSums_injective
#print axioms smallSubsetSum_injective
end Scalar39Agent50
