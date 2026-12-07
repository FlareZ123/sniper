import ParkingEncode67

namespace Parking67
set_option maxHeartbeats 3000000

/-- The actual FHMS parking rule, with an ordered list of available physical endpoints. -/
def FHMSRequired : List Nat → List Bool → List Nat → Prop
  | _, [], [] => True
  | fs,b::bs,p::ps => (b=true → p ∈ fs) ∧ FHMSRequired (step p fs) bs ps
  | _,_,_ => False

def LuckyDataOK (u : Nat → Nat) : List Nat → List Bool → List Car → Prop
  | _,[],[] => True
  | fs,b::bs,c::cs => (if b then c.tag=0 ∧ c.label ∈ fs else BlockF u c.label c.tag) ∧ LuckyDataOK u (step c.label fs) bs cs
  | _,_,_ => False

def encodeFHMS (u : Nat → Nat) : List Bool → List Car → List Nat
  | b::bs,c::cs => (if b then u c.label else u (c.label-1)+c.tag) :: encodeFHMS u bs cs
  | _,_ => []

theorem lucky_ok_iff (u : Nat → Nat) (n : Nat) (hist : List Nat) (mask : List Bool) (cs : List Car) :
    LuckyDataOK u (run (spaces n) hist) mask cs ↔ OK n (BlockF u) hist (modes false mask) cs := by
  induction mask generalizing hist cs with
  | nil => cases cs <;> simp [LuckyDataOK,OK,modes]
  | cons b bs ih =>
    cases cs with
    | nil => simp [LuckyDataOK,OK,modes]
    | cons c cs =>
      have hr : run (spaces n) (hist++[c.label])=step c.label (run (spaces n) hist) := by simp [run_append,run_cons,run_nil]
      cases b <;> simp [LuckyDataOK,OK,modes,rule,← hr,ih]

theorem endpoint_in_block {u : Nat → Nat} (hu : Grows u) {l : Nat} (hl : 1≤l) : inBlock u l (u l) := by
  have h := hu.2 (l-1)
  have he : l-1+1=l := by omega
  rw [he] at h
  exact ⟨hl,by omega,Nat.le_refl _⟩

theorem physical_step {u : Nat → Nat} (hu : Grows u) {l p : Nat} (h : inBlock u l p) (fs : List Nat) :
    step p (fs.map u) = (step l fs).map u := by
  induction fs with
  | nil => rfl
  | cons a as ih =>
    by_cases ha : l≤a
    · have hp := (block_iff_le hu h).mpr ha
      simp [step,ha,hp]
    · have hp : ¬p≤u a := fun h' => ha ((block_iff_le hu h).mp h')
      simp [step,ha,hp,ih]

def BlockAligned (u : Nat → Nat) : List Nat → List Nat → Prop
  | [],[] => True
  | l::ls,p::ps => inBlock u l p ∧ BlockAligned u ls ps
  | _,_ => False

theorem aligned_len {u : Nat → Nat} {ls ps : List Nat} (h : BlockAligned u ls ps) : ls.length=ps.length := by
  induction ls generalizing ps with
  | nil => cases ps <;> simp [BlockAligned] at h ⊢
  | cons l ls ih =>
    cases ps with
    | nil => simp [BlockAligned] at h
    | cons p ps => simp [ih h.2]

theorem aligned_positive {u : Nat → Nat} {ls ps : List Nat} (h : BlockAligned u ls ps) :
    (∀ l ∈ ls, 1≤l) ∧ (∀ p ∈ ps, 1≤p) := by
  induction ls generalizing ps with
  | nil => cases ps <;> simp_all [BlockAligned]
  | cons l ls ih =>
    cases ps with
    | nil => simp [BlockAligned] at h
    | cons p ps =>
      obtain ⟨hp,hq⟩ := ih h.2
      have hl := h.1.1
      have hw : 1≤p := by have := h.1.2.1; omega
      simpa only [List.mem_cons, forall_eq_or_imp, hl, hw, true_and] using And.intro hp hq

theorem aligned_count {u : Nat → Nat} (hu : Grows u) {ls ps : List Nat} (h : BlockAligned u ls ps) (k : Nat) :
    low (u k) ps=low k ls := by
  induction ls generalizing ps with
  | nil => cases ps <;> simp_all [BlockAligned,low]
  | cons l ls ih =>
    cases ps with
    | nil => simp [BlockAligned] at h
    | cons p ps =>
      rw [low_cons,low_cons,ih h.2]
      by_cases hl : l≤k
      · simp [hl,(block_iff_le hu h.1).mpr hl]
      · have hp : ¬p≤u k := fun he => hl ((block_iff_le hu h.1).mp he)
        simp [hl,hp]

theorem aligned_pf {u : Nat → Nat} (hu : Grows u) {n : Nat} {ls ps : List Nat} (h : BlockAligned u ls ps) :
    PF n ls ↔ YPF u n ps := by
  have hl := aligned_len h
  have hp := aligned_positive h
  constructor
  · intro hpf
    refine ⟨by have := hpf.1; omega,hp.2,?_⟩
    intro k hk hkn
    rw [aligned_count hu h]
    exact hpf.2.2 k hk hkn
  · intro hpf
    refine ⟨by have := hpf.1; omega,hp.1,?_⟩
    intro k hk hkn
    rw [← aligned_count hu h k]
    exact hpf.2.2 k hk hkn

theorem fhms_head_block {u : Nat → Nat} (hu : Grows u) {b : Bool} {c : Car} {fs : List Nat}
    (hl : 1≤c.label) (h : if b then c.tag=0 ∧ c.label∈fs else BlockF u c.label c.tag) :
    inBlock u c.label (if b then u c.label else u (c.label-1)+c.tag) := by
  cases b with
  | true => exact endpoint_in_block hu hl
  | false => exact block_of_offset hu hl h

theorem fhms_encode_valid {u : Nat → Nat} (hu : Grows u) {fs : List Nat} {mask : List Bool} {cs : List Car}
    (h : LuckyDataOK u fs mask cs) (hp : Positive cs) :
    BlockAligned u (labels cs) (encodeFHMS u mask cs) ∧ FHMSRequired (fs.map u) mask (encodeFHMS u mask cs) := by
  induction mask generalizing fs cs with
  | nil => cases cs <;> simp_all [LuckyDataOK,labels,encodeFHMS,BlockAligned,FHMSRequired]
  | cons b bs ih =>
    cases cs with
    | nil => simp [LuckyDataOK] at h
    | cons c cs =>
      have hc := fhms_head_block hu (hp c (by simp)) h.1
      obtain ⟨ha,hr⟩ := ih h.2 (positive_tail hp)
      constructor
      · exact ⟨hc,ha⟩
      · change (b=true → (if b then u c.label else u (c.label-1)+c.tag) ∈ fs.map u) ∧ FHMSRequired (step _ (fs.map u)) bs (encodeFHMS u bs cs)
        refine ⟨?_,?_⟩
        · intro hb
          subst b
          exact List.mem_map.mpr ⟨c.label,h.1.2,rfl⟩
        · rw [physical_step hu hc]
          exact hr

theorem fhms_encode_inj {u : Nat → Nat} (hu : Grows u) {fs : List Nat} {mask : List Bool} {cs ds : List Car}
    (hc : LuckyDataOK u fs mask cs) (hd : LuckyDataOK u fs mask ds) (hcp : Positive cs) (hdp : Positive ds)
    (he : encodeFHMS u mask cs=encodeFHMS u mask ds) : cs=ds := by
  induction mask generalizing fs cs ds with
  | nil => cases cs <;> cases ds <;> simp_all [LuckyDataOK]
  | cons b bs ih =>
    cases cs with
    | nil => simp [LuckyDataOK] at hc
    | cons c cs =>
      cases ds with
      | nil => simp [LuckyDataOK] at hd
      | cons d ds =>
        have hbc := fhms_head_block hu (hcp c (by simp)) hc.1
        have hbd := fhms_head_block hu (hdp d (by simp)) hd.1
        simp only [encodeFHMS,List.cons.injEq] at he
        rw [he.1] at hbc
        have hl := block_unique hu hbc hbd
        have ht : c.tag=d.tag := by
          cases b with
          | true => exact hc.1.1.trans hd.1.1.symm
          | false =>
            have h := he.1
            simp only [Bool.false_eq_true,ite_false] at h
            rw [hl] at h
            omega
        have hcd := car_eq hl ht
        subst d
        rw [ih hc.2 hd.2 (positive_tail hcp) (positive_tail hdp) he.2]

theorem fhms_encode_surj {u : Nat → Nat} (hu : Grows u) {fs : List Nat} {mask : List Bool} {ps : List Nat}
    (hp : ∀ p ∈ ps, 1≤p) (hr : FHMSRequired (fs.map u) mask ps) :
    ∃ cs, LuckyDataOK u fs mask cs ∧ Positive cs ∧ encodeFHMS u mask cs=ps ∧ BlockAligned u (labels cs) ps := by
  induction mask generalizing fs ps with
  | nil =>
    cases ps with
    | nil => exact ⟨[],trivial,by simp [Positive],rfl,trivial⟩
    | cons p ps => simp [FHMSRequired] at hr
  | cons b bs ih =>
    cases ps with
    | nil => simp [FHMSRequired] at hr
    | cons p ps =>
      have hp0 := hp p (by simp)
      have hpt : ∀ x∈ps, 1≤x := fun x hx => hp x (by simp [hx])
      obtain ⟨l,h1,h2,h3⟩ := exists_block hu hp0 (grows_lower hu p)
      have hb : inBlock u l p := ⟨h1,h3⟩
      have hstep := physical_step hu hb fs
      have hrt : FHMSRequired ((step l fs).map u) bs ps := by rw [←hstep]; exact hr.2
      obtain ⟨cs,hcs,hpos,he,ha⟩ := ih hpt hrt
      cases b with
      | false =>
        let c : Car := ⟨l,p - u (l-1)⟩
        have htag : BlockF u l c.tag := by
          simp only [BlockF,c]
          exact ⟨by omega,by omega⟩
        refine ⟨c::cs,⟨htag,hcs⟩,?_,?_,⟨hb,ha⟩⟩
        · intro x hx
          rcases List.mem_cons.mp hx with rfl | hx
          · exact hb.1
          · exact hpos x hx
        · simp only [encodeFHMS,Bool.false_eq_true,ite_false,he,c]
          congr 1
          omega
      | true =>
        obtain ⟨a,ham,hae⟩ := List.mem_map.mp (hr.1 rfl)
        have hap : 1≤a := by
          by_cases h : a=0
          · rw [h,hu.1] at hae; omega
          · omega
        have hab := endpoint_in_block hu hap
        rw [hae] at hab
        have hal := block_unique hu hab hb
        subst a
        let c : Car := ⟨l,0⟩
        refine ⟨c::cs,⟨⟨rfl,ham⟩,hcs⟩,?_,?_,⟨hb,ha⟩⟩
        · intro x hx
          rcases List.mem_cons.mp hx with rfl | hx
          · exact hb.1
          · exact hpos x hx
        · simp [encodeFHMS,he,c,hae]

def FHMSState (u : Nat → Nat) (n : Nat) (mask : List Bool) :=
  {ps : List Nat // YPF u n ps ∧ FHMSRequired ((spaces n).map u) mask ps}

def fhms_to {u : Nat → Nat} (hu : Grows u) {n : Nat} {mask : List Bool}
    (s : State n (BlockF u) (modes false mask)) : FHMSState u n mask := by
  have hok := (lucky_ok_iff u n [] mask s.val).mpr s.property.2
  have hp : Positive s.val := fun c hc => s.property.1.2.1 _ (List.mem_map.mpr ⟨c,hc,rfl⟩)
  obtain ⟨ha,hr⟩ := fhms_encode_valid hu hok hp
  exact ⟨encodeFHMS u mask s.val,(aligned_pf hu ha).mp s.property.1,hr⟩

theorem fhms_to_inj {u : Nat → Nat} (hu : Grows u) {n : Nat} {mask : List Bool} :
    Function.Injective (fhms_to (n:=n) (mask:=mask) hu) := by
  intro a b he
  apply Subtype.ext
  have ha := (lucky_ok_iff u n [] mask a.val).mpr a.property.2
  have hb := (lucky_ok_iff u n [] mask b.val).mpr b.property.2
  have hap : Positive a.val := fun c hc => a.property.1.2.1 _ (List.mem_map.mpr ⟨c,hc,rfl⟩)
  have hbp : Positive b.val := fun c hc => b.property.1.2.1 _ (List.mem_map.mpr ⟨c,hc,rfl⟩)
  exact fhms_encode_inj hu ha hb hap hbp (congrArg Subtype.val he)

theorem fhms_to_surj {u : Nat → Nat} (hu : Grows u) {n : Nat} {mask : List Bool} :
    ∀ s : FHMSState u n mask, ∃ t : State n (BlockF u) (modes false mask), fhms_to hu t=s := by
  intro s
  obtain ⟨cs,hcs,_,he,ha⟩ := fhms_encode_surj hu s.property.1.2.1 s.property.2
  refine ⟨⟨cs,(aligned_pf hu ha).mpr s.property.1,(lucky_ok_iff u n [] mask cs).mp hcs⟩,?_⟩
  exact Subtype.ext he

noncomputable def fhms_iso {u : Nat → Nat} (hu : Grows u) (n : Nat) (mask : List Bool) :
    Iso (State n (BlockF u) (modes false mask)) (FHMSState u n mask) :=
  iso_of_inj_surj (fhms_to hu) (fhms_to_inj hu) (fhms_to_surj hu)

#print axioms fhms_iso
end Parking67
