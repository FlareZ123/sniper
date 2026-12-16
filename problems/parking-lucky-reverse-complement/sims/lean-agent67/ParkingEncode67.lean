import ParkingAFM67

namespace Parking67
set_option maxHeartbeats 3000000

/-- Infinite rightward greedy parking, with slot 1 unavailable. -/
def Greedy (occ : List Nat) (req pos : Nat) : Prop :=
  req ≤ pos ∧ 2 ≤ pos ∧ pos ∉ occ ∧ ∀ t, req ≤ t → t < pos → t ≤ 1 ∨ t ∈ occ

theorem bounded_list (l : List Nat) : ∃ b, ∀ x ∈ l, x < b := by
  induction l with
  | nil => exact ⟨0,by simp⟩
  | cons a l ih =>
    obtain ⟨b,hb⟩ := ih
    refine ⟨max (a+1) b,?_⟩
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · omega
    · have := hb x hx; omega

theorem least_nat (P : Nat → Prop) (h : ∃ x, P x) : ∃ x, P x ∧ ∀ y, y < x → ¬P y := by
  classical
  obtain ⟨b,hb⟩ := h
  have aux (b : Nat) : (∃ x, x ≤ b ∧ P x) → ∃ x, P x ∧ ∀ y, y < x → ¬P y := by
    induction b with
    | zero =>
      rintro ⟨x,hx,hP⟩
      have he : x=0 := by omega
      exact ⟨0,he ▸ hP,by intro y hy; omega⟩
    | succ b ih =>
      intro h
      by_cases h' : ∃ x, x ≤ b ∧ P x
      · exact ih h'
      · obtain ⟨x,hx,hP⟩ := h
        refine ⟨x,hP,?_⟩
        intro y hy hPy
        exact h' ⟨y,by omega,hPy⟩
  exact aux b ⟨b,by omega,hb⟩

theorem greedy_exists (occ : List Nat) (req : Nat) : ∃ pos, Greedy occ req pos := by
  classical
  obtain ⟨b,hb⟩ := bounded_list occ
  have h : ∃ s, req ≤ s ∧ 2 ≤ s ∧ s ∉ occ := by
    refine ⟨max req (max 2 b),by omega,by omega,?_⟩
    intro hm
    have := hb _ hm
    omega
  obtain ⟨s,hs,hmin⟩ := least_nat _ h
  refine ⟨s,hs.1,hs.2.1,hs.2.2,?_⟩
  intro t ht hts
  by_cases h2 : t ≤ 1
  · exact Or.inl h2
  · right
    by_cases hm : t ∈ occ
    · exact hm
    · exact (hmin t hts ⟨ht,by omega,hm⟩).elim

theorem greedy_unique {occ : List Nat} {req a b : Nat} (ha : Greedy occ req a) (hb : Greedy occ req b) : a=b := by
  by_cases h : a<b
  · rcases hb.2.2.2 a ha.1 h with h | h
    · have := ha.2.1; omega
    · exact (ha.2.2.1 h).elim
  · by_cases h' : b<a
    · rcases ha.2.2.2 b hb.1 h' with h | h
      · have := hb.2.1; omega
      · exact (hb.2.2.1 h).elim
    · omega

noncomputable def nextSlot (occ : List Nat) (req : Nat) : Nat := Classical.choose (greedy_exists occ req)
theorem nextSlot_spec (occ : List Nat) (req : Nat) : Greedy occ req (nextSlot occ req) := Classical.choose_spec _

/-- Requests are listed latest first (reverse arrival order). -/
noncomputable def outcomes : List Nat → List Nat
  | [] => []
  | p::ps => nextSlot (outcomes ps) p :: outcomes ps

theorem outcomes_len (ps : List Nat) : (outcomes ps).length = ps.length := by
  induction ps with
  | nil => rfl
  | cons p ps ih => simp [outcomes,ih]

theorem outcomes_ge (ps : List Nat) : ∀ s ∈ outcomes ps, 2 ≤ s := by
  induction ps with
  | nil => simp [outcomes]
  | cons p ps ih =>
    intro s hs
    rcases List.mem_cons.mp hs with rfl | hs
    · exact (nextSlot_spec (outcomes ps) p).2.1
    · exact ih s hs

theorem outcomes_nodup (ps : List Nat) : (outcomes ps).Nodup := by
  induction ps with
  | nil => simp [outcomes]
  | cons p ps ih => simp [outcomes,ih,(nextSlot_spec (outcomes ps) p).2.2.1]

theorem parent_outcome_ge (ps : List Nat) (i : Nat) : parentLabel ps i ≤ parentLabel (outcomes ps) i := by
  induction ps generalizing i with
  | nil => simp [outcomes,parentLabel]
  | cons p ps ih =>
    cases i with
    | zero => simpa [parentLabel,outcomes] using (nextSlot_spec (outcomes ps) p).1
    | succ i => exact ih i

theorem parentLabel_eq_get {ps : List Nat} {i : Nat} (h : i < ps.length) : parentLabel ps i = ps[i] := by
  simp [parentLabel,List.getElem?_eq_getElem h]

theorem parentLabel_root {ps : List Nat} {i : Nat} (h : ps.length ≤ i) : parentLabel ps i = 1 := by
  simp [parentLabel,List.getElem?_eq_none_iff.mpr h]

theorem parentLabel_mem {ps : List Nat} {i : Nat} (h : i < ps.length) : parentLabel ps i ∈ ps := by
  rw [parentLabel_eq_get h]
  exact List.getElem_mem h

theorem parentLabel_idxOf {ps : List Nat} {p : Nat} (h : p ∈ ps) : parentLabel ps (ps.idxOf p) = p := by
  rw [parentLabel_eq_get (List.idxOf_lt_length_of_mem h)]
  exact List.getElem_idxOf (List.idxOf_lt_length_of_mem h)

theorem parentLabel_inj {ps : List Nat} (hn : ps.Nodup) (h1 : 1 ∉ ps) {i j : Nat}
    (hi : i ≤ ps.length) (hj : j ≤ ps.length) (he : parentLabel ps i = parentLabel ps j) : i=j := by
  by_cases hil : i < ps.length
  · by_cases hjl : j < ps.length
    · rw [parentLabel_eq_get hil,parentLabel_eq_get hjl] at he
      have hh := congrArg (fun x => ps.idxOf x) he
      rw [hn.idxOf_getElem,hn.idxOf_getElem] at hh
      exact hh
    · rw [parentLabel_root (by omega : ps.length ≤ j)] at he
      exact (h1 (he ▸ parentLabel_mem hil)).elim
  · by_cases hjl : j < ps.length
    · rw [parentLabel_root (by omega : ps.length ≤ i)] at he
      exact (h1 (he.symm ▸ parentLabel_mem hjl)).elim
    · omega

/-- Literal positive block offsets. -/
def BlockF (u : Nat → Nat) (l tag : Nat) : Prop := 1 ≤ tag ∧ tag ≤ u l - u (l-1)
def inBlock (u : Nat → Nat) (l p : Nat) : Prop := 1 ≤ l ∧ u (l-1) < p ∧ p ≤ u l

theorem block_of_offset {u : Nat → Nat} (hu : Grows u) {l tag : Nat} (hl : 1 ≤ l) (ht : BlockF u l tag) :
    inBlock u l (u (l-1)+tag) := by
  have hm := grows_mono hu (a := l-1) (b := l) (by omega)
  exact ⟨hl,by have := ht.1; omega,by have := ht.2; omega⟩

theorem block_iff_le {u : Nat → Nat} (hu : Grows u) {l p k : Nat} (hb : inBlock u l p) : p ≤ u k ↔ l ≤ k := by
  constructor
  · intro hp
    by_cases h : l ≤ k
    · exact h
    · have hm := grows_mono hu (a := k) (b := l-1) (by omega)
      have := hb.2.1
      omega
  · intro hk
    have hm := grows_mono hu hk
    have := hb.2.2
    omega

theorem block_unique {u : Nat → Nat} (hu : Grows u) {p a b : Nat} (ha : inBlock u a p) (hb : inBlock u b p) : a=b := by
  have h₁ := (block_iff_le hu ha).mp hb.2.2
  have h₂ := (block_iff_le hu hb).mp ha.2.2
  omega

def Positive (cs : List Car) : Prop := ∀ c ∈ cs, 1 ≤ c.label

def PtrOK (u : Nat → Nat) : List Bool → List Car → Prop
  | [], [] => True
  | b::bs,c::cs => (if b then c.tag ≤ cs.length ∧ c.label = parentLabel (labels cs) c.tag else BlockF u c.label c.tag) ∧ PtrOK u bs cs
  | _, _ => False

theorem ptr_ok_iff (u : Nat → Nat) (n : Nat) (hist : List Nat) (mask : List Bool) (cs : List Car) :
    PtrOK u mask cs ↔ OK n (BlockF u) hist (modes true mask) cs := by
  induction mask generalizing hist cs with
  | nil => cases cs <;> simp [PtrOK,OK,modes]
  | cons b bs ih =>
    cases cs with
    | nil => simp [PtrOK,OK,modes]
    | cons c cs =>
      cases b with
      | false =>
        change BlockF u c.label c.tag ∧ PtrOK u bs cs ↔ BlockF u c.label c.tag ∧ OK n (BlockF u) (hist++[c.label]) (modes true bs) cs
        rw [ih]
      | true =>
        change (c.tag ≤ cs.length ∧ c.label = parentLabel (labels cs) c.tag) ∧ PtrOK u bs cs ↔ (c.tag ≤ cs.length ∧ c.label = parentLabel (labels cs) c.tag) ∧ OK n (BlockF u) (hist++[c.label]) (modes true bs) cs
        rw [ih]

theorem ptr_len {u : Nat → Nat} {mask : List Bool} {cs : List Car} (h : PtrOK u mask cs) : cs.length=mask.length := by
  have he := ok_length ((ptr_ok_iff u 0 [] mask cs).mp h)
  simpa [modes] using he

theorem positive_tail {c : Car} {cs : List Car} (h : Positive (c::cs)) : Positive cs := fun x hx => h x (by simp [hx])

theorem positive_labels {cs : List Car} (h : Positive cs) : ∀ p ∈ labels cs, 1 ≤ p := by
  intro p hp
  obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hp
  exact h c hc

/-- Reverse arrival encoding; the pointer tag is the index in the past list
    (latest previous car first), or its length for root 1. -/
noncomputable def encode (u : Nat → Nat) : List Bool → List Car → List Nat
  | b::bs,c::cs =>
    let ps := encode u bs cs
    let req := if b then parentLabel (outcomes ps) c.tag else u (c.label-1)+c.tag
    req::ps
  | _, _ => []

theorem encode_len {u : Nat → Nat} {mask : List Bool} {cs : List Car} (h : PtrOK u mask cs) :
    (encode u mask cs).length=cs.length := by
  induction mask generalizing cs with
  | nil => cases cs <;> simp [PtrOK,encode] at h ⊢
  | cons b bs ih =>
    cases cs with
    | nil => rfl
    | cons c cs =>
      simp only [PtrOK] at h
      simp [encode,ih h.2]

theorem encode_positive {u : Nat → Nat} (hu : Grows u) {mask : List Bool} {cs : List Car}
    (h : PtrOK u mask cs) (hp : Positive cs) : ∀ p ∈ encode u mask cs, 1 ≤ p := by
  induction mask generalizing cs with
  | nil => simp [encode]
  | cons b bs ih =>
    cases cs with
    | nil => simp [encode]
    | cons c cs =>
      simp only [PtrOK] at h
      intro p hm
      simp only [encode,List.mem_cons] at hm
      rcases hm with rfl | hm
      · cases b with
        | false => simp at h ⊢; have := h.1.1; omega
        | true =>
          simp only [ite_true]
          apply parent_positive
          intro v hv
          have := outcomes_ge (encode u bs cs) v hv
          omega
      · exact ih h.2 (positive_tail hp) p hm

/-- The specified indices are unlucky, measured against earlier occupied slots
    in the infinite simulation. This will agree with the finite protocol on YPF. -/
def AFMRequired : List Bool → List Nat → Prop
  | [],[] => True
  | b::bs,p::ps => (b = true → p = 1 ∨ p ∈ outcomes ps) ∧ AFMRequired bs ps
  | _,_ => False

theorem encode_required {u : Nat → Nat} {mask : List Bool} {cs : List Car} (h : PtrOK u mask cs) :
    AFMRequired mask (encode u mask cs) := by
  induction mask generalizing cs with
  | nil => cases cs <;> simp [PtrOK,encode,AFMRequired] at h ⊢
  | cons b bs ih =>
    cases cs with
    | nil => simp [PtrOK] at h
    | cons c cs =>
      simp only [PtrOK] at h
      simp only [encode,AFMRequired]
      refine ⟨?_,ih h.2⟩
      intro hb
      subst b
      simp only [ite_true] at h ⊢
      have hl := encode_len h.2
      by_cases ht : c.tag < cs.length
      · right
        exact parentLabel_mem (by rw [outcomes_len,hl]; exact ht)
      · left
        exact parentLabel_root (by rw [outcomes_len,hl]; omega)

/-- Assemble the literal greedy history from encoded labels and requests. -/
noncomputable def records : List Nat → List Nat → List Row
  | l::ls,p::ps => ⟨l,p,nextSlot (outcomes ps) p⟩ :: records ls ps
  | _,_ => []

theorem records_labels {ls ps : List Nat} (h : ls.length=ps.length) : (records ls ps).map Row.label = ls := by
  induction ls generalizing ps with
  | nil => rfl
  | cons l ls ih =>
    cases ps with
    | nil => simp at h
    | cons p ps => simp [records,ih (by simpa using h)]

theorem records_reqs {ls ps : List Nat} (h : ls.length=ps.length) : (records ls ps).map Row.req = ps := by
  induction ls generalizing ps with
  | nil => cases ps <;> simp [records] at h ⊢
  | cons l ls ih =>
    cases ps with
    | nil => simp at h
    | cons p ps => simp [records,ih (by simpa using h)]

theorem records_pos {ls ps : List Nat} (h : ls.length=ps.length) : (records ls ps).map Row.pos = outcomes ps := by
  induction ls generalizing ps with
  | nil => cases ps <;> simp [records,outcomes] at h ⊢
  | cons l ls ih =>
    cases ps with
    | nil => simp at h
    | cons p ps => simp [records,outcomes,ih (by simpa using h)]

theorem parent_record_link {rs : List Row} {i : Nat} (hi : i < rs.length) :
    ∃ a ∈ rs, a.label=parentLabel (rs.map Row.label) i ∧ a.pos=parentLabel (rs.map Row.pos) i := by
  refine ⟨rs[i],List.getElem_mem hi,?_,?_⟩ <;>
    rw [parentLabel_eq_get (by simpa using hi),List.getElem_map]

theorem encode_history {u : Nat → Nat} (hu : Grows u) {mask : List Bool} {cs : List Car}
    (h : PtrOK u mask cs) (hp : Positive cs) : History u (records (labels cs) (encode u mask cs)) := by
  induction mask generalizing cs with
  | nil => cases cs <;> simp [PtrOK,labels,encode,records] at h ⊢; exact History.nil
  | cons b bs ih =>
    cases cs with
    | nil => simp [PtrOK] at h
    | cons c cs =>
      simp only [PtrOK] at h
      let ps := encode u bs cs
      let ls := labels cs
      let p := if b then parentLabel (outcomes ps) c.tag else u (c.label-1)+c.tag
      let rs := records ls ps
      have hlen : ls.length=ps.length := by simp [ls,labels,ps,encode_len h.2]
      have hpos := records_pos hlen
      have hlab := records_labels hlen
      have hrow : 1 ≤ c.label := hp c (by simp)
      have hreq : 1 ≤ p := encode_positive hu (mask:=b::bs) (cs:=c::cs) (by exact h) hp p (by simp [encode,p,ps])
      have hg := nextSlot_spec (outcomes ps) p
      change History u (⟨c.label,p,nextSlot (outcomes ps) p⟩::rs)
      apply History.cons (ih h.2 (positive_tail hp)) hrow hreq hg.2.1 hg.1
      · change nextSlot (outcomes ps) p ∉ rs.map Row.pos
        rw [show rs.map Row.pos=outcomes ps from hpos]
        exact hg.2.2.1
      · intro t hpt ht
        have hh := hg.2.2.2 t hpt ht
        rcases hh with hh | hh
        · left
          change p ≤ t at hpt
          omega
        · right
          change t ∈ rs.map Row.pos
          rwa [show rs.map Row.pos=outcomes ps from hpos]
      · cases b with
        | false =>
          left
          exact (block_of_offset hu hrow h.1).2.2
        | true =>
          simp only [ite_true] at h
          by_cases ht : c.tag < cs.length
          · right
            have hrlen : rs.length = cs.length := by
              have h := congrArg List.length hlab
              simpa [ls,labels,rs] using h
            obtain ⟨a,ha,hal,hao⟩ := parent_record_link (rs:=rs) (i:=c.tag) (by omega)
            refine ⟨a,ha,?_,?_⟩
            · rw [show (rs.map Row.label)=ls from hlab] at hal
              exact hal.trans h.1.2.symm
            · rw [show (rs.map Row.pos)=outcomes ps from hpos] at hao
              exact hao
          · left
            have he : p=1 := by
              simp only [p,ite_true]
              apply parentLabel_root
              rw [outcomes_len,show ps.length=cs.length from encode_len h.2]
              omega
            change p ≤ u c.label
            rw [he]
            have := grows_lower hu c.label
            omega

/-- The forward AFM word belongs to the exact y-PF domain and satisfies the
    required unlucky constraints. -/
theorem encode_yPF {u : Nat → Nat} (hu : Grows u) {mask : List Bool} {cs : List Car} {n : Nat}
    (h : PtrOK u mask cs) (hp : PF n (labels cs)) : YPF u n (encode u mask cs) := by
  have hpositive : Positive cs := fun c hc => hp.2.1 _ (List.mem_map.mpr ⟨c,hc,rfl⟩)
  have he := encode_history hu h hpositive
  have hl : (labels cs).length=(encode u mask cs).length := by simp [labels,encode_len h]
  have hlabel := records_labels hl
  have hreq := records_reqs hl
  have hp' : PF n ((records (labels cs) (encode u mask cs)).map Row.label) := by rwa [hlabel]
  have ht := afm_requests_yPF hu he hp'
  rwa [hreq] at ht

theorem car_eq {a b : Car} (hl : a.label=b.label) (ht : a.tag=b.tag) : a=b := by
  cases a; cases b; simp_all

theorem encode_injective {u : Nat → Nat} (hu : Grows u) {mask : List Bool} {cs ds : List Car}
    (hc : PtrOK u mask cs) (hd : PtrOK u mask ds) (hcp : Positive cs) (hdp : Positive ds)
    (he : encode u mask cs = encode u mask ds) : cs=ds := by
  induction mask generalizing cs ds with
  | nil => cases cs <;> cases ds <;> simp [PtrOK] at hc hd ⊢
  | cons b bs ih =>
    cases cs with
    | nil => simp [PtrOK] at hc
    | cons c cs =>
      cases ds with
      | nil => simp [PtrOK] at hd
      | cons d ds =>
        simp only [PtrOK] at hc hd
        simp only [encode,List.cons.injEq] at he
        have ht := ih hc.2 hd.2 (positive_tail hcp) (positive_tail hdp) he.2
        subst ds
        congr 1
        cases b with
        | false =>
          have hcl := hcp c (by simp)
          have hdl := hdp d (by simp)
          have hb1 := block_of_offset hu hcl hc.1
          have hb2 := block_of_offset hu hdl hd.1
          have hr : u (c.label-1)+c.tag = u (d.label-1)+d.tag := he.1
          rw [hr] at hb1
          have hl := block_unique hu hb1 hb2
          apply car_eq hl
          rw [hl] at hr
          omega
        | true =>
          let os := outcomes (encode u bs cs)
          have hl : os.length=cs.length := by simp [os,outcomes_len,encode_len hc.2]
          have h1 : 1 ∉ os := by intro hm; have := outcomes_ge (encode u bs cs) 1 hm; omega
          have hct : c.tag ≤ cs.length ∧ c.label=parentLabel (labels cs) c.tag := hc.1
          have hdt : d.tag ≤ cs.length ∧ d.label=parentLabel (labels cs) d.tag := hd.1
          have ht : c.tag=d.tag := parentLabel_inj (ps:=os) (outcomes_nodup _) h1 (by rw [hl]; exact hct.1) (by rw [hl]; exact hdt.1) he.1
          apply car_eq _ ht
          rw [hct.2,hdt.2,ht]

/-- The decoded label is never larger than the block of the actual request. -/
def LabelBound (u : Nat → Nat) : List Car → List Nat → Prop
  | [],[] => True
  | c::cs,p::ps => (∀ k, p ≤ u k → c.label ≤ k) ∧ LabelBound u cs ps
  | _,_ => False

theorem labelBound_len {u : Nat → Nat} {cs : List Car} {ps : List Nat} (h : LabelBound u cs ps) : cs.length=ps.length := by
  induction cs generalizing ps with
  | nil => cases ps <;> simp [LabelBound] at h ⊢
  | cons c cs ih =>
    cases ps with
    | nil => simp [LabelBound] at h
    | cons p ps => simp [LabelBound] at h; simp [ih h.2]

theorem labelBound_get {u : Nat → Nat} {cs : List Car} {ps : List Nat} (h : LabelBound u cs ps)
    {i k : Nat} (hi : i < ps.length) (hk : parentLabel ps i ≤ u k) : parentLabel (labels cs) i ≤ k := by
  induction cs generalizing ps i with
  | nil => cases ps <;> simp [LabelBound] at h hi
  | cons c cs ih =>
    cases ps with
    | nil => simp at hi
    | cons p ps =>
      simp only [LabelBound] at h
      cases i with
      | zero => exact h.1 k hk
      | succ i => exact ih h.2 (by simp at hi; omega) hk

theorem labelBound_count {u : Nat → Nat} {cs : List Car} {ps : List Nat} (h : LabelBound u cs ps) (k : Nat) :
    low (u k) ps ≤ low k (labels cs) := by
  induction cs generalizing ps with
  | nil => cases ps <;> simp [LabelBound,labels,low] at h ⊢
  | cons c cs ih =>
    cases ps with
    | nil => simp [LabelBound] at h
    | cons p ps =>
      simp only [LabelBound] at h
      have hh := ih h.2
      change low (u k) (p::ps) ≤ low k (c.label::labels cs)
      rw [low_cons,low_cons]
      by_cases hp : p ≤ u k
      · have hk := h.1 k hp
        simp [hp,hk]; omega
      · simp [hp]; omega

/-- Reconstruct the pointer owner or the unique physical block at each step. -/
theorem encode_surjective {u : Nat → Nat} (hu : Grows u) {mask : List Bool} {ps : List Nat}
    (h : AFMRequired mask ps) (hp : ∀ p ∈ ps, 1 ≤ p) :
    ∃ cs, PtrOK u mask cs ∧ Positive cs ∧ encode u mask cs = ps ∧ LabelBound u cs ps := by
  induction mask generalizing ps with
  | nil =>
    cases ps with
    | nil => exact ⟨[],by simp [PtrOK,Positive,encode,LabelBound]⟩
    | cons p ps => simp [AFMRequired] at h
  | cons b bs ih =>
    cases ps with
    | nil => simp [AFMRequired] at h
    | cons p ps =>
      simp only [AFMRequired] at h
      have hpp := hp p (by simp)
      obtain ⟨cs,hcs,hpos,he,hlb⟩ := ih h.2 (fun p hp' => hp p (by simp [hp']))
      have hlen : cs.length=ps.length := labelBound_len hlb
      cases b with
      | false =>
        obtain ⟨l,hl,hlp,hlow,hhigh⟩ := exists_block hu hpp (grows_lower hu p)
        let c : Car := ⟨l,p-u (l-1)⟩
        have htag : BlockF u c.label c.tag := by
          change 1 ≤ p-u (l-1) ∧ p-u (l-1) ≤ u l-u (l-1)
          omega
        refine ⟨c::cs,⟨htag,hcs⟩,?_,?_,?_⟩
        · intro a ha
          rcases List.mem_cons.mp ha with rfl | ha
          · exact hl
          · exact hpos a ha
        · change (u (l-1)+(p-u (l-1))) :: encode u bs cs = p::ps
          have hh : u (l-1)+(p-u (l-1))=p := by omega
          rw [hh,he]
        · exact ⟨fun k hk => (block_iff_le hu ⟨hl,hlow,hhigh⟩).mp hk,hlb⟩
      | true =>
        have hm : p=1 ∨ p∈outcomes ps := h.1 rfl
        have hex : ∃ j, j≤cs.length ∧ parentLabel (outcomes ps) j = p := by
          rcases hm with he | hm
          · refine ⟨cs.length,by omega,?_⟩
            rw [parentLabel_root (by rw [outcomes_len]; omega),he]
          · let j := (outcomes ps).idxOf p
            have hj := List.idxOf_lt_length_of_mem hm
            rw [outcomes_len] at hj
            exact ⟨j,by omega,parentLabel_idxOf hm⟩
        obtain ⟨j,hj,hjp⟩ := hex
        let c : Car := ⟨parentLabel (labels cs) j,j⟩
        have hcl : 1≤c.label := parent_positive (positive_labels hpos) j
        refine ⟨c::cs,⟨⟨hj,rfl⟩,hcs⟩,?_,?_,?_⟩
        · intro a ha
          rcases List.mem_cons.mp ha with rfl | ha
          · exact hcl
          · exact hpos a ha
        · change parentLabel (outcomes (encode u bs cs)) j :: encode u bs cs = p::ps
          rw [he,hjp]
        · refine ⟨?_,hlb⟩
          intro k hk
          change parentLabel (labels cs) j ≤ k
          by_cases hlt : j<ps.length
          · apply labelBound_get hlb hlt
            have h := parent_outcome_ge ps j
            rw [hjp] at h
            omega
          · rw [parentLabel_root (by simp [labels]; omega)]
            by_cases hz : k=0
            · rw [hz,hu.1] at hk; omega
            · omega

def AFMState (u : Nat → Nat) (n : Nat) (mask : List Bool) :=
  {ps : List Nat // YPF u n ps ∧ AFMRequired mask ps}

noncomputable def afm_to {u : Nat → Nat} (hu : Grows u) {n : Nat} {mask : List Bool}
    (s : State n (BlockF u) (modes true mask)) : AFMState u n mask := by
  have h := (ptr_ok_iff u n [] mask s.val).mpr s.property.2
  exact ⟨encode u mask s.val,encode_yPF hu h s.property.1,encode_required h⟩

theorem afm_to_inj {u : Nat → Nat} (hu : Grows u) {n : Nat} {mask : List Bool} :
    Function.Injective (afm_to (n:=n) (mask:=mask) hu) := by
  intro a b he
  apply Subtype.ext
  have ha := (ptr_ok_iff u n [] mask a.val).mpr a.property.2
  have hb := (ptr_ok_iff u n [] mask b.val).mpr b.property.2
  have hap : Positive a.val := fun c hc => a.property.1.2.1 _ (List.mem_map.mpr ⟨c,hc,rfl⟩)
  have hbp : Positive b.val := fun c hc => b.property.1.2.1 _ (List.mem_map.mpr ⟨c,hc,rfl⟩)
  exact encode_injective hu ha hb hap hbp (congrArg Subtype.val he)

theorem afm_to_surj {u : Nat → Nat} (hu : Grows u) {n : Nat} {mask : List Bool} :
    ∀ s : AFMState u n mask, ∃ t : State n (BlockF u) (modes true mask), afm_to hu t=s := by
  intro s
  obtain ⟨cs,hcs,hpos,he,hlb⟩ := encode_surjective hu s.property.2 s.property.1.2.1
  have hpf : PF n (labels cs) := by
    refine ⟨?_,positive_labels hpos,?_⟩
    · have h := labelBound_len hlb
      simp [labels,h,s.property.1.1]
    · intro k hk hkn
      have h := labelBound_count hlb k
      have h' := s.property.1.2.2 k hk hkn
      omega
  refine ⟨⟨cs,hpf,(ptr_ok_iff u n [] mask cs).mp hcs⟩,?_⟩
  apply Subtype.ext
  exact he

noncomputable def iso_of_inj_surj {A B : Type} (f : A → B) (hi : Function.Injective f)
    (hs : ∀ b, ∃ a, f a=b) : Iso A B :=
  ⟨f,fun b => Classical.choose (hs b),by intro a; apply hi; exact Classical.choose_spec (hs (f a)),
    fun b => Classical.choose_spec (hs b)⟩

noncomputable def afm_iso {u : Nat → Nat} (hu : Grows u) (n : Nat) (mask : List Bool) :
    Iso (State n (BlockF u) (modes true mask)) (AFMState u n mask) :=
  iso_of_inj_surj (afm_to hu) (afm_to_inj hu) (afm_to_surj hu)

#print axioms encode_yPF
#print axioms afm_iso
end Parking67
