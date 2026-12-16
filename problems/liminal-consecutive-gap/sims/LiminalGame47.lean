import LiminalCharge47

namespace LiminalGame47

structure StarPartition (n m : Nat) where
  cell : Fin n → Fin m
  center : Fin m → Fin n
  own : ∀ c, cell (center c) = c
  adj : Fin n → Fin n → Prop
  symm : ∀ {u v}, adj u v → adj v u
  bipart : ∀ {u v}, adj u v →
    (u = center (cell u) ∧ v ≠ center (cell v)) ∨
    (u ≠ center (cell u) ∧ v = center (cell v))
  star : ∀ v, v ≠ center (cell v) → adj (center (cell v)) v

variable {n m a : Nat}

def preBurn (P : StarPartition n m) (burn : Fin n → Nat) (t : Nat) (v : Fin n) : Prop :=
  burn v < t ∨ ∃ u, P.adj u v ∧ burn u < t

def revBy (batch : Nat → List (Fin n)) (t : Nat) (v : Fin n) : Prop :=
  ∃ s, s ≤ t ∧ v ∈ batch s

def eligible (P : StarPartition n m) (burn : Fin n → Nat)
    (batch : Nat → List (Fin n)) (t : Nat) (v : Fin n) : Prop :=
  ¬preBurn P burn t v ∧ revBy batch t v

def beforeCover (P : StarPartition n m) (burn : Fin n → Nat)
    (source : Nat → Option (Fin n)) (t : Nat) (c : Fin m) : Prop :=
  preBurn P burn t (P.center c) ∨
    ∃ s, s < t ∧ ∃ v, source s = some v ∧ P.cell v = c

/-- Event-time semantics for a complete legal strict-unburned game history.
    `burn` is the first burn round; the `endRule` is precisely one simultaneous
    propagation step from the preceding end state followed by a source.
    Reveals are cumulative, with no duplicate revelation across rounds.
    `priority` and `centerFirst` specify the arsonist strategy. `covRule`
    defines the first coverage round, not an additional strategy assumption. -/
structure History (P : StarPartition n m) (a : Nat) where
  burn : Fin n → Nat
  batch : Nat → List (Fin n)
  source : Nat → Option (Fin n)
  cov : Fin m → Nat
  burnPos : ∀ v, 0 < burn v
  noInitialReveals : batch 0 = []
  endRule : ∀ t v, burn v ≤ t ↔ preBurn P burn t v ∨ source t = some v
  sourceLegal : ∀ t v, source t = some v → eligible P burn batch t v
  forceSource : ∀ t v, eligible P burn batch t v → ∃ w, source t = some w
  batchNodup : ∀ t, (batch t).Nodup
  batchDisjoint : ∀ {s t v}, s ≠ t → v ∈ batch s → v ∉ batch t
  batchLegal : ∀ t v, v ∈ batch t → ¬preBurn P burn t v
  budget : ∀ t, (batch t).length ≤ a
  short : ∀ t, 0 < t → (batch t).length < a → ∀ v,
    ¬preBurn P burn t v → revBy batch t v
  priority : ∀ t v, eligible P burn batch t v →
    ¬beforeCover P burn source t (P.cell v) →
    ∃ w, source t = some w ∧ ¬beforeCover P burn source t (P.cell w)
  centerFirst : ∀ t w, source t = some w →
    ¬beforeCover P burn source t (P.cell w) →
    eligible P burn batch t (P.center (P.cell w)) → w = P.center (P.cell w)
  covRule : ∀ t c, cov c ≤ t ↔ burn (P.center c) ≤ t ∨
    ∃ s, s ≤ t ∧ ∃ v, source s = some v ∧ P.cell v = c

namespace History

variable {P : StarPartition n m} (H : History P a)

theorem source_burn {t : Nat} {v : Fin n} (h : H.source t = some v) : H.burn v = t := by
  have he := (H.endRule t v).mpr (Or.inr h)
  have hn := (H.sourceLegal t v h).1
  have hh : ¬ H.burn v < t := fun hlt => hn (Or.inl hlt)
  omega

theorem propagate {u v : Fin n} (h : P.adj u v) : H.burn v ≤ H.burn u+1 := by
  apply (H.endRule (H.burn u+1) v).mpr
  left; right
  exact ⟨u,h,by omega⟩

theorem cover_of_source {s : Nat} {v : Fin n} (h : H.source s = some v) :
    H.cov (P.cell v) ≤ s :=
  (H.covRule s (P.cell v)).mpr (Or.inr ⟨s, Nat.le_refl _, v,h,rfl⟩)

theorem cover_le_center (c : Fin m) : H.cov c ≤ H.burn (P.center c) :=
  (H.covRule _ c).mpr (Or.inl (Nat.le_refl _))

theorem center_le_cover (c : Fin m) : H.burn (P.center c) ≤ H.cov c+1 := by
  have h := (H.covRule (H.cov c) c).mp (Nat.le_refl _)
  rcases h with hc | ⟨s,hs,v,hv,hcell⟩
  · omega
  · have hb := H.source_burn hv
    by_cases he : v = P.center (P.cell v)
    · rw [hcell] at he
      rw [← he]; omega
    · have hp := H.propagate (P.symm (P.star v he))
      rw [hcell] at hp
      omega

theorem cell_burn_bound (v : Fin n) : H.burn v ≤ H.cov (P.cell v)+2 := by
  have hc := H.center_le_cover (P.cell v)
  by_cases he : v = P.center (P.cell v)
  · calc H.burn v = H.burn (P.center (P.cell v)) := congrArg H.burn he
      _ ≤ H.cov (P.cell v)+2 := by omega
  · have hp := H.propagate (P.star v he)
    omega

theorem cover_pos (c : Fin m) : 0 < H.cov c := by
  by_cases h : H.cov c = 0
  · have hr := (H.covRule 0 c).mp (by omega)
    rcases hr with hc | ⟨s,hs,v,hv,_⟩
    · have hp := H.burnPos (P.center c); omega
    · have hp := H.burnPos v
      have hb := H.source_burn hv
      omega
  · omega

theorem before_cover_le {t : Nat} {c : Fin m}
    (h : beforeCover P H.burn H.source t c) : H.cov c ≤ t := by
  rcases h with hc | ⟨s,hs,v,hv,hcell⟩
  · exact (H.covRule t c).mpr (Or.inl ((H.endRule t (P.center c)).mpr (Or.inl hc)))
  · exact (H.covRule t c).mpr (Or.inr ⟨s,by omega,v,hv,hcell⟩)

theorem earlier_cover_before {t : Nat} {c : Fin m} (h : H.cov c < t) :
    beforeCover P H.burn H.source t c := by
  have hr := (H.covRule (H.cov c) c).mp (Nat.le_refl _)
  rcases hr with hc | ⟨s,hs,v,hv,hcell⟩
  · exact Or.inl (Or.inl (by omega))
  · exact Or.inr ⟨s,by omega,v,hv,hcell⟩

theorem cover_end_iff (t : Nat) (c : Fin m) : H.cov c ≤ t ↔
    beforeCover P H.burn H.source t c ∨ ∃ v, H.source t = some v ∧ P.cell v = c := by
  constructor
  · intro h
    have hr := (H.covRule t c).mp h
    rcases hr with hc | ⟨s,hs,v,hv,hcell⟩
    · rcases (H.endRule t (P.center c)).mp hc with hpre | hsrc
      · exact Or.inl (Or.inl hpre)
      · exact Or.inr ⟨P.center c,hsrc,P.own c⟩
    · by_cases he : s = t
      · subst s; exact Or.inr ⟨v,hv,hcell⟩
      · exact Or.inl (Or.inr ⟨s,by omega,v,hv,hcell⟩)
  · intro h
    rcases h with hpre | ⟨v,hv,hcell⟩
    · exact H.before_cover_le hpre
    · exact (H.covRule t c).mpr (Or.inr ⟨t,Nat.le_refl _,v,hv,hcell⟩)

/-- At the reveal stage, the center of the cell of a live vertex cannot
    have burned in an earlier round. -/
theorem live_center {t : Nat} {v : Fin n} (h : ¬preBurn P H.burn t v) :
    t ≤ H.burn (P.center (P.cell v)) := by
  by_cases he : v = P.center (P.cell v)
  · by_cases ht : t ≤ H.burn (P.center (P.cell v))
    · exact ht
    · exfalso; apply h; left; rw [he]; omega
  · by_cases ht : t ≤ H.burn (P.center (P.cell v))
    · exact ht
    · exfalso; apply h; right
      exact ⟨P.center (P.cell v),P.star v he,by omega⟩

/-- Any live vertex in a previously covered cell is in the sole cell
    newly sourced in the immediately preceding round. -/
theorem live_covered {t : Nat} {v : Fin n} (hlive : ¬preBurn P H.burn t v)
    (hcov : H.cov (P.cell v) < t) :
    H.cov (P.cell v)+1=t ∧ t ≤ H.burn (P.center (P.cell v)) ∧
    ∃ w, H.source (t-1)=some w ∧ P.cell w=P.cell v := by
  have hc := H.live_center hlive
  have hb := H.center_le_cover (P.cell v)
  have he : H.cov (P.cell v)+1=t := by omega
  refine ⟨he,hc,?_⟩
  have hr := (H.covRule (H.cov (P.cell v)) (P.cell v)).mp (Nat.le_refl _)
  rcases hr with hburn | ⟨s,hs,w,hw,hcell⟩
  · omega
  · have hsrc := H.cover_of_source hw
    rw [hcell] at hsrc
    have hst : s=t-1 := by omega
    exact ⟨w, by simpa [hst] using hw,hcell⟩

/-- An idle round has no newly covered cell. -/
def Idle (t : Nat) : Prop := ∀ c, H.cov c ≠ t

theorem idle_eligible {t : Nat} (hi : H.Idle t) {v : Fin n}
    (hv : eligible P H.burn H.batch t v) : H.cov (P.cell v) < t := by
  by_cases h : beforeCover P H.burn H.source t (P.cell v)
  · have hle := H.before_cover_le h
    have hne := hi (P.cell v)
    omega
  · obtain ⟨w,hw,hbefore⟩ := H.priority t v hv h
    have hle := H.cover_of_source hw
    have hne := hi (P.cell w)
    have hlt : H.cov (P.cell w) < t := by omega
    exact False.elim (hbefore (H.earlier_cover_before hlt))

theorem idle_batch_cell {t : Nat} (hi : H.Idle t) {v : Fin n} (hv : v ∈ H.batch t) :
    H.cov (P.cell v) < t :=
  H.idle_eligible hi ⟨H.batchLegal t v hv, ⟨t,Nat.le_refl _,hv⟩⟩

theorem uncovered_center_live {t : Nat} {z : Fin m} (hz : t < H.cov z) :
    ¬preBurn P H.burn t (P.center z) := by
  intro hpre
  have h := H.before_cover_le (Or.inl hpre : beforeCover P H.burn H.source t z)
  omega

theorem idle_full {t : Nat} {z : Fin m} (ht : 0<t) (hi : H.Idle t) (hz : t < H.cov z) :
    (H.batch t).length = a := by
  have hb := H.budget t
  by_cases h : (H.batch t).length=a
  · exact h
  · have hl := H.uncovered_center_live hz
    have hr := H.short t ht (by omega) (P.center z) hl
    have hc := H.idle_eligible hi ⟨hl,hr⟩
    rw [P.own] at hc
    omega

theorem earlier_full {t : Nat} {z : Fin m} (ht : 1<t) (hi : H.Idle t) (hz : t < H.cov z) :
    (H.batch (t-1)).length = a := by
  have hb := H.budget (t-1)
  by_cases h : (H.batch (t-1)).length=a
  · exact h
  · have hl := H.uncovered_center_live hz
    have hl' : ¬preBurn P H.burn (t-1) (P.center z) :=
      H.uncovered_center_live (by omega : t-1<H.cov z)
    obtain ⟨s,hs,hr⟩ := H.short (t-1) (by omega) (by omega) (P.center z) hl'
    have hc := H.idle_eligible hi ⟨hl,⟨s,by omega,hr⟩⟩
    rw [P.own] at hc
    omega

/-- A nonempty idle batch identifies the unique predecessor source cell B,
    and shows all of the idle revelations lie in B. -/
theorem idle_predecessor {t : Nat} {z : Fin m} (ha : 0<a) (ht : 0<t)
    (hi : H.Idle t) (hz : t < H.cov z) :
    ∃ w, H.source (t-1)=some w ∧ H.cov (P.cell w)+1=t ∧
      t ≤ H.burn (P.center (P.cell w)) ∧
      (∀ v ∈ H.batch t, P.cell v=P.cell w) ∧ 1<t := by
  have hf := H.idle_full ht hi hz
  have hne : H.batch t ≠ [] := by
    intro hnil; rw [hnil] at hf; simp at hf; omega
  obtain ⟨v,vs,hlist⟩ := List.exists_cons_of_ne_nil hne
  have hv : v ∈ H.batch t := by rw [hlist]; simp
  obtain ⟨hc,hcenter,w,hw,hcell⟩ := H.live_covered (H.batchLegal t v hv) (H.idle_batch_cell hi hv)
  have hp := H.cover_pos (P.cell v)
  refine ⟨w,hw,?_,?_,?_,by omega⟩
  · rw [hcell]; exact hc
  · rw [hcell]; exact hcenter
  · intro x hx
    obtain ⟨_,_,u,hu,hucell⟩ := H.live_covered (H.batchLegal t x hx) (H.idle_batch_cell hi hx)
    rw [hw] at hu
    have he : w=u := Option.some.inj hu
    rw [← he] at hucell
    exact hucell.symm

/-- The selected leaf's own center was still unburned and was not in the
    cumulative revealed pool; it burns by propagation next round. -/
theorem predecessor_center {s : Nat} {w : Fin n} (hw : H.source s=some w)
    (hc : H.cov (P.cell w)=s) (hb : s < H.burn (P.center (P.cell w))) :
    ¬revBy H.batch s (P.center (P.cell w)) ∧
      preBurn P H.burn (s+1) (P.center (P.cell w)) := by
  have hbw := H.source_burn hw
  have hne : w ≠ P.center (P.cell w) := by
    intro h; rw [h] at hbw; omega
  have hlive : ¬preBurn P H.burn s (P.center (P.cell w)) := by
    intro h; have hle := (H.endRule s _).mpr (Or.inl h); omega
  have hbefore : ¬beforeCover P H.burn H.source s (P.cell w) := by
    intro h
    rcases h with hp | ⟨u,hu,v,hv,hcell⟩
    · exact hlive hp
    · have hcov := H.cover_of_source hv
      rw [hcell,hc] at hcov
      omega
  constructor
  · intro hr
    exact hne (H.centerFirst s w hw hbefore ⟨hlive,hr⟩)
  · right
    exact ⟨w,P.symm (P.star w hne),by omega⟩

def Capacity (a : Nat) : Prop := ∀ c : Fin m,
  ((List.finRange n).filter (fun v => P.cell v == c)).length ≤ 2*a

/-- The two full batches around an idle round cannot lie entirely in the
    predecessor cell: 2a distinct noncenters would violate capacity. -/
theorem idle_outside {t : Nat} {z : Fin m} {w : Fin n}
    (hi : H.Idle t) (hz : t<H.cov z) (ht : 1<t)
    (hw : H.source (t-1)=some w) (hc : H.cov (P.cell w)+1=t)
    (hb : t≤H.burn (P.center (P.cell w)))
    (hall : ∀ v ∈ H.batch t, P.cell v=P.cell w) (hcap : Capacity (P:=P) a) :
    ∃ v, v ∈ H.batch (t-1) ∧ P.cell v ≠ P.cell w := by
  classical
  by_cases hex : ∃ v, v ∈ H.batch (t-1) ∧ P.cell v ≠ P.cell w
  · exact hex
  · exfalso
    let B := P.cell w
    have hb1 := H.earlier_full ht hi hz
    have hb2 := H.idle_full (by omega : 0<t) hi hz
    have hp := H.predecessor_center hw (by omega) (by omega)
    have hp1 : P.center B ∉ H.batch (t-1) := by
      intro h; exact hp.1 ⟨t-1,Nat.le_refl _,h⟩
    have hp2 : P.center B ∉ H.batch t := by
      intro h
      have hl := H.batchLegal t (P.center B) h
      have he : t-1+1=t := by omega
      rw [he] at hp
      exact hl hp.2
    have nd : (H.batch (t-1) ++ H.batch t).Nodup := by
      apply List.nodup_append.mpr
      refine ⟨H.batchNodup _,H.batchNodup _,?_⟩
      intro v hv u hu he
      subst u
      exact H.batchDisjoint (by omega : t-1≠t) hv hu
    let ls := P.center B :: (H.batch (t-1) ++ H.batch t)
    have hnd : ls.Nodup := by
      apply List.nodup_cons.mpr
      exact ⟨by simp [hp1,hp2],nd⟩
    have hsub : ls ⊆ (List.finRange n).filter (fun v => P.cell v == B) := by
      intro v hv
      apply List.mem_filter.mpr
      refine ⟨List.mem_finRange v,?_⟩
      apply beq_iff_eq.mpr
      rcases List.mem_cons.mp hv with he | hh
      · rw [he,P.own]
      · rcases List.mem_append.mp hh with hv1 | hv2
        · by_cases he : P.cell v=B
          · exact he
          · exact False.elim (hex ⟨v,hv1,he⟩)
        · exact hall v hv2
    have hle := hnd.length_le_of_subset hsub
    have hcapB := hcap B
    have hlen : ls.length=2*a+1 := by
      simp [ls,hb1,hb2]; omega
    omega

/-- From a reveal outside B in the preceding round, find the distinct
    second charged cell, necessarily covered in that two-round window. -/
theorem second_charge {t : Nat} {w v : Fin n} (ht : 1<t) (hi : H.Idle t)
    (hw : H.source (t-1)=some w) (hb : t≤H.burn (P.center (P.cell w)))
    (hv : v∈H.batch (t-1)) (hne : P.cell v≠P.cell w) :
    ∃ D : Fin m, D≠P.cell w ∧ H.cov D<t ∧ t≤H.cov D+2 := by
  let C := P.cell v
  have hl := H.batchLegal (t-1) v hv
  by_cases hpre : beforeCover P H.burn H.source (t-1) C
  · have hle := H.before_cover_le hpre
    have hcent := H.live_center hl
    have hbound := H.center_le_cover C
    change t-1 ≤ H.burn (P.center C) at hcent
    exact ⟨C,hne,by omega,by omega⟩
  · have hnc : ¬ H.cov C≤t-1 := by
      intro hcov
      rcases (H.cover_end_iff (t-1) C).mp hcov with h | ⟨u,hu,hcell⟩
      · exact hpre h
      · rw [hw] at hu
        have he := Option.some.inj hu
        rw [← he] at hcell
        exact hne hcell.symm
    have hnt : H.cov C≠t := hi C
    have hct : t<H.cov C := by omega
    have hr : revBy H.batch t v := ⟨t-1,by omega,hv⟩
    have hburn : preBurn P H.burn t v := by
      by_cases hp : preBurn P H.burn t v
      · exact hp
      · have hh := H.idle_eligible hi ⟨hp,hr⟩
        change H.cov C < t at hh
        exact False.elim (by omega)
    have hnend : ¬H.burn v≤t-1 := by
      intro hle
      rcases (H.endRule (t-1) v).mp hle with hp | hs
      · exact hl hp
      · rw [hw] at hs
        have he := Option.some.inj hs
        rw [← he] at hne
        exact hne rfl
    have hvn : v≠P.center C := by
      intro he
      rw [he] at hburn
      have hh := H.before_cover_le (Or.inl hburn : beforeCover P H.burn H.source t C)
      omega
    rcases hburn with hp | ⟨u,hu,hub⟩
    · omega
    · have hun : ¬H.burn u<t-1 := fun hh => hl (Or.inr ⟨u,hu,hh⟩)
      have htime : H.burn u=t-1 := by omega
      rcases P.bipart hu with ⟨huc,_⟩ | ⟨_,hvc⟩
      · let D := P.cell u
        have hdc : H.burn (P.center D)=t-1 := by
          rw [← huc]; exact htime
        have hle := H.cover_le_center D
        have hge := H.center_le_cover D
        have hdiff : D≠P.cell w := by
          intro he; rw [he] at hdc; omega
        exact ⟨D,hdiff,by omega,by omega⟩
      · exact False.elim (hvn hvc)

/-- The actual game-history two-cell idle charging hypothesis. -/
theorem idle_pair {t : Nat} {z : Fin m} (ha : 0<a) (ht : 0<t)
    (hi : H.Idle t) (hz : t<H.cov z) (hcap : Capacity (P:=P) a) :
    ∃ B D : Fin m, B≠D ∧ H.cov B<t ∧ t≤H.cov B+2 ∧
      H.cov D<t ∧ t≤H.cov D+2 := by
  obtain ⟨w,hw,hc,hb,hall,ht'⟩ := H.idle_predecessor ha ht hi hz
  obtain ⟨v,hv,hne⟩ := H.idle_outside hi hz ht' hw hc hb hall hcap
  obtain ⟨D,hdiff,hd1,hd2⟩ := H.second_charge ht' hi hw hb hv hne
  exact ⟨P.cell w,D,Ne.symm hdiff,by omega,by omega,hd1,hd2⟩

private theorem max_on_list (f : Fin m → Nat) (z : Fin m) (ls : List (Fin m)) :
    ∃ z', f z ≤ f z' ∧ ∀ x ∈ ls, f x ≤ f z' := by
  induction ls generalizing z with
  | nil => exact ⟨z,Nat.le_refl _,by simp⟩
  | cons x ls ih =>
    by_cases h : f z ≤ f x
    · obtain ⟨y,hy,hls⟩ := ih x
      refine ⟨y,by omega,?_⟩
      intro v hv
      rcases List.mem_cons.mp hv with he | ht
      · rw [he]; exact hy
      · exact hls v ht
    · obtain ⟨y,hy,hls⟩ := ih z
      refine ⟨y,hy,?_⟩
      intro v hv
      rcases List.mem_cons.mp hv with he | ht
      · rw [he]; omega
      · exact hls v ht

theorem exists_max_cover (z : Fin m) : ∃ q, ∀ c, H.cov c ≤ H.cov q := by
  obtain ⟨q,_,h⟩ := max_on_list H.cov z (List.finRange m)
  exact ⟨q,fun c => h c (List.mem_finRange c)⟩

private noncomputable def pick {α : Type} (z : α) (p : α → Prop) : α :=
  @dite α (∃ x, p x) (Classical.propDecidable _) (fun h => Classical.choose h) (fun _ => z)

private theorem pick_spec {α : Type} (z : α) (p : α → Prop) (h : ∃ x,p x) :
    p (pick z p) := by
  unfold pick
  rw [dite_eq_left h]
  exact Classical.choose_spec h

private noncomputable def idleB (z : Fin m) (t : Nat) : Bool :=
  @decide (0<t ∧ t≤H.cov z ∧ H.Idle t) (Classical.propDecidable _)

private theorem idleB_true {z : Fin m} {t : Nat} (h : H.idleB z t=true) :
    0<t ∧ t<H.cov z ∧ H.Idle t := by
  have hh : 0<t ∧ t≤H.cov z ∧ H.Idle t :=
    @of_decide_eq_true _ (Classical.propDecidable _) h
  have hne := hh.2.2 z
  exact ⟨hh.1,by omega,hh.2.2⟩

private theorem idleB_progress {z : Fin m} {t : Nat} (ht : 0<t) (ht' : t≤H.cov z)
    (h : H.idleB z t=false) : ∃ c, H.cov c=t := by
  classical
  by_cases hex : ∃ c, H.cov c=t
  · exact hex
  · have hn : H.Idle t := fun c hc => hex ⟨c,hc⟩
    exact False.elim ((@of_decide_eq_false _ (Classical.propDecidable _) h) ⟨ht,ht',hn⟩)

private theorem no_adjacent_idle (z : Fin m) (ha : 0<a) (t : Nat)
    (h : H.idleB z t=true) : H.idleB z (t+1)=false := by
  cases hn : H.idleB z (t+1)
  · rfl
  · have hp := H.idleB_true hn
    obtain ⟨w,_,hc,_,_,_⟩ := H.idle_predecessor ha hp.1 hp.2.2 hp.2.1
    have hi := (H.idleB_true h).2.2 (P.cell w)
    omega

private theorem rounds_iff {t T : Nat} : t ∈ List.range' 1 T ↔ 0<t ∧ t≤T := by
  rw [List.mem_range'_1]
  omega

/-- The universal star-cell bound at a maximally late coverage cell. -/
theorem universal_at_max (z : Fin m) (ha : 0<a) (hmax : ∀ c,H.cov c≤H.cov z) :
    ∀ v,H.burn v≤2*m+1 := by
  let p := fun t => pick z (fun c => H.cov c=t)
  have hT := LiminalCharge47.universal_bound (T:=H.cov z) (H.idleB z) p H.cov z
    (fun t _ ht => by
      have hp := H.idleB_true ht
      obtain ⟨w,_,hc,_,_,ht'⟩ := H.idle_predecessor ha hp.1 hp.2.2 hp.2.1
      refine ⟨ht',?_⟩
      exact pick_spec z (fun c => H.cov c=t-1) ⟨P.cell w,by omega⟩)
    (fun t _ ht => by have hp := H.idleB_true ht; omega)
    (fun t hr ht => by
      have hr' := rounds_iff.mp hr
      exact pick_spec z _ (H.idleB_progress hr'.1 hr'.2 ht))
  intro v
  have hb := H.cell_burn_bound v
  have hm := hmax (P.cell v)
  omega

/-- The graph-game-level 3m/2 upper bound, with exact finite cell capacity
    and simultaneous propagation/revelation/selection semantics. -/
theorem sharp_at_max (z : Fin m) (ha : 0<a) (hmax : ∀ c,H.cov c≤H.cov z)
    (hcap : Capacity (P:=P) a) : ∀ v,H.burn v≤m+(m-1)/2+2 := by
  let pred := fun t (x : Fin m × Fin m) => x.1≠x.2 ∧
    H.cov x.1<t ∧ t≤H.cov x.1+2 ∧ H.cov x.2<t ∧ t≤H.cov x.2+2
  let pair := fun t => pick (z,z) (pred t)
  let p := fun t => pick z (fun c => H.cov c=t)
  have hT := LiminalCharge47.total_bound (T:=H.cov z) (H.idleB z) (fun t => (pair t).1)
    (fun t => (pair t).2) p H.cov z (H.no_adjacent_idle z ha)
    (fun t _ ht => by
      have hp := H.idleB_true ht
      obtain ⟨B,D,hne,hb1,hb2,hd1,hd2⟩ := H.idle_pair ha hp.1 hp.2.2 hp.2.1 hcap
      have h := pick_spec (z,z) (pred t) ⟨(B,D),hne,hb1,hb2,hd1,hd2⟩
      change pred t (pair t) at h
      exact ⟨h.1,fun x hx => by
        rcases List.mem_cons.mp hx with he | hh
        · rw [he]; exact ⟨h.2.1,h.2.2.1⟩
        · have he : x=(pair t).2 := by simpa using hh
          rw [he]; exact ⟨h.2.2.2.1,h.2.2.2.2⟩⟩)
    (fun t _ ht => by have hp := H.idleB_true ht; omega)
    (fun t hr ht => by
      have hr' := rounds_iff.mp hr
      exact pick_spec z _ (H.idleB_progress hr'.1 hr'.2 ht))
  intro v
  have hb := H.cell_burn_bound v
  have hm := hmax (P.cell v)
  omega

/-- Every legal completed game following the specified strategy satisfies
    the two-round-per-cell universal bound. -/
theorem universal_star_upper (z : Fin m) (ha : 0<a) : ∀ v,H.burn v≤2*m+1 := by
  obtain ⟨q,hq⟩ := H.exists_max_cover z
  exact H.universal_at_max q ha hq

/-- Every legal completed game following the specified strategy satisfies
    the stronger bound when each cell has at most 2a vertices. -/
theorem sharp_star_upper (z : Fin m) (ha : 0<a) (hcap : Capacity (P:=P) a) :
    ∀ v,H.burn v≤m+(m-1)/2+2 := by
  obtain ⟨q,hq⟩ := H.exists_max_cover z
  exact H.sharp_at_max q ha hq hcap

#print axioms source_burn
#print axioms center_le_cover
#print axioms cell_burn_bound
#print axioms live_covered
#print axioms idle_full
#print axioms earlier_full
#print axioms idle_predecessor
#print axioms predecessor_center
#print axioms idle_outside
#print axioms second_charge
#print axioms idle_pair
#print axioms exists_max_cover
#print axioms universal_at_max
#print axioms sharp_at_max
#print axioms universal_star_upper
#print axioms sharp_star_upper

end History

end LiminalGame47
