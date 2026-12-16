import CubicCylinderBase13
namespace CubicCylinder13
open PSDWellSplit13
noncomputable section
open Classical
-- Ordinary (not PSD) zero forcing. Power domination means ordinary zero
-- forcing starting from the closed neighborhood of the selected seeds.
def StdStep (G : α → α → Prop) (B : Pred α) (u v : α) : Prop :=
  B u ∧ ¬ B v ∧ G u v ∧ ∀ x, ¬ B x → G u x → x = v

inductive StdTrace (G : α → α → Prop) : Pred α → Prop where
  | done {B : Pred α} : (∀ x, B x) → StdTrace G B
  | step {B : Pred α} {u v : α} :
      StdStep G B u v → StdTrace G (PSDWellSplit13.Union B (Sing v)) → StdTrace G B

theorem std_to_psd {G : α → α → Prop} {B : Pred α} (t : StdTrace G B) : Trace G B := by
  induction t with
  | done h => exact Trace.done h
  | step h _ ih =>
    exact Trace.step ⟨h.1,h.2.1,h.2.2.1,fun x hx he => h.2.2.2 x hx.right he⟩ ih

def closedN (G : α → α → Prop) (D : Pred α) : Pred α :=
  fun v => D v ∨ ∃ u, D u ∧ G u v

def PowerDom (D : Pred V) : Prop := StdTrace Adj (closedN Adj D)

def seeds (v : V) : Prop := v.val = 138 ∨ v.val = 139
instance (v : V) : Decidable (seeds v) := inferInstanceAs (Decidable (_ ∨ _))
instance (v : V) : Decidable (closedN Adj seeds v) := inferInstanceAs (Decidable (_ ∨ _))

def startB (v : V) : Bool := v.val < 6 || v.val = 138 || v.val = 139

def extendB (B : V → Bool) (v : V) (x : V) : Bool := B x || x == v

def stepOK (B : V → Bool) (u v : V) : Bool :=
  B u && !B v && adjB u v && (List.finRange 142).all (fun x => B x || !adjB u x || x == v)

def traceOK (B : V → Bool) : List (V × V) → Bool
  | [] => (List.finRange 142).all B
  | (u,v) :: L => stepOK B u v && traceOK (extendB B v) L

theorem stepOK_sound (B : V → Bool) (u v : V) (h : stepOK B u v = true) :
    StdStep Adj (fun x => B x = true) u v := by
  simp only [stepOK, Bool.and_eq_true] at h
  rcases h with ⟨⟨⟨hu,hv⟩,he⟩,h⟩
  refine ⟨hu, (fun hB => by simp [hB] at hv), he, ?_⟩
  intro x hx ex
  have h1 := List.all_eq_true.mp h x (List.mem_finRange x)
  change adjB u x = true at ex
  simp [hx, ex] at h1
  exact h1

theorem traceOK_sound (L : List (V × V)) (B : V → Bool) (h : traceOK B L = true) :
    StdTrace Adj (fun x => B x = true) := by
  induction L generalizing B with
  | nil =>
    exact StdTrace.done (fun x => List.all_eq_true.mp h x (List.mem_finRange x))
  | cons uv L ih =>
    obtain ⟨u,v⟩ := uv
    simp only [traceOK, Bool.and_eq_true] at h
    apply StdTrace.step (stepOK_sound B u v h.1)
    have he : (fun x => extendB B v x = true) = PSDWellSplit13.Union (fun x => B x = true) (Sing v) := by
      funext x
      simp [extendB, PSDWellSplit13.Union, Sing]
    rw [← he]
    exact ih _ h.2

-- Threshold encoding of the sweep; the kernel checks each local transition
-- and a well-founded induction combines them into a single literal trace.
def stageB (t : Nat) (v : V) : Bool :=
  v.val < min 138 (6+t) || v.val = 138 || v.val = 139 ||
  (v.val = 140 && 133 ≤ t) || (v.val = 141 && 134 ≤ t)

def source (i : Fin 134) : V := ⟨(if i.val = 133 then 135 else i.val)%142, Nat.mod_lt _ (by decide)⟩
def target (i : Fin 134) : V := ⟨(i.val + if i.val < 132 then 6 else 8)%142, Nat.mod_lt _ (by decide)⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_start : ∀ v : V, closedN Adj seeds v ↔ stageB 0 v = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_stages : ∀ i : Fin 134,
    stepOK (stageB i.val) (source i) (target i) = true ∧
    ∀ x : V, stageB (i.val+1) x = extendB (stageB i.val) (target i) x := by decide

theorem literal_done : ∀ v : V, stageB 134 v = true := by decide

theorem stage_trace (t : Nat) (ht : t ≤ 134) : StdTrace Adj (fun x => stageB t x = true) := by
  by_cases he : t = 134
  · subst t
    exact StdTrace.done literal_done
  · let i : Fin 134 := ⟨t,by omega⟩
    have hstep := (literal_stages i).1
    refine StdTrace.step (stepOK_sound (stageB t) (source i) (target i) hstep) ?_
    have heq : (fun x => stageB (t+1) x = true) =
        PSDWellSplit13.Union (fun x => stageB t x = true) (Sing (target i)) := by
      funext x
      rw [show stageB (t+1) x = extendB (stageB t) (target i) x from (literal_stages i).2 x]
      simp [extendB, PSDWellSplit13.Union, Sing]
    rw [← heq]
    exact stage_trace (t+1) (by omega)
termination_by 134-t
decreasing_by omega

theorem two_seed_power_dom : PowerDom seeds := by
  have he : closedN Adj seeds = (fun x => stageB 0 x = true) := by
    funext x
    exact propext (literal_start x)
  unfold PowerDom
  rw [he]
  exact stage_trace 0 (by decide)

theorem seeds_card : card seeds = 2 := by
  have he : ∀ v : V, seeds v ↔ PSDWellSplit13.Union (Sing (138 : V)) (Sing (139 : V)) v := by decide
  rw [card_congr he, card_disj (by intro v h1 h2; have e : (138 : V) = 139 := h1.symm.trans h2; exact (by decide : (138 : V) ≠ 139) e), card_sing, card_sing]

def middle (v : V) : Prop := 66 ≤ v.val ∧ v.val < 72

def leftSide (v : V) : Prop := v.val < 66 ∨ v.val = 138 ∨ v.val = 139

def rightSide (v : V) : Prop := (72 ≤ v.val ∧ v.val < 138) ∨ v.val = 140 ∨ v.val = 141

instance (v : V) : Decidable (middle v) := inferInstanceAs (Decidable (_ ∧ _))
instance (v : V) : Decidable (leftSide v) := inferInstanceAs (Decidable (_ ∨ _))
instance (v : V) : Decidable (rightSide v) := inferInstanceAs (Decidable (_ ∨ _))

def middleB (v : V) : Bool := 66 ≤ v.val && v.val < 72

def leftB (v : V) : Bool := v.val < 66 || v.val = 138 || v.val = 139

def rightB (v : V) : Bool := (72 ≤ v.val && v.val < 138) || v.val = 140 || v.val = 141

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_middle :
    (∀ v : V, ¬ middle v → leftSide v ∨ rightSide v) ∧
    Cut Adj middle leftSide ∧ Cut Adj middle rightSide ∧
    ((List.finRange 142).filter middleB).length = 6 ∧
    ((List.finRange 142).filter leftB).length = 68 ∧
    ((List.finRange 142).filter rightB).length = 68 := by decide

theorem middle_card : card middle = 6 := by
  unfold card
  rw [count_eq_filter _ _ middleB (by intro v; simp [middle, middleB])]
  exact literal_middle.2.2.2.1

theorem left_card : card leftSide = 68 := by
  unfold card
  rw [count_eq_filter _ _ leftB (by intro v; simp [leftSide, leftB, or_assoc])]
  exact literal_middle.2.2.2.2.1

theorem right_card : card rightSide = 68 := by
  unfold card
  rw [count_eq_filter _ _ rightB (by intro v; simp [rightSide, rightB, or_assoc])]
  exact literal_middle.2.2.2.2.2

theorem exact_six_separator : card middle = 6 ∧ Small Adj middle ((142-card middle+1)/2) := by
  refine ⟨middle_card, ?_⟩
  rw [middle_card]
  intro a ha
  rcases literal_middle.1 a ha with hl | hr
  · have h := card_mono (fun _ hx => reach_stays literal_middle.2.1 hl hx : Sub (Component Adj middle a) leftSide)
    rw [left_card] at h
    omega
  · have h := card_mono (fun _ hx => reach_stays literal_middle.2.2.1 hr hx : Sub (Component Adj middle a) rightSide)
    rw [right_card] at h
    omega

-- The actual closed neighborhood of a singleton has cardinality four.
theorem single_closed_card (a : V) : card (closedN Adj (Sing a)) = 4 := by
  have he : ∀ v, closedN Adj (Sing a) v ↔ PSDWellSplit13.Union (Sing a) (Adj a) v := by
    intro v
    simp [closedN, Sing, PSDWellSplit13.Union]
  have hd : Disj (Sing a) (Adj a) := by
    intro v hv h
    subst v
    exact literal_checks.2.1 a h
  have hc : card (Adj a) = 3 := by
    unfold card
    rw [count_eq_filter _ _ (adjB a) (by intro v; rfl)]
    exact literal_checks.2.2.1 a
  rw [card_congr he, card_disj hd, card_sing, hc]

theorem one_seed_impossible (D : Pred V) (hD : card D ≤ 1) : ¬ PowerDom D := by
  intro h
  have hc : card (closedN Adj D) ≤ 4 := by
    by_cases nonempty : ∃ a, D a
    · obtain ⟨a,ha⟩ := nonempty
      have he : ∀ v, D v ↔ Sing a v := by
        intro v
        constructor
        · intro hv
          apply Classical.byContradiction
          intro hvn
          have hp : 1 ≤ card (Diff D (Sing a)) := card_pos ⟨v,hv,hvn⟩
          have := card_remove ha
          omega
        · intro hv; subst v; exact ha
      have hc : D = Sing a := funext fun v => propext (he v)
      rw [hc,single_closed_card]
      exact Nat.le_refl _
    · have he : ∀ v, ¬ closedN Adj D v := by
        rintro v (h | ⟨u,hu,_⟩)
        · exact nonempty ⟨v,h⟩
        · exact nonempty ⟨u,hu⟩
      rw [card_empty he]
      decide
  obtain ⟨S,hS,hSmall⟩ := psd_frontier symmetric (std_to_psd h)
  have hh : card S ≤ 5 := by omega
  rw [←hS] at hSmall
  exact no_small_separator S hh hSmall

-- Connectedness of the entire literal graph, including both caps.
def attachVertex (v : V) : V :=
  if v.val < 138 then v else if v.val = 138 then 0 else if v.val = 139 then 3 else
  if v.val = 140 then 132 else 135

def attachLane (v : V) : Fin 6 := ⟨col (attachVertex v), Nat.mod_lt _ (by decide)⟩

theorem attach_check : ∀ v : V,
    lane (attachLane v) (attachVertex v) ∧ (v=attachVertex v ∨ Adj v (attachVertex v)) := by decide

theorem connected_all : Connected Adj (fun _ : V => True) := by
  obtain ⟨a, _, ha⟩ := literal_checks.2.2.2.2.2.2.2 (0 : Fin 6) (0 : Fin 11)
  have allToA : ∀ v : V, Reach Adj (fun _ => True) v a := by
    intro v
    obtain ⟨hL,hA⟩ := attach_check v
    let w := attachVertex v
    let i := attachLane v
    obtain ⟨x,hxL,hxB⟩ := literal_checks.2.2.2.2.2.2.2 i (0 : Fin 11)
    have h1 : Reach Adj (fun _ => True) v w := by
      rcases hA with he | he
      · change v=w at he
        rw [←he]
        exact Reach.refl _ trivial
      · exact Reach.step (Reach.refl _ trivial) he trivial
    have h2 := Reach.mono (lane_conn i w x hL hxL) (fun _ _ => True.intro)
    have h3 := Reach.mono (block_conn (0 : Fin 11) x a hxB ha) (fun _ _ => True.intro)
    exact Reach.trans h1 (Reach.trans h2 h3)
  intro x y _ _
  exact Reach.trans (allToA x) (Reach.symm symmetric (allToA y))

-- A size-six ordinary zero-forcing set: omit one initial cap neighbor per
-- seed, restore those two vertices, then perform the already checked sweep.
def zStart (v : V) : Bool := v.val = 0 || v.val = 1 || v.val = 3 || v.val = 4 || v.val = 138 || v.val = 139

def zMid := extendB zStart (2 : V)
def zFull := extendB zMid (5 : V)

theorem literal_zstart :
    stepOK zStart (138 : V) (2 : V) = true ∧
    stepOK zMid (139 : V) (5 : V) = true ∧
    (∀ x : V, zFull x = stageB 0 x) ∧
    ((List.finRange 142).filter zStart).length = 6 := by decide

theorem eq_extend (B : V → Bool) (v : V) :
    (fun x => extendB B v x = true) = PSDWellSplit13.Union (fun x => B x = true) (Sing v) := by
  funext x
  simp [extendB, PSDWellSplit13.Union, Sing]

theorem six_zero_force : ∃ B : Pred V, card B = 6 ∧ StdTrace Adj B := by
  refine ⟨fun x => zStart x = true, ?_, ?_⟩
  · unfold card
    rw [count_eq_filter _ _ zStart (fun _ => Iff.rfl)]
    exact literal_zstart.2.2.2
  · apply StdTrace.step (stepOK_sound zStart 138 2 literal_zstart.1)
    rw [← eq_extend]
    change StdTrace Adj (fun x => zMid x = true)
    apply StdTrace.step (stepOK_sound zMid 139 5 literal_zstart.2.1)
    rw [← eq_extend]
    change StdTrace Adj (fun x => zFull x = true)
    have e : zFull = stageB 0 := funext literal_zstart.2.2.1
    rw [e]
    exact stage_trace 0 (by decide)

theorem no_small_psd (B : Pred V) (hB : card B ≤ 5) : ¬ Trace Adj B := by
  intro h
  obtain ⟨S,hs,hS⟩ := psd_frontier symmetric h
  have hsmall : card S ≤ 5 := by omega
  rw [←hs] at hS
  exact no_small_separator S hsmall hS

#print axioms family_card
#print axioms hit_count
#print axioms chain_connected
#print axioms literal_checks
#print axioms block_count_literal
#print axioms universal_large_component
#print axioms no_small_separator
#print axioms literal_start
#print axioms literal_stages
#print axioms two_seed_power_dom
#print axioms seeds_card
#print axioms exact_six_separator
#print axioms one_seed_impossible
#print axioms connected_all
#print axioms literal_zstart
#print axioms six_zero_force
#print axioms no_small_psd

end
end CubicCylinder13
