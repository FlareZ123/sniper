import SpinePacking30

namespace MarkerCompletion30
open SpineRigidity30 SpinePacking30

theorem flatten_app (x y : Code) : (x++y).flatten=x.flatten++y.flatten := List.flatten_append

theorem factors_aug {C : Code} {m : Word} {x : Code} (h : factors (m::C) x) (w : Word) (hw : w∈x) : w=m ∨ w∈C := by
  simpa only [List.mem_cons] using h w hw

theorem head_app_nonempty {x : Code} (hx : x≠[]) (y : Code) : (x++y).head?=x.head? := by
  cases x with
  | nil => contradiction
  | cons w x => rfl

theorem head_ne_of_app {x y : Code} (h : x.head?≠y.head?) (hx : x≠[]) (hy : y≠[]) (u v : Code) : x++u≠y++v := by
  intro e; apply h
  have he := congrArg List.head? e
  simpa only [head_app_nonempty hx,head_app_nonempty hy] using he

theorem completed_residual_collision (C : Code) (hud : UD C) (U V : Code) (r : Word)
    (hu : factors C U) (hv : factors C V) (hne : U.head?≠V.head?)
    (hUn : U≠[]) (hVn : V≠[]) (e : U.flatten++r=V.flatten) (hc : Completion C r) : False := by
  obtain ⟨x,y,hx,hy,he⟩ := hc
  have h : (U++y).flatten=(V++x).flatten := by
    rw [flatten_app,flatten_app,←e,List.append_assoc,he]
  exact head_ne_of_app hne hUn hVn y x (hud _ _ (factors_app hu hy) (factors_app hv hx) h)

theorem empty_complete (C : Code) : Completion C [] := ⟨[],[],factors_nil C,factors_nil C,rfl⟩

-- Consume one codeword at a time until the first marker comparison, or a
-- completed collision, is encountered. The unfinished residual has length
-- strictly smaller than the marker. Completed prefixes are old C-products.
theorem residual_impossible (C : Code) (m : Word) (K : Nat) (hud : UD C) (hmK : K≤m.length)
    (hlen : ∀ w∈C, w.length≤K) (hcomp : ∀ r : Word, r <+: m → r.length<K → Completion C r)
    (U V X Y : Code) (r : Word) (hu : factors C U) (hv : factors C V)
    (hx : factors (m::C) X) (hy : factors (m::C) Y)
    (hne : U.head?≠V.head?) (hUn : U≠[]) (hVn : V≠[])
    (hr : r.length<K) (e : U.flatten++r=V.flatten)
    (f : X.flatten=r++Y.flatten) : False := by
  by_cases h0 : r=[]
  · subst r
    exact completed_residual_collision C hud U V [] hu hv hne hUn hVn e (empty_complete C)
  cases X with
  | nil =>
    have he := congrArg List.length f
    simp at he
    have hl : r.length=0 := by omega
    exact h0 (List.length_eq_zero_iff.mp hl)
  | cons w X =>
    have fw : w++X.flatten=r++Y.flatten := f
    have hprew : w <+: r++Y.flatten := by rw [←fw]; exact pref_append _ _
    have hprer : r <+: r++Y.flatten := pref_append _ _
    have cmp := List.prefix_or_prefix_of_prefix hprew hprer
    rcases factors_aug hx w (by simp) with hwm|hwC
    · subst w
      rcases cmp with cmp|cmp
      · obtain ⟨t,ht⟩ := cmp
        have htlen := congrArg List.length ht; simp at htlen; omega
      · exact completed_residual_collision C hud U V r hu hv hne hUn hVn e (hcomp r cmp hr)
    · have hX : factors (m::C) X := fun w hw => hx w (List.mem_cons_of_mem _ hw)
      have hU : factors C (U++[w]) := factors_app hu (factors_cons C w [] hwC (factors_nil C))
      have hUne : U++[w]≠[] := by simp
      have hhead : (U++[w]).head?≠V.head? := by simpa only [head_app_nonempty hUn] using hne
      rcases cmp with cmp|cmp
      · obtain ⟨t,ht⟩ := cmp
        have hr' : t.length<K := by
          have h := congrArg List.length ht; simp at h; omega
        have e' : (U++[w]).flatten++t=V.flatten := by
          simp [List.append_assoc,ht,e]
        have f' : X.flatten=t++Y.flatten := by
          rw [←ht,List.append_assoc] at fw
          exact List.append_cancel_left fw
        exact residual_impossible C m K hud hmK hlen hcomp (U++[w]) V X Y t hU hv hX hy hhead hUne hVn hr' e' f'
      · obtain ⟨t,ht⟩ := cmp
        -- w = r ++ t and r is nonempty, so t is a proper suffix of w.
        have hwlen := hlen w hwC
        have hl := congrArg List.length ht; simp at hl
        have hrl : 0<r.length := by
          apply Nat.pos_of_ne_zero; intro z; exact h0 (List.length_eq_zero_iff.mp z)
        have hr' : t.length<K := by omega
        have e' : V.flatten++t=(U++[w]).flatten := by
          simp [←e,ht,List.append_assoc]
        have f' : Y.flatten=t++X.flatten := by
          rw [←ht,List.append_assoc] at fw
          exact (List.append_cancel_left fw).symm
        exact residual_impossible C m K hud hmK hlen hcomp V (U++[w]) Y X t hv hU hy hX hhead.symm hVn hUne hr' e' f'
termination_by X.length+Y.length

-- A marker longer than (or as long as) all old words can be adjoined if
-- it is incomparable to every old word and every proper marker prefix
-- is completable in the old monoid. No assumption on old suffixes.
theorem safe_marker (C : Code) (m : Word) (K : Nat) (hud : UD C) (hmK : K≤m.length)
    (hm : 0<m.length) (hn : ∀ w∈C, 0<w.length)
    (hlen : ∀ w∈C, w.length≤K) (hinc : ∀ w∈C, Inc w m)
    (hcomp : ∀ r : Word, r <+: m → r.length<K → Completion C r) : UD (m::C) := by
  intro X Y hx hy e
  induction X generalizing Y with
  | nil =>
    cases Y with
    | nil => rfl
    | cons w Y =>
      rcases factors_aug hy w (by simp) with hw|hw
      · have he := congrArg List.length e; simp [hw] at he; omega
      · have h := hn w hw
        have he := congrArg List.length e; simp at he; omega
  | cons x X ih =>
    cases Y with
    | nil =>
      change x++X.flatten=[] at e
      have he : x=[] := (List.append_eq_nil_iff.mp e).1
      have hlenx : 0<x.length := by
        rcases factors_aug hx x (by simp) with hw|hw
        · simpa only [hw] using hm
        · exact hn x hw
      rw [he] at hlenx
      simp at hlenx
    | cons y Y =>
      have hX : factors (m::C) X := fun w hw => hx w (List.mem_cons_of_mem _ hw)
      have hY : factors (m::C) Y := fun w hw => hy w (List.mem_cons_of_mem _ hw)
      have e' : x++X.flatten=y++Y.flatten := e
      by_cases he : x=y
      · subst y
        have hf := List.append_cancel_left e'
        rw [ih _ hX hY hf]
      · have hp : x <+: y ∨ y <+: x :=
          List.prefix_or_prefix_of_prefix (pref_append x X.flatten) (e'.symm ▸ pref_append y Y.flatten)
        have hxC : x∈C := by
          rcases factors_aug hx x (by simp) with hxM|hxC
          · subst x
            rcases factors_aug hy y (by simp) with hyM|hyC
            · exact False.elim (he hyM.symm)
            · exact False.elim (hp.elim (hinc y hyC).2 (hinc y hyC).1)
          · exact hxC
        have hyC : y∈C := by
          rcases factors_aug hy y (by simp) with hyM|hyC
          · subst y
            exact False.elim (hp.elim (hinc x hxC).1 (hinc x hxC).2)
          · exact hyC
        have hxc := factors_cons C x [] hxC (factors_nil C)
        have hyc := factors_cons C y [] hyC (factors_nil C)
        have head : ([x] : Code).head?≠([y] : Code).head? := by simpa using he
        rcases hp with ⟨r,hr⟩|⟨r,hr⟩
        · have hl := congrArg List.length hr; simp at hl
          have hxx := hn x hxC; have hyy := hlen y hyC
          have hrl : r.length<K := by omega
          have eq : ([x]:Code).flatten++r=([y]:Code).flatten := by simpa using hr
          have ff : X.flatten=r++Y.flatten := by
            rw [←hr,List.append_assoc] at e'; exact List.append_cancel_left e'
          exact False.elim (residual_impossible C m K hud hmK hlen hcomp [x] [y] X Y r hxc hyc hX hY head (by simp) (by simp) hrl eq ff)
        · have hl := congrArg List.length hr; simp at hl
          have hyy := hn y hyC; have hxx := hlen x hxC
          have hrl : r.length<K := by omega
          have eq : ([y]:Code).flatten++r=([x]:Code).flatten := by simpa using hr
          have ff : Y.flatten=r++X.flatten := by
            rw [←hr,List.append_assoc] at e'; exact (List.append_cancel_left e').symm
          exact False.elim (residual_impossible C m K hud hmK hlen hcomp [y] [x] Y X r hyc hxc hY hX head.symm (by simp) (by simp) hrl eq ff)

#print axioms safe_marker

theorem prefix_run {r : Word} {N : Nat} {c : Bool} (h : r <+: List.replicate N c) :
    r=List.replicate r.length c := by
  induction N generalizing r with
  | zero =>
    have he : r=[] := List.prefix_nil.mp h
    simp [he]
  | succ N ih =>
    cases r with
    | nil => rfl
    | cons d r =>
      rw [List.replicate_succ] at h
      obtain ⟨hd,hr⟩ := List.cons_prefix_cons.mp h
      change d::r = List.replicate (r.length+1) c
      rw [List.replicate_succ]
      rw [hd]
      exact congrArg (List.cons c) (ih hr)

theorem marker_inc_mixed (w : Word) (N : Nat) (hl : w.length≤N) (hb : 0<countLetter true w) :
    Inc w (List.replicate N false) := by
  constructor
  · intro h
    have he := prefix_run h
    rw [he,cnt_replicate_other true false _ (by decide)] at hb
    omega
  · intro h
    obtain ⟨t,ht⟩ := h
    have hlen := congrArg List.length ht; simp at hlen
    have he : t=[] := List.length_eq_zero_iff.mp (by omega)
    rw [he,List.append_nil] at ht
    rw [←ht,cnt_replicate_other true false _ (by decide)] at hb
    omega

theorem pure_a_completion (C : Code) (K B N : Nat) (hK : 3≤K) (hB : 2≤B)
    (hs : spines C (K-1) B) (r : Word) (hr : r <+: List.replicate N false) (hlen : r.length<K) :
    Completion C r := by
  have he := prefix_run hr
  have ha : countLetter false r≤K-1 := by
    calc
      countLetter false r = countLetter false (List.replicate r.length false) := congrArg (countLetter false) he
      _ = r.length := cnt_replicate false r.length
      _ ≤ K-1 := by omega
  have hb : countLetter true r≤B := by rw [he,cnt_replicate_other true false _ (by decide)]; omega
  exact complete C _ _ hs (by omega) hB r ha hb

theorem full_a_spine_can_complete (C : Code) (K B N : Nat) (hK : 3≤K) (hB : 2≤B) (hN : K≤N)
    (hs : spines C (K-1) B) (hud : UD C) (hlen : ∀ w∈C, w.length≤K)
    (hm : ∀ w∈C, 0<countLetter true w) : UD (List.replicate N false::C) := by
  apply safe_marker C (List.replicate N false) K hud
  · simpa using hN
  · simpa using (show 0<N by omega)
  · intro w hw; exact Nat.lt_of_lt_of_le (hm w hw) (cnt_le_len _ _)
  · exact hlen
  · intro w hw; exact marker_inc_mixed w N (Nat.le_trans (hlen w hw) hN) (hm w hw)
  · intro r hr hl
    exact pure_a_completion C K B N hK hB hs r hr hl

-- If no old word is longer than K, the short marker already creates a
-- complete decoding barrier; replacing that marker by any longer power
-- remains UD because the first possible old residual is shorter than K.
-- This follows from the same residual lemma with the actual old length cap.
#print axioms full_a_spine_can_complete

end MarkerCompletion30
