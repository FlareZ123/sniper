import Std

/-! Independent literal-occurrence support proof for the anchored deletion bound.
The ambient word is represented by its original position labels. Retaining a
subset of variable positions changes adjacency precisely by removing all original
positions strictly between the selected endpoints. The order signature is a
fixed Boolean condition, since standardizing a subword does not change order.
No mathlib or `native_decide` is used. -/
namespace MahonianOccurrence85

def vars (d : Nat) : List Nat := (List.range d).map (fun i => 2*i+1)

theorem mem_vars {d x : Nat} : x ∈ vars d ↔ ∃ i, i < d ∧ x = 2*i+1 := by
  simp only [vars, List.mem_map, List.mem_range]
  constructor <;> rintro ⟨i, hi, he⟩ <;> exact ⟨i, hi, he.symm⟩

theorem vars_nodup (d : Nat) : (vars d).Nodup := by
  unfold vars List.Nodup
  rw [List.pairwise_map]
  exact List.nodup_range.imp (by intro a b h he; apply h; omega)

theorem vars_length (d : Nat) : (vars d).length = d := by simp [vars]

theorem even_not_var {d i : Nat} : 2*i ∉ vars d := by
  intro h
  obtain ⟨j, _, he⟩ := mem_vars.mp h
  omega

theorem var_neighbors {d x : Nat} (h : x ∈ vars d) :
    0 < x ∧ x < 2*d ∧ x-1 ∉ vars d ∧ x+1 ∉ vars d := by
  obtain ⟨i, hi, rfl⟩ := mem_vars.mp h
  refine ⟨by omega, by omega, ?_, ?_⟩
  · have he : 2*i+1-1=2*i := by omega
    rw [he]
    exact even_not_var
  · have heven_eq : 2*i+1+1 = 2*(i+1) := by omega
    rw [heven_eq]
    exact even_not_var

-- The combinatorial support injection: a required-deleted variable is charged
-- to its selected fixed left neighbor, a required-retained variable to itself.
-- The right neighbor of the last deleted variable is an unused selected slot.
theorem last_false (P : Nat → Prop) (d : Nat)
    (h : ∃ i, i < d ∧ ¬ P i) :
    ∃ i, i < d ∧ ¬ P i ∧ ∀ j, i < j → j < d → P j := by
  classical
  induction d with
  | zero => obtain ⟨i, hi, _⟩ := h; omega
  | succ d ih =>
    by_cases hd : P d
    · have h' : ∃ i, i < d ∧ ¬P i := by
        obtain ⟨i, hi, hn⟩ := h
        have hlt : i < d := by
          by_cases he : i < d
          · exact he
          · have hieq : i=d := by omega
            subst i
            contradiction
        exact ⟨i,hlt,hn⟩
      obtain ⟨i, hi, hn, hm⟩ := ih h'
      refine ⟨i, by omega, hn, ?_⟩
      intro j hj hjd
      by_cases he : j=d
      · simpa [he] using hd
      · exact hm j hj (by omega)
    · exact ⟨d, by omega, hd, by intro j h1 h2; omega⟩

theorem full_support_selected (d : Nat) (I : List Nat)
    (hlen : I.length ≤ d)
    (h : ∀ i, i < d → 2*i+1 ∈ I ∨ (2*i ∈ I ∧ 2*i+2 ∈ I)) :
    ∀ i, i < d → 2*i+1 ∈ I := by
  classical
  let f : Nat → Nat := fun i => if 2*i+1 ∈ I then 2*i+1 else 2*i
  let J := (List.range d).map f
  have hf (i : Nat) : 2*i ≤ f i ∧ f i ≤ 2*i+1 := by
    simp only [f]; split <;> omega
  have hJ : J.Nodup := by
    unfold J List.Nodup
    rw [List.pairwise_map]
    apply List.nodup_range.imp
    intro a b hn he
    have := hf a; have := hf b; omega
  have hsub : J ⊆ I := by
    intro x hx
    obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hx
    have hi' := List.mem_range.mp hi
    by_cases hh : 2*i+1 ∈ I
    · simp [f,hh]
    · have hh' := (h i hi').resolve_left hh
      simpa [f,hh] using hh'.1
  intro i hi
  apply Classical.byContradiction
  intro hneg
  obtain ⟨i, hi, hni, hlast⟩ := last_false (fun i => 2*i+1 ∈ I) d ⟨i,hi,hneg⟩
  have hextra : 2*i+2 ∈ I := ((h i hi).resolve_left hni).2
  have hnot : 2*i+2 ∉ J := by
    intro hm
    obtain ⟨j, hj, he⟩ := List.mem_map.mp hm
    have hj' := List.mem_range.mp hj
    have hb := hf j
    have heq : j=i+1 := by omega
    have hjm : 2*j+1 ∈ I := hlast j (by omega) hj'
    simp [f,hjm] at he
    omega
  have hnew : ((2*i+2) :: J).Nodup := List.nodup_cons.mpr ⟨hnot,hJ⟩
  have hs : ((2*i+2) :: J) ⊆ I := by
    intro x hx
    rcases List.mem_cons.mp hx with he|hm
    · simpa [he] using hextra
    · exact hsub hm
  have hle := hnew.length_le_of_subset hs
  simp [J] at hle
  omega

theorem full_support_exact (d : Nat) (I : List Nat)
    (hlen : I.length ≤ d)
    (h : ∀ i, i < d → 2*i+1 ∈ I ∨ (2*i ∈ I ∧ 2*i+2 ∈ I)) :
    ∀ x, x ∈ I ↔ x ∈ vars d := by
  have hs : vars d ⊆ I := by
    intro x hx
    obtain ⟨i, hi, rfl⟩ := mem_vars.mp hx
    exact full_support_selected d I hlen h i hi
  intro x
  refine ⟨?_, fun hx => hs hx⟩
  intro hx
  apply Classical.byContradiction
  intro hn
  have hn' : (x :: vars d).Nodup := List.nodup_cons.mpr ⟨hn,vars_nodup d⟩
  have hs' : (x :: vars d) ⊆ I := by
    intro y hy
    rcases List.mem_cons.mp hy with he|hm
    · simpa [he] using hx
    · exact hs hm
  have hle := hn'.length_le_of_subset hs'
  simp [vars] at hle
  omega

-- Literal anchored/vincular occurrence in a retained subword.
structure Occ where
  selected : List Nat
  required : List (Nat × Nat)
  left : Bool
  right : Bool
  orderOK : Bool
  validEdges : ∀ e ∈ required, e.1 < e.2 ∧ e.1 ∈ selected ∧ e.2 ∈ selected

def kept (d : Nat) (s : Nat → Bool) (x : Nat) : Prop := x ∉ vars d ∨ s x = true

def gap (o : Occ) (x : Nat) : Prop := ∃ e ∈ o.required, e.1 < x ∧ x < e.2

def occurrence (n d : Nat) (o : Occ) (s : Nat → Bool) : Prop :=
  o.orderOK = true ∧ (o.left = true → 0 ∈ o.selected) ∧
  (o.right = true → n-1 ∈ o.selected) ∧
  (∀ x ∈ o.selected, kept d s x) ∧
  (∀ x, gap o x → ¬kept d s x)

-- If a viable required gap contains a variable, the immediate fixed
-- neighbors of that variable must be its selected endpoints.
theorem gap_neighbors {n d : Nat} {o : Occ} {s : Nat → Bool}
    (ho : occurrence n d o s) {i : Nat} (_hi : i < d) (hg : gap o (2*i+1)) :
    2*i ∈ o.selected ∧ 2*i+2 ∈ o.selected := by
  obtain ⟨e, he, hl, hr⟩ := hg
  obtain ⟨_, ha, hb⟩ := o.validEdges e he
  have h1 : e.1 = 2*i := by
    apply Classical.byContradiction
    intro hne
    have hg' : gap o (2*i) := ⟨e,he,by omega,by omega⟩
    exact ho.2.2.2.2 _ hg' (Or.inl even_not_var)
  have h2 : e.2 = 2*i+2 := by
    apply Classical.byContradiction
    intro hne
    have hg' : gap o (2*i+2) := ⟨e,he,by omega,by omega⟩
    have heven : 2*i+2 ∉ vars d := by
      have hEq : 2*i+2 = 2*(i+1) := by omega
      rw [hEq]
      exact even_not_var
    exact ho.2.2.2.2 _ hg' (Or.inl heven)
  simpa [h1,h2] using And.intro ha hb

theorem occurrence_support_full {n d : Nat} (hn : 2*d+1 ≤ n) (o : Occ)
    (hlen : o.selected.length ≤ d) (s : Nat → Bool) (ho : occurrence n d o s)
    (hall : ∀ x ∈ vars d, x ∈ o.selected ∨ gap o x) :
    (∀ x, x ∈ o.selected ↔ x ∈ vars d) ∧ o.required = [] ∧
      o.left = false ∧ o.right = false := by
  have hs : ∀ x, x ∈ o.selected ↔ x ∈ vars d := by
    apply full_support_exact d o.selected hlen
    intro i hi
    rcases hall (2*i+1) (mem_vars.mpr ⟨i,hi,rfl⟩) with hm|hg
    · exact Or.inl hm
    · exact Or.inr (gap_neighbors ho hi hg)
  refine ⟨hs, ?_, ?_, ?_⟩
  · cases hreq : o.required with
    | nil => rfl
    | cons e es =>
      have he : e ∈ o.required := by simp [hreq]
      obtain ⟨hlt,ha,hb⟩ := o.validEdges e he
      obtain ⟨i,hi,hea⟩ := mem_vars.mp ((hs _).mp ha)
      obtain ⟨j,hj,heb⟩ := mem_vars.mp ((hs _).mp hb)
      have hg : gap o (2*i+2) := ⟨e,he,by omega,by omega⟩
      have hev : 2*i+2 ∉ vars d := by
        have hEq : 2*i+2 = 2*(i+1) := by omega
        rw [hEq]
        exact even_not_var
      exact False.elim (ho.2.2.2.2 _ hg (Or.inl hev))
  · cases h : o.left with
    | false => rfl
    | true =>
      have hh := (hs 0).mp (ho.2.1 h)
      obtain ⟨i,_,he⟩ := mem_vars.mp hh
      omega
  · cases h : o.right with
    | false => rfl
    | true =>
      have hh := (hs (n-1)).mp (ho.2.2.1 h)
      obtain ⟨i,hi,he⟩ := mem_vars.mp hh
      omega


-- A finite signed Boolean difference; evaluation order is explicit.
def setBit (s : Nat → Bool) (x : Nat) (b : Bool) : Nat → Bool :=
  fun y => if y=x then b else s y

def mixed : List Nat → ((Nat → Bool) → Int) → (Nat → Bool) → Int
  | [], f, s => f s
  | x::xs, f, s =>
    mixed xs (fun t => f (setBit t x true)) s -
      mixed xs (fun t => f (setBit t x false)) s

noncomputable def indicator (p : Prop) : Int := by
  classical
  exact if p then 1 else 0

@[simp] theorem indicator_true : indicator True = 1 := by simp [indicator]
@[simp] theorem indicator_false : indicator False = 0 := by simp [indicator]

theorem indicator_of_true {p : Prop} (hp : p) : indicator p = 1 := by
  simp [indicator,hp]

theorem indicator_of_false {p : Prop} (hp : ¬p) : indicator p = 0 := by
  simp [indicator,hp]

theorem mixed_zero (l : List Nat) (s : Nat → Bool) :
    mixed l (fun _ => 0) s = 0 := by
  induction l with
  | nil => rfl
  | cons x xs ih => simp [mixed,ih]

theorem mixed_add (l : List Nat) (f g : (Nat → Bool) → Int) (s : Nat → Bool) :
    mixed l (fun t => f t + g t) s = mixed l f s + mixed l g s := by
  induction l generalizing f g with
  | nil => rfl
  | cons x xs ih =>
    simp only [mixed]
    rw [ih,ih]
    omega

theorem mixed_mul (l : List Nat) (a : Int) (f : (Nat → Bool) → Int) (s : Nat → Bool) :
    mixed l (fun t => a * f t) s = a * mixed l f s := by
  induction l generalizing f with
  | nil => rfl
  | cons x xs ih =>
    simp only [mixed]
    rw [ih,ih,Int.mul_sub]

def independent (v : Nat) (f : (Nat → Bool) → Int) : Prop :=
  ∀ s t, (∀ x, x ≠ v → s x = t x) → f s = f t

theorem independent_setBit {v : Nat} {f : (Nat → Bool) → Int}
    (h : independent v f) (x : Nat) (b : Bool) :
    independent v (fun t => f (setBit t x b)) := by
  intro s t hst
  apply h
  intro y hyv
  by_cases hyx : y=x
  · simp [setBit,hyx]
  · simp [setBit,hyx,hst y hyv]

theorem mixed_cancel (l : List Nat) (v : Nat) (hv : v ∈ l)
    (f : (Nat → Bool) → Int) (h : independent v f) (s : Nat → Bool) :
    mixed l f s = 0 := by
  induction l generalizing f with
  | nil => simp at hv
  | cons x xs ih =>
    rcases List.mem_cons.mp hv with he|hm
    · subst v
      have heq : (fun t => f (setBit t x true)) = (fun t => f (setBit t x false)) := by
        funext t
        apply h
        intro y hy
        simp [setBit,hy]
      simp only [mixed,heq,Int.sub_self]
    · simp only [mixed]
      rw [ih hm _ (independent_setBit h x true),ih hm _ (independent_setBit h x false)]
      rfl

def allRetained (l : List Nat) (s : Nat → Bool) : Prop :=
  ∀ x ∈ l, s x = true

theorem mixed_allRetained (l : List Nat) (hl : l.Nodup) (s : Nat → Bool) :
    mixed l (fun t => indicator (allRetained l t)) s = 1 := by
  induction l with
  | nil => simp [mixed,allRetained]
  | cons x xs ih =>
    obtain ⟨hnot,hn⟩ := List.nodup_cons.mp hl
    have htrue : (fun t => indicator (allRetained (x::xs) (setBit t x true))) =
        (fun t => indicator (allRetained xs t)) := by
      funext t
      have he : allRetained (x::xs) (setBit t x true) ↔ allRetained xs t := by
        constructor
        · intro h y hy
          have hne : y ≠ x := fun he => hnot (he ▸ hy)
          simpa [setBit,hne] using h y (List.mem_cons_of_mem _ hy)
        · intro h y hy
          rcases List.mem_cons.mp hy with rfl|hm
          · simp [setBit]
          · have hne : y ≠ x := fun he => hnot (he ▸ hm)
            simpa [setBit,hne] using h y hm
      rw [he]
    have hfalse : (fun t => indicator (allRetained (x::xs) (setBit t x false))) = (fun _ => 0) := by
      funext t
      apply indicator_of_false
      intro h
      have hh := h x List.mem_cons_self
      simp [setBit] at hh
    simp only [mixed,htrue,hfalse]
    rw [ih hn,mixed_zero]
    rfl

theorem literal_occurrence_independent {n d v : Nat} {o : Occ}
    (hv : v ∉ o.selected) (hg : ¬gap o v) :
    independent v (fun s => indicator (occurrence n d o s)) := by
  intro s t hst
  have he : occurrence n d o s ↔ occurrence n d o t := by
    have hh (a b : Nat → Bool) (hab : ∀ x, x ≠ v → a x=b x) :
        occurrence n d o a → occurrence n d o b := by
      intro h
      refine ⟨h.1,h.2.1,h.2.2.1,?_,?_⟩
      · intro x hx
        have hne : x ≠ v := fun he => hv (he ▸ hx)
        simpa [kept,←hab x hne] using h.2.2.2.1 x hx
      · intro x hx
        have hne : x ≠ v := fun he => hg (he ▸ hx)
        simpa [kept,←hab x hne] using h.2.2.2.2 x hx
    exact ⟨hh s t hst,hh t s (fun x hx => (hst x hx).symm)⟩
  change indicator (occurrence n d o s) = indicator (occurrence n d o t)
  rw [he]

def pureTop (d : Nat) (o : Occ) : Prop :=
  o.orderOK = true ∧ (∀ x, x ∈ o.selected ↔ x ∈ vars d) ∧
  o.required = [] ∧ o.left = false ∧ o.right = false

theorem pureTop_occurrence {n d : Nat} {o : Occ} (h : pureTop d o) (s : Nat → Bool) :
    occurrence n d o s ↔ allRetained (vars d) s := by
  constructor
  · intro ho x hx
    have hh := ho.2.2.2.1 x ((h.2.1 x).mpr hx)
    exact hh.resolve_left (by simpa using hx)
  · intro hr
    refine ⟨h.1,?_,?_,?_,?_⟩
    · simp [h.2.2.2.1]
    · simp [h.2.2.2.2]
    · intro x hx
      exact Or.inr (hr x ((h.2.1 x).mp hx))
    · intro x hx
      simp [gap,h.2.2.1] at hx

theorem literal_mixed {n d : Nat} (hn : 2*d+1 ≤ n) (o : Occ)
    (hlen : o.selected.length ≤ d) (s : Nat → Bool) :
    mixed (vars d) (fun t => indicator (occurrence n d o t)) s = indicator (pureTop d o) := by
  classical
  by_cases hex : ∃ t, occurrence n d o t
  · obtain ⟨t,ht⟩ := hex
    by_cases hall : ∀ x ∈ vars d, x ∈ o.selected ∨ gap o x
    · have hp : pureTop d o := ⟨ht.1,occurrence_support_full hn o hlen t ht hall⟩
      rw [indicator_of_true hp]
      have he : (fun t => indicator (occurrence n d o t)) =
          (fun t => indicator (allRetained (vars d) t)) := by
        funext t
        rw [pureTop_occurrence hp]
      rw [he,mixed_allRetained _ (vars_nodup d)]
    · have hmiss : ∃ v, v ∈ vars d ∧ v ∉ o.selected ∧ ¬gap o v := by
        apply Classical.byContradiction
        intro hnmiss
        apply hall
        intro x hx
        by_cases hm : x ∈ o.selected
        · exact Or.inl hm
        · by_cases hg : gap o x
          · exact Or.inr hg
          · exact False.elim (hnmiss ⟨x,hx,hm,hg⟩)
      obtain ⟨v,hv,hs,hg⟩ := hmiss
      rw [mixed_cancel _ v hv _ (literal_occurrence_independent hs hg)]
      symm
      apply indicator_of_false
      intro hp
      exact hs ((hp.2.1 v).mpr hv)
  · have he : (fun t => indicator (occurrence n d o t)) = (fun _ => 0) := by
      funext t
      apply indicator_of_false
      exact fun ht => hex ⟨t,ht⟩
    rw [he,mixed_zero]
    symm
    apply indicator_of_false
    intro hp
    apply hex
    refine ⟨fun _ => true, (pureTop_occurrence hp _).mpr ?_⟩
    intro x hx
    rfl

-- A finite sum of literal weighted occurrence indicators is a pattern expression.
noncomputable def expression (n d : Nat) (terms : List (Int × Occ)) (s : Nat → Bool) : Int :=
  (terms.map (fun p => p.1 * indicator (occurrence n d p.2 s))).sum

noncomputable def topCoefficient (d : Nat) (terms : List (Int × Occ)) : Int :=
  (terms.map (fun p => p.1 * indicator (pureTop d p.2))).sum

theorem mixed_expression {n d : Nat} (hn : 2*d+1 ≤ n) (terms : List (Int × Occ))
    (hlen : ∀ p ∈ terms, p.2.selected.length ≤ d) (s : Nat → Bool) :
    mixed (vars d) (expression n d terms) s = topCoefficient d terms := by
  induction terms with
  | nil =>
    change mixed (vars d) (fun _ => 0) s = 0
    exact mixed_zero _ _
  | cons p ps ih =>
    have hp := hlen p List.mem_cons_self
    have hs : ∀ q ∈ ps, q.2.selected.length ≤ d := fun q hq => hlen q (List.mem_cons_of_mem _ hq)
    have he : expression n d (p::ps) = (fun t => p.1 * indicator (occurrence n d p.2 t) + expression n d ps t) := by
      funext t
      simp [expression]
    rw [he,mixed_add,mixed_mul,literal_mixed hn p.2 hp,ih hs]
    simp [topCoefficient]

-- All-retained term of a mixed difference when every proper deletion vanishes.
def setAllTrue (l : List Nat) (s : Nat → Bool) : Nat → Bool :=
  fun x => if x ∈ l then true else s x

theorem mixed_proper_zero (l : List Nat) (hl : l.Nodup)
    (f : (Nat → Bool) → Int) (s : Nat → Bool)
    (h : ∀ t, (∃ x ∈ l, t x = false) → f t = 0) :
    mixed l f s = f (setAllTrue l s) := by
  induction l generalizing f with
  | nil =>
    have he : setAllTrue [] s = s := by funext x; simp [setAllTrue]
    rw [he]; rfl
  | cons x xs ih =>
    obtain ⟨hnot,hn⟩ := List.nodup_cons.mp hl
    have ht : ∀ t, (∃ y ∈ xs, t y = false) → f (setBit t x true) = 0 := by
      intro t ht
      obtain ⟨y,hy,hfalse⟩ := ht
      apply h
      refine ⟨y,List.mem_cons_of_mem _ hy,?_⟩
      have hne : y ≠ x := fun he => hnot (he ▸ hy)
      simp [setBit,hne,hfalse]
    have hf : (fun t => f (setBit t x false)) = (fun _ => 0) := by
      funext t
      apply h
      exact ⟨x,List.mem_cons_self,by simp [setBit]⟩
    simp only [mixed]
    rw [ih hn _ ht,hf,mixed_zero,Int.sub_zero]
    congr 1
    funext y
    by_cases he : y=x
    · simp [setBit,setAllTrue,he]
    · simp [setBit,setAllTrue,he]

-- Actual retained word, with original position labels removed by a filter.
def retainedWord (w : List Nat) (d : Nat) (s : Nat → Bool) : List Nat :=
  ((w.zipIdx).filter (fun p => !(vars d).contains p.2 || s p.2)).map Prod.fst

theorem retainedWord_all (w : List Nat) (d : Nat) (s : Nat → Bool)
    (h : allRetained (vars d) s) : retainedWord w d s = w := by
  have hf : (w.zipIdx).filter (fun p => !(vars d).contains p.2 || s p.2) = w.zipIdx := by
    apply List.filter_eq_self.mpr
    intro p hp
    by_cases he : p.2 ∈ vars d
    · simp [he,h _ he]
    · simp [he]
  unfold retainedWord
  rw [hf,List.zipIdx_map_fst]

theorem retainedWord_le (w : List Nat) (d : Nat) (s : Nat → Bool) :
    (retainedWord w d s).length ≤ w.length := by
  simpa [retainedWord] using List.length_filter_le (fun p : Nat × Nat => !(vars d).contains p.2 || s p.2) w.zipIdx

theorem retainedWord_lt (w : List Nat) (d : Nat) (s : Nat → Bool)
    (hn : 2*d+1 ≤ w.length) (h : ∃ x ∈ vars d, s x = false) :
    (retainedWord w d s).length < w.length := by
  have hle := retainedWord_le w d s
  apply Nat.lt_of_le_of_ne hle
  intro he
  have hf : ((w.zipIdx).filter (fun p => !(vars d).contains p.2 || s p.2)).length = (w.zipIdx).length := by
    simpa [retainedWord] using he
  have hall := List.length_filter_eq_length_iff.mp hf
  obtain ⟨x,hx,hfalse⟩ := h
  have hxl : x < w.length := by have := var_neighbors hx; omega
  have hzi : x < (w.zipIdx).length := by simpa using hxl
  have hm : (w[x],x) ∈ w.zipIdx := by
    have hg := List.getElem_mem hzi
    simpa [List.getElem_zipIdx] using hg
  have hh := hall (w[x],x) hm
  simp [hx,hfalse] at hh

-- All-length induction with a coefficient determined by the first 2d+1 letters.
-- For actual pattern expressions, mixed_expression plus the order-preserving
-- index-tuple bijection establishes the prefix-invariance hypothesis.
theorem finite_determination (F : List Nat → Int) (d : Nat)
    (hprefix : ∀ w, 2*d+1 ≤ w.length →
      mixed (vars d) (fun s => F (retainedWord w d s)) (fun _ => true) =
      mixed (vars d) (fun s => F (retainedWord (w.take (2*d+1)) d s)) (fun _ => true))
    (hsmall : ∀ w, w.length ≤ 2*d+1 → F w = 0) :
    ∀ w, F w = 0 := by
  have hmain : ∀ n : Nat, ∀ w : List Nat, w.length = n → F w = 0 := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro w hw
      by_cases hle : n ≤ 2*d+1
      · exact hsmall w (by omega)
      · have hn : 2*d+1 ≤ w.length := by omega
        have hs : ∀ s, (∃ x ∈ vars d, s x=false) → F (retainedWord w d s) = 0 := by
          intro s hs
          have hlt := retainedWord_lt w d s hn hs
          exact ih _ (by omega) _ rfl
        have he := mixed_proper_zero (vars d) (vars_nodup d) (fun s => F (retainedWord w d s)) (fun _ => true) hs
        have hset : setAllTrue (vars d) (fun _ => true) = (fun _ => true) := by funext x; simp [setAllTrue]
        rw [hset,retainedWord_all w d _ (by intro x hx; rfl)] at he
        have hshort : (fun s => F (retainedWord (w.take (2*d+1)) d s)) = (fun _ => 0) := by
          funext s
          apply hsmall
          have hh := retainedWord_le (w.take (2*d+1)) d s
          simp [List.length_take] at hh
          omega
        rw [hprefix w hn,hshort,mixed_zero] at he
        exact he.symm
  intro w
  exact hmain w.length w rfl

#print axioms full_support_selected
#print axioms full_support_exact
#print axioms occurrence_support_full
#print axioms mixed_cancel
#print axioms mixed_allRetained
#print axioms literal_mixed
#print axioms mixed_expression
#print axioms retainedWord_lt
#print axioms finite_determination
end MahonianOccurrence85
