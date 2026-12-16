import Std

namespace TriggerTransport23
abbrev W := List Bool

def PF (C : W → Prop) : Prop := ∀ u v, C u → C v → u <+: v → u=v

def Valid (C : W → Prop) (xs : List W) : Prop := ∀ x ∈ xs, C x

def UD (C : W → Prop) : Prop :=
  ∀ xs ys : List W, Valid C xs → Valid C ys → xs.flatten=ys.flatten → xs=ys

theorem valid_cons {C : W → Prop} {x : W} {xs : List W} (h : Valid C (x::xs)) : C x ∧ Valid C xs :=
  ⟨h x (by simp), fun y hy => h y (by simp [hy])⟩

theorem prefix_compare_of_eq {α : Type} (x y r s : List α) (h : x++r=y++s) : x <+: y ∨ y <+: x := by
  rcases List.append_eq_append_iff.mp h with ⟨z,hz,_⟩ | ⟨z,hz,_⟩
  · exact Or.inl ⟨z,hz.symm⟩
  · exact Or.inr ⟨z,hz.symm⟩

theorem equal_first {C : W → Prop} (hp : PF C) {x y r s : W}
    (hx : C x) (hy : C y) (h : x++r=y++s) : x=y := by
  rcases prefix_compare_of_eq x y r s h with hxy|hyx
  · exact hp x y hx hy hxy
  · exact (hp y x hy hx hyx).symm

theorem token_compare {C : W → Prop} (hp : PF C) (xs ys : List W)
    (hxs : Valid C xs) (hys : Valid C ys) (r s : W)
    (h : xs.flatten++r <+: ys.flatten++s) : xs <+: ys ∨ ys <+: xs := by
  induction xs generalizing ys with
  | nil => exact Or.inl List.nil_prefix
  | cons x xs ih =>
    cases ys with
    | nil => exact Or.inr List.nil_prefix
    | cons y ys =>
      obtain ⟨hx,hrestx⟩ := valid_cons hxs
      obtain ⟨hy,hresty⟩ := valid_cons hys
      obtain ⟨z,hz⟩ := h
      simp only [List.flatten_cons,List.append_assoc] at hz
      have he := equal_first hp hx hy hz
      subst y
      have htail : xs.flatten++r <+: ys.flatten++s :=
        ⟨z,by simpa only [List.append_assoc] using List.append_cancel_left hz⟩
      rcases ih ys hrestx hresty htail with hxy|hyx
      · obtain ⟨t,ht⟩ := hxy
        exact Or.inl ⟨t,by simp [ht]⟩
      · obtain ⟨t,ht⟩ := hyx
        exact Or.inr ⟨t,by simp [ht]⟩

structure Entry where
  pre : List W
  hole : W
  tail : W

def input (e : Entry) : W := e.pre.flatten ++ e.hole ++ e.tail

def output (e : Entry) : W := e.hole ++ e.pre.reverse.flatten ++ e.tail

def entryGood (S H : W → Prop) (e : Entry) : Prop := Valid S e.pre ∧ H e.hole

theorem output_perm (e : Entry) : (output e).Perm (input e) := by
  unfold output input
  apply List.Perm.append_right
  have p := (List.reverse_perm e.pre).flatten
  have q : (e.hole ++ e.pre.flatten).Perm (e.pre.flatten ++ e.hole) := by
    exact List.perm_append_comm
  exact (p.append_left e.hole).trans q

theorem output_length (e : Entry) : (output e).length=(input e).length := (output_perm e).length_eq

theorem output_count (e : Entry) (b : Bool) : (output e).count b=(input e).count b := (output_perm e).count_eq b

theorem output_valid {S H : W → Prop} {e : Entry} (h : entryGood S H e) :
  Valid (fun w => S w ∨ H w) (e.hole :: e.pre.reverse) := by
  intro x hx
  simp only [List.mem_cons,List.mem_reverse] at hx
  rcases hx with rfl|hx
  · exact Or.inr h.2
  · exact Or.inl (h.1 x hx)

-- If the left token contexts of two entries ending at the same hole are
-- suffix-incomparable, an output prefix relation forces an input prefix relation.
theorem transport_prefix {S H : W → Prop} (hpf : PF (fun w => S w ∨ H w))
    (e f : Entry) (he : entryGood S H e) (hf : entryGood S H f)
    (anti : e.hole=f.hole → (e.pre.reverse <+: f.pre.reverse ∨ f.pre.reverse <+: e.pre.reverse) → e.pre=f.pre)
    (h : output e <+: output f) : input e <+: input f := by
  have ht : (e.hole::e.pre.reverse).flatten ++ e.tail <+: (f.hole::f.pre.reverse).flatten ++ f.tail := by
    simpa [output,List.append_assoc] using h
  have hc := token_compare hpf _ _ (output_valid he) (output_valid hf) _ _ ht
  have hh : e.hole=f.hole := by
    rcases hc with ⟨z,hz⟩|⟨z,hz⟩
    · exact (List.cons.inj (show e.hole::(e.pre.reverse++z)=f.hole::f.pre.reverse from hz)).1
    · exact (List.cons.inj (show f.hole::(f.pre.reverse++z)=e.hole::e.pre.reverse from hz)).1.symm
  have hctx : e.pre.reverse <+: f.pre.reverse ∨ f.pre.reverse <+: e.pre.reverse := by
    rcases hc with ⟨z,hz⟩|⟨z,hz⟩
    · exact Or.inl ⟨z,(List.cons.inj (by simpa using hz)).2⟩
    · exact Or.inr ⟨z,(List.cons.inj (by simpa using hz)).2⟩
  have hp := anti hh hctx
  obtain ⟨z,hz⟩ := h
  simp only [output,hp,hh,List.append_assoc] at hz
  have htail := List.append_cancel_left (List.append_cancel_left hz)
  refine ⟨z,?_⟩
  simp only [input,hp,hh,List.append_assoc]
  rw [htail]

-- A nonempty token list with exactly its first token in T.
def FirstTrigger (T : W → Prop) (xs : List W) : Prop :=
  ∃ x us, xs=x::us ∧ T x ∧ (∀ u ∈ us, ¬ T u)

theorem trigger_suffix {T : W → Prop} (xs ys : List W) (hx : FirstTrigger T xs)
    (hy : FirstTrigger T ys) (h : xs.reverse <+: ys.reverse) : xs=ys := by
  obtain ⟨x,us,rfl,hTx,hU⟩ := hx
  obtain ⟨y,vs,rfl,hTy,hV⟩ := hy
  obtain ⟨z,hz⟩ := h
  have hr := congrArg List.reverse hz
  simp only [List.reverse_append,List.reverse_reverse] at hr
  cases hz' : z.reverse with
  | nil => simpa [hz'] using hr
  | cons t ts =>
    rw [hz'] at hr
    simp only [List.cons_append,List.cons.injEq] at hr
    have hm : x∈vs := by
      rw [← hr.2]
      simp
    exact False.elim (hV x hm hTx)

theorem trigger_anti {T : W → Prop} (xs ys : List W) (hx : FirstTrigger T xs)
    (hy : FirstTrigger T ys) (h : xs.reverse <+: ys.reverse ∨ ys.reverse <+: xs.reverse) : xs=ys := by
  rcases h with h|h
  · exact trigger_suffix xs ys hx hy h
  · exact (trigger_suffix ys xs hy hx h).symm

theorem transport_trigger_prefix {S H T : W → Prop} (hpf : PF (fun w => S w ∨ H w))
    (e f : Entry) (he : entryGood S H e) (hf : entryGood S H f)
    (hte : FirstTrigger T e.pre) (htf : FirstTrigger T f.pre)
    (h : output e <+: output f) : input e <+: input f :=
  transport_prefix hpf e f he hf (fun _ hc => trigger_anti _ _ hte htf hc) h

def AllGood (S H T : W → Prop) (E : Entry → Prop) : Prop :=
  ∀ e, E e → entryGood S H e ∧ FirstTrigger T e.pre

def FamilyCode (S : W → Prop) (E : Entry → Prop) (w : W) : Prop :=
  S w ∨ ∃ e, E e ∧ w=input e

def FamilyOut (S : W → Prop) (E : Entry → Prop) (w : W) : Prop :=
  S w ∨ ∃ e, E e ∧ w=output e

def InputPF (E : Entry → Prop) : Prop :=
  ∀ e f, E e → E f → input e <+: input f → input e=input f

theorem input_starts {S H T : W → Prop} {e : Entry} (hg : entryGood S H e)
    (ht : FirstTrigger T e.pre) : ∃ (t : W) (us : List W), S t ∧ T t ∧
      (∀ u ∈ us, S u ∧ ¬T u) ∧ input e=t++us.flatten++e.hole++e.tail := by
  obtain ⟨t,us,he,hT,hU⟩ := ht
  have hv : Valid S (t::us) := by simpa [he] using hg.1
  refine ⟨t,us,(valid_cons hv).1,hT,?_,?_⟩
  · intro u hu
    exact ⟨(valid_cons hv).2 u hu,hU u hu⟩
  · simp [input,he]

theorem out_short_incomparable {S H : W → Prop} (hpf : PF (fun w=>S w∨H w))
    (hdis : ∀ w, S w → H w → False) (e : Entry) (he : entryGood S H e)
    (w : W) (hw : S w) : ¬ (w <+: output e) ∧ ¬ (output e <+: w) := by
  constructor
  · intro h
    obtain ⟨z,hz⟩ := h
    have heq : w=e.hole := equal_first hpf (Or.inl hw) (Or.inr he.2) (by simpa only [output,List.append_assoc] using hz)
    exact hdis e.hole (heq ▸ hw) he.2
  · intro h
    obtain ⟨z,hz⟩ := h
    have hh : e.hole <+: w := ⟨e.pre.reverse.flatten++e.tail++z,by simpa [output,List.append_assoc] using hz⟩
    have heq := hpf _ _ (Or.inr he.2) (Or.inl hw) hh
    exact hdis w hw (heq ▸ he.2)

theorem output_family_pf {S H T : W → Prop} {E : Entry → Prop}
    (hpf : PF (fun w=>S w∨H w)) (hdis : ∀ w, S w → H w → False)
    (hg : AllGood S H T E) (hi : ∀ e f, E e → E f → input e <+: input f → e.pre=f.pre ∧ e.hole=f.hole ∧ e.tail=f.tail) :
    PF (FamilyOut S E) := by
  intro x y hx hy hp
  rcases hx with hx|⟨e,he,rfl⟩ <;> rcases hy with hy|⟨f,hf,rfl⟩
  · exact hpf _ _ (Or.inl hx) (Or.inl hy) hp
  · exact False.elim ((out_short_incomparable hpf hdis f (hg f hf).1 x hx).1 hp)
  · exact False.elim ((out_short_incomparable hpf hdis e (hg e he).1 y hy).2 hp)
  · have hin := transport_trigger_prefix hpf e f (hg e he).1 (hg f hf).1 (hg e he).2 (hg f hf).2 hp
    obtain ⟨hpre,hh,ht⟩ := hi e f he hf hin
    simp [output,hpre,hh,ht]

-- Every valid source entry has an unambiguous parse into its S-token prefix,
-- its first hole, and the remaining tail. Equal inputs imply equal entries.
theorem equal_input_entry {S H : W → Prop} (hpf : PF (fun w=>S w∨H w))
    (hdis : ∀ w, S w → H w → False) (e f : Entry)
    (he : entryGood S H e) (hf : entryGood S H f) (h : input e=input f) :
    e.pre=f.pre ∧ e.hole=f.hole ∧ e.tail=f.tail := by
  have hev : Valid (fun w=>S w∨H w) (e.pre++[e.hole]) := by
    intro x hx
    simp only [List.mem_append,List.mem_singleton] at hx
    rcases hx with hx|rfl
    · exact Or.inl (he.1 x hx)
    · exact Or.inr he.2
  have hfv : Valid (fun w=>S w∨H w) (f.pre++[f.hole]) := by
    intro x hx
    simp only [List.mem_append,List.mem_singleton] at hx
    rcases hx with hx|rfl
    · exact Or.inl (hf.1 x hx)
    · exact Or.inr hf.2
  have hp : (e.pre++[e.hole]).flatten++e.tail <+: (f.pre++[f.hole]).flatten++f.tail :=
    ⟨[],by simpa [input,List.flatten_append,List.append_assoc] using h⟩
  have hc := token_compare hpf _ _ hev hfv _ _ hp
  have heq : e.pre++[e.hole]=f.pre++[f.hole] := by
    rcases hc with ⟨z,hz⟩|⟨z,hz⟩
    · cases z with
      | nil => simpa using hz
      | cons z zs =>
        have hm : e.hole∈f.pre++[f.hole] := by rw [← hz]; simp
        have hs : e.hole∈f.pre := by
          -- e.hole occurs strictly before the final hole in this token list.
          have hlen := congrArg List.length hz
          simp at hlen
          have hepre : e.hole∈e.pre++[e.hole] := by simp
          have hprefix : e.pre++[e.hole] <+: f.pre := by
            have h := List.append_eq_append_iff.mp (show (e.pre++[e.hole])++(z::zs)=f.pre++[f.hole] from hz)
            rcases h with ⟨u,hu,_⟩|⟨u,hu,_⟩
            · exact ⟨u,hu.symm⟩
            · have hh := congrArg List.length hu
              simp at hh
              have hzu : u++(z::zs)=[f.hole] := by
                apply List.append_cancel_left (as:=f.pre)
                simpa only [hu,List.append_assoc] using hz
              have hzul := congrArg List.length hzu
              simp at hzul
              have hz0 : u=[] := List.length_eq_zero_iff.mp (by omega)
              exact ⟨[],by simpa [hz0] using hu⟩
          obtain ⟨u,hu⟩ := hprefix
          rw [← hu]; simp
        exact False.elim (hdis e.hole (hf.1 e.hole hs) he.2)
    · cases z with
      | nil => simpa using hz.symm
      | cons z zs =>
        have hprefix : f.pre++[f.hole] <+: e.pre := by
          have hh := List.append_eq_append_iff.mp (show (f.pre++[f.hole])++(z::zs)=e.pre++[e.hole] from hz)
          rcases hh with ⟨u,hu,_⟩|⟨u,hu,_⟩
          · exact ⟨u,hu.symm⟩
          · have hzu : u++(z::zs)=[e.hole] := by
              apply List.append_cancel_left (as:=e.pre)
              simpa only [hu,List.append_assoc] using hz
            have hzul := congrArg List.length hzu
            simp at hzul
            have hz0 : u=[] := List.length_eq_zero_iff.mp (by omega)
            exact ⟨[],by simpa [hz0] using hu⟩
        obtain ⟨u,hu⟩ := hprefix
        have hs : f.hole∈e.pre := by rw [← hu]; simp
        exact False.elim (hdis f.hole (he.1 f.hole hs) hf.2)
  have hrev := congrArg List.reverse heq
  simp only [List.reverse_append,List.reverse_cons,List.reverse_nil,List.nil_append,List.singleton_append,List.cons.injEq] at hrev
  have hpre := congrArg List.reverse hrev.2
  simp only [List.reverse_reverse] at hpre
  have htail : e.tail=f.tail := by
    simp only [input,hpre,hrev.1,List.append_assoc] at h
    exact List.append_cancel_left (List.append_cancel_left h)
  exact ⟨hpre,hrev.1,htail⟩

theorem output_family_pf_simple {S H T : W → Prop} {E : Entry → Prop}
    (hpf : PF (fun w=>S w∨H w)) (hdis : ∀ w, S w → H w → False)
    (hg : AllGood S H T E) (hi : InputPF E) : PF (FamilyOut S E) :=
  output_family_pf hpf hdis hg (fun e f he hf hp => equal_input_entry hpf hdis e f (hg e he).1 (hg f hf).1 (hi e f he hf hp))

theorem source_starts {S H T : W → Prop} {E : Entry → Prop}
    (hg : AllGood S H T E) {w : W} (hw : FamilyCode S E w) :
    ∃ s r : W, S s ∧ w=s++r := by
  rcases hw with hs|⟨e,he,rfl⟩
  · exact ⟨w,[],hs,by simp⟩
  · obtain ⟨t,us,ht,_,_,heq⟩ := input_starts (hg e he).1 (hg e he).2
    exact ⟨t,us.flatten++e.hole++e.tail,ht,by simpa only [List.append_assoc] using heq⟩

theorem residual_blocked {S H T : W → Prop} {E : Entry → Prop}
    (hpf : PF (fun w=>S w∨H w)) (hdis : ∀ w, S w → H w → False)
    (hne : ∀ w, H w → w≠[]) (hg : AllGood S H T E)
    (us : List W) (hu : ∀ u ∈ us, S u ∧ ¬T u) (h z : W) (hh : H h)
    (xs : List W) (hx : Valid (FamilyCode S E) xs) :
    xs.flatten ≠ us.flatten++h++z := by
  induction us generalizing xs with
  | nil =>
    intro he
    cases xs with
    | nil =>
      simp only [List.flatten_nil,List.nil_append] at he
      exact hne h hh (List.append_eq_nil_iff.mp he.symm).1
    | cons x xs =>
      obtain ⟨s,r,hs,hxsr⟩ := source_starts hg (valid_cons hx).1
      simp only [List.flatten_nil,List.nil_append,List.flatten_cons,hxsr,List.append_assoc] at he
      have heq : s=h := equal_first hpf (Or.inl hs) (Or.inr hh) he
      exact hdis h (heq ▸ hs) hh
  | cons u us ih =>
    intro he
    have hhead := hu u (by simp)
    have hrest : ∀ v ∈ us, S v ∧ ¬T v := fun v hv => hu v (by simp [hv])
    cases xs with
    | nil =>
      simp only [List.flatten_nil,List.flatten_cons,List.append_assoc] at he
      have hnil := List.append_eq_nil_iff.mp he.symm
      have hnil2 := List.append_eq_nil_iff.mp hnil.2
      exact hne h hh (List.append_eq_nil_iff.mp hnil2.2).1
    | cons x xs =>
      obtain ⟨hxx,hrestx⟩ := valid_cons hx
      simp only [List.flatten_cons,List.append_assoc] at he
      rcases hxx with hs|⟨e,heE,rfl⟩
      · have heq : x=u := equal_first hpf (Or.inl hs) (Or.inl hhead.1) he
        subst x
        exact ih hrest xs hrestx (by simpa only [List.append_assoc] using List.append_cancel_left he)
      · obtain ⟨t,vs,ht,hT,_,heq⟩ := input_starts (hg e heE).1 (hg e heE).2
        simp only [heq,List.append_assoc] at he
        have heq' : t=u := equal_first hpf (Or.inl ht) (Or.inl hhead.1) he
        exact hhead.2 (heq' ▸ hT)

theorem source_first_equal {S H T : W → Prop} {E : Entry → Prop}
    (hpf : PF (fun w=>S w∨H w)) (hdis : ∀ w, S w → H w → False)
    (hne : ∀ w, H w → w≠[]) (hg : AllGood S H T E) (hi : InputPF E)
    (x y : W) (xs ys : List W)
    (hx : FamilyCode S E x) (hy : FamilyCode S E y)
    (hxs : Valid (FamilyCode S E) xs) (hys : Valid (FamilyCode S E) ys)
    (h : x++xs.flatten=y++ys.flatten) : x=y := by
  rcases hx with hx|⟨e,he,rfl⟩ <;> rcases hy with hy|⟨f,hf,rfl⟩
  · exact equal_first hpf (Or.inl hx) (Or.inl hy) h
  · obtain ⟨t,us,ht,hT,hU,hin⟩ := input_starts (hg f hf).1 (hg f hf).2
    rw [hin] at h
    simp only [List.append_assoc] at h
    have heq : x=t := equal_first hpf (Or.inl hx) (Or.inl ht) h
    subst x
    exfalso
    exact residual_blocked hpf hdis hne hg us hU f.hole (f.tail++ys.flatten) (hg f hf).1.2 xs hxs
      (by simpa only [List.append_assoc] using List.append_cancel_left h)
  · obtain ⟨t,us,ht,hT,hU,hin⟩ := input_starts (hg e he).1 (hg e he).2
    rw [hin] at h
    simp only [List.append_assoc] at h
    have heq : t=y := equal_first hpf (Or.inl ht) (Or.inl hy) h
    subst y
    exfalso
    exact residual_blocked hpf hdis hne hg us hU e.hole (e.tail++xs.flatten) (hg e he).1.2 ys hys
      (by simpa only [List.append_assoc] using List.append_cancel_left h.symm)
  · rcases prefix_compare_of_eq _ _ _ _ h with hp|hp
    · exact hi e f he hf hp
    · exact (hi f e hf he hp).symm

theorem source_nonempty {S H T : W → Prop} {E : Entry → Prop}
    (hne : ∀ w, S w → w≠[]) (hg : AllGood S H T E) (w : W) (hw : FamilyCode S E w) : w≠[] := by
  obtain ⟨s,r,hs,rfl⟩ := source_starts hg hw
  intro h
  exact hne s hs (List.append_eq_nil_iff.mp h).1

theorem source_ud {S H T : W → Prop} {E : Entry → Prop}
    (hpf : PF (fun w=>S w∨H w)) (hdis : ∀ w, S w → H w → False)
    (hnes : ∀ w, S w → w≠[]) (hneh : ∀ w, H w → w≠[])
    (hg : AllGood S H T E) (hi : InputPF E) : UD (FamilyCode S E) := by
  intro xs
  induction xs with
  | nil =>
    intro ys hx hy h
    cases ys with
    | nil => rfl
    | cons y ys =>
      simp only [List.flatten_nil,List.flatten_cons] at h
      exact False.elim (source_nonempty hnes hg y (valid_cons hy).1 (List.append_eq_nil_iff.mp h.symm).1)
  | cons x xs ih =>
    intro ys hx hy h
    cases ys with
    | nil =>
      simp only [List.flatten_nil,List.flatten_cons] at h
      exact False.elim (source_nonempty hnes hg x (valid_cons hx).1 (List.append_eq_nil_iff.mp h).1)
    | cons y ys =>
      obtain ⟨hxx,hrestx⟩ := valid_cons hx
      obtain ⟨hyy,hresty⟩ := valid_cons hy
      simp only [List.flatten_cons] at h
      have he := source_first_equal hpf hdis hneh hg hi x y xs ys hxx hyy hrestx hresty h
      subst y
      have ht := ih ys hrestx hresty (List.append_cancel_left h)
      simp [ht]

theorem output_injective_on_inputs {S H T : W → Prop} {E : Entry → Prop}
    (hpf : PF (fun w=>S w∨H w)) (hg : AllGood S H T E) (hi : InputPF E)
    (e f : Entry) (he : E e) (hf : E f) (h : output e=output f) : input e=input f :=
  hi e f he hf (transport_trigger_prefix hpf e f (hg e he).1 (hg f hf).1 (hg e he).2 (hg f hf).2 ⟨[],by simpa using h⟩)

def contribution (k : Nat) (w : W) : Nat := if w.length=k then 2^(w.count true) else 0

theorem profile_transport (ss : List W) (es : List Entry) (k : Nat) :
    ((ss++es.map output).map (contribution k)).sum =
    ((ss++es.map input).map (contribution k)).sum := by
  simp only [List.map_append,List.map_map,List.sum_append]
  have he : List.map (contribution k ∘ output) es = List.map (contribution k ∘ input) es := by
    apply List.map_congr_left
    intro e _
    simp [contribution,output_length,output_count]
  rw [he]

theorem cardinality_transport (ss : List W) (es : List Entry) :
    (ss++es.map output).length=(ss++es.map input).length := by simp

theorem long_marker_pf {C : W → Prop} (hp : PF C) (N : Nat)
    (hm : ∀ w, C w → false∈w) (hl : ∀ w, C w → w.length<N) :
    PF (fun w => C w ∨ w=List.replicate N true) := by
  intro x y hx hy hxy
  rcases hx with hx|rfl <;> rcases hy with hy|rfl
  · exact hp x y hx hy hxy
  · have hb := hxy.sublist.subset (hm x hx)
    simp at hb
  · have hlen := hxy.length_le
    simp at hlen
    have := hl y hy
    omega
  · rfl

theorem family_marker_pf {S H T : W → Prop} {E : Entry → Prop}
    (hpf : PF (fun w=>S w∨H w)) (hdis : ∀ w, S w → H w → False)
    (hg : AllGood S H T E) (hi : InputPF E) (N : Nat)
    (hm : ∀ w, FamilyCode S E w → false∈w) (hl : ∀ w, FamilyCode S E w → w.length<N) :
    PF (fun w => FamilyOut S E w ∨ w=List.replicate N true) := by
  apply long_marker_pf (output_family_pf_simple hpf hdis hg hi) N
  · intro w hw
    rcases hw with hw|⟨e,he,rfl⟩
    · exact hm _ (Or.inl hw)
    · exact (output_perm e).mem_iff.mpr (hm _ (Or.inr ⟨e,he,rfl⟩))
  · intro w hw
    rcases hw with hw|⟨e,he,rfl⟩
    · exact hl _ (Or.inl hw)
    · rw [output_length]
      exact hl _ (Or.inr ⟨e,he,rfl⟩)

#print axioms transport_trigger_prefix
#print axioms output_perm
#print axioms output_family_pf_simple
#print axioms source_ud
#print axioms output_injective_on_inputs
#print axioms profile_transport
#print axioms cardinality_transport
#print axioms family_marker_pf
end TriggerTransport23
