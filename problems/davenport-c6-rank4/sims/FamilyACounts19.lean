import FamilyACapacity19
open Lean.Grind

/-! Numerical half of capacity repair and explicit projection to a
span of at most two odd vectors. -/
namespace DavenportFamilyACounts19
open DavenportCoefficient117 DavenportFamilyALinear19 DavenportFamilyABasis19 DavenportFamilyACapacity19 DavenportFamilyAAffine19 DavenportFamilyASpan19 DavenportExact42 DavenportCompression19

-- List sums of occupancy numbers are exact, without disjointness assumptions
-- beyond the key partition.
theorem sum_lengths {α : Type} (ls : List (List α)) : ls.flatten.length=(ls.map List.length).sum := by
  induction ls with
  | nil => rfl
  | cons a ls ih => simp [ih]

theorem sum_occ (tag : I→G) : ((inds 8).map (occ tag)).sum=5 := by
  have hp := partition_by_keys tag (inds 8) (inds_nd 8) (inds 5) (fun i _ => inds_mem 8 (tag i))
  have he := hp.length_eq
  rw [inds_len,sum_lengths,List.map_map] at he
  have h : (inds 8).map (List.length ∘ fiberOf tag (inds 5)) = (inds 8).map (occ tag) := by
    apply List.map_congr_left
    intro g hg
    simp [fiberOf,occ,Function.comp_def,List.countP_eq_length_filter]
  rw [h] at he
  exact he.symm

theorem sum_mono {α : Type} (ls : List α) (f g : α→Nat) (h : ∀ a∈ls,f a≤g a) : (ls.map f).sum≤(ls.map g).sum := by
  induction ls with
  | nil => simp
  | cons a ls ih =>
    simp only [List.map_cons,List.sum_cons]
    have he := h a (by simp)
    have hf := ih (fun x hx => h x (by simp [hx]))
    omega

theorem sum_ones {α : Type} (ls : List α) : (ls.map (fun _ => (1:Nat))).sum=ls.length := by
  induction ls with
  | nil => rfl
  | cons a ls ih => simp [ih]; omega

theorem perm_sum {xs ys : List Nat} (h : xs.Perm ys) : xs.sum=ys.sum := by
  induction h with
  | nil => rfl
  | cons a h ih => simp [ih]
  | swap a b ls => simp only [List.sum_cons]; omega
  | trans h k ihh ihk => exact ihh.trans ihk

theorem sum_filter_split {α : Type} (ls : List α) (p : α→Bool) (f : α→Nat) :
    ((ls.filter p).map f).sum+((ls.filter (fun x => !p x)).map f).sum=(ls.map f).sum := by
  have he := (List.filter_append_perm p ls).map f
  simpa [List.map_append,List.sum_append] using perm_sum he

def under (m : G→Nat) (tag : I→G) : List G := (inds 8).filter (fun g => decide (occ tag g<m g+1))
def over (m : G→Nat) (tag : I→G) : List G := (inds 8).filter (fun g => decide (m g+1<occ tag g))
def spare (m : G→Nat) (tag : I→G) : List I := (inds 5).filter (fun i => decide (occ tag (tag i)≤m (tag i)+1))

theorem over_exists (m : G→Nat) (tag : I→G) (hn : ∃ g, m g+1<occ tag g) : ∃ g, g∈over m tag := by
  obtain ⟨g,hg⟩ := hn
  exact ⟨g,List.mem_filter.mpr ⟨inds_mem 8 g,by simpa using hg⟩⟩

theorem over_three (m : G→Nat) (tag : I→G) (hcap : ∀ g,occ tag g≤2*m g+1) (g : G) (hg : m g+1<occ tag g) : 3≤occ tag g := by
  have h := hcap g
  omega

theorem spare_length (m : G→Nat) (tag : I→G) (hcap : ∀ g,occ tag g≤2*m g+1) (g : G) (hg : m g+1<occ tag g) : (spare m tag).length≤2 := by
  have h3 := over_three m tag hcap g hg
  let p : I→Bool := fun i => decide (occ tag (tag i)≤m (tag i)+1)
  have hp : (inds 5).countP (fun i => decide (tag i=g))≤(inds 5).countP (fun i => !p i) := by
    have he : ∀ ls : List I, ls.countP (fun i => decide (tag i=g))≤ls.countP (fun i => !p i) := by
      intro ls; induction ls with
      | nil => simp
      | cons i ls ih =>
        simp only [List.countP_cons]
        by_cases h : tag i=g
        · have hn : ¬occ tag (tag i)≤m (tag i)+1 := by rw [h]; omega
          have hpp : (!p i)=true := by simp [p,hn]
          simp only [hpp,ite_true,h,decide_true]; omega
        · have hf : decide (tag i=g)=false := by simp [h]
          rw [hf]; simp only [Bool.false_eq_true,ite_false,Nat.add_zero]; omega
    exact he _
  have hsum := (List.filter_append_perm p (inds 5)).length_eq
  simp only [List.length_append,inds_len] at hsum
  rw [←List.countP_eq_length_filter,←List.countP_eq_length_filter] at hsum
  change occ tag g≤_ at hp
  have hs : (spare m tag).length=(inds 5).countP p := List.countP_eq_length_filter.symm
  omega

theorem under_mass (m : G→Nat) (tag : I→G) (hm : ((inds 8).map m).sum=15) (g : G) (hg : m g+1<occ tag g) : ((under m tag).map m).sum≥11 := by
  let p : G→Bool := fun h => decide (occ tag h<m h+1)
  let rest := (inds 8).filter (fun h => !p h)
  have hm' := sum_filter_split (inds 8) p m
  rw [hm] at hm'
  change ((under m tag).map m).sum+(rest.map m).sum=15 at hm'
  have hge : ∀ h∈rest,m h+1≤occ tag h := by
    intro h hh
    obtain ⟨_,hh'⟩ := List.mem_filter.mp hh
    have hn : ¬occ tag h<m h+1 := by simpa [p] using hh'
    omega
  have hb := sum_mono rest (fun h => m h+1) (occ tag) hge
  rw [sum_maps_add,sum_ones] at hb
  have ho := sum_filter_split (inds 8) p (occ tag)
  rw [sum_occ] at ho
  have hmem : g∈rest := by
    apply List.mem_filter.mpr
    refine ⟨inds_mem 8 g,?_⟩
    have hn : ¬occ tag g<m g+1 := by omega
    simp [p,hn]
  have hpos : 0<rest.length := by cases h : rest with | nil => rw [h] at hmem; simp at hmem | cons a ls => simp
  change ((under m tag).map (occ tag)).sum+(rest.map (occ tag)).sum=5 at ho
  omega

theorem iso_sum {n : Nat} (T : LinIso n) (xs : List (VecF n)) : T.toFun (vsum xs)=vsum (xs.map T.toFun) := by
  induction xs with
  | nil =>
    have h := T.scale 0 (zv : VecF n)
    have hz (x : VecF n) : sv 0 x=zv := by funext i; simp [sv,zv,Fin.zero_mul]
    simp only [hz] at h
    exact h
  | cons a xs ih => simp only [vsum,List.map_cons,T.add,ih]

theorem odd_sum (xs : List W) : odd (vsum xs)=vsum (xs.map odd) := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [vsum,List.map_cons,odd_add,ih]

theorem basis_span_subset (P : G→W→Prop) (B : TaggedBasis P) (is : List I) (hn : is.Nodup) (w : W)
    (hz : ∀ i,i∉is → B.T.toFun w i=0) : Span (is.map (fun i => odd (B.vec i))) (odd w) := by
  let c := B.T.toFun w
  let v := vsum (is.map (fun i => sv (c i) (B.vec i)))
  have hv : B.T.toFun v=c := by
    unfold v
    rw [iso_sum,List.map_map]
    have he : is.map (B.T.toFun ∘ fun i => sv (c i) (B.vec i))=is.map (fun i => sv (c i) (unit i)) := by
      apply List.map_congr_left
      intro i hi; simp [Function.comp_def,B.T.scale,B.unit_eq]
    rw [he]
    funext k
    rw [sum_units _ hn]
    by_cases h : k∈is
    · simp [h]
    · simp [h,c,hz k h]
  have he : v=w := by
    have hf := congrArg B.T.invFun hv
    change B.T.invFun (B.T.toFun v)=B.T.invFun (B.T.toFun w) at hf
    simpa only [B.T.left] using hf
  rw [←he]
  unfold v
  rw [odd_sum,List.map_map]
  change Span (is.map (fun i => odd (B.vec i))) (vsum (is.map (fun i => sv (c i) (odd (B.vec i)))))
  exact span_vsum is c _

theorem under_span (P : G→W→Prop) (m : G→Nat) (B : TaggedBasis P)
    (hmin : ∀ C : TaggedBasis P,excess m B.tag≤excess m C.tag)
    (g : G) (hg : g∈under m B.tag) (w : W) (hw : P g w) : Span ((spare m B.tag).map (fun i => odd (B.vec i))) (odd w) := by
  apply basis_span_subset P B _ ((inds_nd 5).sublist List.filter_sublist)
  intro i hi
  have ho : m (B.tag i)+1<occ B.tag (B.tag i) := by
    have h : ¬occ B.tag (B.tag i)≤m (B.tag i)+1 := by
      intro h; exact hi (List.mem_filter.mpr ⟨inds_mem 5 i,by simpa using h⟩)
    omega
  have hu : occ B.tag g<m g+1 := by simpa using (List.mem_filter.mp hg).2
  exact underfull_zero P m B hmin i g w hw ho hu

#print axioms spare_length
#print axioms under_mass
#print axioms under_span
end DavenportFamilyACounts19
