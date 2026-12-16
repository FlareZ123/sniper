import Std

namespace UnionBayonet117
abbrev Word := List Bool
abbrev Code := List Word

def factors (C X : Code) : Prop := ∀ w ∈ X, w ∈ C
def UD (C : Code) : Prop := ∀ X Y : Code, factors C X → factors C Y → X.flatten = Y.flatten → X = Y
def Completion (C : Code) (r : Word) : Prop := ∃ X Y : Code, factors C X ∧ factors C Y ∧ r ++ X.flatten = Y.flatten
def Inc (u v : Word) : Prop := ¬ u <+: v ∧ ¬ v <+: u
def OldResidual (C : Code) (r : Word) : Prop := ∃ w ∈ C, ∃ t : Word, t ≠ [] ∧ t ++ r = w

theorem factors_nil (C : Code) : factors C [] := by simp [factors]
theorem factors_cons (C : Code) (w : Word) (X : Code) (hw : w∈C) (hX : factors C X) : factors C (w::X) := by
  intro u hu
  rcases List.mem_cons.mp hu with e|h
  · rwa [e]
  · exact hX u h

theorem factors_app {C X Y : Code} (hX : factors C X) (hY : factors C Y) : factors C (X++Y) := by
  intro u hu
  exact (List.mem_append.mp hu).elim (hX u) (hY u)

theorem pref_append (x y : Word) : x <+: x++y := ⟨y,rfl⟩
theorem factors_aug {C : Code} {m : Word} {X : Code} (h : factors (m::C) X) (w : Word) (hw : w∈X) : w=m ∨ w∈C := by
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
    rw [List.flatten_append,List.flatten_append,←e,List.append_assoc,he]
  exact head_ne_of_app hne hUn hVn y x (hud _ _ (factors_app hu hy) (factors_app hv hx) h)

theorem empty_complete (C : Code) : Completion C [] := ⟨[],[],factors_nil C,factors_nil C,rfl⟩

theorem residual_drop {C : Code} {r w t : Word} (hr : OldResidual C r) (h : w++t=r) : OldResidual C t := by
  obtain ⟨z,hz,u,hu,he⟩ := hr
  refine ⟨z,hz,u++w,?_,?_⟩
  · simp [hu]
  · rw [List.append_assoc,h,he]

-- Refinement of the MarkerCompletion30 residual argument: a residual is
-- always a proper suffix of an old word, even if the new word is shorter
-- than some of the old words. Only comparable old residuals need completion.
theorem residual_impossible (C : Code) (m : Word) (hud : UD C)
    (hcomp : ∀ r : Word, OldResidual C r → (r <+: m ∨ m <+: r) → Completion C r)
    (U V X Y : Code) (r : Word) (hu : factors C U) (hv : factors C V)
    (hx : factors (m::C) X) (hy : factors (m::C) Y)
    (hne : U.head?≠V.head?) (hUn : U≠[]) (hVn : V≠[])
    (hr : OldResidual C r) (e : U.flatten++r=V.flatten)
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
      exact completed_residual_collision C hud U V r hu hv hne hUn hVn e (hcomp r hr (cmp.elim Or.inr Or.inl))
    · have hX : factors (m::C) X := fun w hw => hx w (List.mem_cons_of_mem _ hw)
      have hU : factors C (U++[w]) := factors_app hu (factors_cons C w [] hwC (factors_nil C))
      have hUne : U++[w]≠[] := by simp
      have hhead : (U++[w]).head?≠V.head? := by simpa only [head_app_nonempty hUn] using hne
      rcases cmp with cmp|cmp
      · obtain ⟨t,ht⟩ := cmp
        have hr' : OldResidual C t := residual_drop hr ht
        have e' : (U++[w]).flatten++t=V.flatten := by
          simp [List.append_assoc,ht,e]
        have f' : X.flatten=t++Y.flatten := by
          rw [←ht,List.append_assoc] at fw
          exact List.append_cancel_left fw
        exact residual_impossible C m hud hcomp (U++[w]) V X Y t hU hv hX hy hhead hUne hVn hr' e' f'
      · obtain ⟨t,ht⟩ := cmp
        have hr' : OldResidual C t := ⟨w,hwC,r,h0,ht⟩
        have e' : V.flatten++t=(U++[w]).flatten := by
          simp [←e,ht,List.append_assoc]
        have f' : Y.flatten=t++X.flatten := by
          rw [←ht,List.append_assoc] at fw
          exact (List.append_cancel_left fw).symm
        exact residual_impossible C m hud hcomp V (U++[w]) Y X t hv hU hy hX hhead.symm hVn hUne hr' e' f'
termination_by X.length+Y.length

theorem safe_marker_residual (C : Code) (m : Word) (hud : UD C)
    (hm : 0<m.length) (hn : ∀ w∈C, 0<w.length) (hinc : ∀ w∈C, Inc w m)
    (hcomp : ∀ r : Word, OldResidual C r → (r <+: m ∨ m <+: r) → Completion C r) : UD (m::C) := by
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
        · have hxn : x≠[] := by intro h; have hlen:=hn x hxC; simp [h] at hlen
          have hrl : OldResidual C r := ⟨y,hyC,x,hxn,hr⟩
          have eq : ([x]:Code).flatten++r=([y]:Code).flatten := by simpa using hr
          have ff : X.flatten=r++Y.flatten := by
            rw [←hr,List.append_assoc] at e'; exact List.append_cancel_left e'
          exact False.elim (residual_impossible C m hud hcomp [x] [y] X Y r hxc hyc hX hY head (by simp) (by simp) hrl eq ff)
        · have hyn : y≠[] := by intro h; have hlen:=hn y hyC; simp [h] at hlen
          have hrl : OldResidual C r := ⟨x,hxC,y,hyn,hr⟩
          have eq : ([y]:Code).flatten++r=([x]:Code).flatten := by simpa using hr
          have ff : Y.flatten=r++X.flatten := by
            rw [←hr,List.append_assoc] at e'; exact (List.append_cancel_left e').symm
          exact False.elim (residual_impossible C m hud hcomp [y] [x] Y X r hyc hxc hY hX head.symm (by simp) (by simp) hrl eq ff)

-- false=L, true=R. The geometry of the run argument supplies this
-- monotonicity on all adjacent interior runs.
theorem orient_mono (f : Nat → Bool) (h : ∀ k, f k=true → f (k+1)=true) {i j : Nat} (hij : i≤j) (hi : f i=true) : f j=true := by
  obtain ⟨n,rfl⟩ := Nat.exists_eq_add_of_le hij
  induction n with
  | zero => simpa using hi
  | succ n ih =>
    exact h (i+n) (ih (by omega))

-- In fact the first left-missing run suffices if another interior run
-- lies between it and the right-missing run.
theorem no_missing_pair (f : Nat → Bool) (h : ∀ k, f k=true → f (k+1)=true)
    (i k : Nat) (hik : i+2≤k)
    (hL : ¬ (f i=false ∧ f (i+1)=false))
    (hR : ¬ (f (k-1)=true ∧ f k=true)) : False := by
  have hn : f (i+1)=true := by
    cases e:f (i+1) with
    | true => rfl
    | false =>
      cases ei:f i with
      | false => exact False.elim (hL ⟨ei,e⟩)
      | true => have g:=h i ei; rw [e] at g; contradiction
  exact hR ⟨orient_mono f h (by omega) hn,orient_mono f h (by omega) hn⟩

-- Count-bounded spine extension, not a length-bounded marker theorem.
def spine (c : Bool) (k : Nat) : Word := List.replicate k c ++ [!c]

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

theorem prefix_count {u v : Word} (h : u <+: v) (c : Bool) : u.count c ≤ v.count c := by
  obtain ⟨t,ht⟩:=h
  rw [←ht,List.count_append]
  omega

theorem count_run (c : Bool) (n : Nat) : (List.replicate n c).count c=n := by
  simp

theorem count_run_other (c : Bool) (n : Nat) : (List.replicate n c).count (!c)=0 := by
  cases c <;> simp [List.count_replicate]

theorem spine_extension (C : Code) (c : Bool) (N : Nat) (hud : UD C)
    (hcount : ∀ w∈C, w.count c≤N) (hmixed : ∀ w∈C, 0<w.count (!c))
    (hcomplete : ∀ t≤N, Completion C (List.replicate t c)) : UD (spine c (N+1)::C) := by
  let r0 : Word := List.replicate (N+1) c
  have hpre : r0 <+: spine c (N+1) := ⟨[!c],rfl⟩
  have hcnt : r0.count c=N+1 := count_run c _
  apply safe_marker_residual C (spine c (N+1)) hud
  · simp [spine]
  · intro w hw; exact Nat.lt_of_lt_of_le (hmixed w hw) List.count_le_length
  · intro w hw
    constructor
    · intro h
      rcases List.prefix_or_prefix_of_prefix h hpre with h1|h2
      · have he:=prefix_run h1
        have hm:=hmixed w hw
        rw [he,count_run_other] at hm
        omega
      · have hle:=prefix_count h2 c
        rw [hcnt] at hle
        have hb:=hcount w hw
        omega
    · intro h
      have hle:=prefix_count (hpre.trans h) c
      rw [hcnt] at hle
      have hb:=hcount w hw
      omega
  · intro r hr cmp
    obtain ⟨w,hw,t,_,ht⟩:=hr
    have hb : r.count c≤N := by
      have h:=hcount w hw
      rw [←ht,List.count_append] at h
      omega
    have hp : r <+: r0 := by
      rcases cmp with h|h
      · rcases List.prefix_or_prefix_of_prefix h hpre with h1|h2
        · exact h1
        · have hle:=prefix_count h2 c
          rw [hcnt] at hle
          omega
      · have hle:=prefix_count (hpre.trans h) c
        rw [hcnt] at hle
        omega
    have he:=prefix_run hp
    rw [he]
    have hl : r.length≤N := by
      rw [he,count_run] at hb
      exact hb
    exact hcomplete r.length hl

#print axioms safe_marker_residual
#print axioms no_missing_pair
#print axioms spine_extension
end UnionBayonet117
