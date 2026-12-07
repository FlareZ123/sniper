import StirlingDisplacement23

set_option linter.unusedSimpArgs false
namespace StirlingLucky23
open DisplacementCount23 StirlingDisplacement23

/-- Project the output alphabet, not the input paths. -/
def project (tr : DisplacementCount23.Trans S A D) (f : D → E) : DisplacementCount23.Trans S A E :=
  fun s a => (tr s a).map (fun p => (f p.1,p.2))

theorem run_project (tr : DisplacementCount23.Trans S A D) (f : D → E) (s : S) (w : List A) :
    run (project tr f) s w = (run tr s w).map (fun p => (p.1.map f,p.2)) := by
  induction w generalizing s with
  | nil => rfl
  | cons a as ih =>
    cases h : tr s a with
    | none => simp [run,project,h]
    | some p =>
      obtain ⟨d,t⟩ := p
      cases h' : run tr t as with
      | none => simp [run,project,h,ih,h']
      | some p' => obtain ⟨ds,u⟩ := p'; simp [run,project,h,ih,h']

theorem run_project_iff (tr : DisplacementCount23.Trans S A D) (f : D → E) (s t : S) (w : List A) (bs : List E) :
    run (project tr f) s w=some (bs,t) ↔
    ∃ ds, run tr s w=some (ds,t) ∧ bs=ds.map f := by
  rw [run_project]
  cases h : run tr s w with
  | none => simp
  | some p =>
    obtain ⟨ds,u⟩ := p
    simp only [Option.map_some,Option.some.injEq,Prod.mk.injEq,exists_and_left,exists_eq_left']
    constructor
    · rintro ⟨hbs,rfl⟩; exact ⟨ds,⟨rfl,rfl⟩,hbs.symm⟩
    · rintro ⟨es,⟨rfl,rfl⟩,rfl⟩; exact ⟨rfl,rfl⟩

def lucky (d : Nat) : Bool := decide (d=0)
def maskStep (n : Nat) : DisplacementCount23.Trans (List Nat) Nat Bool := project (step n) lucky

theorem maskStep_closed (n : Nat) (c : List Nat) (j : Nat) (b : Bool) (t : List Nat)
    (h : maskStep n c j=some (b,t)) : t∈allStates n := by
  unfold maskStep project at h
  cases hs : step n c j with
  | none => simp [hs] at h
  | some p =>
    obtain ⟨d,u⟩ := p
    simp [hs] at h
    obtain ⟨_,rfl⟩ := h
    exact step_closed n c j d u hs

/-- Literal lucky mask: exactly those car indices whose actual displacement
    is zero. Boolean vectors represent subsets of the positions 0,...,2n-1.
    Add one to match the paper's one-based indices. -/
def LuckyMask (n : Nat) (w : List Nat) (bs : List Bool) : Prop :=
  ∃ ds, Displacement n w ds ∧ bs=ds.map lucky

theorem mask_run_iff (n : Nat) (w : List Nat) (bs : List Bool) :
    run (maskStep n) (counts n []) w=some (bs,List.replicate n 2) ↔
    Stirling n w ∧ LuckyMask n w bs := by
  unfold maskStep LuckyMask
  rw [run_project_iff]
  constructor
  · rintro ⟨ds,hr,hb⟩
    obtain ⟨hs,hd⟩ := (source_iff_unrestricted n w ds).mp hr
    exact ⟨hs,ds,hd,hb⟩
  · rintro ⟨hs,ds,hd,hb⟩
    exact ⟨ds,(source_iff_unrestricted n w ds).mpr ⟨hs,hd⟩,hb⟩

theorem mask_length (n : Nat) (w : List Nat) (bs : List Bool)
    (hs : Stirling n w) (hm : LuckyMask n w bs) : bs.length=2*n := by
  obtain ⟨ds,hd,rfl⟩ := hm
  simpa using displacement_length n w ds hs hd

def maskAlphabet : List Bool := [false,true]
theorem maskAlphabet_nodup : maskAlphabet.Nodup := by decide
theorem maskAlphabet_all (b : Bool) : b∈maskAlphabet := by cases b <;> decide

def maskδ (n : Nat) : List (List Nat) → Bool → List (List Nat) :=
  subsetStep (maskStep n) (List.range n) (allStates n)

def masks (n : Nat) : List (List Bool) :=
  accepted (maskδ n) maskAlphabet (2*n) [counts n []] (memB (List.replicate n 2))

def maskCount (n : Nat) : Nat :=
  mass (iterate (maskδ n) maskAlphabet (2*n) [([counts n []],1)])
    (fun ss => if memB (List.replicate n 2) ss then 1 else 0)

/-- P46 general enumeration: no duplicate masks and exact count, not the
    number of parking permutations with these masks. -/
theorem P46_literal (n : Nat) :
    (∀ bs, bs∈masks n ↔ ∃ w, Stirling n w ∧ LuckyMask n w bs) ∧
    (masks n).Nodup ∧ maskCount n=(masks n).length := by
  refine ⟨?_,accepted_nodup _ _ maskAlphabet_nodup _ _ _,?_⟩
  · intro bs
    unfold masks maskδ
    rw [distinct_outputs_exact (maskStep n) (List.range n) (allStates n) (maskStep_closed n)
      maskAlphabet (2*n) (counts n []) (List.replicate n 2) bs]
    constructor
    · rintro ⟨_,_,w,_,hr⟩; exact ⟨w,(mask_run_iff _ _ _).mp hr⟩
    · rintro ⟨w,hs,hm⟩
      exact ⟨mask_length _ _ _ hs hm,fun b _ => maskAlphabet_all b,w,
        fun a ha => List.mem_range.mpr (hs.2.1 a ha),(mask_run_iff _ _ _).mpr ⟨hs,hm⟩⟩
  · exact profile_exact _ _ _ _ _

/-- Track the number of true output bits in the same subset-state DP. -/
def sizeδ (n : Nat) : (List (List Nat) × Nat) → Bool → (List (List Nat) × Nat) :=
  fun p b => (maskδ n p.1 b,p.2+(if b then 1 else 0))

def sizeTest (n k : Nat) (p : List (List Nat) × Nat) : Bool :=
  memB (List.replicate n 2) p.1 && decide (p.2=k)

theorem size_follow (n : Nat) (ss : List (List Nat)) (j : Nat) (bs : List Bool) :
    follow (sizeδ n) (ss,j) bs=(follow (maskδ n) ss bs,j+bs.count true) := by
  induction bs generalizing ss j with
  | nil => simp [follow]
  | cons b bs ih =>
    cases b <;> simp [follow,sizeδ,ih,List.count_cons,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]

def masksOfSize (n k : Nat) : List (List Bool) :=
  accepted (sizeδ n) maskAlphabet (2*n) ([counts n []],0) (sizeTest n k)

def maskCountOfSize (n k : Nat) : Nat :=
  mass (iterate (sizeδ n) maskAlphabet (2*n) [(([counts n []],0),1)])
    (fun p => if sizeTest n k p then 1 else 0)

theorem mem_masksOfSize (n k : Nat) (bs : List Bool) :
    bs∈masksOfSize n k ↔ bs∈masks n ∧ bs.count true=k := by
  simp only [masksOfSize,masks,accepted,List.mem_filter,size_follow,sizeTest,
    Bool.and_eq_true,decide_eq_true_eq,Nat.zero_add]
  grind

theorem P46_bySize_literal (n k : Nat) :
    (∀ bs, bs∈masksOfSize n k ↔ (∃ w, Stirling n w ∧ LuckyMask n w bs) ∧ bs.count true=k) ∧
    (masksOfSize n k).Nodup ∧ maskCountOfSize n k=(masksOfSize n k).length := by
  refine ⟨?_,accepted_nodup _ _ maskAlphabet_nodup _ _ _,profile_exact _ _ _ _ _⟩
  intro bs
  rw [mem_masksOfSize,(P46_literal n).1]

/-- P49 counts input words instead of distinct output masks. A failed
    transition is absorbing; the nondead state carries the luck count. -/
def prefδ (n : Nat) : (Option (List Nat) × Nat) → Nat → (Option (List Nat) × Nat)
  | (none,k),_ => (none,k)
  | (some c,k),a =>
    match maskStep n c a with
    | none => (none,k)
    | some (b,t) => (some t,k+(if b then 1 else 0))

theorem pref_follow_none (n k : Nat) (w : List Nat) :
    follow (prefδ n) (none,k) w=(none,k) := by
  induction w with
  | nil => rfl
  | cons a w ih => simpa [follow,prefδ] using ih

theorem pref_follow (n : Nat) (c : List Nat) (k : Nat) (w : List Nat) :
    (follow (prefδ n) (some c,k) w).1 = (run (maskStep n) c w).map Prod.snd ∧
    ∀ bs t, run (maskStep n) c w=some (bs,t) →
      follow (prefδ n) (some c,k) w=(some t,k+bs.count true) := by
  induction w generalizing c k with
  | nil => simp [run,follow]
  | cons a w ih =>
    cases h : maskStep n c a with
    | none => simp [run,follow,prefδ,h,pref_follow_none]
    | some p =>
      obtain ⟨b,t⟩ := p
      obtain ⟨h1,h2⟩ := ih t (k+(if b then 1 else 0))
      cases hr : run (maskStep n) t w with
      | none => simp [run,follow,prefδ,h,hr] at h1 ⊢; exact h1
      | some p' =>
        obtain ⟨bs,u⟩ := p'
        have ht := h2 bs u hr
        simp [run,follow,prefδ,h,hr,ht]
        cases b <;> simp [List.count_cons,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]

def prefTest (n k : Nat) (p : Option (List Nat) × Nat) : Bool :=
  decide (p.1=some (List.replicate n 2)) && decide (p.2=k)

def sourceWordsOfLuck (n k : Nat) : List (List Nat) :=
  accepted (prefδ n) (List.range n) (2*n) (some (counts n []),0) (prefTest n k)

def sourceCountOfLuck (n k : Nat) : Nat :=
  mass (iterate (prefδ n) (List.range n) (2*n) [((some (counts n []),0),1)])
    (fun p => if prefTest n k p then 1 else 0)

theorem P49_literal (n k : Nat) :
    (∀ w, w∈sourceWordsOfLuck n k ↔ Stirling n w ∧ ∃ bs, LuckyMask n w bs ∧ bs.count true=k) ∧
    (sourceWordsOfLuck n k).Nodup ∧ sourceCountOfLuck n k=(sourceWordsOfLuck n k).length := by
  refine ⟨?_,accepted_nodup _ _ List.nodup_range _ _ _,profile_exact _ _ _ _ _⟩
  intro w
  simp only [sourceWordsOfLuck,accepted,List.mem_filter,mem_words,List.mem_range,prefTest,
    Bool.and_eq_true,decide_eq_true_eq]
  obtain ⟨h1,h2⟩ := pref_follow n (counts n []) 0 w
  constructor
  · rintro ⟨_,hf,hk⟩
    have hh : (run (maskStep n) (counts n []) w).map Prod.snd=some (List.replicate n 2) := h1.symm.trans hf
    cases hr : run (maskStep n) (counts n []) w with
    | none => simp [hr] at hh
    | some p =>
      obtain ⟨bs,t⟩ := p
      simp [hr] at hh
      subst t
      obtain ⟨hs,hm⟩ := (mask_run_iff n w bs).mp hr
      refine ⟨hs,bs,hm,?_⟩
      rw [h2 bs _ hr] at hk
      simpa using hk
  · rintro ⟨hs,bs,hm,hk⟩
    have hr := (mask_run_iff n w bs).mpr ⟨hs,hm⟩
    rw [h2 bs _ hr]
    exact ⟨⟨hs.1,hs.2.1⟩,rfl,by simpa using hk⟩

#print axioms run_project_iff
#print axioms mask_run_iff
#print axioms P46_literal
#print axioms P46_bySize_literal
#print axioms pref_follow
#print axioms P49_literal
end StirlingLucky23
