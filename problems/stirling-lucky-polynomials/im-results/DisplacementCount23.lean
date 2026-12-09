import Std
set_option linter.unusedSimpArgs false

/- Exact finite-word enumeration, weighted subset determinization and
   constructive fiber orbits. No Mathlib, native_decide, or axioms. -/
namespace DisplacementCount23

abbrev Trans (S A D : Type) := S → A → Option (D × S)

def run (tr : Trans S A D) (s : S) : List A → Option (List D × S)
  | [] => some ([],s)
  | a::as => do
    let (d,t) ← tr s a
    let (ds,u) ← run tr t as
    return (d::ds,u)

theorem run_cons_iff (tr : Trans S A D) (s t : S) (a : A)
    (as : List A) (ds : List D) :
    run tr s (a::as) = some (ds,t) ↔
    ∃ d u es, ds = d::es ∧ tr s a = some (d,u) ∧ run tr u as = some (es,t) := by
  constructor
  · intro hr
    cases h : tr s a with
    | none => simp [run,h] at hr
    | some p =>
      obtain ⟨d,u⟩ := p
      cases h' : run tr u as with
      | none => simp [run,h,h'] at hr
      | some p' =>
        obtain ⟨es,v⟩ := p'
        simp [run,h,h'] at hr
        obtain ⟨hds,hv⟩ := hr
        exact ⟨d,u,es,hds.symm,rfl,by simpa [hv] using h'⟩
  · rintro ⟨d,u,es,rfl,h,h'⟩
    simp [run,h,h']

def words (alph : List A) : Nat → List (List A)
  | 0 => [[]]
  | k+1 => alph.flatMap (fun a => (words alph k).map (List.cons a))

theorem mem_words (alph : List A) (k : Nat) (w : List A) :
    w ∈ words alph k ↔ w.length=k ∧ ∀ a ∈ w, a∈alph := by
  induction k generalizing w with
  | zero => cases w <;> simp [words]
  | succ k ih =>
    cases w with
    | nil => simp [words,List.mem_flatMap,List.mem_map]
    | cons a as =>
      simp only [words,List.mem_flatMap,List.mem_map,List.cons.injEq,List.length_cons,
        Nat.succ.injEq,List.mem_cons,forall_eq_or_imp]
      constructor
      · rintro ⟨b,hb,u,hu,rfl,rfl⟩
        obtain ⟨hl,hm⟩ := (ih _).mp hu
        exact ⟨hl,hb,hm⟩
      · rintro ⟨hl,ha,hm⟩
        exact ⟨a,ha,as,(ih _).mpr ⟨hl,hm⟩,rfl,rfl⟩

theorem nodup_cons_map (a : A) (xs : List (List A)) (h : xs.Nodup) :
    (xs.map (List.cons a)).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.nodup_cons] at h
    simp only [List.map_cons,List.nodup_cons,List.mem_map,List.cons.injEq,true_and]
    exact ⟨by rintro ⟨y,hy,rfl⟩; exact h.1 hy, ih h.2⟩

theorem nodup_flat_cons (alph : List A) (f : A → List (List A))
    (ha : alph.Nodup) (hf : ∀ a∈alph, (f a).Nodup) :
    (alph.flatMap (fun a => (f a).map (List.cons a))).Nodup := by
  induction alph with
  | nil => simp
  | cons a as ih =>
    simp only [List.nodup_cons] at ha
    rw [List.flatMap_cons,List.nodup_append]
    refine ⟨nodup_cons_map _ _ (hf a (by simp)), ih ha.2 (fun b hb => hf b (by simp [hb])), ?_⟩
    intro x hx y hy he
    obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hx
    obtain ⟨b,hb,hy⟩ := List.mem_flatMap.mp hy
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hy
    exact ha.1 ((List.cons.inj he).1 ▸ hb)

theorem words_nodup (alph : List A) (h : alph.Nodup) (k : Nat) :
    (words alph k).Nodup := by
  induction k with
  | zero => simp [words]
  | succ k ih => exact nodup_flat_cons alph (fun _ => words alph k) h (fun _ _ => ih)

/-- The nonempty branches are exactly the allowed preference choices with
    the specified next displacement. A branch returns suffix words. -/
def fiber [DecidableEq S] [DecidableEq D] (tr : Trans S A D)
    (alph : List A) (finish : S) (s : S) : List D → List (List A)
  | [] => if s=finish then [[]] else []
  | d::ds => alph.flatMap (fun a =>
      (match tr s a with
      | none => []
      | some (e,t) => if e=d then fiber tr alph finish t ds else []).map (List.cons a))

theorem mem_fiber [DecidableEq S] [DecidableEq D] (tr : Trans S A D)
    (alph : List A) (finish s : S) (ds : List D) (w : List A) :
    w ∈ fiber tr alph finish s ds ↔
    (∀ a∈w, a∈alph) ∧ run tr s w=some (ds,finish) := by
  induction ds generalizing s w with
  | nil =>
    cases w with
    | nil => by_cases h : s=finish <;> simp [fiber,run,h]
    | cons a as =>
      have hn : run tr s (a::as) ≠ some ([],finish) := by
        intro h
        obtain ⟨d,u,es,hh,_,_⟩ := (run_cons_iff tr s finish a as []).mp h
        cases hh
      constructor
      · intro hm; by_cases h : s=finish <;> simp [fiber,h] at hm
      · intro h; exact False.elim (hn h.2)
  | cons d ds ih =>
    cases w with
    | nil => simp [fiber,run,List.mem_flatMap,List.mem_map]
    | cons a as =>
      constructor
      · intro h
        simp only [fiber,List.mem_flatMap,List.mem_map] at h
        obtain ⟨b,hb,u,hu,he⟩ := h
        obtain ⟨rfl,rfl⟩ := List.cons.inj he
        cases ht : tr s b with
        | none => simp [ht] at hu
        | some p =>
          obtain ⟨e,t⟩ := p
          by_cases hd : e=d
          · subst e
            simp only [ht,ite_true] at hu
            have hh := (ih t u).mp hu
            refine ⟨?_,(run_cons_iff tr s finish b u (d::ds)).mpr ⟨d,t,ds,rfl,ht,hh.2⟩⟩
            intro x hx
            rcases List.mem_cons.mp hx with rfl|hx
            · exact hb
            · exact hh.1 x hx
          · simp [ht,hd] at hu
      · rintro ⟨hm,hr⟩
        obtain ⟨e,t,es,he,ht,hr'⟩ := (run_cons_iff tr s finish a as (d::ds)).mp hr
        obtain ⟨rfl,rfl⟩ := List.cons.inj he
        simp only [fiber,List.mem_flatMap,List.mem_map]
        refine ⟨a,hm a (by simp),as,?_,rfl⟩
        simp only [ht,ite_true]
        exact (ih t as).mpr ⟨fun x hx => hm x (by simp [hx]),hr'⟩

theorem fiber_nodup [DecidableEq S] [DecidableEq D] (tr : Trans S A D)
    (alph : List A) (ha : alph.Nodup) (finish s : S) (ds : List D) :
    (fiber tr alph finish s ds).Nodup := by
  induction ds generalizing s with
  | nil => by_cases h : s=finish <;> simp [fiber,h]
  | cons d ds ih =>
    apply nodup_flat_cons _ _ ha
    intro a _
    cases h : tr s a with
    | none => simp [h]
    | some p =>
      obtain ⟨e,t⟩ := p
      by_cases hd : e=d <;> simp [h,hd,ih]

/-- Memoizable integer recurrence: no preference words need be generated. -/
def fiberCount [DecidableEq S] [DecidableEq D] (tr : Trans S A D)
    (alph : List A) (finish : S) (s : S) : List D → Nat
  | [] => if s=finish then 1 else 0
  | d::ds => (alph.map (fun a =>
      match tr s a with
      | none => 0
      | some (e,t) => if e=d then fiberCount tr alph finish t ds else 0)).sum

theorem fiber_count_exact [DecidableEq S] [DecidableEq D] (tr : Trans S A D)
    (alph : List A) (finish s : S) (ds : List D) :
    fiberCount tr alph finish s ds = (fiber tr alph finish s ds).length := by
  induction ds generalizing s with
  | nil => by_cases h : s=finish <;> simp [fiberCount,fiber,h]
  | cons d ds ih =>
    simp only [fiberCount,fiber,List.length_flatMap,List.length_map]
    congr 1
    apply List.map_congr_left
    intro a _
    cases h : tr s a with
    | none => simp [h]
    | some p =>
      obtain ⟨e,t⟩ := p
      by_cases hd : e=d <;> simp [h,hd,ih]

/-- Canonical subset, by filtering a fixed complete state list. -/
def subsetStep [DecidableEq S] [DecidableEq D] (tr : Trans S A D)
    (alph : List A) (allStates : List S) (ss : List S) (d : D) : List S :=
  allStates.filter (fun t => ss.any (fun s => alph.any (fun a => decide (tr s a=some (d,t)))))

theorem subsetStep_mem [DecidableEq S] [DecidableEq D] (tr : Trans S A D)
    (alph : List A) (allStates : List S) (closed : ∀ s a d t, tr s a=some (d,t) → t∈allStates)
    (ss : List S) (d : D) (t : S) :
    t ∈ subsetStep tr alph allStates ss d ↔
    ∃ s∈ss, ∃ a∈alph, tr s a=some (d,t) := by
  simp only [subsetStep,List.mem_filter,List.any_eq_true,decide_eq_true_eq]
  constructor
  · intro h; exact h.2
  · rintro ⟨s,hs,a,ha,h⟩
    exact ⟨closed s a d t h,s,hs,a,ha,h⟩

def follow (δ : S → D → S) (s : S) : List D → S
  | [] => s
  | d::ds => follow δ (δ s d) ds

theorem subset_follow_exact [DecidableEq S] [DecidableEq D] (tr : Trans S A D)
    (alph : List A) (allStates : List S) (closed : ∀ s a d t, tr s a=some (d,t) → t∈allStates)
    (ss : List S) (ds : List D) (finish : S) :
    finish ∈ follow (subsetStep tr alph allStates) ss ds ↔
    ∃ s∈ss, ∃ w, (∀ a∈w, a∈alph) ∧ run tr s w=some (ds,finish) := by
  induction ds generalizing ss with
  | nil =>
    simp only [follow]
    constructor
    · intro h; exact ⟨finish,h,[],by simp,rfl⟩
    · rintro ⟨s,hs,w,hw,hr⟩
      cases w with
      | nil => simp [run] at hr; subst s; exact hs
      | cons a as => obtain ⟨e,t,es,h,_,_⟩ := (run_cons_iff tr s finish a as []).mp hr; cases h
  | cons d ds ih =>
    rw [follow,ih]
    constructor
    · rintro ⟨t,ht,w,hw,hr⟩
      obtain ⟨s,hs,a,ha,he⟩ := (subsetStep_mem tr alph allStates closed ss d t).mp ht
      exact ⟨s,hs,a::w,by simpa using And.intro ha hw,(run_cons_iff tr s finish a w (d::ds)).mpr ⟨d,t,ds,rfl,he,hr⟩⟩
    · rintro ⟨s,hs,w,hw,hr⟩
      cases w with
      | nil => simp [run] at hr
      | cons a as =>
        obtain ⟨e,t,es,he,ht,hr'⟩ := (run_cons_iff tr s finish a as (d::ds)).mp hr
        obtain ⟨rfl,rfl⟩ := List.cons.inj he
        exact ⟨t,(subsetStep_mem tr alph allStates closed ss d t).mpr ⟨s,hs,a,hw a (by simp),ht⟩,
          as,fun x hx => hw x (by simp [hx]),hr'⟩

/-- Sparse integer profiles: merging entries with equal states preserves
    every weighted sum, hence in particular every state multiplicity. -/
abbrev Profile (S : Type) := List (S × Nat)

def mass (p : Profile S) (f : S → Nat) : Nat := (p.map fun e => e.2 * f e.1).sum

def addWeight [DecidableEq S] (p : Profile S) (s : S) (w : Nat) : Profile S :=
  match p with
  | [] => [(s,w)]
  | (t,v)::ps => if t=s then (t,v+w)::ps else (t,v)::addWeight ps s w

theorem mass_addWeight [DecidableEq S] (p : Profile S) (s : S) (w : Nat) (f : S → Nat) :
    mass (addWeight p s w) f = mass p f + w*f s := by
  induction p with
  | nil => simp [addWeight,mass]
  | cons e ps ih =>
    obtain ⟨t,v⟩ := e
    by_cases h : t=s
    · subst t; simp [addWeight,mass,Nat.add_mul]; omega
    · simp [addWeight,h,mass] at ih ⊢; omega

def merge [DecidableEq S] : Profile S → Profile S
  | [] => []
  | (s,w)::ps => addWeight (merge ps) s w

theorem mass_merge [DecidableEq S] (p : Profile S) (f : S → Nat) :
    mass (merge p) f = mass p f := by
  induction p with
  | nil => rfl
  | cons e ps ih =>
    obtain ⟨s,w⟩ := e
    rw [merge,mass_addWeight,ih]
    simp [mass]; omega

theorem sum_map_mul (l : List A) (f : A → Nat) (w : Nat) :
    (l.map (fun a => w*f a)).sum = w*(l.map f).sum := by
  induction l with
  | nil => simp
  | cons a as ih => simp [ih,Nat.mul_add]

theorem mass_append (p q : Profile S) (f : S → Nat) :
    mass (p++q) f = mass p f + mass q f := by simp [mass,List.sum_append]

def advance [DecidableEq S] (δ : S → D → S) (alph : List D) (p : Profile S) : Profile S :=
  merge (p.flatMap (fun e => alph.map (fun d => (δ e.1 d,e.2))))

theorem mass_advance [DecidableEq S] (δ : S → D → S) (alph : List D)
    (p : Profile S) (f : S → Nat) :
    mass (advance δ alph p) f = mass p (fun s => (alph.map (fun d => f (δ s d))).sum) := by
  rw [advance,mass_merge]
  induction p with
  | nil => rfl
  | cons e ps ih =>
    rw [List.flatMap_cons,mass_append,ih]
    simp only [mass,List.map_map,Function.comp_def,List.map_cons,List.sum_cons]
    rw [sum_map_mul]

/-- Forward sparse profile iteration. Each input letter contributes one
    extension per old string, even when two labels have the same target. -/
def iterate [DecidableEq S] (δ : S → D → S) (alph : List D) : Nat → Profile S → Profile S
  | 0,p => p
  | k+1,p => iterate δ alph k (advance δ alph p)

def languageWeight (δ : S → D → S) (alph : List D) (k : Nat) (s : S) (f : S → Nat) : Nat :=
  ((words alph k).map (fun w => f (follow δ s w))).sum

theorem sum_flatMap_map (l : List A) (g : A → List B) (f : B → Nat) :
    ((l.flatMap g).map f).sum = (l.map (fun a => ((g a).map f).sum)).sum := by
  induction l with
  | nil => rfl
  | cons a as ih => simp [List.flatMap_cons,List.sum_append,ih]

theorem languageWeight_succ (δ : S → D → S) (alph : List D) (k : Nat) (s : S) (f : S → Nat) :
    languageWeight δ alph (k+1) s f = (alph.map (fun d => languageWeight δ alph k (δ s d) f)).sum := by
  simp only [languageWeight,words,sum_flatMap_map,List.map_map,Function.comp_def,follow]

theorem mass_iterate [DecidableEq S] (δ : S → D → S) (alph : List D)
    (k : Nat) (p : Profile S) (f : S → Nat) :
    mass (iterate δ alph k p) f = mass p (fun s => languageWeight δ alph k s f) := by
  induction k generalizing p with
  | zero => simp [iterate,languageWeight,words,follow]
  | succ k ih => rw [iterate,ih,mass_advance]; simp [languageWeight_succ]

theorem weight_filter (l : List A) (p : A → Bool) :
    (l.map (fun a => if p a then 1 else 0)).sum = (l.filter p).length := by
  induction l with
  | nil => rfl
  | cons a as ih => cases h : p a <;> simp [h,ih] <;> omega

def accepted (δ : S → D → S) (alph : List D) (k : Nat) (s : S) (test : S → Bool) : List (List D) :=
  (words alph k).filter (fun w => test (follow δ s w))

theorem profile_exact [DecidableEq S] (δ : S → D → S) (alph : List D)
    (k : Nat) (s : S) (test : S → Bool) :
    mass (iterate δ alph k [(s,1)]) (fun t => if test t then 1 else 0) =
      (accepted δ alph k s test).length := by
  rw [mass_iterate]
  simp [mass,languageWeight,accepted,weight_filter]

theorem nodup_filter (l : List A) (p : A → Bool) (h : l.Nodup) :
    (l.filter p).Nodup := by
  induction l with
  | nil => simp
  | cons a as ih =>
    simp only [List.nodup_cons] at h
    cases hp : p a with
    | false => simpa [hp] using ih h.2
    | true => simp [hp,List.nodup_cons,ih h.2, h.1]

theorem accepted_nodup (δ : S → D → S) (alph : List D) (ha : alph.Nodup)
    (k : Nat) (s : S) (test : S → Bool) : (accepted δ alph k s test).Nodup :=
  nodup_filter _ _ (words_nodup alph ha k)

def memB [DecidableEq S] (t : S) (ss : List S) : Bool := ss.any (fun s => decide (s=t))

theorem memB_iff [DecidableEq S] (t : S) (ss : List S) : memB t ss=true ↔ t∈ss := by
  simp [memB,List.any_eq_true]

/-- Final P50 specification: every output string is present exactly once,
    and iff a literal preference word produces it. -/
theorem distinct_outputs_exact [DecidableEq S] [DecidableEq D]
    (tr : Trans S A D) (inputs : List A) (states : List S) (closed : ∀ s a d t, tr s a=some (d,t) → t∈states)
    (outputs : List D) (k : Nat) (start finish : S) (ds : List D) :
    ds ∈ accepted (subsetStep tr inputs states) outputs k [start] (memB finish) ↔
    ds.length=k ∧ (∀ d∈ds, d∈outputs) ∧
      ∃ w, (∀ a∈w, a∈inputs) ∧ run tr start w=some (ds,finish) := by
  simp only [accepted,List.mem_filter,mem_words,memB_iff,subset_follow_exact tr inputs states closed,
    List.mem_singleton]
  constructor
  · rintro ⟨⟨hl,hm⟩,s,rfl,w,hw,hr⟩; exact ⟨hl,hm,w,hw,hr⟩
  · rintro ⟨hl,hm,w,hw,hr⟩; exact ⟨⟨hl,hm⟩,start,rfl,w,hw,hr⟩

/-- Select a branch by the lengths of its consecutive blocks, subtracting
    the lengths of skipped blocks. This is the count-based unranking step. -/
def pickBlock (ks : List A) (size : A → Nat) (i : Nat) : Option (A × Nat) :=
  match ks with
  | [] => none
  | a::as => if i<size a then some (a,i) else pickBlock as size (i-size a)

theorem pickBlock_getElem (ks : List A) (g : A → List B) (i : Nat) :
    (ks.flatMap g)[i]? =
      (pickBlock ks (fun a => (g a).length) i).bind (fun p => (g p.1)[p.2]?) := by
  induction ks generalizing i with
  | nil => simp [pickBlock]
  | cons a as ih =>
    rw [List.flatMap_cons,List.getElem?_append]
    by_cases h : i<(g a).length
    · simp [pickBlock,h]
    · simp [pickBlock,h,ih]

def branchCount [DecidableEq S] [DecidableEq D] (tr : Trans S A D)
    (alph : List A) (finish s : S) (d : D) (ds : List D) (a : A) : Nat :=
  match tr s a with
  | none => 0
  | some (e,t) => if e=d then fiberCount tr alph finish t ds else 0

def branchWords [DecidableEq S] [DecidableEq D] (tr : Trans S A D)
    (alph : List A) (finish s : S) (d : D) (ds : List D) (a : A) : List (List A) :=
  (match tr s a with
  | none => []
  | some (e,t) => if e=d then fiber tr alph finish t ds else []).map (List.cons a)

theorem branchCount_exact [DecidableEq S] [DecidableEq D] (tr : Trans S A D)
    (alph : List A) (finish s : S) (d : D) (ds : List D) (a : A) :
    branchCount tr alph finish s d ds a=(branchWords tr alph finish s d ds a).length := by
  cases h : tr s a with
  | none => simp [branchCount,branchWords,h]
  | some p => obtain ⟨e,t⟩ := p; by_cases he : e=d <;> simp [branchCount,branchWords,h,he,fiber_count_exact]

def unrank [DecidableEq S] [DecidableEq D] (tr : Trans S A D)
    (alph : List A) (finish s : S) (i : Nat) : List D → Option (List A)
  | [] => if s=finish ∧ i=0 then some [] else none
  | d::ds => do
    let (a,r) ← pickBlock alph (branchCount tr alph finish s d ds) i
    let (e,t) ← tr s a
    if e=d then
      let w ← unrank tr alph finish t r ds
      return a::w
    else none

theorem unrank_exact [DecidableEq S] [DecidableEq D] (tr : Trans S A D)
    (alph : List A) (finish s : S) (ds : List D) (i : Nat) :
    unrank tr alph finish s i ds=(fiber tr alph finish s ds)[i]? := by
  induction ds generalizing s i with
  | nil => by_cases h : s=finish <;> by_cases hi : i=0 <;> simp [fiber,unrank,h,hi]
  | cons d ds ih =>
    have he : branchCount tr alph finish s d ds =
        fun a => (branchWords tr alph finish s d ds a).length := funext (branchCount_exact tr alph finish s d ds)
    change unrank tr alph finish s i (d::ds) = (alph.flatMap (branchWords tr alph finish s d ds))[i]?
    rw [pickBlock_getElem]
    simp only [unrank,he]
    cases h : pickBlock alph (fun a => (branchWords tr alph finish s d ds a).length) i with
    | none => rfl
    | some p =>
      obtain ⟨a,r⟩ := p
      cases ht : tr s a with
      | none => simp [branchWords,ht]
      | some q =>
        obtain ⟨e,t⟩ := q
        by_cases hd : e=d <;> simp [branchWords,ht,hd,List.getElem?_map,ih]
        cases (fiber tr alph finish t ds)[r]? <;> rfl

def precedingWeight [DecidableEq A] (ks : List A) (size : A → Nat) (a : A) : Option Nat :=
  match ks with
  | [] => none
  | b::bs => if a=b then some 0 else (precedingWeight bs size a).map (fun r => size b+r)

theorem precedingWeight_exists [DecidableEq A] (ks : List A) (size : A → Nat) (a : A) (ha : a∈ks) :
    ∃ r, precedingWeight ks size a=some r := by
  induction ks with
  | nil => simp at ha
  | cons b bs ih =>
    by_cases h : a=b
    · exact ⟨0,by simp [precedingWeight,h]⟩
    · obtain ⟨r,hr⟩ := ih (by simpa [h] using ha)
      exact ⟨size b+r,by simp [precedingWeight,h,hr]⟩

theorem pickBlock_preceding [DecidableEq A] (ks : List A) (size : A → Nat)
    (a : A) (p r : Nat) (hp : precedingWeight ks size a=some p) (hr : r<size a) :
    pickBlock ks size (p+r)=some (a,r) := by
  induction ks generalizing p with
  | nil => simp [precedingWeight] at hp
  | cons b bs ih =>
    by_cases h : a=b
    · subst b; simp [precedingWeight] at hp; subst p; simp [pickBlock,hr]
    · simp only [precedingWeight,h,ite_false] at hp
      cases he : precedingWeight bs size a with
      | none => simp [he] at hp
      | some q =>
        simp [he] at hp
        subst p
        have hn : ¬size b+q+r<size b := by omega
        have hs : size b+q+r-size b=q+r := by omega
        simp [pickBlock,hn,hs,ih q he]

def rank [DecidableEq S] [DecidableEq D] [DecidableEq A] (tr : Trans S A D)
    (alph : List A) (finish s : S) : List D → List A → Option Nat
  | [],[] => if s=finish then some 0 else none
  | d::ds,a::as => do
    let (e,t) ← tr s a
    if e=d then
      let r ← rank tr alph finish t ds as
      let p ← precedingWeight alph (branchCount tr alph finish s d ds) a
      return p+r
    else none
  | _,_ => none

/-- The arithmetic rank is a left inverse of arithmetic unranking. -/
theorem rank_sound [DecidableEq S] [DecidableEq D] [DecidableEq A] (tr : Trans S A D)
    (alph : List A) (finish s : S) (ds : List D) (w : List A) (i : Nat)
    (h : rank tr alph finish s ds w=some i) :
    unrank tr alph finish s i ds=some w := by
  induction ds generalizing s w i with
  | nil =>
    cases w with
    | nil =>
      by_cases he : s=finish
      · simp [rank,he] at h; subst i; simp [unrank,he]
      · simp [rank,he] at h
    | cons a as => simp [rank] at h
  | cons d ds ih =>
    cases w with
    | nil => simp [rank] at h
    | cons a as =>
      cases ht : tr s a with
      | none => simp [rank,ht] at h
      | some q =>
        obtain ⟨e,t⟩ := q
        by_cases he : e=d
        · subst e
          cases hr : rank tr alph finish t ds as with
          | none => simp [rank,ht,hr] at h
          | some r =>
            cases hp : precedingWeight alph (branchCount tr alph finish s d ds) a with
            | none => simp [rank,ht,hr,hp] at h
            | some p =>
              simp [rank,ht,hr,hp] at h
              subst i
              have hu := ih t as r hr
              have hf : r<(fiber tr alph finish t ds).length :=
                ((List.getElem?_eq_some_iff.mp ((unrank_exact tr alph finish t ds r).symm.trans hu))).choose
              have hb : r<branchCount tr alph finish s d ds a := by
                simpa [branchCount,ht,fiber_count_exact] using hf
              have hpk := pickBlock_preceding alph (branchCount tr alph finish s d ds) a p r hp hb
              simp [unrank,hpk,ht,hu]
        · simp [rank,ht,he] at h

theorem rank_complete [DecidableEq S] [DecidableEq D] [DecidableEq A] (tr : Trans S A D)
    (alph : List A) (finish s : S) (ds : List D) (w : List A)
    (h : w∈fiber tr alph finish s ds) : ∃ i, rank tr alph finish s ds w=some i := by
  induction ds generalizing s w with
  | nil =>
    by_cases he : s=finish
    · simp [fiber,he] at h; subst w; exact ⟨0,by simp [rank,he]⟩
    · simp [fiber,he] at h
  | cons d ds ih =>
    obtain ⟨hm,hr⟩ := (mem_fiber tr alph finish s (d::ds) w).mp h
    cases w with
    | nil => simp [run] at hr
    | cons a as =>
      obtain ⟨e,t,es,he,ht,hrest⟩ := (run_cons_iff tr s finish a as (d::ds)).mp hr
      obtain ⟨rfl,rfl⟩ := List.cons.inj he
      have hm' : as∈fiber tr alph finish t ds :=
        (mem_fiber tr alph finish t ds as).mpr ⟨fun b hb => hm b (by simp [hb]),hrest⟩
      obtain ⟨r,hrr⟩ := ih t as hm'
      obtain ⟨p,hp⟩ := precedingWeight_exists alph (branchCount tr alph finish s d ds) a (hm a (by simp))
      exact ⟨p+r,by simp [rank,ht,hrr,hp]⟩

theorem rank_unrank_inverse [DecidableEq S] [DecidableEq D] [DecidableEq A] (tr : Trans S A D)
    (alph : List A) (ha : alph.Nodup) (finish s : S) (ds : List D) (w : List A) (i : Nat)
    (h : unrank tr alph finish s i ds=some w) : rank tr alph finish s ds w=some i := by
  have he := (unrank_exact tr alph finish s ds i).symm.trans h
  obtain ⟨hi,hw⟩ := List.getElem?_eq_some_iff.mp he
  have hmem : w∈fiber tr alph finish s ds := hw ▸ List.getElem_mem hi
  obtain ⟨j,hj⟩ := rank_complete tr alph finish s ds w hmem
  have hj' := (unrank_exact tr alph finish s ds j).symm.trans (rank_sound tr alph finish s ds w j hj)
  have hij := (List.getElem?_inj hi (fiber_nodup tr alph ha finish s ds)).mp (he.trans hj'.symm)
  simpa [hij] using hj

/-- Transpose two words, fixing every other word. -/
def transpose [DecidableEq A] (u v w : A) : A := if w=u then v else if w=v then u else w

theorem transpose_involutive [DecidableEq A] (u v w : A) : transpose u v (transpose u v w)=w := by
  by_cases hu : w=u
  · subst w; by_cases hv : v=u <;> simp [transpose,hv]
  · by_cases hv : w=v
    · subst w; simp [transpose,hu]
    · simp [transpose,hu,hv]

/-- A rank-indexed operation is computed by two unrank calls, rather
    than by testing arbitrary pairs for equal displacement. Invalid ranks
    act as the identity. -/
def rankSwap [DecidableEq S] [DecidableEq D] [DecidableEq A] (tr : Trans S A D)
    (alph : List A) (finish s : S) (ds : List D) (i : Nat) (w : List A) : List A :=
  match unrank tr alph finish s i ds,unrank tr alph finish s (i+1) ds with
  | some u,some v => transpose u v w
  | _,_ => w

theorem rankSwap_involutive [DecidableEq S] [DecidableEq D] [DecidableEq A] (tr : Trans S A D)
    (alph : List A) (finish s : S) (ds : List D) (i : Nat) (w : List A) :
    rankSwap tr alph finish s ds i (rankSwap tr alph finish s ds i w)=w := by
  cases hu : unrank tr alph finish s i ds <;> cases hv : unrank tr alph finish s (i+1) ds <;>
    simp [rankSwap,hu,hv,transpose_involutive]

theorem unrank_mem [DecidableEq S] [DecidableEq D] (tr : Trans S A D)
    (alph : List A) (finish s : S) (ds : List D) (i : Nat) (w : List A)
    (h : unrank tr alph finish s i ds=some w) : w∈fiber tr alph finish s ds := by
  obtain ⟨hi,hw⟩ := List.getElem?_eq_some_iff.mp ((unrank_exact tr alph finish s ds i).symm.trans h)
  exact hw ▸ List.getElem_mem hi

theorem rankSwap_preserves [DecidableEq S] [DecidableEq D] [DecidableEq A] (tr : Trans S A D)
    (alph : List A) (finish s : S) (ds : List D) (i : Nat) (w : List A)
    (h : w∈fiber tr alph finish s ds) : rankSwap tr alph finish s ds i w∈fiber tr alph finish s ds := by
  cases hu : unrank tr alph finish s i ds with
  | none => simp [rankSwap,hu,h]
  | some u =>
    cases hv : unrank tr alph finish s (i+1) ds with
    | none => simp [rankSwap,hu,hv,h]
    | some v =>
      have hm := unrank_mem tr alph finish s ds i u hu
      have hm' := unrank_mem tr alph finish s ds (i+1) v hv
      simp only [rankSwap,hu,hv,transpose]
      split
      · exact hm'
      · split <;> assumption

/-- Explicit transitive closure of applying rank-indexed involutions. -/
inductive Orbit (op : Nat → A → A) : A → A → Prop where
  | refl (a : A) : Orbit op a a
  | step {a b : A} (h : Orbit op a b) (i : Nat) : Orbit op a (op i b)

theorem orbit_trans {op : Nat → A → A} {a b c : A} (h : Orbit op a b) (h' : Orbit op b c) : Orbit op a c := by
  induction h' with
  | refl => exact h
  | step _ i ih => exact Orbit.step ih i

theorem orbit_symm {op : Nat → A → A} (inv : ∀ i w,op i (op i w)=w)
    {a b : A} (h : Orbit op a b) : Orbit op b a := by
  induction h with
  | refl => exact Orbit.refl _
  | @step b h i ih =>
    have hh : Orbit op (op i b) (op i (op i b)) := Orbit.step (Orbit.refl (op i b)) i
    rw [inv] at hh
    exact orbit_trans hh ih

theorem orbit_forward_ranks [DecidableEq S] [DecidableEq D] [DecidableEq A] (tr : Trans S A D)
    (alph : List A) (finish s : S) (ds : List D) (i k : Nat) (u v : List A)
    (hu : unrank tr alph finish s i ds=some u) (hv : unrank tr alph finish s (i+k) ds=some v) :
    Orbit (rankSwap tr alph finish s ds) u v := by
  induction k generalizing v with
  | zero => simp at hv; rw [hu] at hv; simp at hv; subst v; exact Orbit.refl _
  | succ k ih =>
    have hv' : (fiber tr alph finish s ds)[i+(k+1)]?=some v :=
      (unrank_exact tr alph finish s ds _).symm.trans hv
    obtain ⟨hh,_⟩ := List.getElem?_eq_some_iff.mp hv'
    have hk : i+k<(fiber tr alph finish s ds).length := by omega
    let w := (fiber tr alph finish s ds)[i+k]
    have hw : unrank tr alph finish s (i+k) ds=some w := by
      rw [unrank_exact,List.getElem?_eq_getElem hk]
    have H := ih w hw
    have H' := Orbit.step H (i+k)
    have hvs : unrank tr alph finish s (i+k+1) ds=some v := by simpa [Nat.add_assoc] using hv
    simpa [rankSwap,hw,hvs,transpose] using H'

/-- All members of a nonempty fiber form one orbit under effective
    adjacent-rank transpositions. The operations preserve the fiber. -/
theorem fiber_orbit [DecidableEq S] [DecidableEq D] [DecidableEq A] (tr : Trans S A D)
    (alph : List A) (finish s : S) (ds : List D) (u v : List A)
    (hu : u∈fiber tr alph finish s ds) :
    Orbit (rankSwap tr alph finish s ds) u v ↔ v∈fiber tr alph finish s ds := by
  constructor
  · intro h
    induction h with
    | refl => exact hu
    | step _ i ih => exact rankSwap_preserves tr alph finish s ds i _ ih
  · intro hv
    obtain ⟨i,hi⟩ := rank_complete tr alph finish s ds u hu
    obtain ⟨j,hj⟩ := rank_complete tr alph finish s ds v hv
    have hi' := rank_sound tr alph finish s ds u i hi
    have hj' := rank_sound tr alph finish s ds v j hj
    by_cases h : i≤j
    · have hsum : i+(j-i)=j := by omega
      exact orbit_forward_ranks tr alph finish s ds i (j-i) u v hi' (by rwa [hsum])
    · have hsum : j+(i-j)=i := by omega
      exact orbit_symm (rankSwap_involutive tr alph finish s ds) (orbit_forward_ranks tr alph finish s ds j (i-j) v u hj' (by rwa [hsum]))

#print axioms unrank_exact
#print axioms rank_sound
#print axioms rank_complete
#print axioms rank_unrank_inverse
#print axioms rankSwap_involutive
#print axioms rankSwap_preserves
#print axioms fiber_orbit

#print axioms mem_fiber
#print axioms fiber_nodup
#print axioms fiber_count_exact
#print axioms subset_follow_exact
#print axioms mass_addWeight
#print axioms mass_merge
#print axioms mass_advance
#print axioms mass_iterate
#print axioms profile_exact
#print axioms accepted_nodup
#print axioms distinct_outputs_exact
end DisplacementCount23
