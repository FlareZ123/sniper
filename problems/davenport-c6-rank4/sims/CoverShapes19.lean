import CoverMask19
open Lean.Grind

/-! Lift the two exceptional support shapes to literal binary-fiber
exclusions. The correction word is explicit: for an affine hyperplane
minus h, flip the sign at h XOR v; for a plane complement minus h, take
all odd-fiber signs negative. The two finite correction lemmas range only
over the exceptional shapes, not over arbitrary indexed sequences. -/
namespace DavenportShapes19
open DavenportCover19 DavenportTags19 DavenportMask19

-- A subset of a fifteen-bit mask with exactly one fewer set bit
-- is obtained by toggling one of the larger mask's bits.
theorem weight_partition (s r : Nat)
    (hsub : ∀ i ∈ List.range 15, s.testBit i = true → r.testBit i = true) :
    bitWeight r = bitWeight s + bitWeight (r ^^^ s) := by
  have hpoint : ∀ i ∈ List.range 15,
      (if r.testBit i then (1:Int) else 0) =
        (if s.testBit i then 1 else 0) + (if (r ^^^ s).testBit i then 1 else 0) := by
    intro i hi
    rw [Nat.testBit_xor]
    cases hs : s.testBit i <;> cases hr : r.testBit i <;> simp
    exact (by have := hsub i hi hs; simp [hr] at this)
  have h := sumInt_congr (List.range 15) _ _ hpoint
  rw [sumInt_add,countP_sumInt,countP_sumInt,countP_sumInt] at h
  change (bitWeight r : Int) = (bitWeight s : Int) + (bitWeight (r ^^^ s) : Int) at h
  omega

theorem one_bit (d : Nat) (hd : d<32768) (hw : bitWeight d=1) :
    ∃ i : Fin 15, d = 2^i.val ∧ d.testBit i.val = true := by
  unfold bitWeight at hw
  rw [List.countP_eq_length_filter] at hw
  let ls := (List.range 15).filter (fun i => d.testBit i)
  change ls.length = 1 at hw
  cases he : ls with
  | nil => simp [he] at hw
  | cons i is =>
    have hlen : is.length = 0 := by
      have hh := congrArg List.length he
      simp only [List.length_cons] at hh
      omega
    have hnil := List.length_eq_zero_iff.mp hlen
    subst is
    have hi : i ∈ (List.range 15).filter (fun i => d.testBit i) := by change i∈ls; simp [he]
    obtain ⟨hir,hit⟩ := List.mem_filter.mp hi
    let j : Fin 15 := ⟨i,List.mem_range.mp hir⟩
    refine ⟨j,?_,hit⟩
    apply Nat.eq_of_testBit_eq
    intro k
    rw [Nat.testBit_two_pow]
    by_cases hk : k<15
    · by_cases hki : k=i
      · subst k; simpa [j] using hit
      · have hkf : d.testBit k = false := by
          cases hkbit : d.testBit k with
          | false => rfl
          | true =>
            have hmem : k∈ls := List.mem_filter.mpr ⟨List.mem_range.mpr hk,hkbit⟩
            rw [he] at hmem
            simp at hmem
            exact False.elim (hki hmem)
        simp [j,Ne.symm hki,hkf]
    · have hpow : 2^15 ≤ 2^k := Nat.pow_le_pow_right (by decide) (by omega)
      have hdf : d.testBit k = false := Nat.testBit_lt_two_pow (by omega)
      have hki : i≠k := by have := j.isLt; dsimp [j] at this; omega
      simp [j,hdf,hki]

theorem missing_one (s r : Nat) (hs : s<32768) (hr : r<32768)
    (hsub : ∀ i ∈ List.range 15, s.testBit i = true → r.testBit i = true)
    (hw : bitWeight r = bitWeight s+1) :
    ∃ i : Fin 15, s = r ^^^ 2^i.val ∧ r.testBit i.val = true := by
  have hwt := weight_partition s r hsub
  have hd : r ^^^ s < 32768 := Nat.xor_lt_two_pow (n:=15) hr hs
  obtain ⟨i,hi,hbit⟩ := one_bit (r ^^^ s) hd (by omega)
  refine ⟨i,?_,?_⟩
  · rw [← hi,← Nat.xor_assoc,Nat.xor_self,Nat.zero_xor]
  · rw [Nat.testBit_xor] at hbit
    cases hsbit : s.testBit i.val <;> cases hrbit : r.testBit i.val <;> simp [hsbit,hrbit] at hbit ⊢
    have h := hsub i.val (List.mem_range.mpr i.isLt) hsbit
    simp [hrbit] at h

theorem sub_of_and (s r : Nat) (h : s &&& r = s) :
    ∀ i ∈ List.range 15, s.testBit i = true → r.testBit i = true := by
  intro i _ hi
  have he := congrArg (fun n => Nat.testBit n i) h
  rw [Nat.testBit_and,hi] at he
  simpa using he

def planes : List Nat := [7,25,42,52,76,82,97,385,642,772,1156,1282,1537,2184,2320,2592,3136,4240,4360,4672,5152,6145,8352,8512,8712,9232,10242,12292,16576,16672,16912,17416,18436,20482,24577]
def planeFull (p : Nat) : Nat := 32767 ^^^ p

theorem rows_nonzero_repr : ∀ r ∈ rowMasks.drop 1, ∃ a : B, a≠0 ∧ rowMask a=r := by decide
theorem row_bound : ∀ a : B, rowMask a<32768 := by decide
theorem row_weight : ∀ a : B, a≠0 → bitWeight (rowMask a)=8 := by decide
theorem planeFull_bound : ∀ p ∈ planes, planeFull p<32768 := by decide
theorem planeFull_weight : ∀ p ∈ planes, bitWeight (planeFull p)=12 := by decide
theorem full_bit : ∀ i : Fin 15, (32767:Nat).testBit i.val=true := by decide

theorem oneHot_index : ∀ i : Fin 15, oneHot (BitVec.ofNat 4 (i.val+1))=2^i.val := by decide

theorem index_roundtrip : ∀ b : B, b≠0 → ∃ i : Fin 15, i.val=b.toNat-1 ∧ BitVec.ofNat 4 (i.val+1)=b := by decide

theorem oddMask_bit_type (ts : List Entry) (b : B) (hb : b≠0) :
    (oddMask ts).testBit (b.toNat-1) = decide (countB b ts%2=1) := by
  obtain ⟨i,hi,he⟩ := index_roundtrip b hb
  rw [← hi,oddMask_bit,he]

theorem rowMask_bit_type (a b : B) (hb : b≠0) :
    (rowMask a).testBit (b.toNat-1) = dot a b := by
  obtain ⟨i,hi,he⟩ := index_roundtrip b hb
  rw [←hi,rowMask_bit,he]

theorem oneHot_bit_type (h b : B) (hb : b≠0) :
    (oneHot h).testBit (b.toNat-1) = (h == b) := by
  obtain ⟨i,hi,he⟩ := index_roundtrip b hb
  rw [←hi,oneHot_bit,he]

theorem dot_nonzero (a h : B) (hd : dot a h=true) : h≠0 := by
  intro h0; subst h; rw [dot_zero] at hd; contradiction

def AShape (s : Nat) : Prop :=
    ∃ a h : B, a≠0 ∧ dot a h=true ∧ s = rowMask a ^^^ oneHot h

def BShape (s : Nat) : Prop :=
    ∃ p ∈ planes, ∃ h : B, h≠0 ∧ p.testBit (h.toNat-1)=false ∧ s = planeFull p ^^^ oneHot h

theorem AShape_of_subset (s r : Nat) (hs : s<32768) (hw : bitWeight s=7)
    (hr : r∈rowMasks.drop 1) (hsub : s &&& r=s) : AShape s := by
  obtain ⟨a,ha,he⟩ := rows_nonzero_repr r hr
  subst r
  obtain ⟨i,hi,hit⟩ := missing_one s (rowMask a) hs (row_bound a) (sub_of_and _ _ hsub) (by rw [row_weight a ha,hw])
  refine ⟨a,BitVec.ofNat 4 (i.val+1),ha,?_,?_⟩
  · rw [← rowMask_bit a i]; exact hit
  · rw [oneHot_index]; exact hi

theorem BShape_of_disjoint (s p : Nat) (hs : s<32768) (hw : bitWeight s=11)
    (hp : p∈planes) (hdis : s &&& p=0) : BShape s := by
  have hsub : ∀ i ∈ List.range 15, s.testBit i=true → (planeFull p).testBit i=true := by
    intro i hi hsi
    let j : Fin 15 := ⟨i,List.mem_range.mp hi⟩
    have he := congrArg (fun n => Nat.testBit n i) hdis
    rw [Nat.testBit_and,hsi] at he
    have hpi : p.testBit i=false := by simpa using he
    have hf := full_bit j
    dsimp [j] at hf
    simp [planeFull,Nat.testBit_xor,hf,hpi]
  obtain ⟨i,hi,hit⟩ := missing_one s (planeFull p) hs (planeFull_bound p hp) hsub (by rw [planeFull_weight p hp,hw])
  refine ⟨p,hp,BitVec.ofNat 4 (i.val+1),nonzero_of_index i,?_,?_⟩
  · rw [index_toNat]
    simp [planeFull,Nat.testBit_xor,full_bit i] at hit
    exact hit
  · rw [oneHot_index]; exact hi

-- A row of the signed parity mask, with the extra negative pair at v.
def extraCorr (s g : Nat) (v b : B) : Int :=
    (bitWeight s : Int) - 2*(bitWeight (s &&& (g ^^^ rowMask b)) : Int) + 2*intSign (true ^^ dot b v)

-- Explicit witness; s is the odd support, v is a forbidden kernel type.
def aCorrection (a h v : B) : Nat := (rowMask a ^^^ oneHot h) ^^^ oneHot (h ^^^ v)

def aSupport (a h : B) : Nat := rowMask a ^^^ oneHot h
def bSupport (p : Nat) (h : B) : Nat := planeFull p ^^^ oneHot h

-- Elementary signed-mask algebra.  These identities permit a symbolic
-- proof of both corrections, rather than a second large finite census.
def signedMask (s r : Nat) : Int := (bitWeight s : Int) - 2*(bitWeight (s &&& r) : Int)

theorem signedMask_sum (s r : Nat) :
    signedMask s r = sumInt (List.range 15) (fun i => if s.testBit i then intSign (r.testBit i) else 0) := by
  have he : ∀ i ∈ List.range 15,
      (if s.testBit i then intSign (r.testBit i) else 0) =
        (if s.testBit i then (1:Int) else 0) + (-2)*(if (s &&& r).testBit i then 1 else 0) := by
    intro i _
    rw [Nat.testBit_and]
    cases hs : s.testBit i <;> cases hr : r.testBit i <;> decide
  rw [sumInt_congr _ _ _ he,sumInt_add,sumInt_mul,countP_sumInt,countP_sumInt]
  change signedMask s r = (bitWeight s:Int) + (-2)*(bitWeight (s &&& r):Int)
  unfold signedMask
  omega

theorem signedMask_neg (s r : Nat) : signedMask s (s ^^^ r) = -signedMask s r := by
  rw [signedMask_sum,signedMask_sum]
  have he : ∀ i ∈ List.range 15,
      (if s.testBit i then intSign ((s ^^^ r).testBit i) else 0) =
        (-1)*(if s.testBit i then intSign (r.testBit i) else 0) := by
    intro i _
    rw [Nat.testBit_xor]
    cases hs : s.testBit i <;> cases hr : r.testBit i <;> decide
  rw [sumInt_congr _ _ _ he,sumInt_mul]
  omega

theorem count_index : ∀ i : Fin 15, (List.range 15).countP (fun j => j == i.val)=1 := by decide

theorem sumInt_oneIndex (i : Fin 15) (w : Int) :
    sumInt (List.range 15) (fun j => if j=i.val then w else 0)=w := by
  have he : ∀ j ∈ List.range 15, (if j=i.val then w else 0) = w*(if j==i.val then 1 else 0) := by
    intro j _
    by_cases h : j=i.val <;> simp [h]
  rw [sumInt_congr _ _ _ he,sumInt_mul,countP_sumInt,count_index]
  omega

theorem signedMask_remove (s r : Nat) (i : Fin 15) (hi : s.testBit i.val=true) :
    signedMask (s ^^^ 2^i.val) r = signedMask s r - intSign (r.testBit i.val) := by
  rw [signedMask_sum,signedMask_sum]
  have he : ∀ j ∈ List.range 15,
      (if (s ^^^ 2^i.val).testBit j then intSign (r.testBit j) else 0) =
        (if s.testBit j then intSign (r.testBit j) else 0) +
          (if j=i.val then -intSign (r.testBit i.val) else 0) := by
    intro j _
    rw [Nat.testBit_xor,Nat.testBit_two_pow]
    by_cases h : j=i.val
    · subst j; simp [hi]; omega
    · have h' : i.val≠j := Ne.symm h
      simp [h,h']
  rw [sumInt_congr _ _ _ he,sumInt_add,sumInt_oneIndex]
  omega

theorem signedMask_flip (s r : Nat) (i : Fin 15) (hi : s.testBit i.val=true) :
    signedMask s (r ^^^ 2^i.val) = signedMask s r - 2*intSign (r.testBit i.val) := by
  rw [signedMask_sum,signedMask_sum]
  have he : ∀ j ∈ List.range 15,
      (if s.testBit j then intSign ((r ^^^ 2^i.val).testBit j) else 0) =
        (if s.testBit j then intSign (r.testBit j) else 0) +
          (if j=i.val then -2*intSign (r.testBit i.val) else 0) := by
    intro j _
    rw [Nat.testBit_xor,Nat.testBit_two_pow]
    by_cases h : j=i.val
    · subst j; simp only [hi,ite_true,decide_true]
      cases hr : r.testBit i.val <;> decide
    · have h' : i.val≠j := Ne.symm h
      simp [h,h']
  rw [sumInt_congr _ _ _ he,sumInt_add,sumInt_oneIndex]
  omega

theorem oneHot_of_type (b : B) (hb : b≠0) : oneHot b=2^(b.toNat-1) := by unfold oneHot; rw [ite_eq_right hb]

theorem signedMask_remove_type (s r : Nat) (h : B) (hh : h≠0) (hs : s.testBit (h.toNat-1)=true) :
    signedMask (s ^^^ oneHot h) r = signedMask s r - intSign (r.testBit (h.toNat-1)) := by
  obtain ⟨i,hi,_⟩ := index_roundtrip h hh
  rw [oneHot_of_type h hh,←hi]
  exact signedMask_remove s r i (hi ▸ hs)

theorem signedMask_flip_type (s r : Nat) (h : B) (hh : h≠0) (hs : s.testBit (h.toNat-1)=true) :
    signedMask s (r ^^^ oneHot h) = signedMask s r - 2*intSign (r.testBit (h.toNat-1)) := by
  obtain ⟨i,hi,_⟩ := index_roundtrip h hh
  rw [oneHot_of_type h hh,←hi]
  exact signedMask_flip s r i (hi ▸ hs)

theorem dot_xor_right : ∀ b h v : B, dot b (h ^^^ v) = (dot b h ^^ dot b v) := by decide
theorem dot_zero_left : ∀ b : B, dot 0 b = false := by decide
theorem xor_ne_left : ∀ h v : B, v≠0 → h ^^^ v ≠ h := by decide

-- Only the 16x16 full-hyperplane character table and the 35x16
-- full-plane-complement character table are needed.
theorem fullA_signed : ∀ a b : B, a≠0 →
    signedMask (rowMask a) (rowMask b) = if b=0 then 8 else if b=a then -8 else 0 := by decide

theorem fullB_signed : ∀ p ∈ planes, ∀ b : B,
    signedMask (planeFull p) (rowMask b) = if b=0 then 12 else if p &&& rowMask b=0 then -4 else 0 := by decide

theorem aSupport_xbit (a h v : B) (hh : dot a h=true) (hv : v≠0) (hav : dot a v=false) :
    (aSupport a h).testBit ((h ^^^ v).toNat-1)=true := by
  have hx : dot a (h ^^^ v)=true := by rw [dot_xor_right,hh,hav]; decide
  have hx0 := dot_nonzero a _ hx
  have hne : h≠h ^^^ v := Ne.symm (xor_ne_left h v hv)
  unfold aSupport
  rw [Nat.testBit_xor,rowMask_bit_type a _ hx0,oneHot_bit_type h _ hx0,hx]
  simp [hne]

theorem aCorrection_value (a h v b : B) (hh : dot a h=true) (hv : v≠0) (hav : dot a v=false) :
    extraCorr (aSupport a h) (aCorrection a h v) v b =
      -signedMask (rowMask a) (rowMask b) + intSign (dot b h) +
        2*intSign (dot b (h ^^^ v)) - 2*intSign (dot b v) := by
  let s := aSupport a h
  let x := h ^^^ v
  have hh0 := dot_nonzero a h hh
  have hx : dot a x=true := by dsimp [x]; rw [dot_xor_right,hh,hav]; decide
  have hx0 := dot_nonzero a x hx
  have hsx : s.testBit (x.toNat-1)=true := aSupport_xbit a h v hh hv hav
  have hrow : (rowMask a).testBit (h.toNat-1)=true := by rw [rowMask_bit_type a h hh0,hh]
  have hflip := signedMask_flip_type s (s ^^^ rowMask b) x hx0 hsx
  have hremove := signedMask_remove_type (rowMask a) (rowMask b) h hh0 hrow
  have hflip' : signedMask s ((s ^^^ oneHot x) ^^^ rowMask b) =
      -signedMask s (rowMask b) + 2*intSign (dot b x) := by
    rw [Nat.xor_assoc s (oneHot x) (rowMask b),Nat.xor_comm (oneHot x) (rowMask b),←Nat.xor_assoc,hflip,signedMask_neg,Nat.testBit_xor,hsx,rowMask_bit_type b x hx0,intSign_xor_true]
    omega
  change signedMask s ((s ^^^ oneHot x) ^^^ rowMask b) + 2*intSign (true ^^ dot b v) = _
  rw [hflip',intSign_xor_true]
  have hrem : signedMask s (rowMask b) = signedMask (rowMask a) (rowMask b) - intSign (dot b h) := by
    change signedMask (rowMask a ^^^ oneHot h) (rowMask b) = _
    rw [hremove,rowMask_bit_type b h hh0]
  rw [hrem]
  dsimp [x]
  omega

theorem extraA_all (a h v b : B) (ha : a≠0) (hh : dot a h=true) (hv : v≠0) (hav : dot a v=false) :
    extraCorr (aSupport a h) (aCorrection a h v) v b ≤ 3 := by
  rw [aCorrection_value a h v b hh hv hav,fullA_signed a b ha,dot_xor_right]
  by_cases hb0 : b=0
  · subst b; rw [ite_eq_left (rfl : (0:B)=0),dot_zero_left h,dot_zero_left v]; decide
  · rw [ite_eq_right hb0]
    by_cases hba : b=a
    · subst b; simp [hh,hav,intSign]
    · rw [ite_eq_right hba]
      cases h1 : dot b h <;> cases h2 : dot b v <;> decide

theorem bCorrection_value (p : Nat) (h v b : B) (hh : h≠0) (hph : p.testBit (h.toNat-1)=false) :
    extraCorr (bSupport p h) (bSupport p h) v b =
      -signedMask (planeFull p) (rowMask b) + intSign (dot b h) - 2*intSign (dot b v) := by
  obtain ⟨i,hi,_⟩ := index_roundtrip h hh
  have hf : (32767:Nat).testBit (h.toNat-1)=true := by rw [←hi,full_bit]
  have hrow : (planeFull p).testBit (h.toNat-1)=true := by simp [planeFull,Nat.testBit_xor,hf,hph]
  change signedMask (bSupport p h) (bSupport p h ^^^ rowMask b) + 2*intSign (true ^^ dot b v) = _
  rw [signedMask_neg,intSign_xor_true]
  unfold bSupport
  rw [signedMask_remove_type _ _ h hh hrow,rowMask_bit_type b h hh]
  omega

theorem extraB_all (p : Nat) (hp : p∈planes) (h v b : B) (hh : h≠0) (hph : p.testBit (h.toNat-1)=false)
    (hv : v≠0) (hvp : p.testBit (v.toNat-1)=true) :
    extraCorr (bSupport p h) (bSupport p h) v b ≤ 3 := by
  rw [bCorrection_value p h v b hh hph,fullB_signed p hp b]
  by_cases hb0 : b=0
  · subst b; rw [ite_eq_left (rfl : (0:B)=0),dot_zero_left h,dot_zero_left v]; decide
  · rw [ite_eq_right hb0]
    by_cases horth : p &&& rowMask b=0
    · rw [ite_eq_left horth]
      have he := congrArg (fun n => Nat.testBit n (v.toNat-1)) horth
      rw [Nat.testBit_and,hvp,rowMask_bit_type b v hv] at he
      have hd : dot b v=false := by simpa using he
      rw [hd]
      cases h1 : dot b h <;> decide
    · rw [ite_eq_right horth]
      cases h1 : dot b h <;> cases h2 : dot b v <;> decide

-- For a forbidden fiber, its parity is even since it does not belong to
-- the odd support. If it is positive, the explicit corrected word forces
-- all Walsh correlations at most 3, contradicting the transfer theorem.
theorem exclude_forbidden (ts : List Entry) (hf : ZeroSumFree ts) (hl : ts.length=37)
    (v : B) (hv : v≠0) (hodd : (oddMask ts).testBit (v.toNat-1)=false)
    (g : Nat) (hg : ∀ b : B, extraCorr (oddMask ts) g v b ≤ 3) : countB v ts=0 := by
  apply Classical.byContradiction
  intro hn
  have heven : countB v ts%2=0 := by
    rw [oddMask_bit_type ts v hv] at hodd
    have h : ¬ countB v ts%2=1 := by simpa using hodd
    omega
  have hpos : 2≤countB v ts := by omega
  apply no_small_corr ts (extraTag g v) hf hl
  intro b
  rw [mask_corr_extra g b v ts hv hpos heven]
  have hb := hg b
  unfold extraCorr at hb
  omega

def FamilyA (ts : List Entry) : Prop :=
    ∃ a h : B, a≠0 ∧ dot a h=true ∧ oddMask ts=aSupport a h ∧
      ∀ v : B, dot a v=false → countB v ts=0

def FamilyB (ts : List Entry) : Prop :=
    ∃ p ∈ planes, ∃ h : B, h≠0 ∧ p.testBit (h.toNat-1)=false ∧ oddMask ts=bSupport p h ∧
      countB 0 ts=0 ∧ ∀ v : B, v≠0 → p.testBit (v.toNat-1)=true → countB v ts=0

theorem familyA_of_shape (ts : List Entry) (hf : ZeroSumFree ts) (hl : ts.length=37)
    (hz : countB 0 ts=0) (hs : AShape (oddMask ts)) : FamilyA ts := by
  obtain ⟨a,h,ha,hh,hm⟩ := hs
  refine ⟨a,h,ha,hh,hm,?_⟩
  intro v hv
  by_cases hv0 : v=0
  · subst v; exact hz
  have hodd : (oddMask ts).testBit (v.toNat-1)=false := by
    rw [hm,Nat.testBit_xor,rowMask_bit_type a v hv0,oneHot_bit_type h v hv0,hv]
    have hne : h≠v := by intro he; rw [he,hv] at hh; contradiction
    simp [hne]
  apply exclude_forbidden ts hf hl v hv0 hodd (aCorrection a h v)
  intro b
  rw [hm]
  exact extraA_all a h v b ha hh hv0 hv

theorem familyB_of_shape (ts : List Entry) (hf : ZeroSumFree ts) (hl : ts.length=37)
    (hz : countB 0 ts=0) (hs : BShape (oddMask ts)) : FamilyB ts := by
  obtain ⟨p,hp,h,hh,hph,hm⟩ := hs
  refine ⟨p,hp,h,hh,hph,hm,hz,?_⟩
  intro v hv hvp
  obtain ⟨i,hi,_⟩ := index_roundtrip v hv
  have hodd : (oddMask ts).testBit (v.toNat-1)=false := by
    rw [hm,Nat.testBit_xor,oneHot_bit_type h v hv]
    have hne : h≠v := by intro he; rw [he,hvp] at hph; contradiction
    have hfbit : (32767:Nat).testBit (v.toNat-1)=true := by rw [←hi,full_bit]
    simp [planeFull,Nat.testBit_xor,hfbit,hvp,hne]
  apply exclude_forbidden ts hf hl v hv hodd (bSupport p h)
  intro b
  rw [hm]
  exact extraB_all p hp h v b hh hph hv hvp

-- Only the existing finite cover theorem is needed as an external premise.
-- This is instantiated, without an axiom, in CoverClassification19.
def CoverageOracle : Prop := ∀ s : Nat, s<32768 →
    CoverWitness s 4 ∨ (((bitWeight s=7 ∧ ∃ r ∈ rowMasks.drop 1, s &&& r=s) ∨
      (bitWeight s=11 ∧ ∃ p ∈ planes, s &&& p=0)) ∧ CoverWitness s 5)

theorem classify37 (oracle : CoverageOracle) (ts : List Entry) (hf : ZeroSumFree ts) (hl : ts.length=37) :
    FamilyA ts ∨ FamilyB ts := by
  rcases oracle (oddMask ts) (oddMask_bound ts) with h4|⟨hs,h5⟩
  · exact False.elim (exclude_cover4 ts hf hl h4)
  have hz := exceptional_no_zero ts hf hl h5
  rcases hs with ⟨hw,r,hr,hsub⟩|⟨hw,p,hp,hdis⟩
  · exact Or.inl (familyA_of_shape ts hf hl hz (AShape_of_subset _ r (oddMask_bound ts) hw hr hsub))
  · exact Or.inr (familyB_of_shape ts hf hl hz (BShape_of_disjoint _ p (oddMask_bound ts) hw hp hdis))

#print axioms missing_one
#print axioms extraA_all
#print axioms extraB_all
#print axioms familyA_of_shape
#print axioms familyB_of_shape
#print axioms classify37
end DavenportShapes19
