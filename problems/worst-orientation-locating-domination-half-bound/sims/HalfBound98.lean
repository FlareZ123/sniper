import Std

namespace HalfBound98

set_option linter.unusedSectionVars false

variable {V : Type} [DecidableEq V]

def endpoints : List (V × V) -> List V
  | [] => []
  | (u,v)::ps => u :: v :: endpoints ps

def sameTrace (adj : V -> V -> Bool) (C : List V) (u v : V) : Prop :=
  forall w, w ∈ C -> adj w u = adj w v

def locatedOn (adj : V -> V -> Bool) (C R : List V) : Prop :=
  forall u v, u ∈ R -> v ∈ R -> u ≠ v -> exists w, w ∈ C /\ adj w u ≠ adj w v

inductive PairPlan (adj : V -> V -> Bool) : List V -> List V -> List (V × V) -> List V -> Prop where
  | stop {C R} : locatedOn adj C R -> PairPlan adj C R [] R
  | add {C R u v R' ps U} : R.Perm (u::v::R') -> sameTrace adj C u v ->
      PairPlan adj (C ++ [u,v]) R' ps U -> PairPlan adj C R ((u,v)::ps) U

theorem pairPlan_exists (adj : V -> V -> Bool) (C R : List V) :
    exists ps U, PairPlan adj C R ps U := by
  classical
  -- A measure bound makes the well-founded construction explicit.
  suffices h : forall k : Nat, forall C R : List V, R.length ≤ k ->
      exists ps U, PairPlan adj C R ps U from h R.length C R (Nat.le_refl _)
  intro k
  induction k with
  | zero =>
    intro C R hlen
    have he : R = [] := List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero hlen)
    subst R
    exact ⟨[], [], PairPlan.stop (by simp [locatedOn])⟩
  | succ k ih =>
    intro C R hlen
    by_cases h : locatedOn adj C R
    · exact ⟨[], R, PairPlan.stop h⟩
    · have hpair : exists u v, u ∈ R /\ v ∈ R /\ u ≠ v /\ sameTrace adj C u v := by
        apply Classical.byContradiction
        intro hnone
        apply h
        intro u v hu hv huv
        apply Classical.byContradiction
        intro hsep
        exact hnone ⟨u,v,hu,hv,huv,by
          intro w hw
          apply Classical.byContradiction
          intro hne
          exact hsep ⟨w,hw,hne⟩⟩
      obtain ⟨u,v,hu,hv,huv,ht⟩ := hpair
      have hv' : v ∈ R.erase u := (List.mem_erase_of_ne (Ne.symm huv)).mpr hv
      let R' := (R.erase u).erase v
      have hp : R.Perm (u::v::R') :=
        (List.perm_cons_erase hu).trans (List.Perm.cons u (List.perm_cons_erase hv'))
      have hlen' : R'.length ≤ k := by
        have he := hp.length_eq
        simp only [List.length_cons] at he
        omega
      obtain ⟨ps,U,hplan⟩ := ih (C ++ [u,v]) R' hlen'
      exact ⟨(u,v)::ps,U,PairPlan.add hp ht hplan⟩

theorem plan_perm {adj : V -> V -> Bool} {C R : List V} {ps : List (V × V)} {U : List V}
    (h : PairPlan adj C R ps U) : R.Perm (endpoints ps ++ U) := by
  induction h with
  | stop h => simp [endpoints]
  | @add C R u v R' ps U hp ht hn ih =>
    exact hp.trans (List.Perm.cons u (List.Perm.cons v ih))

theorem endpoints_length (ps : List (V × V)) : (endpoints ps).length = 2*ps.length := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    rcases p with ⟨u,v⟩
    simp [endpoints, ih]
    omega

theorem endpoints_mem {ps : List (V × V)} {p : V × V} (hp : p ∈ ps) :
    p.1 ∈ endpoints ps /\ p.2 ∈ endpoints ps := by
  induction ps with
  | nil => simp at hp
  | cons q qs ih =>
    rcases q with ⟨a,b⟩
    rcases List.mem_cons.mp hp with he | hm
    · subst p
      simp [endpoints]
    · obtain ⟨h1,h2⟩ := ih hm
      exact ⟨by simp [endpoints,h1], by simp [endpoints,h2]⟩

theorem plan_pair_mem {adj : V -> V -> Bool} {C R : List V} {ps : List (V × V)} {U : List V}
    (h : PairPlan adj C R ps U) {p : V × V} (hp : p ∈ ps) : p.1 ∈ R /\ p.2 ∈ R := by
  obtain ⟨h1,h2⟩ := endpoints_mem hp
  exact ⟨(plan_perm h).mem_iff.mpr (List.mem_append_left U h1),
    (plan_perm h).mem_iff.mpr (List.mem_append_left U h2)⟩

theorem plan_prior_uniform {adj : V -> V -> Bool} {C R : List V} {ps : List (V × V)} {U : List V}
    (h : PairPlan adj C R ps U) : forall p, p ∈ ps -> forall w, w ∈ C -> adj w p.1 = adj w p.2 := by
  induction h with
  | stop h => simp
  | @add C R u v R' ps U hp ht hn ih =>
    intro p hmem w hw
    rcases List.mem_cons.mp hmem with he | hm
    · subst p
      exact ht w hw
    · exact ih p hm w (List.mem_append_left [u,v] hw)

theorem plan_located {adj : V -> V -> Bool} {C R : List V} {ps : List (V × V)} {U : List V}
    (h : PairPlan adj C R ps U) : locatedOn adj (C ++ endpoints ps) U := by
  induction h with
  | stop h => simpa [endpoints] using h
  | @add C R u v R' ps U hp ht hn ih =>
    simpa [endpoints, List.append_assoc] using ih


def pairRank : List (V × V) -> V -> Nat
  | [], _ => 0
  | (u,v)::ps, w => if w = u ∨ w = v then 0 else pairRank ps w + 1

theorem plan_ranks {adj : V -> V -> Bool} {C R : List V} {ps : List (V × V)} {U : List V}
    (h : PairPlan adj C R ps U) (hnd : R.Nodup) :
    forall p, p ∈ ps -> p.1 ≠ p.2 /\ pairRank ps p.1 = pairRank ps p.2 /\
      forall w, w ∈ R -> w ≠ p.1 -> w ≠ p.2 ->
        pairRank ps w ≠ pairRank ps p.1 /\
        (pairRank ps w < pairRank ps p.1 -> adj w p.1 = adj w p.2) := by
  induction h with
  | stop h => simp
  | @add C R u v R' ps U hp ht hn ih =>
    have hnd' : (u::v::R').Nodup := hp.nodup hnd
    obtain ⟨hu, hndv⟩ := List.nodup_cons.mp hnd'
    obtain ⟨hv, hndR⟩ := List.nodup_cons.mp hndv
    have huv : u ≠ v := fun he => hu (List.mem_cons.mpr (Or.inl he))
    have huR : ¬ u ∈ R' := fun hm => hu (List.mem_cons.mpr (Or.inr hm))
    intro p hmem
    rcases List.mem_cons.mp hmem with he | hm
    · subst p
      refine ⟨huv, by simp [pairRank], ?_⟩
      intro w hw hwu hwv
      simp [pairRank,hwu,hwv]
    · obtain ⟨hp1,hp2⟩ := plan_pair_mem hn hm
      have hp1u : p.1 ≠ u := fun h => huR (h ▸ hp1)
      have hp1v : p.1 ≠ v := fun h => hv (h ▸ hp1)
      have hp2u : p.2 ≠ u := fun h => huR (h ▸ hp2)
      have hp2v : p.2 ≠ v := fun h => hv (h ▸ hp2)
      obtain ⟨h12, hr, hrest⟩ := ih hndR p hm
      refine ⟨h12, by simp [pairRank,hp1u,hp1v,hp2u,hp2v,hr], ?_⟩
      intro w hw hw1 hw2
      have hw' := hp.mem_iff.mp hw
      rcases List.mem_cons.mp hw' with hew | hw'
      · subst w
        refine ⟨by simp [pairRank,hp1u,hp1v], fun _ => ?_⟩
        exact plan_prior_uniform hn p hm u (by simp)
      · rcases List.mem_cons.mp hw' with hew | hwR
        · subst w
          refine ⟨by simp [pairRank,hp1u,hp1v], fun _ => ?_⟩
          exact plan_prior_uniform hn p hm v (by simp)
        · have hwu : w ≠ u := fun h => huR (h ▸ hwR)
          have hwv : w ≠ v := fun h => hv (h ▸ hwR)
          obtain ⟨hne,hlt⟩ := hrest w hwR hw1 hw2
          constructor
          · simpa [pairRank,hwu,hwv,hp1u,hp1v] using hne
          · intro h
            apply hlt
            simpa [pairRank,hwu,hwv,hp1u,hp1v] using h


def LD (arc : V -> V -> Bool) (S : List V) : Prop :=
  (forall v, v ∉ S -> exists w, w ∈ S /\ arc w v = true) /\
  (forall u v, u ∉ S -> v ∉ S -> u ≠ v ->
    exists w, w ∈ S /\ arc w u ≠ arc w v)

theorem hit_count (ps : List (V × V)) (S : List V)
    (hnd : (endpoints ps).Nodup)
    (hHit : forall p, p ∈ ps -> p.1 ∈ S ∨ p.2 ∈ S) : ps.length ≤ S.length := by
  induction ps generalizing S with
  | nil => simp
  | cons p ps ih =>
    rcases p with ⟨u,v⟩
    change (u::v::endpoints ps).Nodup at hnd
    obtain ⟨hu,hnd'⟩ := List.nodup_cons.mp hnd
    obtain ⟨hv,hnd''⟩ := List.nodup_cons.mp hnd'
    have hex : exists w, w ∈ S /\ w ∉ endpoints ps := by
      rcases hHit (u,v) (by simp) with huS | hvS
      · exact ⟨u,huS,fun hm => hu (List.mem_cons.mpr (Or.inr hm))⟩
      · exact ⟨v,hvS,hv⟩
    obtain ⟨w,hwS,hwps⟩ := hex
    have hHit' : forall p, p ∈ ps -> p.1 ∈ S.erase w ∨ p.2 ∈ S.erase w := by
      intro p hp
      obtain ⟨hm1,hm2⟩ := endpoints_mem hp
      have hne1 : p.1 ≠ w := fun h => hwps (h ▸ hm1)
      have hne2 : p.2 ≠ w := fun h => hwps (h ▸ hm2)
      rcases hHit p (List.mem_cons.mpr (Or.inr hp)) with h1 | h2
      · exact Or.inl ((List.mem_erase_of_ne hne1).mpr h1)
      · exact Or.inr ((List.mem_erase_of_ne hne2).mpr h2)
    have hc := ih (S.erase w) hnd'' hHit'
    rw [List.length_erase_of_mem hwS] at hc
    have hpos := List.length_pos_of_mem hwS
    simp only [List.length_cons]
    omega

theorem hit_count_extra (ps : List (V × V)) (S : List V) (w : V)
    (hnd : (endpoints ps).Nodup) (hwS : w ∈ S) (hwps : w ∉ endpoints ps)
    (hHit : forall p, p ∈ ps -> p.1 ∈ S ∨ p.2 ∈ S) : ps.length+1 ≤ S.length := by
  have hHit' : forall p, p ∈ ps -> p.1 ∈ S.erase w ∨ p.2 ∈ S.erase w := by
    intro p hp
    obtain ⟨hm1,hm2⟩ := endpoints_mem hp
    have hne1 : p.1 ≠ w := fun h => hwps (h ▸ hm1)
    have hne2 : p.2 ≠ w := fun h => hwps (h ▸ hm2)
    rcases hHit p hp with h1 | h2
    · exact Or.inl ((List.mem_erase_of_ne hne1).mpr h1)
    · exact Or.inr ((List.mem_erase_of_ne hne2).mpr h2)
  have hc := hit_count ps (S.erase w) hnd hHit'
  rw [List.length_erase_of_mem hwS] at hc
  have hpos := List.length_pos_of_mem hwS
  omega

theorem equal_external_incoming_forces_hit (arc : V -> V -> Bool) (S : List V) (u v : V)
    (hLD : LD arc S) (hne : u ≠ v)
    (ht : forall w, w ≠ u -> w ≠ v -> arc w u = arc w v) : u ∈ S ∨ v ∈ S := by
  classical
  by_cases hu : u ∈ S
  · exact Or.inl hu
  by_cases hv : v ∈ S
  · exact Or.inr hv
  obtain ⟨w,hw,hdiff⟩ := hLD.2 u v hu hv hne
  have hwu : w ≠ u := fun h => hu (h ▸ hw)
  have hwv : w ≠ v := fun h => hv (h ▸ hw)
  exact False.elim (hdiff (ht w hwu hwv))

-- All remaining lemmas use the explicit finite universe Fin n.

def before {n : Nat} (rank : Fin n -> Nat) (u v : Fin n) : Prop :=
  rank u < rank v ∨ (rank u = rank v /\ u.val < v.val)

instance {n : Nat} (rank : Fin n -> Nat) (u v : Fin n) : Decidable (before rank u v) :=
  inferInstanceAs (Decidable (rank u < rank v ∨ (rank u = rank v /\ u.val < v.val)))

def orient {n : Nat} (adj : Fin n -> Fin n -> Bool) (rank : Fin n -> Nat) (u v : Fin n) : Bool :=
  adj u v && decide (before rank u v)

def IsOrientation {n : Nat} (adj arc : Fin n -> Fin n -> Bool) : Prop :=
  forall u v, (arc u v || arc v u) = adj u v /\ (arc u v && arc v u) = false

theorem rank_orientation {n : Nat} (adj : Fin n -> Fin n -> Bool) (rank : Fin n -> Nat)
    (hs : forall u v, adj u v = adj v u) (hi : forall u, adj u u = false) :
    IsOrientation adj (orient adj rank) := by
  intro u v
  by_cases huv : u = v
  · subst v
    simp [orient,hi]
  · have hval : u.val ≠ v.val := fun h => huv (Fin.ext h)
    by_cases h : before rank u v
    · have h' : ¬ before rank v u := by
        unfold before at *
        omega
      simp [orient,h,h']
    · have h' : before rank v u := by
        unfold before at *
        omega
      simp [orient,h,h',hs v u]

def RankCert {n : Nat} (adj : Fin n -> Fin n -> Bool) (ps : List (Fin n × Fin n))
    (rank : Fin n -> Nat) : Prop :=
  forall p, p ∈ ps -> p.1 ≠ p.2 /\ rank p.1 = rank p.2 /\
    forall w, w ≠ p.1 -> w ≠ p.2 -> rank w ≠ rank p.1 /\
      (rank w < rank p.1 -> adj w p.1 = adj w p.2)

theorem rank_cert_from_plan {n : Nat} (adj : Fin n -> Fin n -> Bool)
    (ps : List (Fin n × Fin n)) (U : List (Fin n))
    (h : PairPlan adj [] (List.finRange n) ps U) : RankCert adj ps (pairRank ps) := by
  intro p hp
  obtain ⟨hne,hr,ht⟩ := plan_ranks h (List.nodup_finRange n) p hp
  exact ⟨hne,hr,fun w h1 h2 => ht w (List.mem_finRange w) h1 h2⟩

theorem orient_twins {n : Nat} (adj : Fin n -> Fin n -> Bool) (rank : Fin n -> Nat)
    (u v w : Fin n) (hr : rank u = rank v) (hne : rank w ≠ rank u)
    (ht : rank w < rank u -> adj w u = adj w v) : orient adj rank w u = orient adj rank w v := by
  by_cases hlt : rank w < rank u
  · have h1 : before rank w u := Or.inl hlt
    have h2 : before rank w v := Or.inl (hr ▸ hlt)
    simp [orient,h1,h2,ht hlt]
  · have h1 : ¬ before rank w u := by
      unfold before
      omega
    have h2 : ¬ before rank w v := by
      unfold before
      omega
    simp [orient,h1,h2]

theorem rank_forces_all_pairs {n : Nat} (adj : Fin n -> Fin n -> Bool)
    (ps : List (Fin n × Fin n)) (rank : Fin n -> Nat) (S : List (Fin n))
    (hc : RankCert adj ps rank) (hLD : LD (orient adj rank) S) :
    forall p, p ∈ ps -> p.1 ∈ S ∨ p.2 ∈ S := by
  intro p hp
  obtain ⟨hne,hr,ht⟩ := hc p hp
  apply equal_external_incoming_forces_hit (orient adj rank) S p.1 p.2 hLD hne
  intro w h1 h2
  obtain ⟨hner,htr⟩ := ht w h1 h2
  exact orient_twins adj rank p.1 p.2 w hr hner htr

def firstRank {n : Nat} (rank : Fin n -> Nat) (z v : Fin n) : Nat :=
  if v = z then 0 else rank v + 1

theorem firstRank_preserves_cert {n : Nat} (adj : Fin n -> Fin n -> Bool)
    (ps : List (Fin n × Fin n)) (rank : Fin n -> Nat) (z : Fin n)
    (hc : RankCert adj ps rank) (hz : z ∉ endpoints ps)
    (hzero : forall w, w ∈ endpoints ps -> adj z w = false) :
    RankCert adj ps (firstRank rank z) := by
  intro p hp
  obtain ⟨hm1,hm2⟩ := endpoints_mem hp
  have h1 : p.1 ≠ z := fun h => hz (h ▸ hm1)
  have h2 : p.2 ≠ z := fun h => hz (h ▸ hm2)
  obtain ⟨hne,hr,ht⟩ := hc p hp
  refine ⟨hne, by simp [firstRank,h1,h2,hr], ?_⟩
  intro w hw1 hw2
  by_cases hwz : w = z
  · subst w
    refine ⟨by simp [firstRank,h1], fun _ => ?_⟩
    rw [hzero _ hm1,hzero _ hm2]
  · obtain ⟨hner,htr⟩ := ht w hw1 hw2
    refine ⟨by simpa [firstRank,h1,hwz] using hner, ?_⟩
    intro hlt
    apply htr
    simpa [firstRank,h1,hwz] using hlt

theorem firstRank_source {n : Nat} (adj : Fin n -> Fin n -> Bool)
    (rank : Fin n -> Nat) (z w : Fin n) : orient adj (firstRank rank z) w z = false := by
  have hn : ¬ before (firstRank rank z) w z := by
    by_cases h : w = z
    · subst w
      simp [before]
    · simp [before,firstRank,h]
  simp [orient,hn]


-- A strict lexicographic order ensures that the witness orientation is acyclic.
theorem before_irreflexive {n : Nat} (rank : Fin n -> Nat) (u : Fin n) :
    ¬ before rank u u := by
  simp [before]

theorem before_transitive {n : Nat} (rank : Fin n -> Nat) (u v w : Fin n)
    (h1 : before rank u v) (h2 : before rank v w) : before rank u w := by
  unfold before at *
  omega

theorem arcs_increase {n : Nat} (adj : Fin n -> Fin n -> Bool) (rank : Fin n -> Nat)
    (u v : Fin n) (h : orient adj rank u v = true) : before rank u v := by
  unfold orient at h
  rw [Bool.and_eq_true] at h
  exact of_decide_eq_true h.2

-- Full finite-graph formulation: an explicit undirected LD list and an
-- acyclic orientation in which every directed LD list has at least half
-- its length. In particular Gamma_LD(G) >= gamma_LD(G)/2.
theorem full_half_bound {n : Nat} (adj : Fin n -> Fin n -> Bool)
    (hs : forall u v, adj u v = adj v u) (hi : forall u, adj u u = false) :
    exists rank : Fin n -> Nat, exists C : List (Fin n),
      C.Nodup /\ LD adj C /\ IsOrientation adj (orient adj rank) /\
      forall S : List (Fin n), LD (orient adj rank) S -> C.length ≤ 2*S.length := by
  classical
  obtain ⟨ps,U,hplan⟩ := pairPlan_exists adj [] (List.finRange n)
  let C := endpoints ps
  have hp := plan_perm hplan
  have hnd := hp.nodup (List.nodup_finRange n)
  have hCnd : C.Nodup := (List.nodup_append.mp hnd).1
  have hU : forall v, v ∉ C -> v ∈ U := by
    intro v hv
    exact (List.mem_append.mp (hp.mem_iff.mp (List.mem_finRange v))).resolve_left hv
  have hlocU : locatedOn adj C U := by
    simpa [C] using plan_located hplan
  have hloc : forall u v, u ∉ C -> v ∉ C -> u ≠ v ->
      exists w, w ∈ C /\ adj w u ≠ adj w v := by
    intro u v hu hv huv
    exact hlocU u v (hU u hu) (hU v hv) huv
  have hc := rank_cert_from_plan adj ps U hplan
  by_cases hdom : forall v, v ∉ C -> exists w, w ∈ C /\ adj w v = true
  · refine ⟨pairRank ps,C,hCnd,⟨hdom,hloc⟩,rank_orientation adj (pairRank ps) hs hi,?_⟩
    intro S hS
    have hcount := hit_count ps S hCnd (rank_forces_all_pairs adj ps (pairRank ps) S hc hS)
    change (endpoints ps).length ≤ 2*S.length
    rw [endpoints_length]
    omega
  · have hzero : exists z, z ∉ C /\ forall w, w ∈ C -> adj w z = false := by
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
    obtain ⟨z,hz,hz0⟩ := hzero
    let rank := firstRank (pairRank ps) z
    let C' := C ++ [z]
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
    have hcert : RankCert adj ps rank := firstRank_preserves_cert adj ps (pairRank ps) z hc hz
      (fun w hw => (hs z w).trans (hz0 w hw))
    refine ⟨rank,C',hC'nd,hLD',rank_orientation adj rank hs hi,?_⟩
    intro S hS
    have hzS : z ∈ S := by
      apply Classical.byContradiction
      intro hznot
      obtain ⟨w,hw,ha⟩ := hS.1 z hznot
      rw [firstRank_source adj (pairRank ps) z w] at ha
      contradiction
    have hcount := hit_count_extra ps S z hCnd hzS hz (rank_forces_all_pairs adj ps rank S hcert hS)
    change (endpoints ps ++ [z]).length ≤ 2*S.length
    rw [List.length_append, endpoints_length]
    simp only [List.length_cons,List.length_nil]
    omega

end HalfBound98

#print axioms HalfBound98.pairPlan_exists
#print axioms HalfBound98.plan_ranks
#print axioms HalfBound98.hit_count
#print axioms HalfBound98.hit_count_extra
#print axioms HalfBound98.rank_orientation
#print axioms HalfBound98.firstRank_preserves_cert
#print axioms HalfBound98.full_half_bound
