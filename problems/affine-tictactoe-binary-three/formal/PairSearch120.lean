import PairCert120
namespace Defense120
set_option linter.unusedSimpArgs false

theorem span3_mem_form (u v w x : Point) : x ∈ span3 u v w ↔
    ∃ z ∈ plane u v, ∃ b : Bool, x = z ^^^ pick b w := by
  unfold span3
  rw [List.mem_append]
  constructor
  · intro hx
    rcases hx with hx | hx
    · exact ⟨x,hx,false,by simp [pick]⟩
    · obtain ⟨z,hz,he⟩ := List.mem_map.mp hx
      exact ⟨z,hz,true,by simpa [pick] using he.symm⟩
  · rintro ⟨z,hz,b,rfl⟩
    cases b
    · exact Or.inl (by simpa [pick] using hz)
    · exact Or.inr (List.mem_map.mpr ⟨z,hz,by simp [pick]⟩)

theorem span3_xor_closed (u v w x y : Point) (hx : x ∈ span3 u v w) (hy : y ∈ span3 u v w) :
    x ^^^ y ∈ span3 u v w := by
  obtain ⟨a,ha,c,rfl⟩ := (span3_mem_form _ _ _ _).mp hx
  obtain ⟨b,hb,d,rfl⟩ := (span3_mem_form _ _ _ _).mp hy
  apply (span3_mem_form _ _ _ _).mpr
  refine ⟨a ^^^ b,plane_xor_closed _ _ _ _ ha hb,c ^^ d,?_⟩
  rw [pick_xor]
  ac_rfl

theorem span3_flat (u v w : Point) (h : (span3 u v w).Nodup) : Flat (span3 u v w) := by
  refine ⟨by simp [span3,plane],h,?_⟩
  intro x hx y hy z hz
  exact span3_xor_closed _ _ _ _ _ (span3_xor_closed _ _ _ _ _ hx hy) hz

theorem dirs_sound (m : Mask) (hm : m ∈ dirs) : ∃ f, Flat f ∧ bitsOf f = m := by
  unfold dirs at hm
  rw [List.mem_eraseDups] at hm
  obtain ⟨u,_,hm⟩ := List.mem_flatMap.mp hm
  obtain ⟨v,_,hm⟩ := List.mem_flatMap.mp hm
  obtain ⟨w,_,hm⟩ := List.mem_flatMap.mp hm
  by_cases h : (span3 u v w).Nodup
  · simp [h] at hm
    exact ⟨_,span3_flat _ _ _ h,hm.symm⟩
  · simp [h] at hm

theorem flatMasks_sound (m : Mask) (hm : m ∈ flatMasks) : ∃ f, Flat f ∧ bitsOf f = m := by
  unfold flatMasks at hm
  rw [List.mem_eraseDups] at hm
  obtain ⟨o,_,hm⟩ := List.mem_flatMap.mp hm
  obtain ⟨d,hd,he⟩ := List.mem_map.mp hm
  obtain ⟨f,hf,rfl⟩ := dirs_sound d hd
  let shift : Point → Point := fun p => p ^^^ o
  refine ⟨f.map shift,flat_map shift (shift_inj o) (shift_affine o) hf,?_⟩
  exact (bitsOf_perm ((maskPoints_perm f hf.2.1).map shift)).symm.trans he

def NoPair (s : Board) (r : Nat) : Prop := ∀ mate, MatchFree s mate → ¬ PairCover s mate r

def MatchOn (l : List Point) (mate : Point → Point) : Prop :=
  ∀ p ∈ l, mate p ∈ l ∧ mate p ≠ p ∧ mate (mate p) = p

def CoversOn (l : List Point) (mate : Point → Point) (fs : List Mask) : Prop :=
  ∀ f ∈ fs, ∃ p ∈ l, has f p = true ∧ has f (mate p) = true

def bestEdge (l : List Point) (f : Mask) : List Mask → Mask
  | [] => f
  | g::gs => bestEdge l (if l.countP (has g) < l.countP (has f) then g else f) gs

theorem bestEdge_mem (l : List Point) (f : Mask) (fs : List Mask) : bestEdge l f fs ∈ f::fs := by
  induction fs generalizing f with
  | nil => simp [bestEdge]
  | cons g gs ih =>
    unfold bestEdge
    split
    · have h := ih g
      exact List.mem_cons.mpr (Or.inr h)
    · have h := ih f
      rcases List.mem_cons.mp h with h | h
      · exact List.mem_cons.mpr (Or.inl h)
      · exact List.mem_cons.mpr (Or.inr (List.mem_cons.mpr (Or.inr h)))

def removePair (l : List Point) (p q : Point) : List Point := (l.erase p).erase q

def remainingEdges (fs : List Mask) (p q : Point) : List Mask := fs.filter fun f => !(has f p && has f q)

def coverSearch : Nat → List Point → List Mask → Bool
  | 0, _, fs => fs.isEmpty
  | _n+1, _l, [] => true
  | n+1, l, f::fs =>
    let g := bestEdge l f fs
    let choices := l.filter (has g)
    choices.any fun p => choices.any fun q => p != q && coverSearch n (removePair l p q) (remainingEdges (f::fs) p q)

theorem removePair_mem (l : List Point) (hd : l.Nodup) (p q x : Point) :
    x ∈ removePair l p q ↔ x ∈ l ∧ x ≠ p ∧ x ≠ q := by
  unfold removePair
  rw [(hd.erase p).mem_erase_iff,hd.mem_erase_iff]
  constructor
  · rintro ⟨hq,hp,hm⟩; exact ⟨hm,hp,hq⟩
  · rintro ⟨hm,hp,hq⟩; exact ⟨hq,hp,hm⟩

theorem matchOn_remove (l : List Point) (hd : l.Nodup) (mate : Point → Point)
    (hm : MatchOn l mate) (p : Point) (hp : p ∈ l) : MatchOn (removePair l p (mate p)) mate := by
  intro x hx
  obtain ⟨hxl,hxp,hxq⟩ := (removePair_mem l hd _ _ _).mp hx
  obtain ⟨hml,hmx,hmm⟩ := hm x hxl
  obtain ⟨_,_,hmp⟩ := hm p hp
  refine ⟨(removePair_mem l hd _ _ _).mpr ⟨hml,?_,?_⟩,hmx,hmm⟩
  · intro he; apply hxq; have hh := congrArg mate he; simpa [hmm] using hh
  · intro he; apply hxp; have hh := congrArg mate he; simpa [hmm,hmp] using hh

theorem coversOn_remove (l : List Point) (hd : l.Nodup) (mate : Point → Point)
    (hm : MatchOn l mate) (p : Point) (hp : p ∈ l) (fs : List Mask) (hc : CoversOn l mate fs) :
    CoversOn (removePair l p (mate p)) mate (remainingEdges fs p (mate p)) := by
  intro f hf
  obtain ⟨hff,hnot⟩ := List.mem_filter.mp hf
  obtain ⟨x,hxl,hx,hmx⟩ := hc f hff
  obtain ⟨_,_,hmp⟩ := hm p hp
  refine ⟨x,(removePair_mem l hd _ _ _).mpr ⟨hxl,?_,?_⟩,hx,hmx⟩
  · intro he; subst x; simp [hx,hmx] at hnot
  · intro he
    rw [he] at hx hmx
    rw [hmp] at hmx
    simp [hx,hmx] at hnot

theorem coverSearch_complete (n : Nat) (l : List Point) (fs : List Mask) (mate : Point → Point)
    (hd : l.Nodup) (hn : l.length ≤ n) (hm : MatchOn l mate) (hc : CoversOn l mate fs) :
    coverSearch n l fs = true := by
  induction n generalizing l fs with
  | zero =>
    have he : l = [] := List.length_eq_zero_iff.mp (by omega)
    subst l
    cases fs with
    | nil => rfl
    | cons f fs => obtain ⟨p,hp,_,_⟩ := hc f (by simp); simp at hp
  | succ n ih =>
    cases fs with
    | nil => rfl
    | cons f fs =>
      let g := bestEdge l f fs
      obtain ⟨p,hpl,hpg,hmg⟩ := hc g (bestEdge_mem l f fs)
      obtain ⟨hml,hmne,_⟩ := hm p hpl
      have hp : p ∈ l.filter (has g) := List.mem_filter.mpr ⟨hpl,hpg⟩
      have hq : mate p ∈ l.filter (has g) := List.mem_filter.mpr ⟨hml,hmg⟩
      have hqe : mate p ∈ l.erase p := (List.mem_erase_of_ne hmne).mpr hml
      have hlen : (removePair l p (mate p)).length ≤ n := by
        unfold removePair
        rw [List.length_erase_of_mem hqe,List.length_erase_of_mem hpl]
        omega
      have hnd := (hd.erase p).erase (mate p)
      have hs : coverSearch n (removePair l p (mate p)) (remainingEdges (f::fs) p (mate p)) = true := ih _ _ hnd hlen (matchOn_remove l hd mate hm p hpl) (coversOn_remove l hd mate hm p hpl _ hc)
      change ((l.filter (has g)).any fun p => (l.filter (has g)).any fun q => p != q && coverSearch n (removePair l p q) (remainingEdges (f::fs) p q)) = true
      apply List.any_eq_true.mpr
      refine ⟨p,hp,List.any_eq_true.mpr ⟨mate p,hq,?_⟩⟩
      simp [Ne.symm hmne,hs]

def freePoints (k : Key) : List Point := points.filter (freeMask k)

def residualEdges (fs : List Mask) (k : Key) (r : Nat) : List Mask :=
  fs.filter fun f => (f &&& k.2 == 0) && decide (pop (f &&& ~~~k.1) ≤ r)

def pairingPossible (fs : List Mask) (k : Key) (r : Nat) : Bool :=
  let l := freePoints k
  coverSearch l.length l (residualEdges fs k r)

theorem freePoints_mem (k : Key) (p : Point) : p ∈ freePoints k ↔ Free (kboard k) p := by
  simp [freePoints,points_mem,free_iff]

theorem pairingPossible_complete (fs : List Mask) (hf : ∀ f ∈ fs, ∃ l, Flat l ∧ bitsOf l = f)
    (k : Key) (r : Nat) (mate : Point → Point) (hm : MatchFree (kboard k) mate)
    (hc : PairCover (kboard k) mate r) : pairingPossible fs k r = true := by
  unfold pairingPossible
  apply coverSearch_complete _ _ _ mate (List.Nodup.sublist List.filter_sublist points_nodup) (Nat.le_refl _)
  · intro p hp
    obtain ⟨hq,hn,hi⟩ := hm p ((freePoints_mem _ _).mp hp)
    exact ⟨(freePoints_mem _ _).mpr hq,hn,hi⟩
  · intro f hff
    obtain ⟨hf',hfilter⟩ := List.mem_filter.mp hff
    obtain ⟨l,hl,rfl⟩ := hf f hf'
    simp only [Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at hfilter
    rcases hc l hl with hb | hmissing | ⟨p,hp,hfree,hq⟩
    · obtain ⟨p,hp,hb⟩ := hb
      have hzero := congrArg (fun m => has m p) hfilter.1
      have hmem := (has_bitsOf l p).mpr hp
      change has k.2 p = true at hb
      simp [has,BitVec.getLsbD_and,show (bitsOf l).getLsbD p.toNat = true from hmem,show k.2.getLsbD p.toNat = true from hb] at hzero
    · change r < missing (ofMasks k.1 k.2) l at hmissing
      rw [missing_eq_pop k.1 k.2 l hl.2.1] at hmissing
      omega
    · exact ⟨p,(freePoints_mem _ _).mpr hfree,(has_bitsOf l p).mpr hp,(has_bitsOf l _).mpr hq⟩

theorem noPair_of_check (k : Key) (r : Nat) (h : pairingPossible flatMasks k r = false) : NoPair (kboard k) r := by
  intro mate hm hc
  have he := pairingPossible_complete flatMasks flatMasks_sound k r mate hm hc
  rw [h] at he; contradiction

#print axioms flatMasks_sound
#print axioms coverSearch_complete
#print axioms pairingPossible_complete
#print axioms noPair_of_check
end Defense120
