import DisplacementCount23
import DisplacementReverse76

set_option linter.unusedSimpArgs false
namespace StirlingDisplacement23
open DisplacementCount23 DisplacementReverse76

/-- Use zero-based preference labels (0,...,n-1) and slots (0,...,2n-1).
    This simultaneous shift leaves every displacement unchanged. -/
def counts (n : Nat) (w : List Nat) : List Nat :=
  (List.range n).map (fun i => w.count i)

def atCount (c : List Nat) (j : Nat) : Nat := c[j]?.getD 0

def Good (n : Nat) (c : List Nat) : Prop :=
  c.length=n ∧ ∀ x∈c, x≤2

def goodb (n : Nat) (c : List Nat) : Bool :=
  decide (c.length=n) && c.all (fun x => decide (x≤2))

theorem goodb_iff (n : Nat) (c : List Nat) : goodb n c=true ↔ Good n c := by
  simp [goodb,Good,List.all_eq_true]

def eligible (n : Nat) (c : List Nat) (j : Nat) : Prop :=
  Good n c ∧ j<n ∧ atCount c j<2 ∧
  ∀ a<n, atCount c a=1 → a≠j → a<j

def eligibleb (n : Nat) (c : List Nat) (j : Nat) : Bool :=
  goodb n c && decide (j<n) && decide (atCount c j<2) &&
  (List.range n).all (fun a => decide (atCount c a=1 → a≠j → a<j))

theorem eligibleb_iff (n : Nat) (c : List Nat) (j : Nat) : eligibleb n c j=true ↔ eligible n c j := by
  simp [eligibleb,eligible,goodb_iff,List.all_eq_true,List.mem_range, and_assoc]
  grind

def padded (n : Nat) (c : List Nat) : List Nat := c ++ List.replicate n 0

def slots (n : Nat) (c : List Nat) : List Bool := scan 0 (padded n c)

def step (n : Nat) : Trans (List Nat) Nat Nat := fun c j =>
  if eligibleb n c j then some (forwardGap 0 j (padded n c),incAt j c) else none

def physicalStep : Trans (List Bool) Nat Nat := fun bs j =>
  let d := firstGap (bs.drop j)
  if d < (bs.drop j).length then some (d,fillAt j bs) else none

def allStates (n : Nat) : List (List Nat) := words [0,1,2] n

theorem mem_allStates (n : Nat) (c : List Nat) : c ∈ allStates n ↔ Good n c := by
  rw [allStates,mem_words]
  unfold Good
  apply and_congr_right
  intro _
  constructor <;> intro H x hx
  · have h := H x hx
    simp at h
    omega
  · have h := H x hx
    simp
    omega

theorem incAt_length (j : Nat) (cs : List Nat) : (incAt j cs).length=cs.length := by
  induction cs generalizing j with
  | nil => cases j <;> rfl
  | cons c cs ih => cases j <;> simp [incAt,ih]

theorem incAt_eq_set (j : Nat) (c : List Nat) : incAt j c=c.set j (atCount c j+1) := by
  induction c generalizing j with
  | nil => cases j <;> rfl
  | cons a c ih => cases j <;> simp [incAt,List.set,atCount,ih]

theorem incAt_good (n j : Nat) (c : List Nat) (h : Good n c)
    (hj : atCount c j<2) : Good n (incAt j c) := by
  refine ⟨by rw [incAt_length,h.1],?_⟩
  intro x hx
  obtain ⟨i,hi,he⟩ := List.getElem_of_mem hx
  rw [← he]
  have hic : i<c.length := by simpa [incAt_length] using hi
  have hval : (incAt j c)[i] = if j=i then atCount c j+1 else c[i] := by
    simp [incAt_eq_set,List.getElem_set]
  rw [hval]
  split
  · omega
  · exact h.2 _ (List.getElem_mem hic)

theorem step_closed (n : Nat) (c : List Nat) (j d : Nat) (t : List Nat)
    (h : step n c j=some (d,t)) : t∈allStates n := by
  unfold step at h
  split at h
  · rename_i he
    simp at h
    obtain ⟨hd,rfl⟩ := h
    exact (mem_allStates _ _).mpr (incAt_good n j c ((eligibleb_iff _ _ _).mp he).1 ((eligibleb_iff _ _ _).mp he).2.2.1)
  · simp at h

theorem incAt_append_left (j : Nat) (c z : List Nat) (hj : j<c.length) :
    incAt j (c++z) = incAt j c++z := by
  induction c generalizing j with
  | nil => simp at hj
  | cons a c ih =>
    cases j with
    | zero => rfl
    | succ j => simp [incAt,ih j (by simpa using hj)]

theorem leCounts_append {c d e f : List Nat} (h : LeCounts c d) (h' : LeCounts e f) :
    LeCounts (c++e) (d++f) := by
  induction h with
  | nil => exact h'
  | cons hab hrest ih => exact LeCounts.cons hab ih

theorem leCounts_replicate (c : List Nat) (k : Nat) (h : ∀ a∈c, a≤k) :
    LeCounts c (List.replicate c.length k) := by
  induction c with
  | nil => exact LeCounts.nil
  | cons a c ih =>
    exact LeCounts.cons (h a (by simp)) (ih (fun x hx => h x (by simp [hx])))

theorem good_carry_zero (n : Nat) (c : List Nat) (h : Good n c) : endCarry 0 (padded n c)=0 := by
  apply bounded_carry_zero n
  apply leCounts_append
  · rw [← h.1]
    exact leCounts_replicate c 2 h.2
  · simpa using leCounts_replicate (List.replicate n 0) 0 (by simp)

theorem slots_length (n : Nat) (c : List Nat) (h : Good n c) : (slots n c).length=2*n := by
  simp [slots,padded,scan_length,h.1]
  omega

theorem step_physical (n : Nat) (c : List Nat) (j d : Nat) (t : List Nat)
    (h : step n c j=some (d,t)) :
    physicalStep (slots n c) j=some (d,slots n t) ∧ d<2*n := by
  unfold step at h
  split at h
  · rename_i he
    simp at h
    obtain ⟨hd,rfl⟩ := h
    have H := (eligibleb_iff n c j).mp he
    have hc := H.1
    have ht := incAt_good n j c hc H.2.2.1
    have hj : j<c.length := by rw [hc.1]; exact H.2.1
    have hh : incAt j (padded n c)=padded n (incAt j c) := incAt_append_left j c _ hj
    have hh0 := good_carry_zero n c hc
    have hh1 : endCarry 0 (incAt j (padded n c))=0 := by rw [hh]; exact good_carry_zero n _ ht
    have hgap := forward_gap_exists 0 j (padded n c) (by simp [padded]; omega) hh0 hh1
    have hgap' : firstGap ((slots n c).drop j)<((slots n c).drop j).length := by
      simpa [forwardGap,slots,scan_length] using hgap
    have hfill : fillAt j (slots n c)=slots n (incAt j c) := by
      unfold slots
      rw [← scan_incAt,hh]
    constructor
    · unfold physicalStep
      rw [if_pos hgap',hfill]
      change some (forwardGap 0 j (padded n c),slots n (incAt j c)) = _
      rw [hd]
    · have hlen : (padded n c).length=2*n := by simp [padded,hc.1]; omega
      omega
  · simp at h

theorem run_physical (n : Nat) (c : List Nat) (w : List Nat) (ds t : List Nat)
    (h : run (step n) c w=some (ds,t)) :
    run physicalStep (slots n c) w=some (ds,slots n t) ∧ ∀ d∈ds, d<2*n := by
  induction w generalizing c ds t with
  | nil => simp [run] at h; obtain ⟨rfl,rfl⟩ := h; simp [run]
  | cons j w ih =>
    obtain ⟨d,u,es,rfl,ht,hr⟩ := (run_cons_iff (step n) c t j w ds).mp h
    obtain ⟨hp,hd⟩ := step_physical n c j d u ht
    obtain ⟨hq,hm⟩ := ih u es t hr
    exact ⟨(run_cons_iff physicalStep (slots n c) (slots n t) j w (d::es)).mpr ⟨d,slots n u,es,rfl,hp,hq⟩,
      by simpa using And.intro hd hm⟩

theorem counts_length (n : Nat) (w : List Nat) : (counts n w).length=n := by simp [counts]

theorem atCount_counts (n : Nat) (w : List Nat) (j : Nat) (hj : j<n) :
    atCount (counts n w) j=w.count j := by
  simp [atCount,counts,List.getElem?_map,List.getElem?_range hj]

theorem counts_empty (n : Nat) : counts n []=List.replicate n 0 := by
  apply List.ext_getElem
  · simp [counts_length]
  · intro i h1 h2
    simp [counts,List.getElem_map,List.getElem_range]

theorem counts_full (n : Nat) (w : List Nat) :
    counts n w=List.replicate n 2 ↔ ∀ j<n,w.count j=2 := by
  constructor
  · intro h j hj
    have h' := atCount_counts n w j hj
    rw [h] at h'
    simpa [atCount,List.getElem?_replicate,hj] using h'.symm
  · intro h
    apply List.ext_getElem
    · simp [counts_length]
    · intro i h1 h2
      have hi : i<n := by simpa [counts_length] using h1
      simp [counts,List.getElem_map,List.getElem_range,h i hi]

theorem counts_good (n : Nat) (w : List Nat) (h : ∀ j<n, w.count j≤2) : Good n (counts n w) := by
  refine ⟨counts_length n w,?_⟩
  intro a ha
  simp [counts,List.mem_map] at ha
  obtain ⟨j,hj,rfl⟩ := ha
  exact h j hj

theorem counts_inc (n : Nat) (p : List Nat) (j : Nat) (hj : j<n) :
    incAt j (counts n p)=counts n (p++[j]) := by
  apply List.ext_getElem
  · simp [incAt_length,counts_length]
  · intro i h1 h2
    have hi : i<n := by simpa [counts_length] using h2
    have hc : i<(counts n p).length := by simpa [counts_length] using hi
    have hval : (incAt j (counts n p))[i] = if j=i then atCount (counts n p) j+1 else (counts n p)[i] := by
      simp [incAt_eq_set,List.getElem_set]
    rw [hval,atCount_counts n p j hj]
    simp [counts,List.getElem_map,List.getElem_range,List.count_append]
    split <;> rename_i hh
    · subst j; simp
    · simp [hh]

theorem step_counts (n : Nat) (p : List Nat) (j d : Nat) (t : List Nat)
    (h : step n (counts n p) j=some (d,t)) :
    j<n ∧ p.count j<2 ∧ (∀ a<n, p.count a=1 → a≠j → a<j) ∧ t=counts n (p++[j]) := by
  unfold step at h
  split at h
  · rename_i he
    simp at h
    obtain ⟨_,rfl⟩ := h
    have H := (eligibleb_iff n (counts n p) j).mp he
    have hj := H.2.1
    refine ⟨hj,?_,?_,counts_inc n p j hj⟩
    · simpa [atCount_counts n p j hj] using H.2.2.1
    · intro a ha
      simpa [atCount_counts n p a ha] using H.2.2.2 a ha
  · simp at h

theorem run_counts (n : Nat) (p w ds t : List Nat)
    (h : run (step n) (counts n p) w=some (ds,t)) :
    t=counts n (p++w) ∧ ds.length=w.length ∧ (∀ j∈w, j<n) ∧
    ∀ u v j, w=u++j::v → (p++u).count j<2 ∧
      ∀ a<n, (p++u).count a=1 → a≠j → a<j := by
  induction w generalizing p ds t with
  | nil =>
    simp [run] at h
    obtain ⟨rfl,rfl⟩ := h
    simp
  | cons j w ih =>
    obtain ⟨d,c,es,rfl,ht,hr⟩ := (run_cons_iff (step n) (counts n p) t j w ds).mp h
    obtain ⟨hj,hc,hstack,rfl⟩ := step_counts n p j d c ht
    obtain ⟨he,hl,hm,hs⟩ := ih (p++[j]) es t hr
    refine ⟨by simpa [List.append_assoc] using he,by simp [hl],by simpa using And.intro hj hm,?_⟩
    intro u v k hw
    cases u with
    | nil => simp at hw; obtain ⟨rfl,rfl⟩ := hw; simpa using And.intro hc hstack
    | cons a u =>
      simp at hw
      obtain ⟨rfl,hw⟩ := hw
      simpa [List.append_assoc] using hs u v k hw

/-- Literal source definition: every preference occurs twice and every
    value between its two occurrences is strictly greater. -/
def Stirling (n : Nat) (w : List Nat) : Prop :=
  w.length=2*n ∧ (∀ j∈w, j<n) ∧ (∀ j<n,w.count j=2) ∧ IntervalProperty w

def Displacement (n : Nat) (w ds : List Nat) : Prop :=
  ∃ bs, run physicalStep (List.replicate (2*n) false) w=some (ds,bs)

theorem start_slots (n : Nat) : slots n (counts n [])=List.replicate (2*n) false := by
  rw [counts_empty]
  have h : padded n (List.replicate n 0)=List.replicate (2*n) 0 := by
    have eq : n+n=2*n := by omega
    rw [← eq]
    induction n with
    | zero => rfl
    | succ n ih =>
      -- use extensional equality of constant lists
      apply List.ext_getElem
      · simp [padded]
      · intro i h1 h2
        by_cases hi : i<(List.replicate (n+1) (0:Nat)).length
        · simp [padded,List.getElem_append_left hi,List.getElem_replicate]
        · simp [padded,List.getElem_append_right (Nat.le_of_not_gt hi),List.getElem_replicate]
  rw [slots,h,scan_zeros]

theorem source_sound (n : Nat) (w ds : List Nat)
    (hl : ds.length=2*n) (h : run (step n) (counts n []) w=some (ds,List.replicate n 2)) :
    Stirling n w ∧ Displacement n w ds := by
  obtain ⟨he,hw,hm,hs⟩ := run_counts n [] w ds (List.replicate n 2) h
  have hc : ∀ j<n,w.count j=2 := (counts_full n w).mp (by simpa using he.symm)
  have hd : Doubled w := fun a ha => hc a (hm a ha)
  have hp : PrefixStackProperty w := by
    intro u v j hv a ha hn
    have hmem : a∈w := by rw [hv]; exact List.mem_append_left _ (List.count_pos_iff.mp (by omega))
    have h' := (hs u v j hv).2 a (hm a hmem)
    simpa using h' (by simpa using ha) hn
  refine ⟨⟨by omega,hm,hc,(stack_iff_intervals w hd).mp hp⟩,?_⟩
  obtain ⟨hphys,_⟩ := run_physical n (counts n []) w ds (List.replicate n 2) h
  rw [start_slots] at hphys
  exact ⟨_,hphys⟩

/-- Every suffix of a literal complete Stirling permutation can be
    traversed from its actual prefix counts, with no arbitrary realizability
    assumption about intermediate ternary vectors. -/
theorem source_path (n : Nat) (p w : List Nat) (H : Stirling n (p++w)) :
    ∃ ds, run (step n) (counts n p) w=some (ds,List.replicate n 2) := by
  induction w generalizing p with
  | nil =>
    refine ⟨[],?_⟩
    simp [run]
    exact (counts_full n p).mpr (by simpa using H.2.2.1)
  | cons j w ih =>
    have hf : ∀ a∈p++j::w, a<n := H.2.1
    have hd : Doubled (p++j::w) := fun a ha => H.2.2.1 a (hf a ha)
    have hstack := (stack_iff_intervals _ hd).mpr H.2.2.2
    have hj : j<n := hf j (by simp)
    have hgood : Good n (counts n p) := counts_good n p (by
      intro a ha
      have hh := H.2.2.1 a ha
      rw [List.count_append] at hh
      omega)
    have hct := next_count_lt_two (p++j::w) p w j hd rfl
    have hel : eligible n (counts n p) j := by
      refine ⟨hgood,hj,by simpa [atCount_counts n p j hj] using hct,?_⟩
      intro a ha h1 hn
      exact hstack p w j rfl a (by simpa [atCount_counts n p a ha] using h1) hn
    have htrans : step n (counts n p) j =
        some (forwardGap 0 j (padded n (counts n p)),counts n (p++[j])) := by
      simp [step,(eligibleb_iff n _ j).mpr hel,counts_inc n p j hj]
    have H' : Stirling n ((p++[j])++w) := by simpa [List.append_assoc] using H
    obtain ⟨ds,hr⟩ := ih (p++[j]) H'
    exact ⟨_,(run_cons_iff (step n) (counts n p) (List.replicate n 2) j w _).mpr
      ⟨_,_,ds,rfl,htrans,hr⟩⟩

theorem source_complete (n : Nat) (w ds : List Nat)
    (h : Stirling n w) (hp : Displacement n w ds) :
    run (step n) (counts n []) w=some (ds,List.replicate n 2) := by
  obtain ⟨es,hr⟩ := source_path n [] w (by simpa using h)
  obtain ⟨hphys,_⟩ := run_physical n (counts n []) w es (List.replicate n 2) hr
  rw [start_slots] at hphys
  obtain ⟨bs,hb⟩ := hp
  rw [hb] at hphys
  simp at hphys
  rw [hphys.1]
  exact hr

/-- Exact correspondence for each source-length displacement vector. -/
theorem source_iff (n : Nat) (w ds : List Nat) (hl : ds.length=2*n) :
    run (step n) (counts n []) w=some (ds,List.replicate n 2) ↔
    Stirling n w ∧ Displacement n w ds :=
  ⟨source_sound n w ds hl,fun h => source_complete n w ds h.1 h.2⟩

def sourceFiber (n : Nat) (ds : List Nat) : List (List Nat) :=
  fiber (step n) (List.range n) (List.replicate n 2) (counts n []) ds

def sourceFiberCount (n : Nat) (ds : List Nat) : Nat :=
  fiberCount (step n) (List.range n) (List.replicate n 2) (counts n []) ds

theorem P51_exact (n : Nat) (ds : List Nat) (hl : ds.length=2*n) :
    (∀ w, w∈sourceFiber n ds ↔ Stirling n w ∧ Displacement n w ds) ∧
    (sourceFiber n ds).Nodup ∧ sourceFiberCount n ds=(sourceFiber n ds).length := by
  refine ⟨?_,fiber_nodup _ _ List.nodup_range _ _ _,fiber_count_exact _ _ _ _ _⟩
  intro w
  rw [sourceFiber,mem_fiber,source_iff n w ds hl]
  constructor
  · exact fun h => h.2
  · intro h
    exact ⟨fun a ha => List.mem_range.mpr (h.1.2.1 a ha),h⟩

def subsetδ (n : Nat) : List (List Nat) → Nat → List (List Nat) :=
  subsetStep (step n) (List.range n) (allStates n)

def outputs (n : Nat) : List (List Nat) :=
  accepted (subsetδ n) (List.range (2*n)) (2*n) [counts n []]
    (memB (List.replicate n 2))

def outputCount (n : Nat) : Nat :=
  mass (iterate (subsetδ n) (List.range (2*n)) (2*n) [([counts n []],1)])
    (fun ss => if memB (List.replicate n 2) ss then 1 else 0)

/-- The actual literal source set, no assumption of unique preference
    realization for a displacement vector. -/
theorem P50_exact (n : Nat) :
    (∀ ds, ds∈outputs n ↔ ds.length=2*n ∧ ∃ w, Stirling n w ∧ Displacement n w ds) ∧
    (outputs n).Nodup ∧ outputCount n=(outputs n).length := by
  refine ⟨?_,accepted_nodup _ _ List.nodup_range _ _ _,?_⟩
  · intro ds
    unfold outputs subsetδ
    apply Iff.trans (distinct_outputs_exact (step n) (List.range n) (allStates n) (step_closed n)
      (List.range (2*n)) (2*n) (counts n []) (List.replicate n 2) ds)
    constructor
    · rintro ⟨hl,hm,w,hw,hr⟩
      exact ⟨hl,w,source_sound n w ds hl hr⟩
    · rintro ⟨hl,w,hs,hp⟩
      have hr := source_complete n w ds hs hp
      have hbound := (run_physical n (counts n []) w ds (List.replicate n 2) hr).2
      exact ⟨hl,fun d hd => List.mem_range.mpr (hbound d hd),w,fun j hj => List.mem_range.mpr (hs.2.1 j hj),hr⟩
  · simpa [outputCount,outputs] using profile_exact (subsetδ n) (List.range (2*n)) (2*n) [counts n []]
      (memB (List.replicate n 2))

/-- The gap really is the least free slot, not just an abstract edge label. -/
theorem firstGap_spec (bs : List Bool) (h : firstGap bs<bs.length) :
    bs[firstGap bs]?=some false ∧ ∀ i<firstGap bs, bs[i]?=some true := by
  induction bs with
  | nil => simp [firstGap] at h
  | cons b bs ih =>
    cases b with
    | false => simp [firstGap]
    | true =>
      have ht : firstGap bs<bs.length := by simp [firstGap] at h; omega
      obtain ⟨hf,hh⟩ := ih ht
      refine ⟨by simpa [firstGap,Nat.add_comm] using hf,?_⟩
      intro i hi
      cases i with
      | zero => rfl
      | succ i =>
        simp [firstGap] at hi
        exact hh i (by omega)

theorem fillFirst_set (bs : List Bool) : fillFirst bs=bs.set (firstGap bs) true := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    cases b <;> simp [fillFirst,firstGap,List.set,Nat.add_comm,ih]

theorem fillAt_set (j : Nat) (bs : List Bool) :
    fillAt j bs=bs.set (j+firstGap (bs.drop j)) true := by
  induction bs generalizing j with
  | nil => cases j <;> rfl
  | cons b bs ih =>
    cases j with
    | zero => simpa [fillAt] using fillFirst_set (b::bs)
    | succ j => simp [fillAt,List.set,List.drop_succ_cons,Nat.succ_add,ih]

theorem physicalStep_spec (bs : List Bool) (j d : Nat) (bs' : List Bool)
    (h : physicalStep bs j=some (d,bs')) :
    j+d<bs.length ∧ bs[j+d]?=some false ∧
      (∀ k, j≤k → k<j+d → bs[k]?=some true) ∧ bs'=bs.set (j+d) true := by
  unfold physicalStep at h
  dsimp at h
  split at h
  · rename_i hgap
    simp at h
    obtain ⟨hd,hfill⟩ := h
    subst d
    have H := firstGap_spec (bs.drop j) hgap
    have hlen : j+firstGap (bs.drop j)<bs.length := by simp at hgap; omega
    refine ⟨hlen,?_,?_,hfill.symm.trans (fillAt_set j bs)⟩
    · simpa [List.getElem?_drop,Nat.add_comm] using H.1
    · intro k hj hk
      have h' := H.2 (k-j) (by omega)
      have he : j+(k-j)=k := by omega
      simpa [List.getElem?_drop,he] using h'
  · simp at h

theorem step_rank (n : Nat) (c : List Nat) (j d : Nat) (t : List Nat)
    (h : step n c j=some (d,t)) : t.sum=c.sum+1 := by
  unfold step at h
  split at h
  · rename_i he
    simp at h
    obtain ⟨_,rfl⟩ := h
    have H := (eligibleb_iff _ _ _).mp he
    exact incAt_sum j c (by rw [H.1.1]; exact H.2.1)
  · simp at h

theorem run_rank (n : Nat) (c w ds t : List Nat) (h : run (step n) c w=some (ds,t)) :
    t.sum=c.sum+w.length ∧ ds.length=w.length := by
  induction w generalizing c ds t with
  | nil => simp [run] at h; obtain ⟨rfl,rfl⟩ := h; simp
  | cons j w ih =>
    obtain ⟨d,u,es,rfl,ht,hr⟩ := (run_cons_iff (step n) c t j w ds).mp h
    obtain ⟨hs,hl⟩ := ih u es t hr
    rw [step_rank n c j d u ht] at hs
    simp [hl]; omega

theorem sum_replicate (n a : Nat) : (List.replicate n a).sum=n*a := by
  induction n with
  | zero => simp
  | succ n ih => simp [List.replicate_succ,ih,Nat.succ_mul,Nat.add_comm]

theorem full_path_length (n : Nat) (w ds : List Nat)
    (h : run (step n) (counts n []) w=some (ds,List.replicate n 2)) : ds.length=2*n := by
  obtain ⟨hs,hl⟩ := run_rank n _ w ds _ h
  simp [counts_empty,sum_replicate] at hs
  omega

theorem displacement_length (n : Nat) (w ds : List Nat) (hs : Stirling n w) (hd : Displacement n w ds) :
    ds.length=2*n := full_path_length n w ds (source_complete n w ds hs hd)

theorem source_iff_unrestricted (n : Nat) (w ds : List Nat) :
    run (step n) (counts n []) w=some (ds,List.replicate n 2) ↔
    Stirling n w ∧ Displacement n w ds :=
  ⟨fun h => source_sound n w ds (full_path_length n w ds h) h,fun h => source_complete n w ds h.1 h.2⟩

theorem P50_literal (n : Nat) :
    (∀ ds, ds∈outputs n ↔ ∃ w, Stirling n w ∧ Displacement n w ds) ∧
    (outputs n).Nodup ∧ outputCount n=(outputs n).length := by
  obtain ⟨h,hn,hc⟩ := P50_exact n
  refine ⟨?_,hn,hc⟩
  intro ds
  constructor
  · intro hm; exact ((h ds).mp hm).2
  · rintro ⟨w,hs,hd⟩
    exact (h ds).mpr ⟨displacement_length n w ds hs hd,w,hs,hd⟩

theorem P51_literal (n : Nat) (ds : List Nat) :
    (∀ w, w∈sourceFiber n ds ↔ Stirling n w ∧ Displacement n w ds) ∧
    (sourceFiber n ds).Nodup ∧ sourceFiberCount n ds=(sourceFiber n ds).length := by
  refine ⟨?_,fiber_nodup _ _ List.nodup_range _ _ _,fiber_count_exact _ _ _ _ _⟩
  intro w
  rw [sourceFiber,mem_fiber,source_iff_unrestricted]
  constructor
  · exact fun h => h.2
  · intro h; exact ⟨fun a ha => List.mem_range.mpr (h.1.2.1 a ha),h⟩

def sourceUnrank (n : Nat) (ds : List Nat) (i : Nat) : Option (List Nat) :=
  unrank (step n) (List.range n) (List.replicate n 2) (counts n []) i ds

def sourceRank (n : Nat) (ds : List Nat) (w : List Nat) : Option Nat :=
  rank (step n) (List.range n) (List.replicate n 2) (counts n []) ds w

theorem source_rank_inverse (n : Nat) (ds w : List Nat) (i : Nat) :
    sourceRank n ds w=some i ↔ sourceUnrank n ds i=some w := by
  constructor
  · exact rank_sound _ _ _ _ _ _ _
  · exact rank_unrank_inverse _ _ List.nodup_range _ _ _ _ _

theorem source_rank_exists (n : Nat) (ds w : List Nat) :
    (∃ i, sourceRank n ds w=some i) ↔ Stirling n w ∧ Displacement n w ds := by
  constructor
  · rintro ⟨i,hi⟩
    exact ((P51_literal n ds).1 w).mp (unrank_mem _ _ _ _ _ _ _ ((source_rank_inverse n ds w i).mp hi))
  · intro h
    exact rank_complete _ _ _ _ _ _ (((P51_literal n ds).1 w).mpr h)

theorem source_unrank_valid (n : Nat) (ds : List Nat) (i : Nat) :
    (∃ w, sourceUnrank n ds i=some w) ↔ i<sourceFiberCount n ds := by
  have h := (P51_literal n ds).2.2
  rw [h]
  unfold sourceUnrank sourceFiber
  rw [unrank_exact]
  constructor
  · rintro ⟨w,hw⟩
    exact (List.getElem?_eq_some_iff.mp hw).choose
  · intro hi
    exact ⟨_,List.getElem?_eq_getElem hi⟩

def sourceSwap (n : Nat) (ds : List Nat) (i : Nat) (w : List Nat) : List Nat :=
  rankSwap (step n) (List.range n) (List.replicate n 2) (counts n []) ds i w

theorem sourceSwap_involutive (n : Nat) (ds : List Nat) (i : Nat) (w : List Nat) :
    sourceSwap n ds i (sourceSwap n ds i w)=w := rankSwap_involutive _ _ _ _ _ _ _

theorem source_orbit (n : Nat) (ds u v : List Nat) (hu : Stirling n u ∧ Displacement n u ds) :
    Orbit (sourceSwap n ds) u v ↔ Stirling n v ∧ Displacement n v ds := by
  exact (fiber_orbit _ _ _ _ _ _ _ (((P51_literal n ds).1 u).mpr hu)).trans ((P51_literal n ds).1 v)

#print axioms physicalStep_spec
#print axioms full_path_length
#print axioms source_iff_unrestricted
#print axioms P50_literal
#print axioms P51_literal
#print axioms source_rank_inverse
#print axioms source_rank_exists
#print axioms source_unrank_valid
#print axioms sourceSwap_involutive
#print axioms source_orbit

#print axioms eligibleb_iff
#print axioms step_closed
#print axioms step_physical
#print axioms run_physical
#print axioms run_counts
#print axioms source_sound
#print axioms source_path
#print axioms source_complete
#print axioms source_iff
#print axioms P51_exact
#print axioms P50_exact
end StirlingDisplacement23
