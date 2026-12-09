import HalfBound98

namespace InducedPrefixDirector
open HalfBound98

variable {V : Type} [DecidableEq V]

def inside (H S : List V) : List V := S.filter (fun v => decide (v ∈ H))
def outside (H S : List V) : List V := S.filter (fun v => decide (v ∉ H))

theorem mem_inside (H S : List V) (v : V) : v ∈ inside H S ↔ v ∈ S /\ v ∈ H := by
  simp [inside]

theorem mem_outside (H S : List V) (v : V) : v ∈ outside H S ↔ v ∈ S /\ v ∉ H := by
  simp [outside]

theorem split_length (H S : List V) : (inside H S).length + (outside H S).length = S.length := by
  induction S with
  | nil => simp [inside,outside]
  | cons a S ih =>
    by_cases h : a ∈ H <;> simp [inside,outside,h] at ih ⊢ <;> omega

def LDOn (arc : V -> V -> Bool) (H S : List V) : Prop :=
  (forall v, v ∈ S -> v ∈ H) /\
  (forall v, v ∈ H -> v ∉ S -> exists w, w ∈ S /\ arc w v = true) /\
  (forall u v, u ∈ H -> v ∈ H -> u ∉ S -> v ∉ S -> u ≠ v ->
    exists w, w ∈ S /\ arc w u ≠ arc w v)

def NoIncoming (arc : V -> V -> Bool) (H : List V) : Prop :=
  forall w v, w ∉ H -> v ∈ H -> arc w v = false

theorem restriction_ld (arc arcH : V -> V -> Bool) (H S : List V)
    (hLD : LD arc S) (hin : NoIncoming arc H)
    (hres : forall w v, w ∈ H -> v ∈ H -> arc w v = arcH w v) : LDOn arcH H (inside H S) := by
  refine ⟨fun v hv => ((mem_inside H S v).mp hv).2, ?_, ?_⟩
  · intro v hv hnot
    have hvS : v ∉ S := fun h => hnot ((mem_inside H S v).mpr ⟨h,hv⟩)
    obtain ⟨w,hw,ha⟩ := hLD.1 v hvS
    have hwH : w ∈ H := by
      apply Classical.byContradiction
      intro hn
      rw [hin w v hn hv] at ha
      contradiction
    exact ⟨w,(mem_inside H S w).mpr ⟨hw,hwH⟩,(hres w v hwH hv).symm.trans ha⟩
  · intro u v hu hv hnu hnv hne
    have huS : u ∉ S := fun h => hnu ((mem_inside H S u).mpr ⟨h,hu⟩)
    have hvS : v ∉ S := fun h => hnv ((mem_inside H S v).mpr ⟨h,hv⟩)
    obtain ⟨w,hw,ha⟩ := hLD.2 u v huS hvS hne
    have hwH : w ∈ H := by
      apply Classical.byContradiction
      intro hn
      exact ha ((hin w u hn hu).trans (hin w v hn hv).symm)
    exact ⟨w,(mem_inside H S w).mpr ⟨hw,hwH⟩,fun he => ha ((hres w u hwH hu).trans (he.trans (hres w v hwH hv).symm))⟩

def remaining {n : Nat} (H : List (Fin n)) : List (Fin n) := outside H (List.finRange n)

theorem mem_remaining {n : Nat} (H : List (Fin n)) (v : Fin n) :
    v ∈ remaining H ↔ v ∉ H := by simp [remaining,outside]

theorem remaining_nodup {n : Nat} (H : List (Fin n)) : (remaining H).Nodup := by
  unfold remaining outside
  exact List.Nodup.sublist List.filter_sublist (List.nodup_finRange n)

def prefixRank {n : Nat} (H : List (Fin n)) (ps : List (Fin n × Fin n)) (v : Fin n) : Nat :=
  if v ∈ H then 0 else pairRank ps v + 1

theorem prefix_rank_cert {n : Nat} (adj : Fin n -> Fin n -> Bool)
    (H : List (Fin n)) (ps : List (Fin n × Fin n)) (U : List (Fin n))
    (hplan : PairPlan adj H (remaining H) ps U) : RankCert adj ps (prefixRank H ps) := by
  intro p hp
  obtain ⟨hu,hv⟩ := plan_pair_mem hplan hp
  have hu' := (mem_remaining H p.1).mp hu
  have hv' := (mem_remaining H p.2).mp hv
  obtain ⟨hne,hr,ht⟩ := plan_ranks hplan (remaining_nodup H) p hp
  refine ⟨hne, by simp [prefixRank,hu',hv',hr], ?_⟩
  intro w hw1 hw2
  by_cases hw : w ∈ H
  · refine ⟨by simp [prefixRank,hw,hu'], fun _ => ?_⟩
    exact plan_prior_uniform hplan p hp w hw
  · obtain ⟨hner,htr⟩ := ht w ((mem_remaining H w).mpr hw) hw1 hw2
    refine ⟨by simpa [prefixRank,hw,hu'] using hner, ?_⟩
    intro hlt
    apply htr
    simpa [prefixRank,hw,hu'] using hlt

def OrientationOn {n : Nat} (adj arcH : Fin n -> Fin n -> Bool) (H : List (Fin n)) : Prop :=
  forall u v, u ∈ H -> v ∈ H ->
    (arcH u v || arcH v u) = adj u v /\ (arcH u v && arcH v u) = false

def stitch {n : Nat} (adj arcH : Fin n -> Fin n -> Bool) (H : List (Fin n))
    (rank : Fin n -> Nat) (u v : Fin n) : Bool :=
  if u ∈ H ∧ v ∈ H then arcH u v else orient adj rank u v

theorem stitch_orientation {n : Nat} (adj arcH : Fin n -> Fin n -> Bool)
    (H : List (Fin n)) (rank : Fin n -> Nat)
    (hs : forall u v, adj u v = adj v u) (hi : forall u, adj u u = false)
    (ho : OrientationOn adj arcH H) : IsOrientation adj (stitch adj arcH H rank) := by
  intro u v
  by_cases hu : u ∈ H <;> by_cases hv : v ∈ H
  · simpa [stitch,hu,hv] using ho u v hu hv
  · simpa [stitch,hu,hv] using rank_orientation adj rank hs hi u v
  · simpa [stitch,hu,hv] using rank_orientation adj rank hs hi u v
  · simpa [stitch,hu,hv] using rank_orientation adj rank hs hi u v

theorem stitch_restriction {n : Nat} (adj arcH : Fin n -> Fin n -> Bool)
    (H : List (Fin n)) (rank : Fin n -> Nat) (u v : Fin n) (hu : u ∈ H) (hv : v ∈ H) :
    stitch adj arcH H rank u v = arcH u v := by simp [stitch,hu,hv]

theorem prefix_no_incoming {n : Nat} (adj arcH : Fin n -> Fin n -> Bool)
    (H : List (Fin n)) (ps : List (Fin n × Fin n)) :
    NoIncoming (stitch adj arcH H (prefixRank H ps)) H := by
  intro w v hw hv
  have hn : ¬ before (prefixRank H ps) w v := by simp [before,prefixRank,hw,hv]
  simp [stitch,hw,orient,hn]

theorem repaired_no_incoming {n : Nat} (adj arcH : Fin n -> Fin n -> Bool)
    (H : List (Fin n)) (ps : List (Fin n × Fin n)) (z : Fin n) (hz : z ∉ H)
    (hz0 : forall v, v ∈ H -> adj z v = false) :
    NoIncoming (stitch adj arcH H (firstRank (prefixRank H ps) z)) H := by
  intro w v hw hv
  have hvz : v ≠ z := fun e => hz (e ▸ hv)
  by_cases hwz : w = z
  · subst w
    simp [stitch,hz,orient,hz0 v hv]
  · have hn : ¬ before (firstRank (prefixRank H ps) z) w v := by
      simp [before,firstRank,prefixRank,hw,hv,hwz,hvz]
    simp [stitch,hw,orient,hn]

theorem stitch_forces_pairs {n : Nat} (adj arcH : Fin n -> Fin n -> Bool)
    (H : List (Fin n)) (ps : List (Fin n × Fin n)) (rank : Fin n -> Nat) (S : List (Fin n))
    (hc : RankCert adj ps rank) (hd : forall v, v ∈ endpoints ps -> v ∉ H)
    (hLD : LD (stitch adj arcH H rank) S) :
    forall p, p ∈ ps -> p.1 ∈ outside H S ∨ p.2 ∈ outside H S := by
  intro p hp
  obtain ⟨hu,hv⟩ := endpoints_mem hp
  have hu' := hd p.1 hu
  have hv' := hd p.2 hv
  obtain ⟨hne,hr,ht⟩ := hc p hp
  have hh : p.1 ∈ S ∨ p.2 ∈ S := by
    apply equal_external_incoming_forces_hit (stitch adj arcH H rank) S p.1 p.2 hLD hne
    intro w hw1 hw2
    obtain ⟨hner,htr⟩ := ht w hw1 hw2
    simpa [stitch,hu',hv'] using orient_twins adj rank p.1 p.2 w hr hner htr
  rcases hh with h | h
  · exact Or.inl ((mem_outside H S p.1).mpr ⟨h,hu'⟩)
  · exact Or.inr ((mem_outside H S p.2).mpr ⟨h,hv'⟩)

def BlockRanks {n : Nat} (H : List (Fin n)) (rank : Fin n -> Nat) : Prop :=
  (forall u v, u ∈ H -> v ∈ H -> rank u = rank v) /\
  (forall u v, u ∈ H -> v ∉ H -> rank u ≠ rank v)

theorem prefix_block_ranks {n : Nat} (H : List (Fin n)) (ps : List (Fin n × Fin n)) :
    BlockRanks H (prefixRank H ps) := by
  constructor
  · intro u v hu hv
    simp [prefixRank,hu,hv]
  · intro u v hu hv
    simp [prefixRank,hu,hv]

theorem repaired_block_ranks {n : Nat} (H : List (Fin n)) (ps : List (Fin n × Fin n))
    (z : Fin n) (hz : z ∉ H) : BlockRanks H (firstRank (prefixRank H ps) z) := by
  constructor
  · intro u v hu hv
    have huz : u ≠ z := fun e => hz (e ▸ hu)
    have hvz : v ≠ z := fun e => hz (e ▸ hv)
    simp [firstRank,prefixRank,hu,hv,huz,hvz]
  · intro u v hu hv
    have huz : u ≠ z := fun e => hz (e ▸ hu)
    by_cases hvz : v = z <;> simp [firstRank,prefixRank,hu,hv,huz,hvz]

-- A strict lexicographic certificate for acyclicity when the seed is acyclic.
def tieKey {n : Nat} (H : List (Fin n)) (f : Fin n -> Nat) (v : Fin n) : Nat :=
  if v ∈ H then f v else v.val

def LexBefore {n : Nat} (rank key : Fin n -> Nat) (u v : Fin n) : Prop :=
  rank u < rank v ∨ (rank u = rank v /\ key u < key v)

theorem lex_irrefl {n : Nat} (rank key : Fin n -> Nat) (u : Fin n) :
    ¬ LexBefore rank key u u := by simp [LexBefore]

theorem lex_trans {n : Nat} (rank key : Fin n -> Nat) (u v w : Fin n)
    (huv : LexBefore rank key u v) (hvw : LexBefore rank key v w) :
    LexBefore rank key u w := by
  unfold LexBefore at *
  omega

theorem stitch_strict {n : Nat} (adj arcH : Fin n -> Fin n -> Bool)
    (H : List (Fin n)) (rank f : Fin n -> Nat) (hb : BlockRanks H rank)
    (hf : forall u v, u ∈ H -> v ∈ H -> arcH u v = true -> f u < f v) :
    forall u v, stitch adj arcH H rank u v = true -> LexBefore rank (tieKey H f) u v := by
  intro u v ha
  by_cases hu : u ∈ H <;> by_cases hv : v ∈ H
  · have hh : arcH u v = true := by simpa [stitch,hu,hv] using ha
    exact Or.inr ⟨hb.1 u v hu hv,by simpa [tieKey,hu,hv] using hf u v hu hv hh⟩
  · have hh : orient adj rank u v = true := by simpa [stitch,hu,hv] using ha
    rcases arcs_increase adj rank u v hh with hl | he
    · exact Or.inl hl
    · exact False.elim (hb.2 u v hu hv he.1)
  · have hh : orient adj rank u v = true := by simpa [stitch,hu,hv] using ha
    rcases arcs_increase adj rank u v hh with hl | he
    · exact Or.inl hl
    · exact False.elim (hb.2 v u hv hu he.1.symm)
  · have hh : orient adj rank u v = true := by simpa [stitch,hu,hv] using ha
    rcases arcs_increase adj rank u v hh with hl | he
    · exact Or.inl hl
    · exact Or.inr ⟨he.1,by simpa [tieKey,hu,hv] using he.2⟩

-- If the orientation of the induced prefix H forces at least m selections,
-- an orientation of G extending it has 2|S| >= |C| + 2m - |H|.
-- The result has no assumption that H dominates G.
theorem induced_prefix_bound {n : Nat} (adj arcH : Fin n -> Fin n -> Bool)
    (hs : forall u v, adj u v = adj v u) (hi : forall u, adj u u = false)
    (H : List (Fin n)) (hH : H.Nodup) (ho : OrientationOn adj arcH H)
    (m : Nat) (hm : forall T, LDOn arcH H T -> m ≤ T.length) :
    exists rank : Fin n -> Nat, exists C : List (Fin n),
      C.Nodup /\ LD adj C /\ IsOrientation adj (stitch adj arcH H rank) /\
      NoIncoming (stitch adj arcH H rank) H /\
      BlockRanks H rank /\
      (forall u v, u ∈ H -> v ∈ H -> stitch adj arcH H rank u v = arcH u v) /\
      forall S : List (Fin n), LD (stitch adj arcH H rank) S ->
        C.length + 2*m ≤ 2*S.length + H.length := by
  classical
  obtain ⟨ps,U,hplan⟩ := pairPlan_exists adj H (remaining H)
  let C := H ++ endpoints ps
  let r := prefixRank H ps
  have hp := plan_perm hplan
  have hnd := hp.nodup (remaining_nodup H)
  have hPnd := (List.nodup_append.mp hnd).1
  have hd : forall v, v ∈ endpoints ps -> v ∉ H := by
    intro v hv
    exact (mem_remaining H v).mp (hp.mem_iff.mpr (List.mem_append_left U hv))
  have hCnd : C.Nodup := by
    apply List.nodup_append.mpr
    refine ⟨hH,hPnd,?_⟩
    intro a ha b hb he
    exact hd b hb (he ▸ ha)
  have hU : forall v, v ∉ C -> v ∈ U := by
    intro v hv
    have hvH : v ∉ H := fun hh => hv (List.mem_append_left _ hh)
    have hvP : v ∉ endpoints ps := fun hh => hv (List.mem_append_right _ hh)
    exact (List.mem_append.mp (hp.mem_iff.mp ((mem_remaining H v).mpr hvH))).resolve_left hvP
  have hlocU := plan_located hplan
  have hloc : forall u v, u ∉ C -> v ∉ C -> u ≠ v ->
      exists w, w ∈ C /\ adj w u ≠ adj w v := by
    intro u v hu hv hne
    exact hlocU u v (hU u hu) (hU v hv) hne
  have hc := prefix_rank_cert adj H ps U hplan
  by_cases hdom : forall v, v ∉ C -> exists w, w ∈ C /\ adj w v = true
  · have hin := prefix_no_incoming adj arcH H ps
    have hres := stitch_restriction adj arcH H r
    refine ⟨r,C,hCnd,⟨hdom,hloc⟩,stitch_orientation adj arcH H r hs hi ho,hin,prefix_block_ranks H ps,hres,?_⟩
    intro S hS
    have hI := hm (inside H S) (restriction_ld _ _ H S hS hin hres)
    have hP := hit_count ps (outside H S) hPnd (stitch_forces_pairs adj arcH H ps r S hc hd hS)
    have hsplit := split_length H S
    change (H ++ endpoints ps).length + 2*m ≤ 2*S.length + H.length
    rw [List.length_append,endpoints_length]
    omega
  · have hzex : exists z, z ∉ C /\ forall w, w ∈ C -> adj w z = false := by
      apply Classical.byContradiction
      intro hnone
      apply hdom
      intro v hv
      apply Classical.byContradiction
      intro hfail
      apply hnone
      refine ⟨v,hv,?_⟩
      intro w hw
      cases ha : adj w v
      · rfl
      · exact False.elim (hfail ⟨w,hw,ha⟩)
    obtain ⟨z,hz,hz0⟩ := hzex
    let rank := firstRank r z
    let C' := C ++ [z]
    have hzH : z ∉ H := fun h => hz (List.mem_append_left _ h)
    have hzP : z ∉ endpoints ps := fun h => hz (List.mem_append_right _ h)
    have hC'nd : C'.Nodup := by
      apply List.nodup_append.mpr
      refine ⟨hCnd, by simp, ?_⟩
      intro a ha b hb he
      have hbz : b = z := by simpa using hb
      exact hz ((he.trans hbz) ▸ ha)
    have hLD' : LD adj C' := by
      constructor
      · intro v hv
        have hvC : v ∉ C := fun h => hv (List.mem_append_left [z] h)
        have hzv : z ≠ v := by
          intro he
          apply hv
          simp [C',←he]
        obtain ⟨w,hw,hdiff⟩ := hloc z v hz hvC hzv
        have hwv : adj w v = true := by
          cases ha : adj w v
          · exact False.elim (hdiff ((hz0 w hw).trans ha.symm))
          · rfl
        exact ⟨w,List.mem_append_left [z] hw,hwv⟩
      · intro u v hu hv huv
        have huC : u ∉ C := fun h => hu (List.mem_append_left [z] h)
        have hvC : v ∉ C := fun h => hv (List.mem_append_left [z] h)
        obtain ⟨w,hw,hdiff⟩ := hloc u v huC hvC huv
        exact ⟨w,List.mem_append_left [z] hw,hdiff⟩
    have hcert : RankCert adj ps rank := firstRank_preserves_cert adj ps r z hc hzP
      (fun w hw => (hs z w).trans (hz0 w (List.mem_append_right _ hw)))
    have hin := repaired_no_incoming adj arcH H ps z hzH
      (fun w hw => (hs z w).trans (hz0 w (List.mem_append_left _ hw)))
    have hres := stitch_restriction adj arcH H rank
    refine ⟨rank,C',hC'nd,hLD',stitch_orientation adj arcH H rank hs hi ho,hin,repaired_block_ranks H ps z hzH,hres,?_⟩
    intro S hS
    have hzS : z ∈ S := by
      apply Classical.byContradiction
      intro hznot
      obtain ⟨w,_,ha⟩ := hS.1 z hznot
      have hf : stitch adj arcH H rank w z = false := by
        simpa [stitch,hzH] using firstRank_source adj r z w
      rw [hf] at ha
      contradiction
    have hzOut := (mem_outside H S z).mpr ⟨hzS,hzH⟩
    have hI := hm (inside H S) (restriction_ld _ _ H S hS hin hres)
    have hP := hit_count_extra ps (outside H S) z hPnd hzOut hzP
      (stitch_forces_pairs adj arcH H ps rank S hcert hd hS)
    have hsplit := split_length H S
    change ((H ++ endpoints ps) ++ [z]).length + 2*m ≤ 2*S.length + H.length
    rw [List.length_append,List.length_append,endpoints_length]
    simp only [List.length_cons,List.length_nil]
    omega

theorem acyclic_induced_prefix_bound {n : Nat} (adj arcH : Fin n -> Fin n -> Bool)
    (hs : forall u v, adj u v = adj v u) (hi : forall u, adj u u = false)
    (H : List (Fin n)) (hH : H.Nodup) (ho : OrientationOn adj arcH H)
    (m : Nat) (hm : forall T, LDOn arcH H T -> m ≤ T.length)
    (f : Fin n -> Nat)
    (hf : forall u v, u ∈ H -> v ∈ H -> arcH u v = true -> f u < f v) :
    exists rank : Fin n -> Nat, exists C : List (Fin n),
      C.Nodup /\ LD adj C /\ IsOrientation adj (stitch adj arcH H rank) /\
      NoIncoming (stitch adj arcH H rank) H /\
      (forall u v, stitch adj arcH H rank u v = true -> LexBefore rank (tieKey H f) u v) /\
      (forall u v, u ∈ H -> v ∈ H -> stitch adj arcH H rank u v = arcH u v) /\
      forall S : List (Fin n), LD (stitch adj arcH H rank) S ->
        C.length + 2*m ≤ 2*S.length + H.length := by
  obtain ⟨rank,C,hC,hLD,hO,hIn,hB,hRes,hBound⟩ := induced_prefix_bound adj arcH hs hi H hH ho m hm
  exact ⟨rank,C,hC,hLD,hO,hIn,stitch_strict adj arcH H rank f hB hf,hRes,hBound⟩

end InducedPrefixDirector

#print axioms InducedPrefixDirector.split_length
#print axioms InducedPrefixDirector.restriction_ld
#print axioms InducedPrefixDirector.prefix_rank_cert
#print axioms InducedPrefixDirector.stitch_orientation
#print axioms InducedPrefixDirector.repaired_no_incoming
#print axioms InducedPrefixDirector.stitch_forces_pairs
#print axioms InducedPrefixDirector.induced_prefix_bound
#print axioms InducedPrefixDirector.lex_irrefl
#print axioms InducedPrefixDirector.lex_trans
#print axioms InducedPrefixDirector.stitch_strict
#print axioms InducedPrefixDirector.acyclic_induced_prefix_bound
