import Std

/-! Rooted subcubic tree gadgets for both signs of the multiset gap.
Distance certification follows the walk-Lipschitz/predecessor method of A9;
the forced-pair enumeration below checks only 2^k choices, not 2^n subsets. -/
namespace TreeMultisetGap1
set_option maxRecDepth 100000
set_option maxHeartbeats 0

variable {V O : Type}

def Adj {n : Nat} (E : List (Fin n × Fin n)) (u v : Fin n) : Prop :=
  (u,v) ∈ E ∨ (v,u) ∈ E

inductive Walk {n : Nat} (E : List (Fin n × Fin n)) (s : Fin n) : Fin n → Nat → Prop where
  | nil : Walk E s s 0
  | step {u v k} : Walk E s u k → Adj E u v → Walk E s v (k+1)

def DistCert {n : Nat} (E : List (Fin n × Fin n)) (D : Fin n → Fin n → Nat) : Prop :=
  (∀ s v, D s v = 0 ↔ s = v) ∧
  (∀ s, ∀ e ∈ E, D s e.1 ≤ D s e.2 + 1 ∧ D s e.2 ≤ D s e.1 + 1) ∧
  (∀ s v, s ≠ v → ∃ e ∈ E,
    (e.1 = v ∧ D s v = D s e.2 + 1) ∨ (e.2 = v ∧ D s v = D s e.1 + 1))
instance {n : Nat} (E : List (Fin n × Fin n)) (D : Fin n → Fin n → Nat) :
    Decidable (DistCert E D) := by unfold DistCert; infer_instance

theorem walk_lower {n : Nat} {E : List (Fin n × Fin n)} {D : Fin n → Fin n → Nat}
    (h : DistCert E D) {s v : Fin n} {k : Nat} (w : Walk E s v k) : D s v ≤ k := by
  induction w with
  | nil => exact Nat.le_of_eq ((h.1 s s).2 rfl)
  | @step u v k w he ih =>
    have hb : D s v ≤ D s u + 1 := by
      rcases he with he | he
      · exact (h.2.1 s (u,v) he).2
      · exact (h.2.1 s (v,u) he).1
    omega

theorem walk_attained {n : Nat} {E : List (Fin n × Fin n)} {D : Fin n → Fin n → Nat}
    (h : DistCert E D) (s v : Fin n) : Walk E s v (D s v) := by
  suffices hh : ∀ (k : Nat) (v : Fin n), D s v = k → Walk E s v k from hh _ _ rfl
  intro k
  induction k with
  | zero =>
    intro v hv
    have he := (h.1 s v).1 hv
    subst v
    exact Walk.nil
  | succ k ih =>
    intro v hv
    have hne : s ≠ v := by
      intro he
      have hz := (h.1 s v).2 he
      omega
    obtain ⟨e,he,hh⟩ := h.2.2 s v hne
    rcases hh with ⟨heq,hd⟩ | ⟨heq,hd⟩
    · have hp : D s e.2 = k := by omega
      have ha : Adj E e.2 v := Or.inr (by simpa [← heq] using he)
      exact Walk.step (ih _ hp) ha
    · have hp : D s e.1 = k := by omega
      have ha : Adj E e.1 v := Or.inl (by simpa [← heq] using he)
      exact Walk.step (ih _ hp) ha

-- All landmark orders are allowed; distance equality is multiset equality.
def Resolves (objects : List O) (dist : O → V → Nat) (r : V) (S : List V) : Prop :=
  ∀ x ∈ objects, ∀ y ∈ objects,
    dist x r = dist y r → (S.map (dist x)).Perm (S.map (dist y)) → x = y
instance [DecidableEq O] (objects : List O) (dist : O → V → Nat) (r : V) (S : List V) :
    Decidable (Resolves objects dist r S) := by unfold Resolves; infer_instance

def Minimum (objects : List O) (dist : O → V → Nat) (r : V) (k : Nat) : Prop :=
  (∃ S : List V, S.Nodup ∧ r ∉ S ∧ S.length = k ∧ Resolves objects dist r S) ∧
  (∀ S : List V, S.Nodup → r ∉ S → Resolves objects dist r S → k ≤ S.length)

def Forces (objects : List O) (dist : O → V → Nat) (r : V) (p : V × V) : Prop :=
  ∃ x ∈ objects, ∃ y ∈ objects, x ≠ y ∧ dist x r = dist y r ∧
    ∀ s : V, s ≠ p.1 → s ≠ p.2 → dist x s = dist y s
instance {n : Nat} [DecidableEq O] (objects : List O) (dist : O → Fin n → Nat)
    (r : Fin n) (p : Fin n × Fin n) : Decidable (Forces objects dist r p) := by
  unfold Forces; infer_instance

theorem forces_hit {objects : List O} {dist : O → V → Nat} {r : V} {p : V × V} {S : List V}
    (hf : Forces objects dist r p) (hr : Resolves objects dist r S) : p.1 ∈ S ∨ p.2 ∈ S := by
  by_cases ha : p.1 ∈ S
  · exact Or.inl ha
  by_cases hb : p.2 ∈ S
  · exact Or.inr hb
  obtain ⟨x,hx,y,hy,hn,hd,hs⟩ := hf
  have he : S.map (dist x) = S.map (dist y) := List.map_congr_left (fun s hm =>
    hs s (fun h => ha (h ▸ hm)) (fun h => hb (h ▸ hm)))
  exact False.elim (hn (hr x hx y hy hd (he ▸ List.Perm.refl _)))

def pairMarks (ps : List (V × V)) : List V := ps.flatMap (fun p => [p.1,p.2])

def choices (ps : List (V × V)) : List (List V) :=
  match ps with
  | [] => [[]]
  | p :: qs => (choices qs).map (List.cons p.1) ++ (choices qs).map (List.cons p.2)

theorem choice_shape {ps : List (V × V)} {T : List V} (h : T ∈ choices ps)
    (hd : (pairMarks ps).Nodup) : T.Nodup ∧ T.length = ps.length ∧ T ⊆ pairMarks ps := by
  induction ps generalizing T with
  | nil =>
    simp [choices] at h
    subst T
    simp [pairMarks]
  | cons p qs ih =>
    change (p.1 :: p.2 :: pairMarks qs).Nodup at hd
    have ha := List.nodup_cons.mp hd
    have hb := List.nodup_cons.mp ha.2
    simp only [choices,List.mem_append,List.mem_map] at h
    rcases h with ⟨U,hu,rfl⟩ | ⟨U,hu,rfl⟩
    · obtain ⟨hun,hl,hs⟩ := ih hu hb.2
      refine ⟨List.nodup_cons.mpr ⟨fun hm => ha.1 (List.mem_cons_of_mem _ (hs hm)),hun⟩, by simp [hl], ?_⟩
      intro x hx
      simp only [List.mem_cons] at hx
      rcases hx with rfl | hx
      · simp [pairMarks]
      · change x ∈ p.1 :: p.2 :: pairMarks qs
        exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (hs hx))
    · obtain ⟨hun,hl,hs⟩ := ih hu hb.2
      refine ⟨List.nodup_cons.mpr ⟨fun hm => hb.1 (hs hm),hun⟩, by simp [hl], ?_⟩
      intro x hx
      simp only [List.mem_cons] at hx
      rcases hx with rfl | hx
      · simp [pairMarks]
      · change x ∈ p.1 :: p.2 :: pairMarks qs
        exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (hs hx))

theorem choice_subset {ps : List (V × V)} {S : List V}
    (hit : ∀ p ∈ ps, p.1 ∈ S ∨ p.2 ∈ S) : ∃ T ∈ choices ps, T ⊆ S := by
  induction ps with
  | nil => exact ⟨[],by simp [choices],by simp⟩
  | cons p qs ih =>
    obtain ⟨T,ht,hs⟩ := ih (fun q hq => hit q (List.mem_cons_of_mem _ hq))
    rcases hit p (by simp) with ha | hb
    · refine ⟨p.1 :: T, ?_, ?_⟩
      · exact List.mem_append.mpr (Or.inl (List.mem_map.mpr ⟨T,ht,rfl⟩))
      · intro x hx
        simp only [List.mem_cons] at hx
        exact hx.elim (fun h => h ▸ ha) (fun h => hs h)
    · refine ⟨p.2 :: T, ?_, ?_⟩
      · exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨T,ht,rfl⟩))
      · intro x hx
        simp only [List.mem_cons] at hx
        exact hx.elim (fun h => h ▸ hb) (fun h => hs h)

theorem pair_lower {objects : List O} {dist : O → V → Nat} {r : V} {ps : List (V × V)}
    (hd : (pairMarks ps).Nodup) (hf : ∀ p ∈ ps, Forces objects dist r p)
    {S : List V} (hr : Resolves objects dist r S) : ps.length ≤ S.length := by
  obtain ⟨T,ht,hs⟩ := choice_subset (fun p hp => forces_hit (hf p hp) hr)
  obtain ⟨hn,hl,_⟩ := choice_shape ht hd
  have hle := hn.length_le_of_subset hs
  omega

theorem pair_strict_lower {objects : List O} {dist : O → V → Nat} {r : V} {ps : List (V × V)}
    (hd : (pairMarks ps).Nodup) (hf : ∀ p ∈ ps, Forces objects dist r p)
    (bad : ∀ T ∈ choices ps, ¬ Resolves objects dist r T)
    {S : List V} (hn : S.Nodup) (hr : Resolves objects dist r S) : ps.length + 1 ≤ S.length := by
  obtain ⟨T,ht,hs⟩ := choice_subset (fun p hp => forces_hit (hf p hp) hr)
  obtain ⟨htn,hl,_⟩ := choice_shape ht hd
  have hle := htn.length_le_of_subset hs
  by_cases hlt : T.length < S.length
  · omega
  have hlen : T.length = S.length := by omega
  have he : T.Perm S := (List.perm_ext_iff_of_nodup htn hn).2 (by
    intro a
    refine ⟨fun h => hs h, fun h => ?_⟩
    by_cases ha : a ∈ T
    · exact ha
    · have hnod : (a :: T).Nodup := List.nodup_cons.mpr ⟨ha,htn⟩
      have hsub : a :: T ⊆ S := by
        intro x hx
        simp only [List.mem_cons] at hx
        exact hx.elim (fun e => e ▸ h) (fun e => hs e)
      have hle' := hnod.length_le_of_subset hsub
      simp at hle'
      omega)
  have hres : Resolves objects dist r T := by
    intro x hx y hy hroot hp
    exact hr x hx y hy hroot ((he.map _).symm.trans (hp.trans (he.map _)))
  exact False.elim (bad T ht hres)

-- A parent list with each child once and parent smaller than child certifies
-- a tree (paths follow decreasing parents, and any cycle's maximal vertex
-- would have two parents). Degree bounds include the root's single stem.
def TreeShape {n : Nat} (E : List (Fin n × Fin n)) : Prop :=
  (∀ e ∈ E, e.1.val < e.2.val) ∧
  (E.map Prod.snd).Nodup ∧
  (∀ v : Fin n, v.val ≠ 0 → v ∈ E.map Prod.snd) ∧
  (∀ v : Fin n, (E.filter (fun e => e.1 == v || e.2 == v)).length ≤ 3) ∧
  (E.filter (fun e => e.1.val == 0)).length = 1
instance {n : Nat} (E : List (Fin n × Fin n)) : Decidable (TreeShape E) := by
  unfold TreeShape; infer_instance

def VDist {n : Nat} (D : Fin n → Fin n → Nat) (x s : Fin n) := D s x
def EDist {n : Nat} (D : Fin n → Fin n → Nat) (e : Fin n × Fin n) (s : Fin n) := min (D s e.1) (D s e.2)

namespace Plus

def E : List (Fin 17 × Fin 17) := [(0,1), (1,2), (2,3), (3,4), (4,5), (5,6), (5,7), (1,8), (8,9), (9,10), (9,11), (8,12), (12,13), (13,14), (14,15), (14,16)]
def D (u v : Fin 17) : Nat :=
  (#[#[0,1,2,3,4,5,6,6,2,3,4,4,3,4,5,6,6],
   #[1,0,1,2,3,4,5,5,1,2,3,3,2,3,4,5,5],
   #[2,1,0,1,2,3,4,4,2,3,4,4,3,4,5,6,6],
   #[3,2,1,0,1,2,3,3,3,4,5,5,4,5,6,7,7],
   #[4,3,2,1,0,1,2,2,4,5,6,6,5,6,7,8,8],
   #[5,4,3,2,1,0,1,1,5,6,7,7,6,7,8,9,9],
   #[6,5,4,3,2,1,0,2,6,7,8,8,7,8,9,10,10],
   #[6,5,4,3,2,1,2,0,6,7,8,8,7,8,9,10,10],
   #[2,1,2,3,4,5,6,6,0,1,2,2,1,2,3,4,4],
   #[3,2,3,4,5,6,7,7,1,0,1,1,2,3,4,5,5],
   #[4,3,4,5,6,7,8,8,2,1,0,2,3,4,5,6,6],
   #[4,3,4,5,6,7,8,8,2,1,2,0,3,4,5,6,6],
   #[3,2,3,4,5,6,7,7,1,2,3,3,0,1,2,3,3],
   #[4,3,4,5,6,7,8,8,2,3,4,4,1,0,1,2,2],
   #[5,4,5,6,7,8,9,9,3,4,5,5,2,1,0,1,1],
   #[6,5,6,7,8,9,10,10,4,5,6,6,3,2,1,0,2],
   #[6,5,6,7,8,9,10,10,4,5,6,6,3,2,1,2,0]][u.val]!)[v.val]!
def pairs : List (Fin 17 × Fin 17) := [(6,7), (10,11), (15,16)]
def root : Fin 17 := 0

theorem tree_shape : TreeShape E := by decide
theorem distances : DistCert E D := by decide
theorem distinct_pairs : (pairMarks pairs).Nodup := by decide
theorem vertex_forced : ∀ p ∈ pairs, Forces (List.finRange 17) (VDist D) root p := by decide
theorem edge_forced : ∀ p ∈ pairs, Forces E (EDist D) root p := by decide
theorem vertex_bad : ∀ T ∈ choices pairs, ¬ Resolves (List.finRange 17) (VDist D) root T := by decide

theorem vertex_minimum : Minimum (List.finRange 17) (VDist D) root 4 := by
  refine ⟨⟨[3,6,10,15], by decide, by decide, by decide, by decide⟩, ?_⟩
  intro S hn _ hr
  exact pair_strict_lower distinct_pairs vertex_forced vertex_bad hn hr

theorem edge_minimum : Minimum E (EDist D) root 3 := by
  refine ⟨⟨[6,10,15], by decide, by decide, by decide, by decide⟩, ?_⟩
  intro S _ _ hr
  exact pair_lower distinct_pairs edge_forced hr
end Plus

namespace Minus

def E : List (Fin 27 × Fin 27) := [(0,1), (1,2), (1,3), (2,4), (2,5), (3,6), (3,7), (4,8), (7,16), (7,19), (8,9), (8,12), (9,10), (9,11), (12,13), (13,14), (13,15), (16,17), (16,18), (19,20), (19,23), (20,21), (20,22), (23,24), (24,25), (24,26)]
def D (u v : Fin 27) : Nat :=
  (#[#[0,1,2,2,3,3,3,3,4,5,6,6,5,6,7,7,4,5,5,4,5,6,6,5,6,7,7],
   #[1,0,1,1,2,2,2,2,3,4,5,5,4,5,6,6,3,4,4,3,4,5,5,4,5,6,6],
   #[2,1,0,2,1,1,3,3,2,3,4,4,3,4,5,5,4,5,5,4,5,6,6,5,6,7,7],
   #[2,1,2,0,3,3,1,1,4,5,6,6,5,6,7,7,2,3,3,2,3,4,4,3,4,5,5],
   #[3,2,1,3,0,2,4,4,1,2,3,3,2,3,4,4,5,6,6,5,6,7,7,6,7,8,8],
   #[3,2,1,3,2,0,4,4,3,4,5,5,4,5,6,6,5,6,6,5,6,7,7,6,7,8,8],
   #[3,2,3,1,4,4,0,2,5,6,7,7,6,7,8,8,3,4,4,3,4,5,5,4,5,6,6],
   #[3,2,3,1,4,4,2,0,5,6,7,7,6,7,8,8,1,2,2,1,2,3,3,2,3,4,4],
   #[4,3,2,4,1,3,5,5,0,1,2,2,1,2,3,3,6,7,7,6,7,8,8,7,8,9,9],
   #[5,4,3,5,2,4,6,6,1,0,1,1,2,3,4,4,7,8,8,7,8,9,9,8,9,10,10],
   #[6,5,4,6,3,5,7,7,2,1,0,2,3,4,5,5,8,9,9,8,9,10,10,9,10,11,11],
   #[6,5,4,6,3,5,7,7,2,1,2,0,3,4,5,5,8,9,9,8,9,10,10,9,10,11,11],
   #[5,4,3,5,2,4,6,6,1,2,3,3,0,1,2,2,7,8,8,7,8,9,9,8,9,10,10],
   #[6,5,4,6,3,5,7,7,2,3,4,4,1,0,1,1,8,9,9,8,9,10,10,9,10,11,11],
   #[7,6,5,7,4,6,8,8,3,4,5,5,2,1,0,2,9,10,10,9,10,11,11,10,11,12,12],
   #[7,6,5,7,4,6,8,8,3,4,5,5,2,1,2,0,9,10,10,9,10,11,11,10,11,12,12],
   #[4,3,4,2,5,5,3,1,6,7,8,8,7,8,9,9,0,1,1,2,3,4,4,3,4,5,5],
   #[5,4,5,3,6,6,4,2,7,8,9,9,8,9,10,10,1,0,2,3,4,5,5,4,5,6,6],
   #[5,4,5,3,6,6,4,2,7,8,9,9,8,9,10,10,1,2,0,3,4,5,5,4,5,6,6],
   #[4,3,4,2,5,5,3,1,6,7,8,8,7,8,9,9,2,3,3,0,1,2,2,1,2,3,3],
   #[5,4,5,3,6,6,4,2,7,8,9,9,8,9,10,10,3,4,4,1,0,1,1,2,3,4,4],
   #[6,5,6,4,7,7,5,3,8,9,10,10,9,10,11,11,4,5,5,2,1,0,2,3,4,5,5],
   #[6,5,6,4,7,7,5,3,8,9,10,10,9,10,11,11,4,5,5,2,1,2,0,3,4,5,5],
   #[5,4,5,3,6,6,4,2,7,8,9,9,8,9,10,10,3,4,4,1,2,3,3,0,1,2,2],
   #[6,5,6,4,7,7,5,3,8,9,10,10,9,10,11,11,4,5,5,2,3,4,4,1,0,1,1],
   #[7,6,7,5,8,8,6,4,9,10,11,11,10,11,12,12,5,6,6,3,4,5,5,2,1,0,2],
   #[7,6,7,5,8,8,6,4,9,10,11,11,10,11,12,12,5,6,6,3,4,5,5,2,1,2,0]][u.val]!)[v.val]!
def pairs : List (Fin 27 × Fin 27) := [(10,11), (14,15), (17,18), (21,22), (25,26)]
def root : Fin 27 := 0

theorem tree_shape : TreeShape E := by decide
theorem distances : DistCert E D := by decide
theorem distinct_pairs : (pairMarks pairs).Nodup := by decide
theorem vertex_forced : ∀ p ∈ pairs, Forces (List.finRange 27) (VDist D) root p := by decide
theorem edge_forced : ∀ p ∈ pairs, Forces E (EDist D) root p := by decide
theorem edge_bad : ∀ T ∈ choices pairs, ¬ Resolves E (EDist D) root T := by decide

theorem vertex_minimum : Minimum (List.finRange 27) (VDist D) root 5 := by
  refine ⟨⟨[10,14,17,21,25], by decide, by decide, by decide, by decide⟩, ?_⟩
  intro S _ _ hr
  exact pair_lower distinct_pairs vertex_forced hr

theorem edge_minimum : Minimum E (EDist D) root 6 := by
  refine ⟨⟨[2,10,14,17,21,25], by decide, by decide, by decide, by decide⟩, ?_⟩
  intro S hn _ hr
  exact pair_strict_lower distinct_pairs edge_forced edge_bad hn hr
end Minus

#print axioms walk_lower
#print axioms walk_attained
#print axioms pair_lower
#print axioms pair_strict_lower
#print axioms Plus.tree_shape
#print axioms Plus.distances
#print axioms Plus.vertex_minimum
#print axioms Plus.edge_minimum
#print axioms Minus.tree_shape
#print axioms Minus.distances
#print axioms Minus.vertex_minimum
#print axioms Minus.edge_minimum
end TreeMultisetGap1
