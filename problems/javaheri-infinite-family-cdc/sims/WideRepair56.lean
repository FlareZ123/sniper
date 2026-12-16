import FiniteRepair56

/-! Arbitrary natural edge weights, with finite local saturation in place of
    ordinary bridgelessness. FiniteWideCapacity is an explicit hypothesis,
    supplied analytically by the finite circuit-cover theorem. -/
namespace FiniteRepair56.Wide
open FiniteRepair56

def LocalSat (V : Valid) (w : Weight) : Prop :=
  ∀ e, ∃ P : Family, ∃ N : Nat,
    FamilyOK V P ∧ (∀ f, tally P N f ≤ w f) ∧ tally P N e = w e

def WideAdmissible (V : Valid) (I : Incidence) (w : Weight) : Prop :=
  EvenWeight I w ∧ LocalSat V w

def FiniteWideCapacity (V : Valid) (I : Incidence) : Prop :=
  ∀ w, FiniteSupp w -> WideAdmissible V I w ->
    ∃ (Q : Family) (L : Nat), FamilyOK V Q ∧ ∀ e, tally Q L e = w e

theorem covered_local_sat {V : Valid} {w : Weight} (hc : Covered V w) : LocalSat V w := by
  obtain ⟨ P,hP,hs ⟩ := hc
  intro e
  obtain ⟨ N,hN ⟩ := hs e
  exact ⟨ P,N,hP,tally_le_weight hs N,hN N (Nat.le_refl _) ⟩

-- The finite list contains the complete support of one local witness per edge.
theorem finite_local_witnesses {V : Valid} {u : Weight} (hu : LocalSat V u) (D : List Edge) :
    ∃ L : List Edge, ∀ e ∈ D, ∃ P : Family, ∃ N : Nat,
      FamilyOK V P ∧ (∀ f, tally P N f ≤ u f) ∧ tally P N e = u e ∧
      (∀ f ∈ prefixEdges P N, f ∈ L) := by
  induction D with
  | nil => exact ⟨ [],by simp ⟩
  | cons d D ih =>
    obtain ⟨ L,hL ⟩ := ih
    obtain ⟨ P,N,hP,hcap,hsat ⟩ := hu d
    refine ⟨ prefixEdges P N ++ L,?_ ⟩
    intro e he
    rcases List.mem_cons.mp he with rfl | he
    · exact ⟨ P,N,hP,hcap,hsat,fun f hf => List.mem_append.mpr (Or.inl hf) ⟩
    · obtain ⟨ Q,M,hQ,hq,hm,hmem ⟩ := hL e he
      exact ⟨ Q,M,hQ,hq,hm,fun f hf => List.mem_append.mpr (Or.inr (hmem f hf)) ⟩

theorem suffix_balance (P : Family) (N k e : Nat) :
    tally (replace P P N 0) k e + tally P N e = tally P (N+k) e := by
  have h := replace_balance P P N 0 k e
  simpa [tally] using h

theorem wide_finite_repair {V : Valid} {I : Incidence} {w u : Weight}
    (hp : CircuitParity V I) (hf : FiniteWideCapacity V I)
    (hw : WideAdmissible V I w) (hu : WideAdmissible V I u)
    (hd : FiniteDiff w u) (hc : Covered V w) : Covered V u := by
  obtain ⟨ D,hD ⟩ := hd
  obtain ⟨ P,hP,hs ⟩ := hc
  obtain ⟨ N,hN ⟩ := stable_on_list hs D
  obtain ⟨ hb0,hb0u,hb0on,hb0off,hb0supp ⟩ := patch_properties hs hD (fun e he => hN e he N (by omega))
  obtain ⟨ L,hL ⟩ := finite_local_witnesses hu.2 (D ++ prefixEdges P N)
  obtain ⟨ K,hK ⟩ := stable_on_list hs L
  let M := max N K
  have hNM : N ≤ M := by dsimp [M]; omega
  have hKM : K ≤ M := by dsimp [M]; omega
  obtain ⟨ hb1,hb1u,hb1on,hb1off,hb1supp ⟩ := patch_properties hs hD (fun e he => hN e he M hNM)
  have hlocal : LocalSat V (patch P w u M) := by
    intro e
    by_cases hz : patch P w u M e = 0
    · exact ⟨ P,0,hP,by intro f; simp [tally],by simp [tally,hz] ⟩
    by_cases hb0pos : 0 < patch P w u N e
    · obtain ⟨ Q,T,hQ,hcap,hsat,hmem ⟩ := hL e (hb0supp e hb0pos)
      have hfull : ∀ f ∈ L, patch P w u M f = u f := by
        intro f hh
        have hs' := hK f hh M hKM
        unfold patch; rw [hs']; omega
      have heL : e ∈ L := by
        apply hmem
        apply (prefix_pos Q T e).mp
        rw [hsat]; have := hb0u e; omega
      refine ⟨ Q,T,hQ,?_,by rw [hfull e heL,hsat] ⟩
      intro f
      by_cases hq : 0 < tally Q T f
      · rw [hfull f (hmem f ((prefix_pos Q T f).mp hq))]; exact hcap f
      · omega
    · have heD : e ∉ D := by
        intro heD
        have h0 := hb0on e heD
        have h1 := hb1on e heD
        omega
      have hzero : tally P N e = 0 := by have := hb0off e heD; omega
      obtain ⟨ k,hk ⟩ := Nat.exists_eq_add_of_le hNM
      refine ⟨ replace P P N 0,k,?_,?_,?_ ⟩
      · intro i; unfold replace; split <;> exact hP _
      · intro f
        have hbal := suffix_balance P N k f
        rw [← hk] at hbal
        by_cases hfD : f ∈ D
        · have h0 := hN f hfD N (Nat.le_refl _)
          have h1 := hN f hfD M hNM
          omega
        · rw [hb1off f hfD]; omega
      · have hbal := suffix_balance P N k e
        rw [← hk] at hbal
        rw [hb1off e heD]; omega
  have heven : EvenWeight I (patch P w u M) :=
    even_balance I _ w (tally P M) u hb1 hw.1 (tally_even hp hP M) hu.1
  obtain ⟨ Q,T,hQ,hT ⟩ := hf _ ⟨ D++prefixEdges P M,hb1supp ⟩ ⟨ heven,hlocal ⟩
  refine ⟨ replace P Q M T,?_,?_ ⟩
  · intro i; unfold replace; split
    · exact hQ i
    · exact hP _
  · intro e
    obtain ⟨ J,hJ ⟩ := hs e
    refine ⟨ T+J,?_ ⟩
    intro m hm
    obtain ⟨ k,hk ⟩ := Nat.exists_eq_add_of_le (show T ≤ m by omega)
    have hbal := replace_balance P Q M T k e
    have hstable := hJ (M+k) (by omega)
    rw [hT e,hstable] at hbal
    have hb := hb1 e
    rw [hk]; omega

theorem wide_finite_repair_iff {V : Valid} {I : Incidence} {w u : Weight}
    (hp : CircuitParity V I) (hf : FiniteWideCapacity V I)
    (hw : WideAdmissible V I w) (hu : WideAdmissible V I u)
    (hd : FiniteDiff w u) : Covered V w ↔ Covered V u := by
  constructor
  · exact wide_finite_repair hp hf hw hu hd
  · apply wide_finite_repair hp hf hu hw
    obtain ⟨ D,hD ⟩ := hd
    exact ⟨ D,fun e he => hD e (Ne.symm he) ⟩

def WideRemovable (V : Valid) (w : Weight) (C : Circuit) : Prop :=
  V C ∧ (∀ f ∈ C, 0 < w f) ∧ LocalSat V (subtract w C)

def WideLocalRemovable (V : Valid) (w : Weight) : Prop :=
  ∀ e, 0 < w e -> ∃ C, WideRemovable V w C ∧ e ∈ C

theorem wide_sub_admissible {V : Valid} {I : Incidence} {w : Weight} {C : Circuit}
    (hp : CircuitParity V I) (hw : WideAdmissible V I w) (hc : WideRemovable V w C) :
    WideAdmissible V I (subtract w C) := by
  refine ⟨ ?_,hc.2.2 ⟩
  exact even_balance I _ (hit C) w (fun _ => 0)
    (by intro e; rw [subtract_balance w C hc.2.1 e,Nat.add_zero])
    (hp C hc.1) hw.1 (zero_even I)

theorem covered_wide_removable {V : Valid} {w : Weight} (hc : Covered V w) : WideLocalRemovable V w := by
  obtain ⟨ P,hP,hs ⟩ := hc
  intro e he
  obtain ⟨ N,hN ⟩ := hs e
  obtain ⟨ i,hi,hei ⟩ := prefix_witness P N e (by rw [hN N (Nat.le_refl _)]; exact he)
  have hv : V (P i) := by
    rcases hP i with hn | hv
    · rw [hn] at hei; simp at hei
    · exact hv
  refine ⟨ P i,⟨ hv,?_,covered_local_sat (covered_delete_occurrence hP hs i) ⟩,hei ⟩
  intro f hf
  have h := tally_le_weight hs (i+1) f
  have hhit := (hit_pos _ _).mpr hf
  change tally P i f + hit (P i) f ≤ w f at h
  omega

inductive WideReachable (V : Valid) (w : Weight) : Weight -> Prop
  | refl : WideReachable V w w
  | step {u : Weight} {C : Circuit} : WideReachable V w u -> WideRemovable V u C -> WideReachable V w (subtract u C)

def WideAllPerturbations (V : Valid) (I : Incidence) (w : Weight) : Prop :=
  ∀ u, WideAdmissible V I u -> FiniteDiff w u -> WideLocalRemovable V u

def WideAllReachable (V : Valid) (w : Weight) : Prop := ∀ u, WideReachable V w u -> WideLocalRemovable V u

theorem wide_reachable_adm_diff {V : Valid} {I : Incidence} {w u : Weight}
    (hp : CircuitParity V I) (hw : WideAdmissible V I w) (hr : WideReachable V w u) :
    WideAdmissible V I u ∧ FiniteDiff w u := by
  induction hr with
  | refl => exact ⟨ hw,⟨ [],by simp ⟩ ⟩
  | @step u C _ hc ih => exact ⟨ wide_sub_admissible hp ih.1 hc,diff_trans ih.2 (sub_finite_diff u C) ⟩

theorem wide_cover_all_perturbations {V : Valid} {I : Incidence} {w : Weight}
    (hp : CircuitParity V I) (hf : FiniteWideCapacity V I) (hw : WideAdmissible V I w)
    (hc : Covered V w) : WideAllPerturbations V I w := by
  intro u hu hd; exact covered_wide_removable (wide_finite_repair hp hf hw hu hd hc)

theorem wide_perturbations_all_reachable {V : Valid} {I : Incidence} {w : Weight}
    (hp : CircuitParity V I) (hw : WideAdmissible V I w) (ha : WideAllPerturbations V I w) : WideAllReachable V w := by
  intro u hr
  have h := wide_reachable_adm_diff hp hw hr
  exact ha u h.1 h.2

def WideGreedyStep (V : Valid) (u : Weight) (C : Circuit) : Prop :=
  (C = [] ∧ ∀ e, u e = 0) ∨
  (WideRemovable V u C ∧ ∃ e, 0 < u e ∧ e ∈ C ∧ ∀ f, f < e → u f = 0)

def WideGreedyRun (V : Valid) (w : Weight) (P : Family) (r : Nat → Weight) : Prop :=
  r 0 = w ∧ ∀ n, WideGreedyStep V (r n) (P n) ∧ r (n+1) = subtract (r n) (P n)

theorem wide_step_exists {V : Valid} {w u : Weight} (ha : WideAllReachable V w) (hr : WideReachable V w u) :
    ∃ C, WideGreedyStep V u C := by
  classical
  by_cases h : ∃ e, 0 < u e
  · obtain ⟨e,he,hfirst⟩ := least_positive u h
    obtain ⟨C,hC,heC⟩ := ha u hr e he
    exact ⟨C,Or.inr ⟨hC,e,he,heC,hfirst⟩⟩
  · refine ⟨[],Or.inl ⟨rfl,?_⟩⟩
    intro e; by_cases he : u e = 0
    · exact he
    · exact False.elim (h ⟨e,by omega⟩)

theorem wide_step_reachable {V : Valid} {w u : Weight} {C : Circuit} (hr : WideReachable V w u)
    (hs : WideGreedyStep V u C) : WideReachable V w (subtract u C) := by
  rcases hs with ⟨rfl,_⟩ | ⟨hC,_⟩
  · rw [sub_empty]; exact hr
  · exact WideReachable.step hr hC

noncomputable def wide_chosen {V : Valid} {w : Weight} (ha : WideAllReachable V w)
    (s : {u : Weight // WideReachable V w u}) : Circuit := Classical.choose (wide_step_exists ha s.property)

theorem wide_chosen_step {V : Valid} {w : Weight} (ha : WideAllReachable V w)
    (s : {u : Weight // WideReachable V w u}) : WideGreedyStep V s.val (wide_chosen ha s) :=
  Classical.choose_spec (wide_step_exists ha s.property)

noncomputable def wide_advance {V : Valid} {w : Weight} (ha : WideAllReachable V w)
    (s : {u : Weight // WideReachable V w u}) : {u : Weight // WideReachable V w u} :=
  ⟨subtract s.val (wide_chosen ha s),wide_step_reachable s.property (wide_chosen_step ha s)⟩

noncomputable def wide_states {V : Valid} {w : Weight} (ha : WideAllReachable V w) : Nat → {u : Weight // WideReachable V w u}
  | 0 => ⟨w,WideReachable.refl⟩
  | n+1 => wide_advance ha (wide_states ha n)

theorem wide_greedy_exists {V : Valid} {w : Weight} (ha : WideAllReachable V w) :
    ∃ P r, WideGreedyRun V w P r := by
  refine ⟨fun n => wide_chosen ha (wide_states ha n),fun n => (wide_states ha n).val,?_⟩
  exact ⟨rfl,fun n => ⟨wide_chosen_step ha (wide_states ha n),rfl⟩⟩

theorem wide_greedy_balance {V : Valid} {w : Weight} {P : Family} {r : Nat → Weight}
    (h : WideGreedyRun V w P r) (n e : Nat) : r (n+1) e + hit (P n) e = r n e := by
  rw [(h.2 n).2]
  rcases (h.2 n).1 with ⟨hP,_⟩ | ⟨hC,_⟩
  · rw [hP,sub_empty,hit_empty,Nat.add_zero]
  · exact subtract_balance _ _ hC.2.1 e

theorem wide_greedy_first {V : Valid} {w : Weight} {P : Family} {r : Nat → Weight}
    (h : WideGreedyRun V w P r) (n e : Nat) (he : 0 < r n e)
    (hfirst : ∀ f, f < e → r n f = 0) : e ∈ P n := by
  rcases (h.2 n).1 with ⟨_,hz⟩ | ⟨_,j,hj,hjP,hfirst'⟩
  · have := hz e; omega
  · have hej : e=j := by
      by_cases hel : e<j
      · have := hfirst' e hel; omega
      · by_cases hjl : j<e
        · have := hfirst j hjl; omega
        · exact Nat.le_antisymm (Nat.le_of_not_gt hjl) (Nat.le_of_not_gt hel)
    rwa [hej]


-- A variable-budget greedy theorem: no uniform bound on the weights.
def prefixDemand (w : Weight) : Nat -> Nat
  | 0 => 0
  | k+1 => prefixDemand w k + w k

theorem drain_after (P : Family) (r : Nat -> Weight)
    (hb : ∀ n e, r (n+1) e + hit (P n) e = r n e)
    (hf : ∀ n e, 0 < r n e -> (∀ f, f < e -> r n f = 0) -> e ∈ P n)
    (t e : Nat) (hprev : ∀ j, j < e -> r t j = 0) :
    ∀ k, r (t+k) e ≤ r t e - k := by
  intro k
  induction k with
  | zero => simp
  | succ k ih =>
    have ht : t + (k+1) = t+k+1 := by omega
    rw [ht]
    have hbal := hb (t+k) e
    by_cases hz : 0 < r (t+k) e
    · have hzero : ∀ j, j < e -> r (t+k) j = 0 := by
        intro j hj
        have hmono := residual_mono P r hb j (n:=t) (m:=t+k) (by omega)
        have h0 := hprev j hj; omega
      have hm := hf (t+k) e hz hzero
      have hh : hit (P (t+k)) e = 1 := by simp [hit,hm]
      omega
    · omega

theorem wide_greedy_exhaustion (P : Family) (r : Nat -> Weight)
    (hb : ∀ n e, r (n+1) e + hit (P n) e = r n e)
    (hf : ∀ n e, 0 < r n e -> (∀ f, f < e -> r n f = 0) -> e ∈ P n) :
    ∀ k j, j < k -> r (prefixDemand (r 0) k) j = 0 := by
  intro k
  induction k with
  | zero => omega
  | succ k ih =>
    intro j hj
    by_cases hjk : j < k
    · have hmono := residual_mono P r hb j (n:=prefixDemand (r 0) k)
        (m:=prefixDemand (r 0) (k+1)) (by simp [prefixDemand])
      have hz := ih j hjk; omega
    · have hje : j=k := by omega
      subst j
      let t := prefixDemand (r 0) k
      have h := drain_after P r hb hf t k ih (r 0 k)
      have hm := residual_mono P r hb k (n:=0) (m:=t) (by omega)
      change r (t+r 0 k) k = 0
      omega

theorem wide_run_covers {V : Valid} {w : Weight} {P : Family} {r : Nat -> Weight}
    (hg : WideGreedyRun V w P r) : FamilyOK V P ∧ Stable P w := by
  refine ⟨ ?_,?_ ⟩
  · intro n
    rcases (hg.2 n).1 with ⟨ hp,_ ⟩ | ⟨ hc,_ ⟩
    · exact Or.inl hp
    · exact Or.inr hc.1
  · intro e
    have hb := wide_greedy_balance hg
    have hf := wide_greedy_first hg
    have hz := wide_greedy_exhaustion P r hb hf (e+1) e (by omega)
    refine ⟨ prefixDemand (r 0) (e+1),?_ ⟩
    intro m hm
    have hmono := residual_mono P r hb e hm
    have hbal := run_tally_balance P r hb m e
    rw [hg.1] at hbal
    omega

theorem wide_greedy_implies_covered {V : Valid} {w : Weight}
    (hg : ∃ P r, WideGreedyRun V w P r) : Covered V w := by
  obtain ⟨ P,r,hr ⟩ := hg
  exact ⟨ P,wide_run_covers hr ⟩

theorem wide_characterization {V : Valid} {I : Incidence} {w : Weight}
    (hp : CircuitParity V I) (hf : FiniteWideCapacity V I) (hw : WideAdmissible V I w) :
    (Covered V w ↔ WideAllPerturbations V I w) ∧
    (Covered V w ↔ WideAllReachable V w) ∧
    (Covered V w ↔ ∃ P r, WideGreedyRun V w P r) := by
  have h1 := wide_cover_all_perturbations hp hf hw
  have h2 := wide_perturbations_all_reachable hp hw
  have h3 : WideAllReachable V w -> ∃ P r, WideGreedyRun V w P r := wide_greedy_exists
  have h4 := wide_greedy_implies_covered (V:=V) (w:=w)
  exact ⟨ ⟨ h1,fun h => h4 (h3 (h2 h)) ⟩,⟨ fun h => h2 (h1 h),fun h => h4 (h3 h) ⟩,
    ⟨ fun h => h3 (h2 (h1 h)),h4 ⟩ ⟩

#print axioms finite_local_witnesses
#print axioms wide_finite_repair_iff
#print axioms wide_sub_admissible
#print axioms covered_wide_removable
#print axioms wide_reachable_adm_diff
#print axioms wide_greedy_exists
#print axioms wide_greedy_exhaustion
#print axioms wide_run_covers
#print axioms wide_characterization
end FiniteRepair56.Wide
