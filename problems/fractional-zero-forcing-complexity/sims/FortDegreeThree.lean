import Std

/-! Core combinatorial proof for arbitrary finite occurrence-tree fort gadgets.
The graph is given by its literal neighbor lists, not by an oracle for forts.
The `charge` counts weight-1/2 vertices. Other clone weights are arbitrary
nonnegative weights handled by the analytic LP argument. -/
namespace FortDegreeThree

inductive V (n m e : Nat) where
  | clone : Fin n → V n m e
  | ordinary : Fin m → Bool → V n m e
  | eqcheck : Fin e → V n m e
  | cherry : Fin e → V n m e
  | leaf : Fin e → Bool → V n m e
  deriving DecidableEq, Repr

open V

structure System (n m e : Nat) where
  check : Fin m → List (Fin n)
  ends : Fin e → Fin n × Fin n

variable {n m e : Nat}

def bits : List Bool := [false, true]

def checkers : List (V n m e) :=
  ((List.finRange m).flatMap fun j => bits.map (ordinary j)) ++
  (List.finRange e).map eqcheck

def charged : List (V n m e) :=
  ((List.finRange m).flatMap fun j => bits.map (ordinary j)) ++
  ((List.finRange e).flatMap fun j => bits.map (leaf j))

def num (F : V n m e → Bool) (l : List (V n m e)) : Nat := l.countP F

def incident (S : System n m e) (i : Fin n) : V n m e → Bool
  | ordinary j _ => (S.check j).contains i
  | eqcheck j => decide (i = (S.ends j).1 ∨ i = (S.ends j).2)
  | _ => false

def neighbors (S : System n m e) : V n m e → List (V n m e)
  | clone i => checkers.filter (incident S i)
  | ordinary j _ => (S.check j).map clone
  | eqcheck j => [clone (S.ends j).1, clone (S.ends j).2, cherry j]
  | cherry j => [eqcheck j, leaf j false, leaf j true]
  | leaf j _ => [cherry j]

def Fort (S : System n m e) (F : V n m e → Bool) : Prop :=
  (∃ v, F v = true) ∧ ∀ v, F v = false → num F (neighbors S v) ≠ 1

def charge (F : V n m e → Bool) : Nat := num F charged

theorem mem_bits (b : Bool) : b ∈ bits := by cases b <;> decide

theorem mem_ordinary_checkers (j : Fin m) (b : Bool) : ordinary j b ∈ (checkers : List (V n m e)) := by
  apply List.mem_append_left
  apply List.mem_flatMap.mpr
  exact ⟨j, List.mem_finRange j, List.mem_map.mpr ⟨b, mem_bits b, rfl⟩⟩

theorem mem_eq_checkers (j : Fin e) : eqcheck j ∈ (checkers : List (V n m e)) := by
  apply List.mem_append_right
  exact List.mem_map.mpr ⟨j, List.mem_finRange j, rfl⟩

theorem mem_ordinary_charged (j : Fin m) (b : Bool) : ordinary j b ∈ (charged : List (V n m e)) := by
  apply List.mem_append_left
  apply List.mem_flatMap.mpr
  exact ⟨j, List.mem_finRange j, List.mem_map.mpr ⟨b, mem_bits b, rfl⟩⟩

theorem mem_leaf_charged (j : Fin e) (b : Bool) : leaf j b ∈ (charged : List (V n m e)) := by
  apply List.mem_append_right
  apply List.mem_flatMap.mpr
  exact ⟨j, List.mem_finRange j, List.mem_map.mpr ⟨b, mem_bits b, rfl⟩⟩

-- If two distinct selected vertices are in a list, its selected count is at least two.
theorem two_count {α : Type} (p : α → Bool) (l : List α) {a b : α}
    (ha : a ∈ l) (hb : b ∈ l) (hne : a ≠ b) (pa : p a = true) (pb : p b = true) :
    2 ≤ l.countP p := by
  induction l with
  | nil => simp at ha
  | cons c cs ih =>
    rw [List.mem_cons] at ha hb
    simp only [List.countP_cons]
    rcases ha with rfl | ha
    · rcases hb with rfl | hb
      · contradiction
      · have hp : 0 < cs.countP p := by
          apply Classical.byContradiction
          intro h
          have hz : cs.countP p = 0 := by omega
          exact (List.countP_eq_zero.mp hz b hb) pb
        rw [ite_eq_left pa]; omega
    · rcases hb with rfl | hb
      · have hp : 0 < cs.countP p := by
          apply Classical.byContradiction
          intro h
          have hz : cs.countP p = 0 := by omega
          exact (List.countP_eq_zero.mp hz a ha) pa
        rw [ite_eq_left pb]; omega
      · have h := ih ha hb
        split <;> omega

-- A nodup list with exactly one selected member has count one.
theorem one_count {α : Type} (p : α → Bool) (l : List α) (nd : l.Nodup) {a : α}
    (ha : a ∈ l) (pa : p a = true) (only : ∀ b, b ∈ l → p b = true → b = a) :
    l.countP p = 1 := by
  induction l with
  | nil => simp at ha
  | cons c cs ih =>
    have hnd := List.nodup_cons.mp nd
    rw [List.mem_cons] at ha
    rcases ha with rfl | ha
    · have hzero : cs.countP p = 0 := List.countP_eq_zero.mpr (by
        intro b hb hpb
        have he := only b (List.mem_cons_of_mem _ hb) hpb
        exact hnd.1 (he ▸ hb))
      simp [pa, hzero]
    · have hpc : p c = false := by
        cases h : p c
        · rfl
        · have he := only c (List.mem_cons_self ..) h
          exact False.elim (hnd.1 (he.symm ▸ ha))
      have hr := ih hnd.2 ha (fun b hb => only b (List.mem_cons_of_mem _ hb))
      simp [hpc, hr]

-- Establish no duplicates in the checker list by reducing to its two disjoint types.
theorem checker_nodup : (checkers : List (V n m e)).Nodup := by
  unfold checkers bits
  rw [List.nodup_append]
  refine ⟨?_, ?_, ?_⟩
  · unfold List.Nodup
    rw [List.pairwise_flatMap]
    refine ⟨?_, ?_⟩
    · intro a ha
      simp
    · apply List.Pairwise.imp (R := fun a b : Fin m => a ≠ b) _ (List.nodup_finRange m)
      intro a b hab x hx y hy he
      obtain ⟨u, hu, hux⟩ := List.mem_map.mp hx
      obtain ⟨v, hv, hvy⟩ := List.mem_map.mp hy
      rw [← hux, ← hvy] at he
      cases he
      exact hab rfl
  · unfold List.Nodup
    rw [List.pairwise_map]
    apply List.Pairwise.imp (R := fun a b : Fin e => a ≠ b) _ (List.nodup_finRange e)
    intro a b hab he
    cases he
    exact hab rfl
  · intro a ha b hb hab
    obtain ⟨j, hj, hja⟩ := List.mem_flatMap.mp ha
    obtain ⟨q, hq, hqa⟩ := List.mem_map.mp hja
    obtain ⟨k, hk, hkb⟩ := List.mem_map.mp hb
    rw [← hqa, ← hkb] at hab
    cases hab

-- Both leaves are forced by a selected cherry center.
theorem cherry_forces_leaves (S : System n m e) (F : V n m e → Bool)
    (hF : Fort S F) (j : Fin e) (hc : F (cherry j) = true) :
    ∀ b, F (leaf j b) = true := by
  intro b
  cases h : F (leaf j b)
  · exfalso
    exact hF.2 _ h (by simp [neighbors, num, hc])
  · rfl

-- Consequently a low-charge fort avoids every cherry center.
theorem no_cherry (S : System n m e) (F : V n m e → Bool)
    (hF : Fort S F) (small : charge F < 2) (j : Fin e) : F (cherry j) = false := by
  cases hc : F (cherry j)
  · rfl
  · have hs := two_count F charged (mem_leaf_charged j false) (mem_leaf_charged j true)
        (by intro h; cases h) (cherry_forces_leaves S F hF j hc false)
        (cherry_forces_leaves S F hF j hc true)
    unfold charge num at small
    omega

-- Every selected equality checker in a low-charge fort has a charged leaf witness.
theorem eqcheck_charge (S : System n m e) (F : V n m e → Bool)
    (hF : Fort S F) (small : charge F < 2) (j : Fin e) (hc : F (eqcheck j) = true) :
    ∃ b, F (leaf j b) = true := by
  have hz := no_cherry S F hF small j
  cases h0 : F (leaf j false)
  · cases h1 : F (leaf j true)
    · exact False.elim (hF.2 _ hz (by simp [neighbors, num, hc, h0, h1]))
    · exact ⟨true, h1⟩
  · exact ⟨false, h0⟩

-- Any two selected checker vertices would use distinct charged vertices.
theorem unique_checker (S : System n m e) (F : V n m e → Bool)
    (hF : Fort S F) (small : charge F < 2) {a b : V n m e}
    (ha : a ∈ checkers) (hb : b ∈ checkers) (pa : F a = true) (pb : F b = true) : a = b := by
  have shape : ∀ v : V n m e, v ∈ checkers →
      (∃ j t, v = ordinary j t) ∨ (∃ j, v = eqcheck j) := by
    intro v hv
    unfold checkers at hv
    rw [List.mem_append] at hv
    rcases hv with hv | hv
    · obtain ⟨j, _, hj⟩ := List.mem_flatMap.mp hv
      obtain ⟨t, _, ht⟩ := List.mem_map.mp hj
      exact Or.inl ⟨j, t, ht.symm⟩
    · obtain ⟨j, _, hj⟩ := List.mem_map.mp hv
      exact Or.inr ⟨j, hj.symm⟩
  apply Classical.byContradiction
  intro hn
  unfold charge num at small
  rcases shape a ha with ⟨j,t,rfl⟩ | ⟨j,rfl⟩ <;>
    rcases shape b hb with ⟨k,u,rfl⟩ | ⟨k,rfl⟩
  · have h := two_count F charged (mem_ordinary_charged j t) (mem_ordinary_charged k u) hn pa pb
    omega
  · obtain ⟨v,hv⟩ := eqcheck_charge S F hF small k pb
    have h := two_count F charged (mem_ordinary_charged j t) (mem_leaf_charged k v) (by intro h; cases h) pa hv
    omega
  · obtain ⟨v,hv⟩ := eqcheck_charge S F hF small j pa
    have h := two_count F charged (mem_leaf_charged j v) (mem_ordinary_charged k u) (by intro h; cases h) hv pb
    omega
  · obtain ⟨v,hv⟩ := eqcheck_charge S F hF small j pa
    obtain ⟨w,hw⟩ := eqcheck_charge S F hF small k pb
    have hne : (leaf j v : V n m e) ≠ leaf k w := by
      intro h; cases h; exact hn rfl
    have h := two_count F charged (mem_leaf_charged j v) (mem_leaf_charged k w) hne hv hw
    omega

-- A selected checker cannot have an unselected incident clone in a low-charge fort.
theorem selected_checker_forces_clones (S : System n m e) (F : V n m e → Bool)
    (hF : Fort S F) (small : charge F < 2) (i : Fin n) (v : V n m e)
    (hv : v ∈ checkers) (hi : incident S i v = true) (hp : F v = true) : F (clone i) = true := by
  cases h : F (clone i)
  · exfalso
    apply hF.2 _ h
    unfold neighbors num
    apply one_count F _ (List.Pairwise.filter _ checker_nodup)
    · exact List.mem_filter.mpr ⟨hv, hi⟩
    · exact hp
    · intro w hw hwp
      exact unique_checker S F hF small (List.mem_filter.mp hw).1 hv hwp hp
  · rfl

-- Soundness of a single equality edge, including the case its checker is selected.
theorem equality_edge (S : System n m e) (F : V n m e → Bool)
    (hF : Fort S F) (small : charge F < 2) (j : Fin e) :
    F (clone (S.ends j).1) = F (clone (S.ends j).2) := by
  cases hc : F (eqcheck j)
  · have hz := no_cherry S F hF small j
    have h := hF.2 _ hc
    cases h0 : F (clone (S.ends j).1) <;> cases h1 : F (clone (S.ends j).2)
    · rfl
    · exact False.elim (h (by simp [neighbors, num, h0, h1, hz]))
    · exact False.elim (h (by simp [neighbors, num, h0, h1, hz]))
    · rfl
  · have h0 := selected_checker_forces_clones S F hF small (S.ends j).1 (eqcheck j) (mem_eq_checkers j) (by simp [incident]) hc
    have h1 := selected_checker_forces_clones S F hF small (S.ends j).2 (eqcheck j) (mem_eq_checkers j) (by simp [incident]) hc
    rw [h0,h1]

-- Every ordinary check is met in a number other than one by the clone selection.
theorem ordinary_constraint (S : System n m e) (F : V n m e → Bool)
    (hF : Fort S F) (small : charge F < 2) (j : Fin m) :
    num F ((S.check j).map clone) ≠ 1 := by
  intro h
  have hp : ∀ b, F (ordinary j b) = true := by
    intro b
    cases hb : F (ordinary j b)
    · exact False.elim (hF.2 _ hb h)
    · rfl
  have h := unique_checker S F hF small (mem_ordinary_checkers j false) (mem_ordinary_checkers j true) (hp false) (hp true)
  cases h

-- Nonempty fort of low charge necessarily has a selected clone, provided
-- every ordinary check is nonempty (all equality checkers have two endpoints).
theorem some_clone (S : System n m e) (F : V n m e → Bool)
    (hF : Fort S F) (small : charge F < 2)
    (nonempty : ∀ j, S.check j ≠ []) : ∃ i, F (clone i) = true := by
  apply Classical.byContradiction
  intro hn
  have noClone : ∀ i, F (clone i) = false := by
    intro i
    cases hi : F (clone i)
    · rfl
    · exact False.elim (hn ⟨i,hi⟩)
  have noOrd : ∀ j b, F (ordinary j b) = false := by
    intro j b
    cases hb : F (ordinary j b)
    · rfl
    · cases h : S.check j with
      | nil => exact False.elim (nonempty j h)
      | cons i l =>
        have hi := selected_checker_forces_clones S F hF small i (ordinary j b)
          (mem_ordinary_checkers j b) (by simp [incident,h]) hb
        rw [noClone] at hi
        contradiction
  have noEq : ∀ j, F (eqcheck j) = false := by
    intro j
    cases hj : F (eqcheck j)
    · rfl
    · have hi := selected_checker_forces_clones S F hF small (S.ends j).1 (eqcheck j)
          (mem_eq_checkers j) (by simp [incident]) hj
      rw [noClone] at hi
      contradiction
  have noLeaf : ∀ j b, F (leaf j b) = false := by
    intro j b
    cases hb : F (leaf j b)
    · rfl
    · have hother : F (leaf j (!b)) = false := by
        cases h : F (leaf j (!b))
        · rfl
        · have ht := two_count F charged (mem_leaf_charged j b) (mem_leaf_charged j (!b))
              (by cases b <;> intro he <;> cases he) hb h
          unfold charge num at small
          omega
      have hz := no_cherry S F hF small j
      exfalso
      apply hF.2 _ hz
      cases b <;> simp at hother <;> simp [neighbors, num, noEq, hb, hother]
  obtain ⟨v,hv⟩ := hF.1
  cases v with
  | clone i => rw [noClone] at hv; contradiction
  | ordinary j b => rw [noOrd] at hv; contradiction
  | eqcheck j => rw [noEq] at hv; contradiction
  | cherry j => rw [no_cherry S F hF small j] at hv; contradiction
  | leaf j b => rw [noLeaf] at hv; contradiction

/-- Main universal theorem: on the literal neighbor lists, every fort with
less than unit baseline charge has a nonempty clone projection, constant
along each equality edge and satisfying each ordinary stopping check. -/
theorem low_charge_projection (S : System n m e) (F : V n m e → Bool)
    (hF : Fort S F) (small : charge F < 2) (nonempty : ∀ j, S.check j ≠ []) :
    (∃ i, F (clone i) = true) ∧
    (∀ j, F (clone (S.ends j).1) = F (clone (S.ends j).2)) ∧
    (∀ j, num F ((S.check j).map clone) ≠ 1) :=
  ⟨some_clone S F hF small nonempty, equality_edge S F hF small,
    ordinary_constraint S F hF small⟩

-- The literal clone-only lift is a fort exactly when the selected clones
-- are nonempty, equal along each edge, and satisfy all ordinary checks.
def lift (g : Fin n → Bool) : V n m e → Bool
  | clone i => g i
  | _ => false

theorem lift_fort (S : System n m e) (g : Fin n → Bool)
    (hne : ∃ i, g i = true)
    (he : ∀ j, g (S.ends j).1 = g (S.ends j).2)
    (ho : ∀ j, (S.check j).countP g ≠ 1) : Fort S (lift g) := by
  obtain ⟨i,hi⟩ := hne
  refine ⟨⟨clone i,hi⟩, ?_⟩
  intro v hv
  cases v with
  | clone i =>
    have hz : num (lift g) (neighbors S (clone i)) = 0 := by
      apply List.countP_eq_zero.mpr
      intro w hw
      have hm := (List.mem_filter.mp hw).1
      unfold checkers at hm
      rw [List.mem_append] at hm
      rcases hm with hm | hm
      · obtain ⟨j,_,hj⟩ := List.mem_flatMap.mp hm
        obtain ⟨b,_,hb⟩ := List.mem_map.mp hj
        rw [← hb]; simp [lift]
      · obtain ⟨j,_,hj⟩ := List.mem_map.mp hm
        rw [← hj]; simp [lift]
    rw [hz]; decide
  | ordinary j b =>
    unfold neighbors num
    rw [List.countP_map]
    exact ho j
  | eqcheck j =>
    have hj := he j
    cases h : g (S.ends j).1 <;> simp [neighbors,num,lift,h,← hj]
  | cherry j => simp [neighbors,num,lift]
  | leaf j b => simp [neighbors,num,lift]

-- The actual graph is symmetric and loop-free, as witnessed by these
-- neighbor lists.  Distinct check entries and distinct edge endpoints
-- ensure that each neighbor list is duplicate-free.
theorem neighbor_symm (S : System n m e) (a b : V n m e) :
    a ∈ neighbors S b ↔ b ∈ neighbors S a := by
  cases a <;> cases b <;>
    simp [neighbors,checkers,incident,bits,List.mem_flatMap,List.mem_map] <;> grind

theorem neighbor_irrefl (S : System n m e) (a : V n m e) :
    a ∉ neighbors S a := by
  cases a <;> simp [neighbors,checkers,incident,bits,List.mem_flatMap,List.mem_map]

theorem neighbor_nodup (S : System n m e)
    (hc : ∀ j, (S.check j).Nodup) (he : ∀ j, (S.ends j).1 ≠ (S.ends j).2)
    (a : V n m e) : (neighbors S a).Nodup := by
  cases a with
  | clone i => exact List.Pairwise.filter _ checker_nodup
  | ordinary j b =>
    unfold neighbors List.Nodup
    rw [List.pairwise_map]
    exact List.Pairwise.imp (fun h eq => h (by cases eq; rfl)) (hc j)
  | eqcheck j => simp [neighbors,he j]
  | cherry j => simp [neighbors]
  | leaf j b => simp [neighbors]

def pairSel (a b : V n m e) (v : V n m e) : Bool := decide (v = a ∨ v = b)

-- Identical neighbor lists give a two-vertex fort, even without any
-- bound on the ordinary check sizes or equality-tree degrees.
theorem twin_pair_fort (S : System n m e) (a b : V n m e)
    (hne : a ≠ b) (ht : neighbors S a = neighbors S b) : Fort S (pairSel a b) := by
  refine ⟨⟨a, by simp [pairSel]⟩, ?_⟩
  intro v hv hcount
  have hmem : a ∈ neighbors S v ↔ b ∈ neighbors S v := by
    rw [neighbor_symm S a v, neighbor_symm S b v, ht]
  by_cases ha : a ∈ neighbors S v
  · have hb := hmem.mp ha
    have ht := two_count (pairSel a b) (neighbors S v) ha hb hne
      (by simp [pairSel]) (by simp [pairSel])
    unfold num at hcount
    omega
  · have hb : b ∉ neighbors S v := fun hb => ha (hmem.mpr hb)
    have hz : num (pairSel a b) (neighbors S v) = 0 := by
      apply List.countP_eq_zero.mpr
      intro w hw h
      simp [pairSel] at h
      rcases h with rfl | rfl
      · exact ha hw
      · exact hb hw
    omega

theorem ordinary_pair_fort (S : System n m e) (j : Fin m) :
    Fort S (pairSel (ordinary j false) (ordinary j true)) :=
  twin_pair_fort S _ _ (by intro h; cases h) rfl

theorem cherry_pair_fort (S : System n m e) (j : Fin e) :
    Fort S (pairSel (leaf j false) (leaf j true)) :=
  twin_pair_fort S _ _ (by intro h; cases h) rfl

#print axioms low_charge_projection
#print axioms lift_fort
#print axioms neighbor_symm
#print axioms neighbor_irrefl
#print axioms neighbor_nodup
#print axioms ordinary_pair_fort
#print axioms cherry_pair_fort
end FortDegreeThree
