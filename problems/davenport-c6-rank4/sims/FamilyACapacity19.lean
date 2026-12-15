import FamilyABasis19
open Lean.Grind

/-! Minimize excess basis occupancy. A single exchange suffices to show
that every underfull group lies in the span of the non-overfull coordinates. -/
namespace DavenportFamilyACapacity19
open DavenportCoefficient117 DavenportFamilyALinear19 DavenportFamilyABasis19 DavenportFamilyAAffine19 DavenportFamilyASpan19 DavenportExact42

abbrev G := Fin 8
abbrev I := Fin 5

def occ (tag : I→G) (g : G) : Nat := (inds 5).countP (fun i => decide (tag i=g))
def excess (m : G→Nat) (tag : I→G) : Nat := ((inds 8).map (fun g => occ tag g-(m g+1))).sum

structure TaggedBasis (P : G→W→Prop) where
  T : LinIso 5
  vec : I→W
  tag : I→G
  mem : ∀ i, P (tag i) (vec i)
  unit_eq : ∀ i, T.toFun (vec i)=unit i

theorem tagged_exists (P : G→W→Prop) (hp : Spans (fun w => ∃ g, P g w)) : Nonempty (TaggedBasis P) := by
  obtain ⟨T,a,ha⟩ := basis_exists _ hp
  classical
  let tag (i : I) : G := Classical.choose (ha i).1
  exact ⟨⟨T,a,tag,fun i => Classical.choose_spec (ha i).1,fun i => (ha i).2⟩⟩

theorem min_nat (P : Nat→Prop) (h : ∃ n, P n) : ∃ n, P n ∧ ∀ m, P m → n≤m := by
  obtain ⟨n,hn⟩ := h
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : ∃ m, m<n ∧ P m
    · obtain ⟨m,hm,hp⟩ := h; exact ih m hm hp
    · refine ⟨n,hn,?_⟩
      intro m hm; apply Classical.byContradiction; intro hmn; exact h ⟨m,by omega,hm⟩

theorem minimal_basis (P : G→W→Prop) (m : G→Nat) (h : Nonempty (TaggedBasis P)) :
    ∃ B : TaggedBasis P, ∀ C : TaggedBasis P, excess m B.tag≤excess m C.tag := by
  obtain ⟨B⟩ := h
  obtain ⟨n,⟨C,hC⟩,hn⟩ := min_nat (fun n => ∃ D : TaggedBasis P, excess m D.tag=n) ⟨_,B,rfl⟩
  exact ⟨C,fun D => hC ▸ hn _ ⟨D,rfl⟩⟩

def retag (tag : I→G) (j : I) (g : G) : I→G := fun i => if i=j then g else tag i

theorem count_swap (tag : I→G) (j : I) (g h : G) :
    occ (retag tag j g) h + (if tag j=h then 1 else 0) = occ tag h + (if g=h then 1 else 0) := by
  classical
  obtain ⟨rest,hp⟩ := chosen_head (inds 5) j (inds_mem 5 j)
  have hn := hp.nodup_iff.mp (inds_nd 5)
  have hj : j∉rest := (List.nodup_cons.mp hn).1
  unfold occ
  rw [hp.countP_eq,hp.countP_eq,List.countP_cons,List.countP_cons]
  have he : rest.countP (fun i => decide (retag tag j g i=h)) = rest.countP (fun i => decide (tag i=h)) := by
    apply List.countP_congr
    intro i hi
    have hne : i≠j := fun e => hj (e ▸ hi)
    simp [retag,hne]
  rw [he]
  simp only [retag,ite_true,decide_eq_true_eq]
  omega

theorem sum_maps_add {α : Type} (ls : List α) (f g : α→Nat) :
    (ls.map (fun x => f x+g x)).sum=(ls.map f).sum+(ls.map g).sum := by
  induction ls with
  | nil => rfl
  | cons a ls ih => simp only [List.map_cons,List.sum_cons,ih]; omega

theorem sum_maps_congr {α : Type} (ls : List α) (f g : α→Nat) (h : ∀ x∈ls,f x=g x) :
    (ls.map f).sum=(ls.map g).sum := by
  induction ls with
  | nil => rfl
  | cons a ls ih => rw [List.map_cons,List.map_cons,List.sum_cons,List.sum_cons,h a (by simp),ih (fun x hx => h x (by simp [hx]))]

theorem sum_zero_map {α : Type} (ls : List α) : (ls.map (fun _ => (0:Nat))).sum=0 := by
  induction ls with
  | nil => rfl
  | cons a ls ih => simp [ih]

theorem indicator_sum {α : Type} (ls : List α) [DecidableEq α] (a : α) (hn : ls.Nodup) (ha : a∈ls) :
    (ls.map (fun x => if x=a then 1 else 0)).sum=1 := by
  induction ls with
  | nil => simp at ha
  | cons x ls ih =>
    have hnd := List.nodup_cons.mp hn
    rcases List.mem_cons.mp ha with rfl|ha
    · have hz : (ls.map (fun y => if y=a then 1 else 0)).sum=0 := by
        rw [sum_maps_congr ls _ (fun _ => 0) (fun y hy => by have hne : y≠a := fun h => hnd.1 (h ▸ hy); simp [hne])]
        exact sum_zero_map ls
      simp [hz]
    · have hne : x≠a := fun h => hnd.1 (h ▸ ha)
      simp [hne,ih hnd.2 ha]

theorem exchange_excess (m : G→Nat) (tag : I→G) (j : I) (g : G)
    (ho : m (tag j)+1<occ tag (tag j)) (hu : occ tag g<m g+1) :
    excess m (retag tag j g)+1=excess m tag := by
  have hne : g≠tag j := by intro h; rw [h] at hu; omega
  have he : ∀ h : G, (occ (retag tag j g) h-(m h+1))+(if h=tag j then 1 else 0) = occ tag h-(m h+1) := by
    intro h
    have hs := count_swap tag j g h
    by_cases h1 : h=tag j
    · subst h; simp [hne] at hs; simp; omega
    · have h1' : tag j≠h := Ne.symm h1
      by_cases h2 : h=g
      · subst h; simp [h1,h1'] at hs; simp [h1]; omega
      · have h2' : g≠h := Ne.symm h2
        simp [h1,h1',h2,h2'] at hs; simp [h1,hs]
  have hf := sum_maps_congr (inds 8) _ _ (fun h _ => he h)
  rw [sum_maps_add,indicator_sum (inds 8) (tag j) (inds_nd 8) (inds_mem 8 (tag j))] at hf
  exact hf

theorem underfull_zero (P : G→W→Prop) (m : G→Nat) (B : TaggedBasis P)
    (hmin : ∀ C : TaggedBasis P, excess m B.tag≤excess m C.tag)
    (j : I) (g : G) (w : W) (hw : P g w)
    (ho : m (B.tag j)+1<occ B.tag (B.tag j)) (hu : occ B.tag g<m g+1) : B.T.toFun w j=0 := by
  apply Classical.byContradiction
  intro hn
  let U := (pivotIso j (B.T.toFun w) hn).comp B.T
  let C : TaggedBasis P := {
    T := U
    vec := fun i => if i=j then w else B.vec i
    tag := retag B.tag j g
    mem := by intro i; by_cases h : i=j <;> simp [retag,h,hw,B.mem]
    unit_eq := by
      intro i; by_cases h : i=j
      · subst i; simp only [ite_true]; exact pivot_self j (B.T.toFun w) hn
      · simp only [h,ite_false]; change pivot j (B.T.toFun w) (B.T.toFun (B.vec i))=unit i
        rw [B.unit_eq,pivot_other j i _ h]
  }
  have h := hmin C
  have he := exchange_excess m B.tag j g ho hu
  change excess m B.tag≤excess m (retag B.tag j g) at h
  omega

#print axioms minimal_basis
#print axioms underfull_zero
end DavenportFamilyACapacity19
