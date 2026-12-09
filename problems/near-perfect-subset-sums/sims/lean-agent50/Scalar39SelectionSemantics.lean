import Scalar39GroupProjection

namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- The selected sublists in include/omit order. Repetitions in a value list
    retain all indexed occurrences; on a list of indices they are unique. -/
def selections {A : Type} : List A → Nat → List (List A)
  | [], k => if k=0 then [[]] else []
  | x::xs, k => if k=0 then selections xs 0 else
      selections xs k ++ (selections xs (k-1)).map (fun ys => x::ys)

theorem selections_zero {A : Type} (xs : List A) : selections xs 0=[[]] := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simpa [selections] using ih

theorem selections_mem {A : Type} (xs ys : List A) (k : Nat) :
    ys∈selections xs k ↔ ys.Sublist xs ∧ ys.length=k := by
  induction xs generalizing ys k with
  | nil =>
    cases ys <;> by_cases hk:k=0 <;> simp [selections,hk] <;> omega
  | cons x xs ih =>
    by_cases hk:k=0
    · subst k; cases ys <;> simp [selections_zero]
    · rw [selections,if_neg hk,List.mem_append,List.mem_map,ih,List.sublist_cons_iff]
      constructor
      · rintro (⟨hs,hl⟩|⟨zs,hz,rfl⟩)
        · exact ⟨Or.inl hs,hl⟩
        · have hh := (ih zs (k-1)).mp hz
          exact ⟨Or.inr ⟨zs,rfl,hh.1⟩,by simp; omega⟩
      · rintro ⟨(hs|⟨zs,rfl,hs⟩),hl⟩
        · exact Or.inl ⟨hs,hl⟩
        · exact Or.inr ⟨zs,(ih zs (k-1)).mpr ⟨hs,by simp at hl; omega⟩,rfl⟩

theorem selections_nodup {A : Type} (xs : List A) (hn:xs.Nodup) (k : Nat) :
    (selections xs k).Nodup := by
  induction xs generalizing k with
  | nil => by_cases hk:k=0 <;> simp [selections,hk]
  | cons x xs ih =>
    obtain ⟨hx,ht⟩ := List.nodup_cons.mp hn
    by_cases hk:k=0
    · subst k; simp [selections_zero]
    · rw [selections,if_neg hk,List.nodup_append]
      refine ⟨ih ht k,?_,?_⟩
      · apply List.Pairwise.map (fun ys => x::ys) _ (ih ht (k-1))
        intro a b hab he; exact hab (List.cons.inj he).2
      · intro a ha b hb he
        obtain ⟨bs,hbs,rfl⟩ := List.mem_map.mp hb
        have hs := ((selections_mem xs a k).mp ha).1
        have hm : x∈a := by rw [he]; simp
        exact hx (hs.subset hm)

theorem selections_map {A B : Type} (f : A → B) (xs : List A) (k : Nat) :
    selections (xs.map f) k=(selections xs k).map (List.map f) := by
  induction xs generalizing k with
  | nil => by_cases hk:k=0 <;> simp [selections,hk]
  | cons x xs ih =>
    by_cases hk:k=0
    · subst k; simp [selections_zero]
    · simp [selections,hk,ih,List.map_map,Function.comp_def]

/-- The group sum in increasing index order. Associativity and commutativity
    identify it with the usual sum of a subset in an abelian group. -/
def sumIn {G : Type} (zero : G) (add : G → G → G) : List G → G
  | [] => zero
  | x::xs => add x (sumIn zero add xs)

theorem groupSums_selections {G : Type} (zero : G) (add : G → G → G) (xs : List G) (k : Nat) :
    indexedGroupSums zero add xs k=(selections xs k).map (sumIn zero add) := by
  induction xs generalizing k with
  | nil => by_cases hk:k=0 <;> simp [indexedGroupSums,selections,hk,sumIn]
  | cons x xs ih =>
    by_cases hk:k=0
    · subst k; simpa [indexedGroupSums,selections] using ih 0
    · simp [indexedGroupSums,selections,hk,ih,List.map_map,Function.comp_def,sumIn]

/-- Subsets are represented by increasing sublists of [0,...,n-1]. -/
def indexSubsets (n k : Nat) : List (List Nat) := selections (List.range n) k

theorem indexSubsets_exact (n k : Nat) (is : List Nat) :
    is∈indexSubsets n k ↔ is.Sublist (List.range n) ∧ is.length=k := selections_mem _ _ _

theorem indexSubsets_unique (n k : Nat) : (indexSubsets n k).Nodup := selections_nodup _ List.nodup_range _

theorem range_getD {G : Type} (xs : List G) (zero : G) : (List.range xs.length).map (fun i => xs.getD i zero)=xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [List.length_cons,List.range_succ_eq_map,List.map_cons,List.map_map]
    simp only [Function.comp_def,List.getD_cons_zero,List.getD_cons_succ]
    rw [ih]

/-- The exact group sum list is a map over all distinct index subsets.
    In particular, equal projected labels never collapse two selections. -/
theorem groupSums_indexSubsets {G : Type} (zero : G) (add : G → G → G) (xs : List G) (k : Nat) :
    indexedGroupSums zero add xs k = (indexSubsets xs.length k).map
      (fun is => sumIn zero add (is.map (fun i => xs.getD i zero))) := by
  rw [groupSums_selections]
  conv => lhs; arg 2; arg 1; rw [← range_getD xs zero]
  rw [selections_map,List.map_map]
  rfl

theorem count_map_unique_on {A B : Type} [DecidableEq A] [DecidableEq B]
    (f : A → B) (xs : List A) (a : A) (y : B)
    (h:∀ b∈xs,f b=y ↔ b=a) : (xs.map f).count y=xs.count a := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have he := h x (by simp)
    simp only [List.map_cons,List.count_cons,ih (fun b hb => h b (by simp [hb]))]
    by_cases hx:x=a
    · have hxy := he.mpr hx; subst x; simp [hxy]
    · have hxy : f x≠y := fun hf => hx (he.mp hf); simp [hx,hxy]

/-- The bijection condition on index subsets in the original problem
    entails the exact once-only enumeration premise of the quotient theorem. -/
theorem perfect_index_perm {G : Type} [DecidableEq G] (zero : G) (add : G → G → G)
    (basis univ : List G) (k : Nat) (hu:∀ g,univ.count g=1)
    (hperfect:∀ g,∃ is : List Nat,is.Sublist (List.range basis.length) ∧ is.length=k ∧
      sumIn zero add (is.map (fun i => basis.getD i zero))=g ∧
      ∀ js : List Nat,js.Sublist (List.range basis.length) → js.length=k →
        sumIn zero add (js.map (fun i => basis.getD i zero))=g → js=is) :
    (indexedGroupSums zero add basis k).Perm univ := by
  rw [groupSums_indexSubsets]
  apply List.perm_iff_count.mpr
  intro g
  obtain ⟨is,hs,hl,hg,huniq⟩ := hperfect g
  rw [hu,count_map_unique_on _ _ is g]
  · letI : BEq (List Nat) := instBEqOfDecidableEq
    have hc := (indexSubsets_unique basis.length k).count (a:=is)
    have hm := (indexSubsets_exact _ _ _).mpr ⟨hs,hl⟩
    simpa [hm] using hc
  · intro js hj
    obtain ⟨hsub,hlen⟩ := (indexSubsets_exact _ _ _).mp hj
    constructor
    · exact huniq js hsub hlen
    · intro he; simpa [he] using hg

/-- Scalar obstruction stated from the actual unique-subset property,
    rather than an assumed count vector or quotient uniformity. -/
theorem perfect39_unique_subsets_quotient {G : Type} [DecidableEq G]
    (zero : G) (add : G → G → G) (neg : G → G)
    (ha:∀ x y z,add (add x y) z=add x (add y z)) (hz:∀ x,add zero x=x)
    (hnl:∀ x,add (neg x) x=zero) (hnr:∀ x,add x (neg x)=zero)
    (q : G → Nat) (hqv:∀ x,q x<11) (hq0:q zero=0)
    (hqadd:∀ x y,q (add x y)=(q x+q y)%11) (hqs:∀ y<11,∃ x,q x=y)
    (basis univ : List G) (hm:basis.length=78) (hu:∀ x,univ.count x=1)
    (hperfect:∀ g,∃ is : List Nat,is.Sublist (List.range basis.length) ∧ is.length=39 ∧
      sumIn zero add (is.map (fun i => basis.getD i zero))=g ∧
      ∀ js : List Nat,js.Sublist (List.range basis.length) → js.length=39 →
        sumIn zero add (js.map (fun i => basis.getD i zero))=g → js=is) :
    ∃ c<11,∀ x<11,(basis.map q).count x=(if x=c then 8 else 7) :=
  perfect39_group_quotient zero add neg ha hz hnl hnr q hqv hq0 hqadd hqs basis univ hm hu
    (perfect_index_perm zero add basis univ 39 hu hperfect)

#print axioms indexSubsets_exact
#print axioms indexSubsets_unique
#print axioms groupSums_indexSubsets
#print axioms perfect_index_perm
#print axioms perfect39_unique_subsets_quotient
end Scalar39Agent50
