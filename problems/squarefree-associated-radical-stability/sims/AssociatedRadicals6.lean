import Std

namespace AssociatedRadicals6

abbrev V := Fin 5
abbrev Demand := V → Nat
abbrev Color := V → Bool

def next (v : V) : V := ⟨(v.val + 1) % 5, Nat.mod_lt _ (by decide)⟩

def sum5 (f : V → Nat) : Nat := f 0 + f 1 + f 2 + f 3 + f 4

def edgeMax (b : Demand) : Nat :=
  max (b 0 + b 1) (max (b 1 + b 2) (max (b 2 + b 3) (max (b 3 + b 4) (b 4 + b 0))))

def Indep (c : Color) : Prop := ∀ v : V, ¬ (c v = true ∧ c (next v) = true)

def countAt (cs : List Color) (v : V) : Nat := cs.countP (fun c => c v)

def Schedule (b : Demand) (cs : List Color) : Prop :=
  (∀ c ∈ cs, Indep c) ∧ ∀ v, b v ≤ countAt cs v

def Colorable (b : Demand) (s : Nat) : Prop :=
  ∃ cs : List Color, cs.length ≤ s ∧ Schedule b cs

theorem fin5_cases (v : V) : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 := by
  have hv : v.val = 0 ∨ v.val = 1 ∨ v.val = 2 ∨ v.val = 3 ∨ v.val = 4 := by
    have := v.isLt
    omega
  rcases hv with h | h | h | h | h
  · exact Or.inl (Fin.ext h)
  · exact Or.inr (Or.inl (Fin.ext h))
  · exact Or.inr (Or.inr (Or.inl (Fin.ext h)))
  · exact Or.inr (Or.inr (Or.inr (Or.inl (Fin.ext h))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Fin.ext h))))

theorem next0 : next 0 = 1 := by decide
theorem next1 : next 1 = 2 := by decide
theorem next2 : next 2 = 3 := by decide
theorem next3 : next 3 = 4 := by decide
theorem next4 : next 4 = 0 := by decide

theorem edge_le_max (b : Demand) (v : V) : b v + b (next v) ≤ edgeMax b := by
  rcases fin5_cases v with h | h | h | h | h <;> subst v <;>
    simp [next0, next1, next2, next3, next4, edgeMax] <;> omega

theorem vertex_le_max (b : Demand) (v : V) : b v ≤ edgeMax b := by
  have h := edge_le_max b v
  omega

theorem max_attained (b : Demand) : ∃ v, b v + b (next v) = edgeMax b := by
  unfold edgeMax
  have h : ∀ (a b : Nat), max a b = a ∨ max a b = b := by omega
  rcases h (b 0 + b 1) (max (b 1 + b 2) (max (b 2 + b 3) (max (b 3 + b 4) (b 4 + b 0)))) with h0 | h0
  · exact ⟨0, by simpa [next0] using h0.symm⟩
  rw [h0]
  rcases h (b 1 + b 2) (max (b 2 + b 3) (max (b 3 + b 4) (b 4 + b 0))) with h1 | h1
  · exact ⟨1, by simpa [next1] using h1.symm⟩
  rw [h1]
  rcases h (b 2 + b 3) (max (b 3 + b 4) (b 4 + b 0)) with h2 | h2
  · exact ⟨2, by simpa [next2] using h2.symm⟩
  rw [h2]
  rcases h (b 3 + b 4) (b 4 + b 0) with h3 | h3
  · exact ⟨3, by simpa [next3] using h3.symm⟩
  · exact ⟨4, by simpa [next4] using h3.symm⟩

theorem indep_card (c : Color) (h : Indep c) :
    sum5 (fun v => if c v then 1 else 0) ≤ 2 := by
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  have h3 := h 3
  have h4 := h 4
  simp only [next0, next1, next2, next3, next4] at h0 h1 h2 h3 h4
  cases e0 : c 0 <;> cases e1 : c 1 <;> cases e2 : c 2 <;> cases e3 : c 3 <;> cases e4 : c 4 <;>
    simp [sum5, e0, e1, e2, e3, e4] at *

theorem sum5_mono {f g : Demand} (h : ∀ v, f v ≤ g v) : sum5 f ≤ sum5 g := by
  have h0 := h 0; have h1 := h 1; have h2 := h 2; have h3 := h 3; have h4 := h 4
  unfold sum5
  omega

theorem sum5_add (f g : Demand) : sum5 (fun v => f v + g v) = sum5 f + sum5 g := by
  simp only [sum5]
  omega

theorem countAt_cons (c : Color) (cs : List Color) (v : V) :
    countAt (c :: cs) v = (if c v then 1 else 0) + countAt cs v := by
  cases h : c v <;> simp [countAt, h, Nat.add_comm]

theorem countAt_append (cs ds : List Color) (v : V) :
    countAt (cs ++ ds) v = countAt cs v + countAt ds v := by
  simp [countAt, List.countP_append]

theorem schedule_append {b d : Demand} {cs ds : List Color}
    (hc : Schedule b cs) (hd : Schedule d ds) :
    Schedule (fun v => b v + d v) (cs ++ ds) := by
  constructor
  · intro c hm
    rcases List.mem_append.mp hm with hm | hm
    · exact hc.1 c hm
    · exact hd.1 c hm
  · intro v
    rw [countAt_append]
    exact Nat.add_le_add (hc.2 v) (hd.2 v)

theorem colorable_add {b d : Demand} {s t : Nat} (hb : Colorable b s) (hd : Colorable d t) :
    Colorable (fun v => b v + d v) (s+t) := by
  obtain ⟨cs, hcs, hc⟩ := hb
  obtain ⟨ds, hds, hd⟩ := hd
  exact ⟨cs++ds, by simpa using Nat.add_le_add hcs hds, schedule_append hc hd⟩

theorem colorable_mono {b d : Demand} {s t : Nat}
    (h : Colorable b s) (hd : ∀ v, d v ≤ b v) (hs : s ≤ t) : Colorable d t := by
  obtain ⟨cs, hcs, hc⟩ := h
  exact ⟨cs, Nat.le_trans hcs hs, hc.1, fun v => Nat.le_trans (hd v) (hc.2 v)⟩

theorem schedule_edge_bound {b : Demand} {cs : List Color} (h : Schedule b cs) (v : V) :
    b v + b (next v) ≤ cs.length := by
  have aux : ∀ ds : List Color, (∀ c ∈ ds, Indep c) → countAt ds v + countAt ds (next v) ≤ ds.length := by
    intro ds hi
    induction ds with
    | nil => simp [countAt]
    | cons c ds ih =>
      have hc := hi c (List.mem_cons_self)
      have hds := ih (fun a ha => hi a (List.mem_cons_of_mem _ ha))
      have hnot := hc v
      rw [countAt_cons, countAt_cons]
      simp only [List.length_cons]
      cases e0 : c v <;> cases e1 : c (next v) <;> simp [e0, e1] at * <;> omega
  exact Nat.le_trans (Nat.add_le_add (h.2 v) (h.2 (next v))) (aux cs h.1)

theorem schedule_mass_bound {b : Demand} {cs : List Color} (h : Schedule b cs) :
    sum5 b ≤ 2 * cs.length := by
  have aux : ∀ ds : List Color, (∀ c ∈ ds, Indep c) → sum5 (countAt ds) ≤ 2 * ds.length := by
    intro ds hi
    induction ds with
    | nil => simp [sum5, countAt]
    | cons c ds ih =>
      have hc := indep_card c (hi c List.mem_cons_self)
      have hds := ih (fun a ha => hi a (List.mem_cons_of_mem _ ha))
      have heq : countAt (c :: ds) = (fun v => (if c v then 1 else 0) + countAt ds v) := by
        funext v; exact countAt_cons c ds v
      rw [heq, sum5_add]
      simp only [List.length_cons]
      omega
  exact Nat.le_trans (sum5_mono h.2) (aux cs h.1)

-- A zero-demand vertex cuts the cycle into a bipartite path. Use initial
-- color intervals on one side and terminal intervals on the other.
def side (z v : V) : Bool := decide (v = next z ∨ v = next (next (next z)))

theorem side_flip : ∀ z v : V, v ≠ z → next v ≠ z → side z v ≠ side z (next v) := by decide

def intervalColor (z : V) (b : Demand) (m j : Nat) : Color :=
  fun v => if side z v then decide (j < b v) else decide (m ≤ j + b v)

theorem count_prefix (m t : Nat) :
    (List.range m).countP (fun j => decide (j < t)) = min m t := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [List.range_succ, List.countP_append, ih]
    by_cases h : m < t <;> simp [h] <;> omega

theorem count_suffix (m t : Nat) :
    (List.range m).countP (fun j => decide (t ≤ j)) = m - t := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [List.range_succ, List.countP_append, ih]
    by_cases h : t ≤ m <;> simp [h] <;> omega

theorem zero_colorable (b : Demand) (z : V) (hz : b z = 0) : Colorable b (edgeMax b) := by
  let m := edgeMax b
  let cs := (List.range m).map (intervalColor z b m)
  refine ⟨cs, by simp [cs,m], ?_, ?_⟩
  · intro c hc
    obtain ⟨j, hj, rfl⟩ := List.mem_map.mp hc
    have hjm : j < m := List.mem_range.mp hj
    intro v h
    have hsum : b v + b (next v) ≤ m := edge_le_max b v
    have hzero : intervalColor z b m j z = false := by
      cases e : side z z <;> simp [intervalColor, e, hz, Nat.not_le.mpr hjm]
    by_cases e0 : v = z
    · exact Bool.false_ne_true (hzero.symm.trans (e0 ▸ h.1))
    by_cases e1 : next v = z
    · exact Bool.false_ne_true (hzero.symm.trans (e1 ▸ h.2))
    have hflip := side_flip z v e0 e1
    cases s0 : side z v <;> cases s1 : side z (next v) <;>
      simp [s0, s1, intervalColor] at hflip h <;> omega
  · intro v
    have hb : b v ≤ m := vertex_le_max b v
    unfold countAt
    dsimp [cs]
    rw [List.countP_map]
    by_cases hside : side z v = true
    · simp [Function.comp_def, intervalColor, hside, count_prefix, Nat.min_eq_right hb]
    · have hfalse : side z v = false := by cases h : side z v <;> simp_all
      have heq : (fun j : Nat => decide (m ≤ j + b v)) = (fun j : Nat => decide (m - b v ≤ j)) := by
        funext j
        by_cases h : m ≤ j + b v
        · have h' : m - b v ≤ j := by omega
          simp [h, h']
        · have h' : ¬ m - b v ≤ j := by omega
          simp [h, h']
      simp only [Function.comp_def, intervalColor, hfalse, Bool.false_eq_true, ite_false]
      rw [heq, count_suffix]
      omega

def pairColor (i j : V) : Color := fun v => decide (v = i ∨ v = j)

def oneColors : List Color := [pairColor 0 2, pairColor 1 3, pairColor 4 4]
def twoColors : List Color := [pairColor 0 2, pairColor 1 3, pairColor 2 4, pairColor 3 0, pairColor 4 1]

theorem oneSchedule : Colorable (fun _ => 1) 3 := by
  refine ⟨oneColors, by decide, ?_, ?_⟩
  · intro c hc
    simp [oneColors] at hc
    rcases hc with rfl | rfl | rfl <;> (unfold Indep; decide)
  · intro v
    rcases fin5_cases v with h | h | h | h | h <;> subst v <;> decide

theorem twoSchedule : Colorable (fun _ => 2) 5 := by
  refine ⟨twoColors, by decide, ?_, ?_⟩
  · intro c hc
    simp [twoColors] at hc
    rcases hc with rfl | rfl | rfl | rfl | rfl <;> (unfold Indep; decide)
  · intro v
    rcases fin5_cases v with h | h | h | h | h <;> subst v <;> decide

theorem edgeMax_sub (b : Demand) (t : Nat) (h : ∀ v, t ≤ b v) :
    edgeMax (fun v => b v - t) + 2*t = edgeMax b := by
  obtain ⟨v,hv⟩ := max_attained b
  obtain ⟨w,hw⟩ := max_attained (fun v => b v - t)
  have hv' := edge_le_max (fun v => b v-t) v
  have hw' := edge_le_max b w
  have h0 := h v; have h1 := h (next v); have h2 := h w; have h3 := h (next w)
  omega

def B (m : Nat) : Nat := (5*m+2)/4

theorem B_ineq (m : Nat) : 4 * B m ≤ 5 * m + 2 := by unfold B; omega

theorem cycle_bound (b : Demand) : Colorable b (B (edgeMax b)) := by
  by_cases h0 : ∃ z, b z = 0
  · obtain ⟨z,hz⟩ := h0
    exact colorable_mono (zero_colorable b z hz) (fun _ => Nat.le_refl _) (by unfold B; omega)
  have hpos : ∀ v, 1 ≤ b v := by
    intro v
    by_cases hv : 1 ≤ b v
    · exact hv
    · exact False.elim (h0 ⟨v, by omega⟩)
  by_cases h1 : ∃ z, b z = 1
  · obtain ⟨z,hz⟩ := h1
    let d : Demand := fun v => b v - 1
    have hd : d z = 0 := by simp [d,hz]
    have hm : edgeMax d + 2 = edgeMax b := by simpa [d] using edgeMax_sub b 1 hpos
    have hc := colorable_add (zero_colorable d z hd) oneSchedule
    apply colorable_mono hc
    · intro v
      have := hpos v
      dsimp [d]
      omega
    · unfold B
      omega
  · have htwo : ∀ v, 2 ≤ b v := by
      intro v
      have hp := hpos v
      by_cases hv : 2 ≤ b v
      · exact hv
      · exact False.elim (h1 ⟨v, by omega⟩)
    let d : Demand := fun v => b v - 2
    have hm : edgeMax d + 4 = edgeMax b := by simpa [d] using edgeMax_sub b 2 htwo
    have hc := colorable_add (cycle_bound d) twoSchedule
    apply colorable_mono hc
    · intro v
      have := htwo v
      dsimp [d]
      omega
    · unfold B
      omega
termination_by b 0
decreasing_by
  have := htwo 0
  omega


abbrev Demand25 := V → Demand

-- In a join, different cycles must use disjoint sets of colors.
def JoinColorable (b : Demand25) (s : Nat) : Prop :=
  ∃ cs : V → List Color, sum5 (fun i => (cs i).length) ≤ s ∧ ∀ i, Schedule (b i) (cs i)

def edgeRestriction (b : Demand25) (e : V → V) : Demand25 :=
  fun i v => if v = e i ∨ v = next (e i) then b i v else 0

def omitCycle (b : Demand25) (j : V) : Demand25 :=
  fun i v => if i = j then 0 else b i v

def omitVal (f : Demand) (j : V) : Demand := fun i => if i = j then 0 else f i

def Shape (b : Demand25) (s : Nat) : Prop :=
  (∀ e : V → V, JoinColorable (edgeRestriction b e) s) ∧
  (∀ j : V, ¬ JoinColorable (omitCycle b j) s)

theorem sum5_omit (f : Demand) (j : V) : sum5 (omitVal f j) + f j = sum5 f := by
  rcases fin5_cases j with h | h | h | h | h <;> subst j <;> simp [sum5, omitVal] <;> omega

theorem join_of_bounds {b : Demand25} {s : Nat} {f : Demand}
    (hc : ∀ i, Colorable (b i) (f i)) (hs : sum5 f ≤ s) : JoinColorable b s := by
  classical
  let cs : V → List Color := fun i => Classical.choose (hc i)
  have hcs : ∀ i, (cs i).length ≤ f i ∧ Schedule (b i) (cs i) := fun i => Classical.choose_spec (hc i)
  exact ⟨cs, Nat.le_trans (sum5_mono (fun i => (hcs i).1)) hs, fun i => (hcs i).2⟩

theorem positive_edge_max {b : Demand25} {s : Nat}
    (h : ∀ e : V → V, JoinColorable (edgeRestriction b e) s) : sum5 (fun i => edgeMax (b i)) ≤ s := by
  classical
  let e : V → V := fun i => Classical.choose (max_attained (b i))
  have he : ∀ i, b i (e i) + b i (next (e i)) = edgeMax (b i) := fun i => Classical.choose_spec (max_attained (b i))
  obtain ⟨cs,hlen,hcs⟩ := h e
  apply Nat.le_trans (sum5_mono ?_) hlen
  intro i
  have hlocal := schedule_edge_bound (hcs i) (e i)
  simp [edgeRestriction] at hlocal
  rw [← he i]
  exact hlocal

theorem zeroSchedule : Colorable (fun _ => 0) 0 := by
  refine ⟨[], by simp, ?_, ?_⟩
  · simp
  · intro v; simp [countAt]

theorem negative_budget {b : Demand25} {s : Nat} {j : V}
    (h : ¬ JoinColorable (omitCycle b j) s) :
    s < sum5 (omitVal (fun i => B (edgeMax (b i))) j) := by
  by_cases hs : sum5 (omitVal (fun i => B (edgeMax (b i))) j) ≤ s
  · exfalso
    apply h
    apply join_of_bounds (f := omitVal (fun i => B (edgeMax (b i))) j) _ hs
    intro i
    by_cases hi : i = j
    · have heq : omitCycle b j i = (fun _ => 0) := by
        funext v; simp [omitCycle, hi]
      rw [heq]
      simpa [omitVal, hi] using zeroSchedule
    · have heq : omitCycle b j i = b i := by
        funext v; simp [omitCycle, hi]
      rw [heq]
      simpa [omitVal, hi] using cycle_bound (b i)
  · omega

-- Pure integer obstruction. No search bounds or numerical assumptions.
theorem modular_obstruction (M F : Demand) (k : Nat)
    (hm : sum5 M ≤ 20*k) (hf : ∀ i, 4*F i ≤ 5*M i+2)
    (hn : ∀ j, 20*k < sum5 (omitVal F j)) : False := by
  have h0 := hf 0; have h1 := hf 1; have h2 := hf 2; have h3 := hf 3; have h4 := hf 4
  have hneg : ∀ j, 20*k + F j < sum5 F := by
    intro j
    have h := hn j
    have h' := sum5_omit F j
    omega
  have g0 := hneg 0; have g1 := hneg 1; have g2 := hneg 2; have g3 := hneg 3; have g4 := hneg 4
  have ht : sum5 F = 25*k+2 := by
    unfold sum5 at hm g0 g1 g2 g3 g4 ⊢
    omega
  have hbound : ∀ i, F i ≤ M i+k := by
    intro i
    have hfi := hf i
    have hni := hneg i
    omega
  have hsum := sum5_mono hbound
  have heq : sum5 (fun i => M i+k) = sum5 M + 5*k := by
    simp only [sum5]; omega
  omega

theorem no_shape_multiples20 (k : Nat) (b : Demand25) : ¬ Shape b (20*k) := by
  intro h
  exact modular_obstruction (fun i => edgeMax (b i)) (fun i => B (edgeMax (b i))) k
    (positive_edge_max h.1) (fun i => B_ineq (edgeMax (b i))) (fun j => negative_budget (h.2 j))

theorem next2_distinct : ∀ v : V, next (next v) ≠ v ∧ next (next v) ≠ next v := by decide

theorem uniform_edge_colorable (d : Nat) (e : V) :
    Colorable (fun v => if v = e ∨ v = next e then d else 0) (2*d) := by
  let b : Demand := fun v => if v = e ∨ v = next e then d else 0
  have hz : b (next (next e)) = 0 := by
    have h := next2_distinct e
    simp [b, h.1, h.2]
  have hm : edgeMax b ≤ 2*d := by
    obtain ⟨v,hv⟩ := max_attained b
    have hbound : ∀ w, b w ≤ d := by
      intro w
      dsimp [b]
      split <;> omega
    have h0 := hbound v; have h1 := hbound (next v)
    omega
  exact colorable_mono (zero_colorable b (next (next e)) hz) (fun _ => Nat.le_refl _) hm

theorem shape_odd (k : Nat) : Shape (fun _ _ => 2*k+1) (20*k+10) := by
  constructor
  · intro e
    apply join_of_bounds (f := fun _ => 2*(2*k+1))
    · intro i
      exact uniform_edge_colorable (2*k+1) (e i)
    · simp [sum5]; omega
  · intro j h
    obtain ⟨cs,hlen,hcs⟩ := h
    have hb : ∀ i, i ≠ j → 5*k+3 ≤ (cs i).length := by
      intro i hij
      have hm := schedule_mass_bound (hcs i)
      simp [omitCycle, hij, sum5] at hm
      omega
    have hpoint : ∀ i, omitVal (fun _ => 5*k+3) j i ≤ (cs i).length := by
      intro i
      by_cases hi : i = j
      · simp [omitVal, hi]
      · simpa [omitVal, hi] using hb i hi
    have hsum := sum5_mono hpoint
    have ht := sum5_omit (fun _ => 5*k+3) j
    have heq : sum5 (fun _ => 5*k+3) = 25*k+15 := by simp [sum5]; omega
    omega

#print axioms cycle_bound
#print axioms positive_edge_max
#print axioms negative_budget
#print axioms modular_obstruction
#print axioms no_shape_multiples20
#print axioms shape_odd

end AssociatedRadicals6
