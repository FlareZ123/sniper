import HoleCorePacking4

/-! Agent 103: unary-completable context packing.  The rectangle lemma,
   prefix parsing and literal factor-list infrastructure are from A4.
   No suffix-closure of the free monoid is assumed. -/
namespace RankBudgetHole103
open HoleCorePacking4

def UnaryExt (F : Code) (w : W) : Prop := ∃ n : Nat, Free F (w ++ List.replicate n true)
def Complete (S : Code) : Prop := ∀ w : W, ∃ s, S s ∧ comp s w

theorem unary_free {F : Code} (ha : F [true]) (n : Nat) : Free F (List.replicate n true) := by
  induction n with
  | zero => exact ⟨[], by simp [Good]⟩
  | succ n ih =>
    obtain ⟨xs,hg,hf⟩ := ih
    exact ⟨[true]::xs,good_cons.mpr ⟨ha,hg⟩,by simp [hf,List.replicate_succ]⟩

theorem unary_prepend {F : Code} {xs : List W} {w : W}
    (hg : Good F xs) (he : UnaryExt F w) : UnaryExt F (xs.flatten ++ w) := by
  obtain ⟨n,ys,hy,hf⟩ := he
  exact ⟨n,xs++ys,good_append.mpr ⟨hg,hy⟩,by simp [hf,List.flatten_append,List.append_assoc]⟩

theorem count_member_le (xs : List W) (w : W) (hw : w ∈ xs) :
    w.count true ≤ xs.flatten.count true := by
  induction xs with
  | nil => simp at hw
  | cons u xs ih =>
    simp only [List.flatten_cons,List.count_append]
    rcases List.mem_cons.mp hw with h | h
    · subst u; omega
    · have h' := ih h; omega

-- A proper residual of the finite complete dictionary is filled by a's.
-- A nonempty unary extension of a residual cannot end in a hole, since
-- every hole ends in b.  No suffix closure is involved.
theorem residual_unary {F H : Code} (hc : Complete (fun w => F w ∨ H w))
    (N : Nat) (hb : ∀ w, F w ∨ H w → w.length ≤ N)
    (hH : ∀ w, H w → w.getLast? = some false)
    {r : W} (hn : NoLeafPrefix (fun w => F w ∨ H w) r) : UnaryExt F r := by
  obtain ⟨s,hs,hcomp⟩ := hc (r ++ List.replicate (N+1) true)
  have hlen := hb s hs
  have hsp : pref s (r ++ List.replicate (N+1) true) := by
    rcases hcomp with h | h
    · exact h
    · rcases h with ⟨t,ht⟩
      simp only [ht,List.length_append,List.length_replicate] at hlen
      omega
  have hrp : pref r s := by
    rcases common_pref hsp (pref_app r (List.replicate (N+1) true)) with h | h
    · exact False.elim (hn s hs h)
    · exact h
  obtain ⟨t,ht⟩ := hrp
  have htne : t ≠ [] := by
    intro h; apply hn s hs
    rw [ht,h]; simp [pref]
  have hp : pref t (List.replicate (N+1) true) := by
    apply pref_cancel (u := r)
    simpa [ht] using hsp
  have hall : ∀ b ∈ t, b = true := by
    intro b h
    have hb' := List.IsPrefix.mem h ((pref_iff _ _).mp hp)
    exact (List.mem_replicate.mp hb').2
  have hrep : t = List.replicate t.length true := List.eq_replicate_of_mem hall
  have hlast : s.getLast? = some true := by
    rw [ht,List.getLast?_append,hrep,List.getLast?_replicate]
    have hp : t.length ≠ 0 := fun h => htne (List.length_eq_zero_iff.mp h)
    simp [hp]
  have hF : F s := hs.resolve_right (fun h => by rw [hH s h] at hlast; contradiction)
  refine ⟨t.length,[s],by simpa [Good] using hF,?_⟩
  simp only [List.flatten_cons,List.flatten_nil,List.append_nil]
  rw [← hrep,ht]

-- Any literal word of a-rank below all hole ranks admits unary completion.
theorem small_unary {F H : Code} (q : Nat)
    (hne : ∀ w, F w ∨ H w → w ≠ [])
    (hH : ∀ w, H w → q ≤ w.count true)
    (hres : ∀ r, NoLeafPrefix (fun w => F w ∨ H w) r → UnaryExt F r)
    {v : W} (hv : v.count true < q) : UnaryExt F v := by
  obtain ⟨ts,t,ht⟩ := parse_exists hne v
  have hfree : Good F ts := by
    intro w hw
    exact (ht.1 w hw).resolve_right (fun h => by
      have h1 := hH w h
      have h2 := count_member_le ts w hw
      have h3 := ht.2.1
      rw [h3,List.count_append] at hv
      omega)
  rw [ht.2.1]
  exact unary_prepend hfree (hres _ ht.2.2)

-- An outside source factor cannot itself be unary-completable in F*.
theorem high_not_unary {C F : Code} (hud : Decipherable C)
    (hsub : ∀ w, F w → C w) (ha : F [true]) {w : W} (hw : C w) (hn : ¬ F w) :
    ¬ UnaryExt F w := by
  rintro ⟨n,xs,hg,hf⟩
  obtain ⟨ys,hy,hyf⟩ := unary_free ha n
  have he := hud xs (w::ys) (good_mono hsub hg)
    (good_cons.mpr ⟨hw,good_mono hsub hy⟩) (by simp [hf,hyf])
  exact hn (hg w (by rw [he]; simp))

-- A parsed token list of rank below 2q, containing a hole, has exactly one;
-- this supplies a decomposition without assuming a canonical source word.
theorem unique_hole_split {F H : Code} (q : Nat)
    (hH : ∀ w, H w → q ≤ w.count true)
    (ts : List W) (hg : Good (fun w => F w ∨ H w) ts)
    (hb : ts.flatten.count true < 2*q) (hh : ∃ w, w ∈ ts ∧ H w) :
    ∃ l k r, ts = l ++ [k] ++ r ∧ Good F l ∧ H k ∧ Good F r := by
  induction ts with
  | nil => simp at hh
  | cons w ws ih =>
    by_cases hw : H w
    · have hr : Good F ws := by
        intro u hu
        exact ((good_cons.mp hg).2 u hu).resolve_right (fun h => by
          have h1 := hH w hw; have h2 := hH u h
          have h3 := count_member_le ws u hu
          simp only [List.flatten_cons,List.count_append] at hb
          omega)
      exact ⟨[],w,ws,by simp,by simp [Good],hw,hr⟩
    · have hF := ((good_cons.mp hg).1).resolve_right hw
      have hh' : ∃ u, u ∈ ws ∧ H u := by
        obtain ⟨u,hu,h⟩ := hh
        rcases List.mem_cons.mp hu with h' | h'
        · subst u; exact False.elim (hw h)
        · exact ⟨u,h',h⟩
      have hb' : ws.flatten.count true < 2*q := by
        simp only [List.flatten_cons,List.count_append] at hb; omega
      obtain ⟨l,k,r,hws,hl,hk,hr⟩ := ih (good_cons.mp hg).2 hb' hh'
      exact ⟨w::l,k,r,by simp [hws,List.append_assoc],good_cons.mpr ⟨hF,hl⟩,hk,hr⟩

theorem high_decomp {C F H : Code} (hud : Decipherable C)
    (hsub : ∀ w, F w → C w) (ha : F [true])
    (hne : ∀ w, F w ∨ H w → w ≠ [])
    (q : Nat) (hH : ∀ w, H w → q ≤ w.count true)
    (hres : ∀ r, NoLeafPrefix (fun w => F w ∨ H w) r → UnaryExt F r)
    {w : W} (hw : C w) (hn : ¬ F w) (hb : w.count true < 2*q) :
    ∃ l k r, w = l.flatten ++ k ++ r ∧ Good F l ∧ H k ∧ r.count true < q := by
  obtain ⟨ts,t,ht⟩ := parse_exists hne w
  have hh : ∃ u, u ∈ ts ∧ H u := by
    classical
    apply Classical.byContradiction
    intro h
    have hg : Good F ts := fun u hu => (ht.1 u hu).resolve_right (fun hu' => h ⟨u,hu,hu'⟩)
    apply high_not_unary hud hsub ha hw hn
    rw [ht.2.1]
    exact unary_prepend hg (hres _ ht.2.2)
  have hts : ts.flatten.count true < 2*q := by
    rw [ht.2.1,List.count_append] at hb; omega
  obtain ⟨l,k,r,he,hl,hk,hr⟩ := unique_hole_split q hH ts ht.1 hts hh
  have hword : w = l.flatten ++ k ++ (r.flatten ++ t) := by
    simp [ht.2.1,he,List.flatten_append,List.append_assoc]
  refine ⟨l,k,r.flatten++t,hword,hl,hk,?_⟩
  rw [hword,List.count_append,List.count_append] at hb
  have hk' := hH k hk
  omega

-- The actual literal collision.  Only the right DIFFERENCE need have a
-- unary completion; neither global suffix closure nor full-token contexts
-- on the right are required.
theorem unary_collision {C F : Code} (hud : Decipherable C)
    (hsub : ∀ w, F w → C w) (ha : F [true])
    (hp : PrefixFree F) (hne : ∀ w, F w → w ≠ [])
    {u v k r s : W} {xs ys : List W}
    (hu' : u = xs.flatten ++ k ++ r) (hv' : v = ys.flatten ++ k ++ s)
    (hu : C u) (hv : C v) (hnu : ¬ F u) (hnv : ¬ F v) (hneq : u ≠ v)
    (hx : Good F xs) (hy : Good F ys)
    (hleft : pref xs.reverse.flatten ys.reverse.flatten)
    (hright : comp r s)
    (hdiff : ∀ t, s = r ++ t ∨ r = s ++ t → UnaryExt F t) : False := by
  obtain ⟨pre,hpre,he⟩ := reverse_decode hp hne xs ys hx hy hleft
  rcases hright with ⟨t,ht⟩ | ⟨t,ht⟩
  · obtain ⟨n,tail,hg,hf⟩ := hdiff t (Or.inl ht)
    obtain ⟨pad,hpad,hpadf⟩ := unary_free ha n
    have hconcat : (pre ++ [u] ++ tail).flatten = ([v] ++ pad).flatten := by
      simp [hu',hv',he,ht,hf,hpadf,List.flatten_append,List.append_assoc]
    have h := hud _ _ (good_append.mpr ⟨good_append.mpr ⟨good_mono hsub hpre,good_cons.mpr ⟨hu,by simp [Good]⟩⟩,good_mono hsub hg⟩)
      (good_cons.mpr ⟨hv,good_mono hsub hpad⟩) hconcat
    exact marked_distinct hnu hnv hneq hpre hg (l' := []) (by simp [Good]) hpad (by simpa using h)
  · obtain ⟨n,tail,hg,hf⟩ := hdiff t (Or.inr ht)
    obtain ⟨pad,hpad,hpadf⟩ := unary_free ha n
    have hconcat : (pre ++ [u] ++ pad).flatten = ([v] ++ tail).flatten := by
      simp [hu',hv',he,ht,hf,hpadf,List.flatten_append,List.append_assoc]
    have h := hud _ _ (good_append.mpr ⟨good_append.mpr ⟨good_mono hsub hpre,good_cons.mpr ⟨hu,by simp [Good]⟩⟩,good_mono hsub hpad⟩)
      (good_cons.mpr ⟨hv,good_mono hsub hg⟩) hconcat
    exact marked_distinct hnu hnv hneq hpre hpad (l' := []) (by simp [Good]) hg (by simpa using h)

-- General context packing under the local unary-difference condition.
-- K may be a whole parsed multi-hole core, not necessarily a single hole.
theorem local_packing {I : Type} {C F : Code} (hud : Decipherable C)
    (hsub : ∀ w, F w → C w) (ha : F [true])
    (hp : PrefixFree F) (hne : ∀ w, F w → w ≠ [])
    (U : I → List W) (K V Wd : I → W)
    (hd : ∀ i, Wd i = (U i).flatten ++ K i ++ V i)
    (hC : ∀ i, C (Wd i)) (hNF : ∀ i, ¬ F (Wd i))
    (hinj : ∀ i j, Wd i = Wd j → i = j)
    (hU : ∀ i, Good F (U i))
    (hk : ∀ i j, comp (K i) (K j) → K i = K j)
    (hkF : ∀ i w, F w → ¬ comp (K i) w)
    (hdiff : ∀ i j, K i = K j → ∀ t,
      V j = V i ++ t ∨ V i = V j ++ t → UnaryExt F t)
    (n : Nat) (hb : ∀ i, (U i).flatten.length + (V i).length ≤ n) :
    ∃ P : I → W,
      (∀ i, (P i).length = (Wd i).length ∧ (P i).count true = (Wd i).count true) ∧
      (∀ i j, i ≠ j → ¬ comp (P i) (P j)) ∧
      (∀ i w, F w → ¬ comp (P i) w) ∧
      PrefixFree (fun w => F w ∨ ∃ i, P i = w) := by
  classical
  let J (k : W) := {i : I // K i = k}
  have hpack (k : W) : packing (fun i : J k => (U i.val).reverse.flatten) (fun i : J k => V i.val) := by
    apply rectangle_packing n
    · intro i; simpa [(flatten_rev_measure (U i.val)).1] using hb i.val
    · intro i j hij hc
      have hw : Wd i.val ≠ Wd j.val := fun h => hij (Subtype.ext (hinj _ _ h))
      have hK : K i.val = K j.val := i.property.trans j.property.symm
      rcases hc.1 with hL | hL
      · exact unary_collision hud hsub ha hp hne (hd i.val) (by rw [hK]; exact hd j.val) (hC i.val) (hC j.val)
          (hNF i.val) (hNF j.val) hw (hU i.val) (hU j.val) hL hc.2 (hdiff _ _ hK)
      · exact unary_collision hud hsub ha hp hne (hd j.val) (by rw [← hK]; exact hd i.val) (hC j.val) (hC i.val)
          (hNF j.val) (hNF i.val) (Ne.symm hw) (hU j.val) (hU i.val) hL (hc.2.elim Or.inr Or.inl) (hdiff _ _ hK.symm)
  let Z (k : W) : J k → W := Classical.choose (hpack k)
  have hm (k : W) := (Classical.choose_spec (hpack k)).1
  have hsep (k : W) := (Classical.choose_spec (hpack k)).2
  let P (i : I) := K i ++ Z (K i) ⟨i,rfl⟩
  have hpairs : ∀ i j, i ≠ j → ¬ comp (P i) (P j) := by
    have aux (k l : W) (i : J k) (j : J l) (hij : i.val ≠ j.val)
        (hc : comp (k ++ Z k i) (l ++ Z l j)) : False := by
      have hkl : comp k l := by
        rcases hc with h | h
        · exact common_pref (pref_trans (pref_app k _) h) (pref_app l _)
        · exact common_pref (pref_app k _) (pref_trans (pref_app l _) h)
      have heq : k = l := by
        rw [← i.property, ← j.property] at hkl ⊢
        exact hk _ _ hkl
      subst l
      exact hsep k i j (fun h => hij (congrArg Subtype.val h)) (comp_cancel hc)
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
    change (Z (K i) ⟨i,rfl⟩).length = (U i).reverse.flatten.length + (V i).length ∧
      (Z (K i) ⟨i,rfl⟩).count true = (U i).reverse.flatten.count true + (V i).count true at h
    rw [hd i]
    simp only [P, List.length_append, List.count_append, h.1, h.2, (flatten_rev_measure (U i)).1, (flatten_rev_measure (U i)).2]
    omega
  · intro x y hx hy hc
    rcases hx with hx | ⟨i, rfl⟩
    · rcases hy with hy | ⟨j, rfl⟩
      · exact hp x y hx hy hc
      · exact False.elim (hdis j x hx (hc.elim Or.inr Or.inl))
    · rcases hy with hy | ⟨j, rfl⟩
      · exact False.elim (hdis i y hy hc)
      · by_cases h : i = j
        · subst j; rfl
        · exact False.elim (hpairs i j h hc)

-- End-to-end rank-budget theorem: finite complete prefix dictionary with
-- all holes ending b and containing at least q a's; 2q > source rank.
-- n is a length bound only to instantiate the finite rectangle theorem;
-- no fixed numerical bound on b-counts is imposed.
theorem rank_budget_packing {I : Type} {C F H : Code} (hud : Decipherable C)
    (hsub : ∀ w, F w → C w) (ha : F [true])
    (hp : PrefixFree (fun w => F w ∨ H w))
    (hne : ∀ w, F w ∨ H w → w ≠ [])
    (hdis : ∀ w, H w → ¬ F w)
    (hc : Complete (fun w => F w ∨ H w))
    (N : Nat) (hN : ∀ w, F w ∨ H w → w.length ≤ N)
    (hlast : ∀ w, H w → w.getLast? = some false)
    (q : Nat) (hH : ∀ w, H w → q ≤ w.count true)
    (Wd : I → W) (hC : ∀ i, C (Wd i)) (hNF : ∀ i, ¬ F (Wd i))
    (hinj : ∀ i j, Wd i = Wd j → i = j)
    (n : Nat) (hb : ∀ i, (Wd i).length ≤ n)
    (hbudget : ∀ i, (Wd i).count true < 2*q) :
    ∃ P : I → W,
      (∀ i, (P i).length = (Wd i).length ∧ (P i).count true = (Wd i).count true) ∧
      (∀ i j, i ≠ j → ¬ comp (P i) (P j)) ∧
      (∀ i w, F w → ¬ comp (P i) w) ∧
      PrefixFree (fun w => F w ∨ ∃ i, P i = w) := by
  classical
  have hres : ∀ r, NoLeafPrefix (fun w => F w ∨ H w) r → UnaryExt F r :=
    fun _ => residual_unary hc N hN hlast
  have hex (i : I) := high_decomp hud hsub ha hne q hH hres (hC i) (hNF i) (hbudget i)
  let U (i : I) := Classical.choose (hex i)
  let K (i : I) := Classical.choose (Classical.choose_spec (hex i))
  let V (i : I) := Classical.choose (Classical.choose_spec (Classical.choose_spec (hex i)))
  have hd (i : I) := Classical.choose_spec (Classical.choose_spec (Classical.choose_spec (hex i)))
  have hFpf : PrefixFree F := fun u v hu hv hc => hp u v (Or.inl hu) (Or.inl hv) hc
  apply local_packing hud hsub ha hFpf (fun w h => hne w (Or.inl h)) U K V Wd
    (fun i => (hd i).1) hC hNF hinj (fun i => (hd i).2.1) (n := n)
  · intro i j hc; exact hp _ _ (Or.inr (hd i).2.2.1) (Or.inr (hd j).2.2.1) hc
  · intro i w hw hc
    have he := hp _ _ (Or.inr (hd i).2.2.1) (Or.inl hw) hc
    exact hdis _ (hd i).2.2.1 (he ▸ hw)
  · intro i j _ t ht
    have hi := (hd i).2.2.2
    have hj := (hd j).2.2.2
    have ht' : t.count true < q := by
      rcases ht with ht | ht
      · change (V j).count true < q at hj
        rw [ht,List.count_append] at hj; omega
      · change (V i).count true < q at hi
        rw [ht,List.count_append] at hi; omega
    exact small_unary q hne hH hres ht'
  · intro i
    have hh := hb i
    have heq : Wd i = (U i).flatten ++ K i ++ V i := (hd i).1
    rw [heq] at hh
    simp only [List.length_append] at hh
    omega

#print axioms residual_unary
#print axioms small_unary
#print axioms unique_hole_split
#print axioms high_decomp
#print axioms unary_collision
#print axioms local_packing
#print axioms rank_budget_packing
end RankBudgetHole103
