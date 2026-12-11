import Std
set_option linter.constructorNameAsVariable false
namespace StarForce15

def Closed {V : Type} (E : V → V → Prop) (X : V → Prop) : Prop :=
  ∀ u v, X u → E u v → (∀ w, E u w → w ≠ v → X w) → X v

def Forces {V : Type} (E : V → V → Prop) (B : List V) : Prop :=
  ∀ X : V → Prop, Closed E X → (∀ v ∈ B, X v) → ∀ v, X v

def Total {V : Type} (E : V → V → Prop) (B : List V) : Prop :=
  ∀ v ∈ B, ∃ u ∈ B, E v u

def Independent {V : Type} (E : V → V → Prop) (S : List V) : Prop :=
  ∀ u v, u ∉ S → v ∉ S → ¬ E u v

def StarFree {V : Type} (E : V → V → Prop) (r : Nat) : Prop :=
  ∀ u (xs : List V), xs.Nodup → (∀ v ∈ xs, E u v) →
  (∀ a ∈ xs, ∀ b ∈ xs, ¬ E a b) → xs.length < r

def UniqueOutside {V : Type} (E : V → V → Prop) (S A : List V) (u : V) : Prop :=
  ∀ x y, E u x → E u y → x ∉ S → y ∉ S → x ∉ A → y ∉ A → x = y

theorem unique_mono {V : Type} {E : V → V → Prop} {S A B : List V} {u : V}
    (h : UniqueOutside E S A u) (hAB : A ⊆ B) : UniqueOutside E S B u := by
  intro x y hux huy hx hy hx' hy'
  exact h x y hux huy hx hy (fun hxA => hx' (hAB hxA)) (fun hyA => hy' (hAB hyA))

noncomputable def neigh {n : Nat} (E : Fin n → Fin n → Prop) (S : List (Fin n)) (u : Fin n) : List (Fin n) := by
  classical
  exact (List.finRange n).filter (fun v => decide (v ∉ S ∧ E u v))

theorem mem_neigh {n : Nat} {E : Fin n → Fin n → Prop} {S : List (Fin n)} {u v : Fin n} :
    v ∈ neigh E S u ↔ v ∉ S ∧ E u v := by
  classical
  simp [neigh]

theorem neigh_nodup {n : Nat} (E : Fin n → Fin n → Prop) (S : List (Fin n)) (u : Fin n) :
    (neigh E S u).Nodup := by
  classical
  unfold neigh
  exact (List.nodup_finRange n).filter _

theorem neigh_bound {n r : Nat} {E : Fin n → Fin n → Prop} {S : List (Fin n)}
    (hi : Independent E S) (hf : StarFree E r) (u : Fin n) :
    (neigh E S u).length < r :=
  hf u _ (neigh_nodup E S u) (fun _v hv => (mem_neigh.mp hv).2)
    (fun a ha b hb => hi a b (mem_neigh.mp ha).1 (mem_neigh.mp hb).1)

theorem tail_omits_at_most_one {V : Type} (xs : List V) :
    ∀ x y, x ∈ xs → y ∈ xs → x ∉ xs.tail → y ∉ xs.tail → x = y := by
  cases xs with
  | nil => simp
  | cons a xs =>
    intro x y hx hy hx' hy'
    simp only [List.mem_cons] at hx hy
    have e1 : x = a := hx.resolve_right hx'
    have e2 : y = a := hy.resolve_right hy'
    exact e1.trans e2.symm

theorem erase_omits_at_most_one {V : Type} [BEq V] [LawfulBEq V] (xs : List V) (a : V) :
    ∀ x y, x ∈ xs → y ∈ xs → x ∉ xs.erase a → y ∉ xs.erase a → x = y := by
  intro x y hx hy hx' hy'
  have e1 : x = a := Classical.byContradiction (fun h => hx' ((List.mem_erase_of_ne h).mpr hx))
  have e2 : y = a := Classical.byContradiction (fun h => hy' ((List.mem_erase_of_ne h).mpr hy))
  exact e1.trans e2.symm

theorem other_member {V : Type} (xs : List V) (hn : xs.Nodup) (hl : 2 ≤ xs.length) (z : V) :
    ∃ x ∈ xs, x ≠ z := by
  classical
  apply Classical.byContradiction
  intro h
  have hs : xs ⊆ [z] := by
    intro x hx
    have he : x = z := Classical.byContradiction (fun hnz => h ⟨x,hx,hnz⟩)
    simp [he]
  have hh := hn.length_le_of_subset hs
  simp at hh
  omega

theorem full_has_common {n r : Nat} {E : Fin n → Fin n → Prop} {S : List (Fin n)}
    (hs : ∀ a b, E a b → E b a) (hirr : ∀ a, ¬ E a a)
    (hi : Independent E S) (hf : StarFree E r) {u v : Fin n}
    (hv : v ∈ S) (huv : E u v) (hlen : (neigh E S u).length + 1 = r) :
    ∃ z ∈ neigh E S u, z ∈ neigh E S v := by
  classical
  apply Classical.byContradiction
  intro h
  have hnot : ∀ z ∈ neigh E S u, ¬ E v z := by
    intro z hz hvz
    exact h ⟨z,hz,mem_neigh.mpr ⟨(mem_neigh.mp hz).1,hvz⟩⟩
  have hnd : (v :: neigh E S u).Nodup := by
    apply List.nodup_cons.mpr
    exact ⟨fun h => (mem_neigh.mp h).1 hv, neigh_nodup E S u⟩
  have hN : ∀ x ∈ v :: neigh E S u, E u x := by
    intro x hx
    rcases List.mem_cons.mp hx with e | e
    · simpa [e] using huv
    · exact (mem_neigh.mp e).2
  have hI : ∀ a ∈ v :: neigh E S u, ∀ b ∈ v :: neigh E S u, ¬ E a b := by
    intro a ha b hb
    rcases List.mem_cons.mp ha with e | e <;> rcases List.mem_cons.mp hb with f | f
    · subst a; subst b; exact hirr v
    · subst a; exact hnot b f
    · subst b; exact fun h => hnot a e (hs _ _ h)
    · exact hi a b (mem_neigh.mp e).1 (mem_neigh.mp f).1
  have hh := hf u _ hnd hN hI
  simp only [List.length_cons] at hh
  omega

theorem local_seeds {n r : Nat} (E : Fin n → Fin n → Prop) (S : List (Fin n))
    (hr : 3 ≤ r) (hs : ∀ a b, E a b → E b a) (hirr : ∀ a, ¬ E a a)
    (hi : Independent E S) (hf : StarFree E r)
    {u v : Fin n} (hu : u ∈ S) (hv : v ∈ S) (huv : E u v) :
    ∃ A : List (Fin n), A.length ≤ 2*r-5 ∧
      (∀ a ∈ A, ∃ w ∈ S, E a w) ∧
      UniqueOutside E S A u ∧ UniqueOutside E S A v := by
  classical
  let U := neigh E S u
  let V := neigh E S v
  have hU : U.length < r := neigh_bound hi hf u
  have hV : V.length < r := neigh_bound hi hf v
  by_cases hfull : U.length + 1 = r ∧ V.length + 1 = r
  · obtain ⟨z,hzU,hzV⟩ := full_has_common hs hirr hi hf hv huv hfull.1
    obtain ⟨x,hxU,hxz⟩ := other_member U (neigh_nodup E S u) (by omega) z
    obtain ⟨y,hyV,hyz⟩ := other_member V (neigh_nodup E S v) (by omega) z
    let A := U.erase x ++ (V.erase y).erase z
    have hzx : z ∈ U.erase x := (List.mem_erase_of_ne (Ne.symm hxz)).mpr hzU
    have hzy : z ∈ V.erase y := (List.mem_erase_of_ne (Ne.symm hyz)).mpr hzV
    have hUl := List.length_erase_of_mem hxU
    have hVl := List.length_erase_of_mem hyV
    have hVl' := List.length_erase_of_mem hzy
    have hAl : A.length ≤ 2*r-5 := by
      simp only [A, List.length_append, hUl, hVl', hVl]
      omega
    have hUsub : U.erase x ⊆ A := by intro a ha; exact List.mem_append.mpr (Or.inl ha)
    have hVsub : V.erase y ⊆ A := by
      intro a ha
      by_cases e : a = z
      · subst a; exact hUsub hzx
      · exact List.mem_append.mpr (Or.inr ((List.mem_erase_of_ne e).mpr ha))
    refine ⟨A,hAl,?_,?_,?_⟩
    · intro a ha
      rcases List.mem_append.mp ha with h | h
      · exact ⟨u,hu,hs _ _ (mem_neigh.mp (List.mem_of_mem_erase h)).2⟩
      · exact ⟨v,hv,hs _ _ (mem_neigh.mp (List.mem_of_mem_erase (List.mem_of_mem_erase h))).2⟩
    · apply unique_mono (A := U.erase x) _ hUsub
      intro a b hua hub ha hb ha' hb'
      exact erase_omits_at_most_one U x a b (mem_neigh.mpr ⟨ha,hua⟩)
        (mem_neigh.mpr ⟨hb,hub⟩) ha' hb'
    · apply unique_mono (A := V.erase y) _ hVsub
      intro a b hva hvb ha hb ha' hb'
      exact erase_omits_at_most_one V y a b (mem_neigh.mpr ⟨ha,hva⟩)
        (mem_neigh.mpr ⟨hb,hvb⟩) ha' hb'
  · let A := U.tail ++ V.tail
    have hAl : A.length ≤ 2*r-5 := by
      simp only [A, List.length_append, List.length_tail]
      by_cases h : U.length+1 = r
      · have hv' : V.length+1 ≠ r := fun hv => hfull ⟨h,hv⟩
        omega
      · omega
    have hUsub : U.tail ⊆ A := by intro a ha; exact List.mem_append.mpr (Or.inl ha)
    have hVsub : V.tail ⊆ A := by intro a ha; exact List.mem_append.mpr (Or.inr ha)
    refine ⟨A,hAl,?_,?_,?_⟩
    · intro a ha
      rcases List.mem_append.mp ha with h | h
      · exact ⟨u,hu,hs _ _ (mem_neigh.mp (List.mem_of_mem_tail h)).2⟩
      · exact ⟨v,hv,hs _ _ (mem_neigh.mp (List.mem_of_mem_tail h)).2⟩
    · apply unique_mono (A := U.tail) _ hUsub
      intro a b hua hub ha hb ha' hb'
      exact tail_omits_at_most_one U a b (mem_neigh.mpr ⟨ha,hua⟩)
        (mem_neigh.mpr ⟨hb,hub⟩) ha' hb'
    · apply unique_mono (A := V.tail) _ hVsub
      intro a b hva hvb ha hb ha' hb'
      exact tail_omits_at_most_one V a b (mem_neigh.mpr ⟨ha,hva⟩)
        (mem_neigh.mpr ⟨hb,hvb⟩) ha' hb'

def endpoints {V : Type} (M : List (V × V)) : List V :=
  M.flatMap (fun p => [p.1,p.2])

theorem endpoints_length {V : Type} (M : List (V × V)) :
    (endpoints M).length = 2*M.length := by
  induction M with
  | nil => simp [endpoints]
  | cons p M ih =>
    simp [endpoints, List.flatMap_cons] at *
    omega

theorem all_extra {n r : Nat} (E : Fin n → Fin n → Prop) (S : List (Fin n))
    (hr : 3 ≤ r) (hs : ∀ a b, E a b → E b a) (hirr : ∀ a, ¬ E a a)
    (hi : Independent E S) (hf : StarFree E r)
    (M : List (Fin n × Fin n))
    (hM : ∀ p ∈ M, p.1 ∈ S ∧ p.2 ∈ S ∧ E p.1 p.2) :
    ∃ A : List (Fin n), A.length ≤ (2*r-5)*M.length ∧
      (∀ a ∈ A, ∃ w ∈ S, E a w) ∧
      (∀ p ∈ M, UniqueOutside E S A p.1 ∧ UniqueOutside E S A p.2) := by
  induction M with
  | nil => exact ⟨[], by simp, by simp, by simp⟩
  | cons p M ih =>
    have hp := hM p (by simp)
    obtain ⟨A,hAl,hAa,hAu,hAv⟩ := local_seeds E S hr hs hirr hi hf hp.1 hp.2.1 hp.2.2
    obtain ⟨B,hBl,hBa,hB⟩ := ih (fun q hq => hM q (by simp [hq]))
    refine ⟨A++B,?_,?_,?_⟩
    · rw [List.length_append, List.length_cons, Nat.mul_succ]
      omega
    · intro a ha
      exact (List.mem_append.mp ha).elim (hAa a) (hBa a)
    · intro q hq
      rcases List.mem_cons.mp hq with e | e
      · subst q
        exact ⟨unique_mono hAu (fun a ha => List.mem_append.mpr (Or.inl ha)),
          unique_mono hAv (fun a ha => List.mem_append.mpr (Or.inl ha))⟩
      · exact ⟨unique_mono (hB q e).1 (fun a ha => List.mem_append.mpr (Or.inr ha)),
          unique_mono (hB q e).2 (fun a ha => List.mem_append.mpr (Or.inr ha))⟩

theorem endpoint_total {n : Nat} (E : Fin n → Fin n → Prop) (M : List (Fin n × Fin n))
    (hs : ∀ a b, E a b → E b a) (hM : ∀ p ∈ M, E p.1 p.2) :
    Total E (endpoints M) := by
  intro v hv
  obtain ⟨p,hp,hvp⟩ := List.mem_flatMap.mp hv
  simp at hvp
  rcases hvp with e | e
  · subst v
    exact ⟨p.2,List.mem_flatMap.mpr ⟨p,hp,by simp⟩,hM p hp⟩
  · subst v
    exact ⟨p.1,List.mem_flatMap.mpr ⟨p,hp,by simp⟩,hs _ _ (hM p hp)⟩

theorem matched_cover_bound {n r : Nat} (E : Fin n → Fin n → Prop)
    (hr : 3 ≤ r) (hs : ∀ a b, E a b → E b a) (hirr : ∀ a, ¬ E a a)
    (hiso : ∀ v, ∃ u, E v u) (hf : StarFree E r)
    (M : List (Fin n × Fin n)) (hM : ∀ p ∈ M, E p.1 p.2)
    (hi : Independent E (endpoints M)) :
    ∃ B : List (Fin n), B.Nodup ∧ (endpoints M ⊆ B) ∧
      Total E B ∧ Forces E B ∧ B.length ≤ (2*r-3)*M.length := by
  classical
  let S := endpoints M
  have hMS : ∀ p ∈ M, p.1 ∈ S ∧ p.2 ∈ S ∧ E p.1 p.2 := by
    intro p hp
    exact ⟨List.mem_flatMap.mpr ⟨p,hp,by simp⟩,
      List.mem_flatMap.mpr ⟨p,hp,by simp⟩,hM p hp⟩
  obtain ⟨A,hAl,hAa,hA⟩ := all_extra E S hr hs hirr hi hf M hMS
  let B := (List.finRange n).filter (fun v => decide (v ∈ S ++ A))
  have hmem : ∀ v, v ∈ B ↔ v ∈ S ++ A := by
    intro v; simp [B]
  have hnd : B.Nodup := (List.nodup_finRange n).filter _
  have hsubS : S ⊆ B := fun _ h => (hmem _).mpr (List.mem_append.mpr (Or.inl h))
  have hsubA : A ⊆ B := fun _ h => (hmem _).mpr (List.mem_append.mpr (Or.inr h))
  have hlen : B.length ≤ (S++A).length := hnd.length_le_of_subset (fun _ h => (hmem _).mp h)
  have hSlen : S.length = 2*M.length := endpoints_length M
  have hco : 2+(2*r-5) = 2*r-3 := by omega
  have hcap : B.length ≤ (2*r-3)*M.length := by
    rw [List.length_append,hSlen] at hlen
    calc
      B.length ≤ 2*M.length + A.length := hlen
      _ ≤ 2*M.length + (2*r-5)*M.length := Nat.add_le_add_left hAl _
      _ = (2*r-3)*M.length := by rw [← Nat.add_mul,hco]
  refine ⟨B,hnd,hsubS,?_,?_,hcap⟩
  · intro v hv
    rcases List.mem_append.mp ((hmem v).mp hv) with h | h
    · obtain ⟨u,hu,he⟩ := endpoint_total E M hs hM v h
      exact ⟨u,hsubS hu,he⟩
    · obtain ⟨u,hu,he⟩ := hAa v h
      exact ⟨u,hsubS hu,he⟩
  · intro X hX hXB v
    by_cases hv : v ∈ B
    · exact hXB v hv
    have hvS : v ∉ S := fun h => hv (hsubS h)
    have hvA : v ∉ A := fun h => hv (hsubA h)
    obtain ⟨u,hvu⟩ := hiso v
    have huS : u ∈ S := Classical.byContradiction (fun h => hi v u hvS h hvu)
    obtain ⟨p,hp,hup⟩ := List.mem_flatMap.mp huS
    have hunique : UniqueOutside E S A u := by
      simp at hup
      rcases hup with e | e
      · exact e.symm ▸ (hA p hp).1
      · exact e.symm ▸ (hA p hp).2
    apply hX u v (hXB u (hsubS huS)) (hs _ _ hvu)
    intro w huw hne
    by_cases hw : w ∈ B
    · exact hXB w hw
    exact False.elim (hne (hunique w v huw (hs _ _ hvu)
      (fun h => hw (hsubS h)) hvS (fun h => hw (hsubA h)) hvA))

#print axioms full_has_common
#print axioms local_seeds
#print axioms all_extra
#print axioms matched_cover_bound

section Sharp

inductive FanV (m : Nat) where
  | u | v | z
  | left (i : Fin m)
  | right (i : Fin m)
  deriving DecidableEq

namespace FanV
variable {m : Nat}

def adj : FanV m → FanV m → Prop
  | .u, .v | .v, .u | .u, .z | .z, .u | .v, .z | .z, .v => True
  | .u, .left _ | .left _, .u | .v, .right _ | .right _, .v => True
  | _, _ => False

theorem symm (a b : FanV m) (h : adj a b) : adj b a := by
  cases a <;> cases b <;> simp_all [adj]

theorem irreflexive (a : FanV m) : ¬ adj a a := by cases a <;> simp [adj]

theorem no_isolates (a : FanV m) : ∃ b, adj a b := by
  cases a with
  | u => exact ⟨.v,trivial⟩
  | v => exact ⟨.u,trivial⟩
  | z => exact ⟨.u,trivial⟩
  | left _ => exact ⟨.u,trivial⟩
  | right _ => exact ⟨.v,trivial⟩

theorem cover : Independent (@adj m) [.u,.v] := by
  intro a b ha hb
  cases a <;> cases b <;> simp_all [adj]

def lefts (m : Nat) : List (FanV m) := (List.finRange m).map .left
def rights (m : Nat) : List (FanV m) := (List.finRange m).map .right
def vertices (m : Nat) : List (FanV m) := [.u,.v,.z] ++ lefts m ++ rights m

theorem map_nodup {A B : Type} (f : A → B) (hf : ∀ a b, f a = f b → a = b)
    (xs : List A) (hn : xs.Nodup) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.nodup_cons] at hn
    simp only [List.map_cons,List.nodup_cons]
    refine ⟨?_,ih hn.2⟩
    intro h
    obtain ⟨b,hb,he⟩ := List.mem_map.mp h
    exact hn.1 (hf b a he ▸ hb)

theorem left_nodup (m : Nat) : (lefts m).Nodup :=
  map_nodup FanV.left (fun a b h => by cases h; rfl) _ (List.nodup_finRange m)

theorem right_nodup (m : Nat) : (rights m).Nodup :=
  map_nodup FanV.right (fun a b h => by cases h; rfl) _ (List.nodup_finRange m)

theorem vertices_nodup (m : Nat) : (vertices m).Nodup := by
  unfold vertices
  rw [List.nodup_append,List.nodup_append]
  refine ⟨⟨by simp,left_nodup m,?_⟩,right_nodup m,?_⟩
  · intro a ha b hb
    obtain ⟨i,_,he⟩ := List.mem_map.mp hb
    subst b
    simp at ha
    rcases ha with e | e | e <;> simp [e]
  · intro a ha b hb
    obtain ⟨i,_,he⟩ := List.mem_map.mp hb
    subst b
    rcases List.mem_append.mp ha with h | h
    · simp at h
      rcases h with e | e | e <;> simp [e]
    · obtain ⟨j,_,he⟩ := List.mem_map.mp h
      subst a
      simp

theorem mem_vertices (a : FanV m) : a ∈ vertices m := by
  cases a with
  | u => simp [vertices]
  | v => simp [vertices]
  | z => simp [vertices]
  | left i => simp [vertices,lefts,List.mem_finRange]
  | right i => simp [vertices,rights,List.mem_finRange]

theorem vertices_length (m : Nat) : (vertices m).length = 2*m+3 := by
  simp [vertices,lefts,rights]
  omega

theorem star_free (m : Nat) (hm : 2 ≤ m) : StarFree (@adj m) (m+2) := by
  classical
  intro a xs hn hN hI
  cases a with
  | u =>
    by_cases hv : FanV.v ∈ xs
    · have hz : FanV.z ∉ xs := fun h => hI .v hv .z h trivial
      have hsub : xs ⊆ FanV.v :: lefts m := by
        intro x hx
        have h := hN x hx
        cases x <;> simp_all [adj,lefts,List.mem_finRange]
      have h := hn.length_le_of_subset hsub
      simp [lefts] at h
      omega
    · have hsub : xs ⊆ FanV.z :: lefts m := by
        intro x hx
        have h := hN x hx
        cases x <;> simp_all [adj,lefts,List.mem_finRange]
      have h := hn.length_le_of_subset hsub
      simp [lefts] at h
      omega
  | v =>
    by_cases hu : FanV.u ∈ xs
    · have hz : FanV.z ∉ xs := fun h => hI .u hu .z h trivial
      have hsub : xs ⊆ FanV.u :: rights m := by
        intro x hx
        have h := hN x hx
        cases x <;> simp_all [adj,rights,List.mem_finRange]
      have h := hn.length_le_of_subset hsub
      simp [rights] at h
      omega
    · have hsub : xs ⊆ FanV.z :: rights m := by
        intro x hx
        have h := hN x hx
        cases x <;> simp_all [adj,rights,List.mem_finRange]
      have h := hn.length_le_of_subset hsub
      simp [rights] at h
      omega
  | z =>
    have hsub : xs ⊆ [FanV.u,FanV.v] := by
      intro x hx
      have h := hN x hx
      cases x <;> simp_all [adj]
    have h := hn.length_le_of_subset hsub
    simp at h
    omega
  | left i =>
    have hsub : xs ⊆ [FanV.u] := by
      intro x hx
      have h := hN x hx
      cases x <;> simp_all [adj]
    have h := hn.length_le_of_subset hsub
    simp at h
    omega
  | right i =>
    have hsub : xs ⊆ [FanV.v] := by
      intro x hx
      have h := hN x hx
      cases x <;> simp_all [adj]
    have h := hn.length_le_of_subset hsub
    simp at h
    omega

end FanV

theorem forces_hits_fort {V : Type} {E : V → V → Prop} {B : List V} (hB : Forces E B)
    (F : V → Prop) (hF : ∃ v, F v)
    (hfort : ∀ u v, ¬ F u → F v → E u v → ∃ w, F w ∧ w ≠ v ∧ E u w) :
    ∃ v ∈ B, F v := by
  classical
  apply Classical.byContradiction
  intro hn
  have hc : Closed E (fun v => ¬ F v) := by
    intro u v hu huv hall hv
    obtain ⟨w,hw,hne,hew⟩ := hfort u v hu hv huv
    exact hall w hew hne hw
  have hsub : ∀ v ∈ B, ¬ F v := fun v hv hf => hn ⟨v,hv,hf⟩
  obtain ⟨v,hv⟩ := hF
  exact hB _ hc hsub v hv

theorem no_two_missing_twins {V : Type} {E : V → V → Prop} {B : List V}
    (hB : Forces E B) {a b : V} (hne : a ≠ b)
    (ht : ∀ u, E u a ↔ E u b) (ha : a ∉ B) (hb : b ∉ B) : False := by
  obtain ⟨v,hv,h⟩ := forces_hits_fort hB (fun v => v = a ∨ v = b)
    ⟨a,Or.inl rfl⟩ (by
      intro u v _ hv huv
      rcases hv with e | e
      · subst v; exact ⟨b,Or.inr rfl,Ne.symm hne,(ht u).mp huv⟩
      · subst v; exact ⟨a,Or.inl rfl,hne,(ht u).mpr huv⟩)
  rcases h with e | e
  · exact ha (e ▸ hv)
  · exact hb (e ▸ hv)

namespace FanV
variable {m : Nat}

theorem left_missing_unique {B : List (FanV m)} (hB : Forces adj B)
    {i j : Fin m} (hi : FanV.left i ∉ B) (hj : FanV.left j ∉ B) : i = j := by
  apply Classical.byContradiction
  intro hne
  exact no_two_missing_twins hB (fun h => hne (FanV.left.inj h))
    (fun u => by cases u <;> simp [adj]) hi hj

theorem right_missing_unique {B : List (FanV m)} (hB : Forces adj B)
    {i j : Fin m} (hi : FanV.right i ∉ B) (hj : FanV.right j ∉ B) : i = j := by
  apply Classical.byContradiction
  intro hne
  exact no_two_missing_twins hB (fun h => hne (FanV.right.inj h))
    (fun u => by cases u <;> simp [adj]) hi hj

theorem hubs_in_total_force (hm : 2 ≤ m) {B : List (FanV m)}
    (ht : Total adj B) (hf : Forces adj B) : FanV.u ∈ B ∧ FanV.v ∈ B := by
  classical
  let i : Fin m := ⟨0,by omega⟩
  let j : Fin m := ⟨1,by omega⟩
  have hne : i ≠ j := by intro h; have h' := congrArg Fin.val h; simp [i,j] at h'
  constructor
  · apply Classical.byContradiction
    intro hu
    have hh (k : Fin m) : FanV.left k ∉ B := by
      intro hk
      obtain ⟨w,hw,he⟩ := ht (.left k) hk
      cases w <;> simp_all [adj]
    exact hne (left_missing_unique hf (hh i) (hh j))
  · apply Classical.byContradiction
    intro hv
    have hh (k : Fin m) : FanV.right k ∉ B := by
      intro hk
      obtain ⟨w,hw,he⟩ := ht (.right k) hk
      cases w <;> simp_all [adj]
    exact hne (right_missing_unique hf (hh i) (hh j))

theorem no_three_missing {B : List (FanV m)} (hf : Forces adj B)
    {i j : Fin m} (hl : FanV.left i ∉ B) (hr : FanV.right j ∉ B) (hz : FanV.z ∉ B) : False := by
  let F : FanV m → Prop := fun v => v = .left i ∨ v = .right j ∨ v = .z
  have hfort : ∀ u v, ¬ F u → F v → adj u v → ∃ w, F w ∧ w ≠ v ∧ adj u w := by
    intro u v hu hv he
    rcases hv with e | e | e
    · subst v
      cases u <;> simp_all [adj,F]
    · subst v
      cases u <;> simp_all [adj,F]
    · subst v
      cases u <;> simp_all [adj,F]
  obtain ⟨v,hv,hF⟩ := forces_hits_fort hf F ⟨.z,by simp [F]⟩ hfort
  rcases hF with e | e | e
  · exact hl (e ▸ hv)
  · exact hr (e ▸ hv)
  · exact hz (e ▸ hv)

theorem filter_partition {V : Type} (p : V → Bool) (xs : List V) :
    (xs.filter p).length + (xs.filter (fun v => ! p v)).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases h : p a <;> simp [h] <;> omega

theorem sharp_lower (hm : 2 ≤ m) (B : List (FanV m)) (ht : Total adj B) (hf : Forces adj B) :
    2*m+1 ≤ B.length := by
  classical
  have hhub := hubs_in_total_force hm ht hf
  let i0 : Fin m := ⟨0,by omega⟩
  have hl : ∃ i : Fin m, ∀ j, FanV.left j ∉ B → j = i := by
    by_cases h : ∃ i : Fin m, FanV.left i ∉ B
    · obtain ⟨i,hi⟩ := h
      exact ⟨i,fun j hj => left_missing_unique hf hj hi⟩
    · exact ⟨i0,fun j hj => False.elim (h ⟨j,hj⟩)⟩
  have hr : ∃ i : Fin m, ∀ j, FanV.right j ∉ B → j = i := by
    by_cases h : ∃ i : Fin m, FanV.right i ∉ B
    · obtain ⟨i,hi⟩ := h
      exact ⟨i,fun j hj => right_missing_unique hf hj hi⟩
    · exact ⟨i0,fun j hj => False.elim (h ⟨j,hj⟩)⟩
  obtain ⟨i,hi⟩ := hl
  obtain ⟨j,hj⟩ := hr
  let blue := (vertices m).filter (fun v => decide (v ∈ B))
  let white := (vertices m).filter (fun v => ! decide (v ∈ B))
  have hbn : blue.Nodup := (vertices_nodup m).filter _
  have hwn : white.Nodup := (vertices_nodup m).filter _
  have hbm : ∀ v, v ∈ blue ↔ v ∈ B := by intro v; simp [blue,mem_vertices]
  have hwm : ∀ v, v ∈ white ↔ v ∉ B := by intro v; simp [white,mem_vertices]
  have hwl : white.length ≤ 2 := by
    by_cases hz : FanV.z ∈ B
    · have hs : white ⊆ [FanV.left i,FanV.right j] := by
        intro a ha
        have h := (hwm a).mp ha
        cases a with
        | u => exact False.elim (h hhub.1)
        | v => exact False.elim (h hhub.2)
        | z => exact False.elim (h hz)
        | left k => simp [hi k h]
        | right k => simp [hj k h]
      have h := hwn.length_le_of_subset hs
      simpa using h
    · by_cases hL : ∃ k : Fin m, FanV.left k ∉ B
      · obtain ⟨k,hk⟩ := hL
        have hR : ∀ l : Fin m, FanV.right l ∈ B :=
          fun l => Classical.byContradiction (fun h => no_three_missing hf hk h hz)
        have hs : white ⊆ [FanV.z,FanV.left i] := by
          intro a ha
          have h := (hwm a).mp ha
          cases a with
          | u => exact False.elim (h hhub.1)
          | v => exact False.elim (h hhub.2)
          | z => simp
          | left k => simp [hi k h]
          | right l => exact False.elim (h (hR l))
        have h := hwn.length_le_of_subset hs
        simpa using h
      · have hs : white ⊆ [FanV.z,FanV.right j] := by
          intro a ha
          have h := (hwm a).mp ha
          cases a with
          | u => exact False.elim (h hhub.1)
          | v => exact False.elim (h hhub.2)
          | z => simp
          | left k => exact False.elim (hL ⟨k,h⟩)
          | right l => simp [hj l h]
        have h := hwn.length_le_of_subset hs
        simpa using h
  have hbl := hbn.length_le_of_subset (fun a h => (hbm a).mp h)
  have he : blue.length+white.length=2*m+3 := by
    have h := filter_partition (fun v => decide (v ∈ B)) (vertices m)
    simpa [blue,white,vertices_length] using h
  omega

theorem sharp_upper (hm : 2 ≤ m) :
    ∃ B : List (FanV m), B.Nodup ∧ Total adj B ∧ Forces adj B ∧ B.length = 2*m+1 := by
  classical
  let i : Fin m := ⟨0,by omega⟩
  let B := (vertices m).filter (fun v => decide (v ≠ FanV.left i ∧ v ≠ FanV.right i))
  have hmem : ∀ v, v ∈ B ↔ v ≠ FanV.left i ∧ v ≠ FanV.right i := by
    intro v; simp [B,mem_vertices]
  have hnd := (vertices_nodup m).filter (fun v => decide (v ≠ FanV.left i ∧ v ≠ FanV.right i))
  have hU : FanV.u ∈ B := (hmem _).mpr (by simp)
  have hV : FanV.v ∈ B := (hmem _).mpr (by simp)
  have hZ : FanV.z ∈ B := (hmem _).mpr (by simp)
  refine ⟨B,hnd,?_,?_,?_⟩
  · intro v _
    cases v with
    | u => exact ⟨.v,hV,trivial⟩
    | v => exact ⟨.u,hU,trivial⟩
    | z => exact ⟨.u,hU,trivial⟩
    | left _ => exact ⟨.u,hU,trivial⟩
    | right _ => exact ⟨.v,hV,trivial⟩
  · intro X hX hB v
    by_cases hv : v ∈ B
    · exact hB v hv
    · have he : v = FanV.left i ∨ v = FanV.right i := by
        apply Classical.byContradiction
        intro h
        exact hv ((hmem v).mpr ⟨fun e => h (Or.inl e),fun e => h (Or.inr e)⟩)
      rcases he with e | e
      · subst v
        apply hX .u (.left i) (hB .u hU) trivial
        intro w he hn
        apply hB w
        apply (hmem w).mpr
        refine ⟨hn,?_⟩
        intro h
        subst w
        exact he
      · subst v
        apply hX .v (.right i) (hB .v hV) trivial
        intro w he hn
        apply hB w
        apply (hmem w).mpr
        refine ⟨?_,hn⟩
        intro h
        subst w
        exact he
  · let W := (vertices m).filter (fun v => ! decide (v ≠ FanV.left i ∧ v ≠ FanV.right i))
    have hWm (v : FanV m) : v ∈ W ↔ v = FanV.left i ∨ v = FanV.right i := by
      by_cases hl : v = FanV.left i <;> by_cases hr : v = FanV.right i <;>
        simp [W,mem_vertices,hl,hr]
    have hWn : W.Nodup := (vertices_nodup m).filter (fun v => ! decide (v ≠ FanV.left i ∧ v ≠ FanV.right i))
    have h1 := hWn.length_le_of_subset (show W ⊆ [FanV.left i,FanV.right i] from by
      intro a ha; simpa using (hWm a).mp ha)
    have h2 := (show ([FanV.left i,FanV.right i] : List (FanV m)).Nodup by simp).length_le_of_subset
      (show [FanV.left i,FanV.right i] ⊆ W from by intro a ha; exact (hWm a).mpr (by simpa using ha))
    have hWL : W.length = 2 := by simp at h1 h2; omega
    have hp := filter_partition (fun v => decide (v ≠ FanV.left i ∧ v ≠ FanV.right i)) (vertices m)
    have hp' : B.length+W.length=2*m+3 := by simpa [B,W,vertices_length] using hp
    omega

end FanV

#print axioms FanV.star_free
#print axioms FanV.sharp_lower
#print axioms FanV.sharp_upper
end Sharp

end StarForce15
