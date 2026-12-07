import RankBudgetHole103

namespace RankBudgetHole103Param
open HoleCorePacking4 RankBudgetHole103

/-!
A parameterized rank-budget theorem.  The padding letter and the letter whose
rank is bounded are independent.  In particular, with pad=b and rank=a this
covers complete prefix skeletons whose holes all end in a, a case not covered
by Agent 103's original unary-a theorem.
-/

def PadExt (F : Code) (pad : Bool) (w : W) : Prop :=
  ∃ n : Nat, Free F (w ++ List.replicate n pad)

theorem pad_free {F : Code} (pad : Bool) (hpad : F [pad]) (n : Nat) :
    Free F (List.replicate n pad) := by
  induction n with
  | zero => exact ⟨[], by simp [Good]⟩
  | succ n ih =>
    obtain ⟨xs,hg,hf⟩ := ih
    exact ⟨[pad]::xs,good_cons.mpr ⟨hpad,hg⟩,by simp [hf,List.replicate_succ]⟩

theorem pad_prepend {F : Code} {xs : List W} {w : W} {pad : Bool}
    (hg : Good F xs) (he : PadExt F pad w) :
    PadExt F pad (xs.flatten ++ w) := by
  obtain ⟨n,ys,hy,hf⟩ := he
  exact ⟨n,xs++ys,good_append.mpr ⟨hg,hy⟩,
    by simp [hf,List.flatten_append,List.append_assoc]⟩

theorem residual_pad {F H : Code} {pad : Bool}
    (hc : Complete (fun w => F w ∨ H w))
    (N : Nat) (hb : ∀ w, F w ∨ H w → w.length ≤ N)
    (hH : ∀ w, H w → w.getLast? = some (!pad))
    {r : W} (hn : NoLeafPrefix (fun w => F w ∨ H w) r) :
    PadExt F pad r := by
  obtain ⟨s,hs,hcomp⟩ := hc (r ++ List.replicate (N+1) pad)
  have hlen := hb s hs
  have hsp : pref s (r ++ List.replicate (N+1) pad) := by
    rcases hcomp with h | h
    · exact h
    · rcases h with ⟨t,ht⟩
      simp only [ht,List.length_append,List.length_replicate] at hlen
      omega
  have hrp : pref r s := by
    rcases common_pref hsp (pref_app r (List.replicate (N+1) pad)) with h | h
    · exact False.elim (hn s hs h)
    · exact h
  obtain ⟨t,ht⟩ := hrp
  have htne : t ≠ [] := by
    intro h
    apply hn s hs
    rw [ht,h]
    simpa using (show pref r r from ⟨[], by simp⟩)
  have hp : pref t (List.replicate (N+1) pad) := by
    apply pref_cancel (u := r)
    simpa [ht] using hsp
  have hall : ∀ x ∈ t, x = pad := by
    intro x hx
    have hx' := List.IsPrefix.mem hx ((pref_iff _ _).mp hp)
    exact (List.mem_replicate.mp hx').2
  have hrep : t = List.replicate t.length pad := List.eq_replicate_of_mem hall
  have hlast : s.getLast? = some pad := by
    rw [ht]
    simp only [List.getLast?_append]
    simp [htne,hrep]
  have hF : F s := hs.resolve_right (fun h => by
    cases pad <;> simp [hH s h] at hlast)
  refine ⟨t.length,[s],by simpa [Good] using hF,?_⟩
  simp only [List.flatten_cons,List.flatten_nil,List.append_nil]
  rw [← hrep,ht]

theorem count_member_le_letter (xs : List W) (w : W) (hw : w ∈ xs) (c : Bool) :
    w.count c ≤ xs.flatten.count c := by
  induction xs with
  | nil => simp at hw
  | cons u xs ih =>
    simp only [List.flatten_cons,List.count_append]
    rcases List.mem_cons.mp hw with h | h
    · subst u
      omega
    · have h' := ih h
      omega

theorem small_pad {F H : Code} (pad c : Bool) (q : Nat)
    (hne : ∀ w, F w ∨ H w → w ≠ [])
    (hH : ∀ w, H w → q ≤ w.count c)
    (hres : ∀ r, NoLeafPrefix (fun w => F w ∨ H w) r → PadExt F pad r)
    {v : W} (hv : v.count c < q) : PadExt F pad v := by
  obtain ⟨ts,t,ht⟩ := parse_exists hne v
  have hfree : Good F ts := by
    intro w hw
    exact (ht.1 w hw).resolve_right (fun h => by
      have h1 := hH w h
      have h2 := count_member_le_letter ts w hw c
      rw [ht.2.1,List.count_append] at hv
      omega)
  rw [ht.2.1]
  exact pad_prepend hfree (hres _ ht.2.2)

theorem unique_hole_split_letter {F H : Code} (q : Nat) (c : Bool)
    (hH : ∀ w, H w → q ≤ w.count c)
    (ts : List W) (hg : Good (fun w => F w ∨ H w) ts)
    (hb : ts.flatten.count c < 2*q)
    (hh : ∃ w, w ∈ ts ∧ H w) :
    ∃ l k r, ts = l ++ [k] ++ r ∧ Good F l ∧ H k ∧ Good F r := by
  induction ts with
  | nil => simp at hh
  | cons w ws ih =>
    by_cases hw : H w
    · have hr : Good F ws := by
        intro u hu
        exact ((good_cons.mp hg).2 u hu).resolve_right (fun h => by
          have h1 := hH w hw
          have h2 := hH u h
          have h3 := count_member_le_letter ws u hu c
          simp only [List.flatten_cons,List.count_append] at hb
          omega)
      exact ⟨[],w,ws,by simp,by simp [Good],hw,hr⟩
    · have hF := ((good_cons.mp hg).1).resolve_right hw
      have hh' : ∃ u, u ∈ ws ∧ H u := by
        obtain ⟨u,hu,h⟩ := hh
        rcases List.mem_cons.mp hu with h' | h'
        · subst u
          exact False.elim (hw h)
        · exact ⟨u,h',h⟩
      have hb' : ws.flatten.count c < 2*q := by
        simp only [List.flatten_cons,List.count_append] at hb
        omega
      obtain ⟨l,k,r,hws,hl,hk,hr⟩ := ih (good_cons.mp hg).2 hb' hh'
      exact ⟨w::l,k,r,by simp [hws,List.append_assoc],
        good_cons.mpr ⟨hF,hl⟩,hk,hr⟩

theorem high_not_pad {C F : Code} (pad : Bool)
    (hud : Decipherable C) (hsub : ∀ w, F w → C w)
    (hpad : F [pad]) {w : W} (hw : C w) (hn : ¬ F w) :
    ¬ PadExt F pad w := by
  rintro ⟨n,xs,hg,hf⟩
  obtain ⟨ys,hy,hyf⟩ := pad_free pad hpad n
  have hconcat : xs.flatten = (w::ys).flatten := by
    calc
      xs.flatten = w ++ List.replicate n pad := hf
      _ = w ++ ys.flatten := by rw [hyf]
      _ = (w::ys).flatten := by simp
  have he := hud xs (w::ys) (good_mono hsub hg)
    (good_cons.mpr ⟨hw,good_mono hsub hy⟩) hconcat
  exact hn (hg w (by rw [he]; simp))

theorem high_decomp_letter {C F H : Code} (pad c : Bool)
    (hud : Decipherable C) (hsub : ∀ w, F w → C w)
    (hpad : F [pad])
    (hne : ∀ w, F w ∨ H w → w ≠ [])
    (q : Nat) (hH : ∀ w, H w → q ≤ w.count c)
    (hres : ∀ r, NoLeafPrefix (fun w => F w ∨ H w) r → PadExt F pad r)
    {w : W} (hw : C w) (hn : ¬ F w) (hb : w.count c < 2*q) :
    ∃ l k r, w = l.flatten ++ k ++ r ∧ Good F l ∧ H k ∧ r.count c < q := by
  obtain ⟨ts,t,ht⟩ := parse_exists hne w
  have hh : ∃ u, u ∈ ts ∧ H u := by
    classical
    apply Classical.byContradiction
    intro h
    have hg : Good F ts := fun u hu =>
      (ht.1 u hu).resolve_right (fun hu' => h ⟨u,hu,hu'⟩)
    apply high_not_pad pad hud hsub hpad hw hn
    rw [ht.2.1]
    exact pad_prepend hg (hres _ ht.2.2)
  have hts : ts.flatten.count c < 2*q := by
    rw [ht.2.1,List.count_append] at hb
    omega
  obtain ⟨l,k,r,he,hl,hk,hr⟩ :=
    unique_hole_split_letter q c hH ts ht.1 hts hh
  have hword : w = l.flatten ++ k ++ (r.flatten ++ t) := by
    simp [ht.2.1,he,List.flatten_append,List.append_assoc]
  refine ⟨l,k,r.flatten++t,hword,hl,hk,?_⟩
  rw [hword,List.count_append,List.count_append] at hb
  have hk' := hH k hk
  omega

theorem pad_collision {C F : Code} (pad : Bool)
    (hud : Decipherable C) (hsub : ∀ w, F w → C w)
    (hpad : F [pad]) (hp : PrefixFree F)
    (hne : ∀ w, F w → w ≠ [])
    {u v k r s : W} {xs ys : List W}
    (hu' : u = xs.flatten ++ k ++ r) (hv' : v = ys.flatten ++ k ++ s)
    (hu : C u) (hv : C v) (hnu : ¬ F u) (hnv : ¬ F v) (hneq : u ≠ v)
    (hx : Good F xs) (hy : Good F ys)
    (hleft : pref xs.reverse.flatten ys.reverse.flatten)
    (hright : comp r s)
    (hdiff : ∀ t, s = r ++ t ∨ r = s ++ t → PadExt F pad t) : False := by
  obtain ⟨pre,hpre,he⟩ := reverse_decode hp hne xs ys hx hy hleft
  rcases hright with ⟨t,ht⟩ | ⟨t,ht⟩
  · obtain ⟨n,tail,hg,hf⟩ := hdiff t (Or.inl ht)
    obtain ⟨padFactors,hpadF,hpadf⟩ := pad_free pad hpad n
    have hconcat : (pre ++ [u] ++ tail).flatten = ([v] ++ padFactors).flatten := by
      simp [hu',hv',he,ht,hf,hpadf,List.flatten_append,List.append_assoc]
    have h := hud _ _ (good_append.mpr ⟨good_append.mpr
      ⟨good_mono hsub hpre,good_cons.mpr ⟨hu,by simp [Good]⟩⟩,good_mono hsub hg⟩)
      (good_cons.mpr ⟨hv,good_mono hsub hpadF⟩) hconcat
    exact marked_distinct hnu hnv hneq hpre hg (l' := []) (by simp [Good]) hpadF
      (by simpa using h)
  · obtain ⟨n,tail,hg,hf⟩ := hdiff t (Or.inr ht)
    obtain ⟨padFactors,hpadF,hpadf⟩ := pad_free pad hpad n
    have hconcat : (pre ++ [u] ++ padFactors).flatten = ([v] ++ tail).flatten := by
      simp [hu',hv',he,ht,hf,hpadf,List.flatten_append,List.append_assoc]
    have h := hud _ _ (good_append.mpr ⟨good_append.mpr
      ⟨good_mono hsub hpre,good_cons.mpr ⟨hu,by simp [Good]⟩⟩,good_mono hsub hpadF⟩)
      (good_cons.mpr ⟨hv,good_mono hsub hg⟩) hconcat
    exact marked_distinct hnu hnv hneq hpre hpadF (l' := []) (by simp [Good]) hg
      (by simpa using h)

theorem local_packing_param {I : Type} {C F : Code} (pad : Bool)
    (hud : Decipherable C) (hsub : ∀ w, F w → C w)
    (hpad : F [pad]) (hp : PrefixFree F)
    (hne : ∀ w, F w → w ≠ [])
    (U : I → List W) (K V Wd : I → W)
    (hd : ∀ i, Wd i = (U i).flatten ++ K i ++ V i)
    (hC : ∀ i, C (Wd i)) (hNF : ∀ i, ¬ F (Wd i))
    (hinj : ∀ i j, Wd i = Wd j → i = j)
    (hU : ∀ i, Good F (U i))
    (hk : ∀ i j, comp (K i) (K j) → K i = K j)
    (hkF : ∀ i w, F w → ¬ comp (K i) w)
    (hdiff : ∀ i j, K i = K j → ∀ t,
      V j = V i ++ t ∨ V i = V j ++ t → PadExt F pad t)
    (n : Nat) (hb : ∀ i, (U i).flatten.length + (V i).length ≤ n) :
    ∃ P : I → W,
      (∀ i, (P i).length = (Wd i).length ∧ (P i).count true = (Wd i).count true) ∧
      (∀ i j, i ≠ j → ¬ comp (P i) (P j)) ∧
      (∀ i w, F w → ¬ comp (P i) w) ∧
      PrefixFree (fun w => F w ∨ ∃ i, P i = w) := by
  classical
  let J (k : W) := {i : I // K i = k}
  have hpack (k : W) : packing (fun i : J k => (U i.val).reverse.flatten)
      (fun i : J k => V i.val) := by
    apply rectangle_packing n
    · intro i
      simpa [(flatten_rev_measure (U i.val)).1] using hb i.val
    · intro i j hij hc
      have hw : Wd i.val ≠ Wd j.val :=
        fun h => hij (Subtype.ext (hinj _ _ h))
      have hK : K i.val = K j.val := i.property.trans j.property.symm
      rcases hc.1 with hL | hL
      · exact pad_collision pad hud hsub hpad hp hne
          (hd i.val) (by rw [hK]; exact hd j.val) (hC i.val) (hC j.val)
          (hNF i.val) (hNF j.val) hw (hU i.val) (hU j.val) hL hc.2
          (hdiff _ _ hK)
      · exact pad_collision pad hud hsub hpad hp hne
          (hd j.val) (by rw [← hK]; exact hd i.val) (hC j.val) (hC i.val)
          (hNF j.val) (hNF i.val) (Ne.symm hw) (hU j.val) (hU i.val)
          hL (hc.2.elim Or.inr Or.inl) (hdiff _ _ hK.symm)
  let Z (k : W) : J k → W := Classical.choose (hpack k)
  have hm (k : W) := (Classical.choose_spec (hpack k)).1
  have hsep (k : W) := (Classical.choose_spec (hpack k)).2
  let P (i : I) := K i ++ Z (K i) ⟨i,rfl⟩
  have hpairs : ∀ i j, i ≠ j → ¬ comp (P i) (P j) := by
    have aux (k l : W) (i : J k) (j : J l) (hne : i.val ≠ j.val)
        (hc : comp (k ++ Z k i) (l ++ Z l j)) : False := by
      have hkl : comp k l := by
        rcases hc with h | h
        · exact common_pref (pref_trans (pref_app k _) h) (pref_app l _)
        · exact common_pref (pref_app k _) (pref_trans (pref_app l _) h)
      have heq : k = l := by
        rw [← i.property, ← j.property] at hkl ⊢
        exact hk _ _ hkl
      subst l
      exact hsep k i j (fun h => hne (congrArg Subtype.val h)) (comp_cancel hc)
    intro i j hij hc
    exact aux (K i) (K j) ⟨i,rfl⟩ ⟨j,rfl⟩ hij hc
  have hdis : ∀ i w, F w → ¬ comp (P i) w := by
    intro i w hw hc
    apply hkF i w hw
    rcases hc with hc | hc
    · exact Or.inl (pref_trans (pref_app (K i) _) hc)
    · exact common_pref (pref_app (K i) _) hc
  refine ⟨P, ?_, hpairs, hdis, ?_⟩
  · intro i
    have h := hm (K i) ⟨i,rfl⟩
    change (Z (K i) ⟨i,rfl⟩).length =
        (U i).reverse.flatten.length + (V i).length ∧
      (Z (K i) ⟨i,rfl⟩).count true =
        (U i).reverse.flatten.count true + (V i).count true at h
    rw [hd i]
    simp only [P,List.length_append,List.count_append,h.1,h.2,
      (flatten_rev_measure (U i)).1,(flatten_rev_measure (U i)).2]
    omega
  · intro x y hx hy hc
    rcases hx with hx | ⟨i,rfl⟩
    · rcases hy with hy | ⟨j,rfl⟩
      · exact hp x y hx hy hc
      · exact False.elim (hdis j x hx (hc.elim Or.inr Or.inl))
    · rcases hy with hy | ⟨j,rfl⟩
      · exact False.elim (hdis i y hy hc)
      · by_cases h : i = j
        · subst j
          rfl
        · exact False.elim (hpairs i j h hc)

theorem count_bool_sum (w : W) : w.count true + w.count false = w.length := by
  induction w with
  | nil => simp
  | cons b w ih =>
    cases b <;> simp <;> omega

theorem rank_budget_packing_param {I : Type} {C F H : Code}
    (pad c : Bool)
    (hud : Decipherable C) (hsub : ∀ w, F w → C w)
    (hpad : F [pad])
    (hp : PrefixFree (fun w => F w ∨ H w))
    (hne : ∀ w, F w ∨ H w → w ≠ [])
    (hdis : ∀ w, H w → ¬ F w)
    (hc : Complete (fun w => F w ∨ H w))
    (N : Nat) (hN : ∀ w, F w ∨ H w → w.length ≤ N)
    (hlast : ∀ w, H w → w.getLast? = some (!pad))
    (q : Nat) (hH : ∀ w, H w → q ≤ w.count c)
    (Wd : I → W) (hC : ∀ i, C (Wd i)) (hNF : ∀ i, ¬ F (Wd i))
    (hinj : ∀ i j, Wd i = Wd j → i = j)
    (n : Nat) (hb : ∀ i, (Wd i).length ≤ n)
    (hbudget : ∀ i, (Wd i).count c < 2*q) :
    ∃ P : I → W,
      (∀ i, (P i).length = (Wd i).length ∧
        (P i).count c = (Wd i).count c) ∧
      (∀ i j, i ≠ j → ¬ comp (P i) (P j)) ∧
      (∀ i w, F w → ¬ comp (P i) w) ∧
      PrefixFree (fun w => F w ∨ ∃ i, P i = w) := by
  classical
  have hres : ∀ r, NoLeafPrefix (fun w => F w ∨ H w) r → PadExt F pad r := by
    intro r hr
    exact residual_pad (pad := pad) hc N hN hlast hr
  have hex (i : I) :=
    high_decomp_letter pad c hud hsub hpad hne q hH hres
      (hC i) (hNF i) (hbudget i)
  let U (i : I) := Classical.choose (hex i)
  let K (i : I) := Classical.choose (Classical.choose_spec (hex i))
  let V (i : I) :=
    Classical.choose (Classical.choose_spec (Classical.choose_spec (hex i)))
  have hd (i : I) :=
    Classical.choose_spec
      (Classical.choose_spec (Classical.choose_spec (hex i)))
  have hdf (i : I) :
      Wd i = (U i).flatten ++ K i ++ V i := (hd i).1
  have hFpf : PrefixFree F := fun u v hu hv hc =>
    hp u v (Or.inl hu) (Or.inl hv) hc
  have hlocal : ∃ P : I → W,
      (∀ i, (P i).length = (Wd i).length ∧
        (P i).count true = (Wd i).count true) ∧
      (∀ i j, i ≠ j → ¬ comp (P i) (P j)) ∧
      (∀ i w, F w → ¬ comp (P i) w) ∧
      PrefixFree (fun w => F w ∨ ∃ i, P i = w) := by
    apply local_packing_param pad hud hsub hpad hFpf
      (fun w h => hne w (Or.inl h)) U K V Wd hdf hC hNF hinj
      n (fun i => (hd i).2.1)
    · intro i j hc
      exact hp _ _ (Or.inr ((hd i).2.2.1)) (Or.inr ((hd j).2.2.1)) hc
    · intro i w hw hc
      have he := hp _ _ (Or.inr ((hd i).2.2.1)) (Or.inl hw) hc
      exact hdis _ ((hd i).2.2.1) (he ▸ hw)
    · intro i j _ t ht
      have hi := (hd i).2.2.2
      have hj := (hd j).2.2.2
      have ht' : t.count c < q := by
        rcases ht with ht | ht
        · change (V j).count c < q at hj
          rw [ht,List.count_append] at hj
          omega
        · change (V i).count c < q at hi
          rw [ht,List.count_append] at hi
          omega
      exact small_pad pad c q hne hH hres ht'
    · intro i
      have hh := hb i
      rw [hdf i] at hh
      simp only [List.length_append] at hh
      omega
  obtain ⟨P,hm,hpairs,hdis',hpf⟩ := hlocal
  refine ⟨P, ?_, hpairs, hdis', hpf⟩
  intro i
  obtain ⟨hlen,htrue⟩ := hm i
  constructor
  · exact hlen
  · cases c with
    | false =>
      have hP := count_bool_sum (P i)
      have hW := count_bool_sum (Wd i)
      omega
    | true => exact htrue

#print axioms residual_pad
#print axioms small_pad
#print axioms unique_hole_split_letter
#print axioms high_decomp_letter
#print axioms pad_collision
#print axioms local_packing_param
#print axioms rank_budget_packing_param

end RankBudgetHole103Param
