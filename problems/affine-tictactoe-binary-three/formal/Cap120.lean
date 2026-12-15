import Counting120
namespace Defense120
set_option linter.unusedSimpArgs false

abbrev Tri := Fin 8 × Fin 8 × Fin 8

def idxs (t : Tri) : List (Fin 8) := [t.1,t.2.1,t.2.2]
def validTri (t : Tri) : Prop := t.1 < t.2.1 ∧ t.2.1 < t.2.2

instance (t : Tri) : Decidable (validTri t) := inferInstanceAs (Decidable (t.1 < t.2.1 ∧ t.2.1 < t.2.2))
def triList : List Tri := ((List.finRange 8).flatMap fun a =>
  (List.finRange 8).flatMap fun b => (List.finRange 8).map fun c => (a,b,c)).filter
    (fun t => decide (validTri t))

theorem triList_length : triList.length = 56 := by decide

theorem triList_nodup : triList.Nodup := by decide

theorem triList_valid {t : Tri} (h : t ∈ triList) : validTri t := by
  exact of_decide_eq_true (List.mem_filter.mp h).2

theorem idxs_nodup {t : Tri} (h : validTri t) : (idxs t).Nodup := by
  obtain ⟨a,b,c⟩ := t
  change a < b ∧ b < c at h
  have hab : a ≠ b := by omega
  have hac : a ≠ c := by omega
  have hbc : b ≠ c := by omega
  simp [idxs,hab,hac,hbc]

theorem idxs_ext (t u : Tri) (ht : validTri t) (hu : validTri u)
    (h : ∀ x, x ∈ idxs t ↔ x ∈ idxs u) : t = u := by
  obtain ⟨a,b,c⟩ := t
  obtain ⟨d,e,f⟩ := u
  change a < b ∧ b < c at ht
  change d < e ∧ e < f at hu
  have ha : a = d ∨ a = e ∨ a = f := by simpa [idxs] using (h a).mp (by simp [idxs])
  have hd : d = a ∨ d = b ∨ d = c := by simpa [idxs] using (h d).mpr (by simp [idxs])
  have had : a = d := by omega
  have hc : c = d ∨ c = e ∨ c = f := by simpa [idxs] using (h c).mp (by simp [idxs])
  have hf : f = a ∨ f = b ∨ f = c := by simpa [idxs] using (h f).mpr (by simp [idxs])
  have hcf : c = f := by omega
  have hb : b = d ∨ b = e ∨ b = f := by simpa [idxs] using (h b).mp (by simp [idxs])
  have hbe : b = e := by omega
  subst d; subst e; subst f; rfl

def triSum (v : Fin 8 → BitVec n) (t : Tri) : BitVec n := v t.1 ^^^ v t.2.1 ^^^ v t.2.2

def rest (t : Tri) (p : Fin 8) : Fin 8 × Fin 8 :=
  if p = t.1 then (t.2.1,t.2.2) else if p = t.2.1 then (t.1,t.2.2) else (t.1,t.2.1)

theorem rest_spec (v : Fin 8 → BitVec n) (t : Tri) (p : Fin 8) (ht : validTri t) (hp : p ∈ idxs t) :
    (rest t p).1 ≠ (rest t p).2 ∧
    triSum v t = v p ^^^ v (rest t p).1 ^^^ v (rest t p).2 ∧
    ∀ x, x ∈ idxs t ↔ x = p ∨ x = (rest t p).1 ∨ x = (rest t p).2 := by
  obtain ⟨a,b,c⟩ := t
  change a < b ∧ b < c at ht
  have hab : a ≠ b := by omega
  have hac : a ≠ c := by omega
  have hbc : b ≠ c := by omega
  by_cases hpa : p = a
  · subst p
    simp [rest,triSum,idxs,hbc]
  · by_cases hpb : p = b
    · subst p
      refine ⟨by simp [rest,Ne.symm hab,hac],?_,?_⟩
      · simp [rest,triSum,Ne.symm hab,BitVec.xor_comm (v a) (v b)]
      · intro x; simp [idxs,rest,Ne.symm hab,or_comm,or_left_comm]
    · have hpc : p = c := by simpa [idxs,hpa,hpb] using hp
      subst p
      refine ⟨by simp [rest,Ne.symm hac,Ne.symm hbc,hab],?_,?_⟩
      · simp only [rest,triSum,Ne.symm hac,Ne.symm hbc, ↓reduceIte]
        ac_rfl
      · intro x; simp [idxs,rest,Ne.symm hac,Ne.symm hbc,or_comm,or_left_comm]

-- An affine plane is four distinct points with zero XOR, equivalently equal
-- differences of two disjoint pairs. A plane-free injection has unique pair sums.
def Cap (v : Fin 8 → BitVec n) : Prop :=
  ∀ a b c d, [a,b,c,d].Nodup → v a ^^^ v b ≠ v c ^^^ v d

theorem cap_pair_unique (v : Fin 8 → BitVec n) (hv : ∀ a b, v a = v b → a = b) (hc : Cap v)
    (a b c d : Fin 8) (hab : a ≠ b) (hcd : c ≠ d) (he : v a ^^^ v b = v c ^^^ v d) :
    (a = c ∧ b = d) ∨ (a = d ∧ b = c) := by
  by_cases hac : a = c
  · subst c
    exact Or.inl ⟨rfl,hv _ _ ((BitVec.xor_right_inj _).mp he)⟩
  by_cases had : a = d
  · subst d
    rw [BitVec.xor_comm (v c) (v a)] at he
    exact Or.inr ⟨rfl,hv _ _ ((BitVec.xor_right_inj _).mp he)⟩
  by_cases hbc : b = c
  · subst c
    rw [BitVec.xor_comm (v b) (v d)] at he
    exact Or.inr ⟨hv _ _ ((BitVec.xor_left_inj _).mp he),rfl⟩
  by_cases hbd : b = d
  · subst d
    exact Or.inl ⟨hv _ _ ((BitVec.xor_left_inj _).mp he),rfl⟩
  exact False.elim (hc a b c d (by simp [hab,hac,had,hbc,hbd,hcd]) he)

theorem cap_triple_disj (v : Fin 8 → BitVec n) (hv : ∀ a b, v a = v b → a = b) (hc : Cap v)
    (t u : Tri) (ht : validTri t) (hu : validTri u) (hne : t ≠ u) (he : triSum v t = triSum v u) :
    ∀ p ∈ idxs t, p ∉ idxs u := by
  intro p hpt hpu
  obtain ⟨hat,hsumt,hmt⟩ := rest_spec v t p ht hpt
  obtain ⟨hau,hsumu,hmu⟩ := rest_spec v u p hu hpu
  have he' : v (rest t p).1 ^^^ v (rest t p).2 = v (rest u p).1 ^^^ v (rest u p).2 := by
    rw [hsumt,hsumu,BitVec.xor_assoc,BitVec.xor_assoc] at he
    exact (BitVec.xor_right_inj _).mp he
  apply hne
  apply idxs_ext t u ht hu
  intro x
  rw [hmt,hmu]
  rcases cap_pair_unique v hv hc _ _ _ _ hat hau he' with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · rw [h1,h2]
  · rw [h1,h2]
    simp [or_comm]

theorem cap_triple_outside (v : Fin 8 → BitVec n) (hv : ∀ a b, v a = v b → a = b) (hc : Cap v)
    (t : Tri) (ht : validTri t) (p : Fin 8) : triSum v t ≠ v p := by
  obtain ⟨a,b,c⟩ := t
  change a < b ∧ b < c at ht
  have hab : a ≠ b := by omega
  have hac : a ≠ c := by omega
  have hbc : b ≠ c := by omega
  change v a ^^^ v b ^^^ v c ≠ v p
  intro he
  have he' : v a ^^^ v b = v c ^^^ v p := by
    calc
      _ = (v a ^^^ v b ^^^ v c) ^^^ v c := by rw [BitVec.xor_assoc, BitVec.xor_self, BitVec.xor_zero]
      _ = v p ^^^ v c := by rw [he]
      _ = _ := by ac_rfl
  by_cases hcp : c = p
  · subst p
    rw [BitVec.xor_self] at he'
    exact hab (hv _ _ (BitVec.xor_eq_zero_iff.mp he'))
  rcases cap_pair_unique v hv hc a b c p hab hcp he' with ⟨h1,_⟩ | ⟨_,h2⟩
  · exact hac h1
  · exact hbc h2

def triFiber (v : Fin 8 → BitVec n) (p : BitVec n) : List Tri := triList.filter (fun t => triSum v t == p)

theorem cap_fiber_bound (v : Fin 8 → BitVec n) (hv : ∀ a b, v a = v b → a = b) (hc : Cap v) (p : BitVec n) :
    (triFiber v p).length ≤ 2 := by
  let l := triFiber v p
  have hn : l.Nodup := triList_nodup.sublist List.filter_sublist
  have hm : ∀ t ∈ l, validTri t ∧ triSum v t = p := by
    intro t ht
    obtain ⟨h1,h2⟩ := List.mem_filter.mp ht
    exact ⟨triList_valid h1,beq_iff_eq.mp h2⟩
  have hd : l.Pairwise (fun t u => ∀ x ∈ idxs t, x ∉ idxs u) := by
    apply List.pairwise_iff_getElem.mpr
    intro i j hi hj hij
    have hne : l[i] ≠ l[j] := (List.pairwise_iff_getElem.mp hn) i j hi hj hij
    have ht := hm l[i] (List.getElem_mem hi)
    have hu := hm l[j] (List.getElem_mem hj)
    exact cap_triple_disj v hv hc _ _ ht.1 hu.1 hne (ht.2.trans hu.2.symm)
  have hall := nodup_flatMap_disj l idxs (fun t ht => idxs_nodup (hm t ht).1) hd
  have hle : (l.flatMap idxs).length ≤ (List.finRange 8).length :=
    hall.length_le_of_subset (fun x _ => List.mem_finRange x)
  rw [length_flatMap_constant l idxs 3 (fun _ _ => rfl)] at hle
  simp at hle
  change l.length ≤ 2
  omega

theorem cap_fiber_outside (v : Fin 8 → BitVec n) (hv : ∀ a b, v a = v b → a = b) (hc : Cap v) (p : Fin 8) :
    (triFiber v (v p)).length = 0 := by
  apply List.length_eq_zero_iff.mpr
  cases h : triFiber v (v p) with
  | nil => rfl
  | cons t ts =>
    have ht : t ∈ triFiber v (v p) := by rw [h]; simp
    obtain ⟨ht1,ht2⟩ := List.mem_filter.mp ht
    exact False.elim (cap_triple_outside v hv hc t (triList_valid ht1) p (beq_iff_eq.mp ht2))

-- 56 triples, no triple sum in the 8 chosen points, and at most two
-- disjoint triples per remaining point. Hence 56 ≤ 2·24 is impossible.
theorem no_eight_cap_in (ambient : List (BitVec n)) (hnd : ambient.Nodup) (hlen : ambient.length = 32)
    (hclosed : ∀ a ∈ ambient, ∀ b ∈ ambient, ∀ c ∈ ambient, a ^^^ b ^^^ c ∈ ambient)
    (v : Fin 8 → BitVec n) (hv : ∀ a b, v a = v b → a = b) (hvin : ∀ a, v a ∈ ambient) : ¬ Cap v := by
  intro hc
  let image := (List.finRange 8).map v
  have him : image.Nodup := by
    unfold image
    apply List.pairwise_map.mpr
    exact List.Pairwise.imp (fun h he => h (hv _ _ he)) (List.nodup_finRange 8)
  have himlen : image.length = 8 := by simp [image]
  let outside := ambient.filter (fun p => !(image.contains p))
  have hcountIn : ambient.countP (fun p => image.contains p) = 8 := by
    rw [List.countP_eq_length_filter]
    have hn : (ambient.filter fun p => image.contains p).Nodup := hnd.sublist List.filter_sublist
    have hp : (ambient.filter fun p => image.contains p).Perm image := by
      apply (List.perm_ext_iff_of_nodup hn him).mpr
      intro p
      constructor
      · intro hp; exact List.contains_iff_mem.mp (List.mem_filter.mp hp).2
      · intro hp
        obtain ⟨i,_,rfl⟩ := List.mem_map.mp hp
        exact List.mem_filter.mpr ⟨hvin i,List.contains_iff_mem.mpr (List.mem_map.mpr ⟨i,List.mem_finRange _,rfl⟩)⟩
    rw [hp.length_eq,himlen]
  have houtlen : outside.length = 24 := by
    have h := List.length_eq_countP_add_countP (fun p => image.contains p) (l := ambient)
    rw [hlen,hcountIn,List.countP_eq_length_filter] at h
    change 32 = 8 + outside.length at h
    omega
  have houtnd : outside.Nodup := hnd.sublist List.filter_sublist
  have hs : ∀ t ∈ triList, triSum v t ∈ outside := by
    intro t ht
    apply List.mem_filter.mpr
    refine ⟨hclosed _ (hvin _) _ (hvin _) _ (hvin _),?_⟩
    rw [Bool.not_eq_true', ← Bool.not_eq_true]
    intro h
    obtain ⟨p,_,he⟩ := List.mem_map.mp (List.contains_iff_mem.mp h)
    exact cap_triple_outside v hv hc t (triList_valid ht) p he.symm
  have hsum := sum_map_count triList outside (triSum v) houtnd hs
  have hbound := sum_map_mono outside (fun p => (triList.map (triSum v)).count p) (fun _ => 2) (by
    intro p _
    rw [List.count_eq_countP,List.countP_map,List.countP_eq_length_filter]
    exact cap_fiber_bound v hv hc p)
  rw [hsum,triList_length,sum_map_constant,houtlen] at hbound
  omega

theorem no_eight_cap (v : Fin 8 → Point) (hv : ∀ a b, v a = v b → a = b) : ¬ Cap v :=
  no_eight_cap_in points points_nodup points_length (fun _ _ _ _ _ _ => points_mem _) v hv (fun _ => points_mem _)

#print axioms no_eight_cap_in
#print axioms no_eight_cap
end Defense120
