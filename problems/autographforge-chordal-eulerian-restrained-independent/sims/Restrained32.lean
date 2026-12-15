import Std

namespace Restrained32

variable {V : Type} (adj : V → V → Prop)

def Independent (s : V → Prop) : Prop :=
  ∀ x y, s x → s y → ¬ adj x y

def Dominating (s : V → Prop) : Prop :=
  ∀ v, ¬ s v → ∃ w, s w ∧ adj v w

def Restrained (s : V → Prop) : Prop :=
  Dominating adj s ∧ ∀ v, ¬ s v → ∃ w, ¬ s w ∧ adj v w

def TriangleCovered : Prop :=
  ∀ v, (∃ w, adj v w) → ∃ x y, adj v x ∧ adj v y ∧ adj x y

def AllIndependentDominatingRestrained : Prop :=
  ∀ s, Independent adj s → Dominating adj s → Restrained adj s

theorem triangle_transfer (h : TriangleCovered adj) :
    AllIndependentDominatingRestrained adj := by
  intro s hi hd
  refine ⟨hd, ?_⟩
  intro v hv
  obtain ⟨w, _, ha⟩ := hd v hv
  obtain ⟨x, y, hx, hy, hxy⟩ := h v ⟨w, ha⟩
  classical
  by_cases hs : s x
  · exact ⟨y, fun hsy => hi x y hs hsy hxy, hy⟩
  · exact ⟨x, hs, hx⟩

-- A finite universe is represented by a list covering all vertices. No
-- decidable equality assumption is needed for the noncomputable proof.
theorem independent_extension_on_list
    (sym : ∀ x y, adj x y → adj y x)
    (irr : ∀ x, ¬ adj x x)
    (vs : List V) (s : V → Prop) (hi : Independent adj s) :
    ∃ t : V → Prop, Independent adj t ∧ (∀ x, s x → t x) ∧
      (∀ v, v ∈ vs → t v ∨ ∃ w, t w ∧ adj v w) := by
  classical
  induction vs generalizing s with
  | nil => exact ⟨s, hi, fun _ h => h, by simp⟩
  | cons v vs ih =>
    by_cases h : ∃ w, s w ∧ adj v w
    · obtain ⟨t, ht, hst, hdom⟩ := ih s hi
      refine ⟨t, ht, hst, ?_⟩
      intro x hx
      rcases List.mem_cons.mp hx with hx | hx
      · subst x
        obtain ⟨w, hw, ha⟩ := h
        exact Or.inr ⟨w, hst w hw, ha⟩
      · exact hdom x hx
    · let u : V → Prop := fun x => s x ∨ x = v
      have hu : Independent adj u := by
        intro x y hx hy ha
        rcases hx with hx | hx <;> rcases hy with hy | hy
        · exact hi x y hx hy ha
        · subst y
          exact h ⟨x, hx, sym x v ha⟩
        · subst x
          exact h ⟨y, hy, ha⟩
        · subst x; subst y
          exact irr v ha
      obtain ⟨t, ht, hut, hdom⟩ := ih u hu
      refine ⟨t, ht, fun x hx => hut x (Or.inl hx), ?_⟩
      intro x hx
      rcases List.mem_cons.mp hx with hx | hx
      · subst x
        exact Or.inl (hut v (Or.inr rfl))
      · exact hdom x hx

theorem independent_dominating_extension
    (sym : ∀ x y, adj x y → adj y x)
    (irr : ∀ x, ¬ adj x x)
    (vs : List V) (cover : ∀ v, v ∈ vs)
    (s : V → Prop) (hi : Independent adj s) :
    ∃ t : V → Prop, Independent adj t ∧ Dominating adj t ∧
      (∀ x, s x → t x) := by
  obtain ⟨t, ht, hst, hdom⟩ := independent_extension_on_list adj sym irr vs s hi
  refine ⟨t, ht, ?_, hst⟩
  intro v hv
  rcases hdom v (cover v) with hin | hout
  · exact False.elim (hv hin)
  · exact hout

theorem characterization
    (sym : ∀ x y, adj x y → adj y x)
    (irr : ∀ x, ¬ adj x x)
    (vs : List V) (cover : ∀ v, v ∈ vs) :
    AllIndependentDominatingRestrained adj ↔ TriangleCovered adj := by
  constructor
  · intro h v hnoniso
    classical
    by_cases ht : ∃ x y, adj v x ∧ adj v y ∧ adj x y
    · exact ht
    exfalso
    have hi : Independent adj (adj v) := by
      intro x y hx hy hxy
      exact ht ⟨x, y, hx, hy, hxy⟩
    obtain ⟨s, hs, hd, he⟩ := independent_dominating_extension adj sym irr vs cover (adj v) hi
    obtain ⟨w, hw⟩ := hnoniso
    have hv : ¬ s v := fun hv => hs v w hv (he w hw) hw
    obtain ⟨z, hz, ha⟩ := (h s hs hd).2 v hv
    exact hz (he z ha)
  · exact triangle_transfer adj

-- The exact set-system inclusion is stronger than the comparison of minima.
-- In particular, if every independent dominating set is restrained, its
-- minimum cardinality is an upper bound on the restrained domination number.
theorem independent_is_restrained_of_triangle_cover
    (h : TriangleCovered adj) (s : V → Prop)
    (hi : Independent adj s) (hd : Dominating adj s) : Restrained adj s :=
  triangle_transfer adj h s hi hd

#print axioms characterization
#print axioms independent_is_restrained_of_triangle_cover

-- A simple cycle through v is encoded by its other vertices, in order.
-- In this encoding there are exactly p.length + 1 vertices on the cycle.
structure CycleAt (v : V) (p : List V) : Prop where
  long : 2 ≤ p.length
  nodup : p.Nodup
  avoid : v ∉ p
  first : adj v (p[0]'(by omega))
  last : adj v (p[p.length-1]'(by omega))
  consecutive : ∀ i (hi : i+1 < p.length),
    adj (p[i]'(by omega)) p[i+1]

def Chordal : Prop :=
  ∀ v p, CycleAt adj v p → 3 ≤ p.length →
    (∀ i j (hi : i < p.length) (hj : j < p.length),
      i < j → adj p[i] p[j] → j = i+1) →
    (∀ i (hi : i < p.length), adj v p[i] → i = 0 ∨ i+1 = p.length) → False

theorem cycle_prefix (v : V) (p : List V) (h : CycleAt adj v p)
    (i : Nat) (hi : i < p.length) (hpos : 0 < i) (hvi : adj v p[i]) :
    CycleAt adj v (p.take (i+1)) := by
  have hl : (p.take (i+1)).length = i+1 := by
    rw [List.length_take, Nat.min_eq_left (by omega)]
  refine ⟨by omega, (List.take_sublist _ _).nodup h.nodup, ?_, ?_, ?_, ?_⟩
  · intro hm
    exact h.avoid ((List.take_sublist _ _).mem hm)
  · simpa only [List.getElem_take] using h.first
  · simp only [List.getElem_take, hl]
    simpa using hvi
  · intro j hj
    simp only [List.getElem_take]
    exact h.consecutive j (by omega)

theorem cycle_shortcut (v : V) (p : List V) (h : CycleAt adj v p)
    (i j : Nat) (hij : i+1 < j) (hj : j < p.length)
    (ha : adj (p[i]'(by omega)) p[j]) :
    ∃ q, CycleAt adj v q ∧ q.length < p.length := by
  let a := p.take (i+1)
  let b := p.drop j
  let q := a ++ b
  have hla : a.length = i+1 := by
    simp only [a, List.length_take]
    exact Nat.min_eq_left (by omega)
  have hlb : b.length = p.length-j := by simp [b]
  have hlq : q.length = i+1 + (p.length-j) := by simp [q,hla,hlb]
  have hsub : q.Sublist p := by
    have hs : a.Sublist (p.take j) := by
      have ht := List.take_sublist (i+1) (p.take j)
      rw [List.take_take, Nat.min_eq_left (by omega)] at ht
      exact ht
    have ht := hs.append (List.Sublist.refl b)
    change q.Sublist (p.take j ++ p.drop j) at ht
    rwa [List.take_append_drop] at ht
  refine ⟨q, ⟨by omega, hsub.nodup h.nodup, ?_, ?_, ?_, ?_⟩, by omega⟩
  · exact fun hm => h.avoid (hsub.mem hm)
  · change adj v ((a ++ b)[0]'(by change 0 < q.length; omega))
    rw [List.getElem_append_left (by omega : 0 < a.length)]
    simpa only [a,List.getElem_take] using h.first
  · change adj v ((a ++ b)[q.length-1]'(by change q.length-1 < q.length; omega))
    rw [List.getElem_append_right (by omega : a.length ≤ q.length-1)]
    simp only [b,List.getElem_drop]
    have he : j+(q.length-1-a.length) = p.length-1 := by omega
    simp only [he]
    exact h.last
  · intro k hk
    change adj ((a ++ b)[k]'(by change k < q.length; omega))
      ((a ++ b)[k+1]'(by change k+1 < q.length; omega))
    by_cases hleft : k+1 < a.length
    · rw [List.getElem_append_left (by omega : k < a.length),
        List.getElem_append_left hleft]
      simp only [a,List.getElem_take]
      exact h.consecutive k (by omega)
    by_cases hright : a.length ≤ k
    · rw [List.getElem_append_right hright,
        List.getElem_append_right (by omega : a.length ≤ k+1)]
      simp only [b,List.getElem_drop]
      have he : j+(k+1-a.length) = j+(k-a.length)+1 := by omega
      simp only [he]
      exact h.consecutive _ (by omega)
    · rw [List.getElem_append_left (by omega : k < a.length),
        List.getElem_append_right (by omega : a.length ≤ k+1)]
      simp only [a,b,List.getElem_take,List.getElem_drop]
      have he1 : k = i := by omega
      have hlen : (p.take (i+1)).length = i+1 := hla
      simpa only [he1,hlen,Nat.sub_self,Nat.add_zero] using ha

-- A shortest simple cycle through v has no chord. This argument explicitly
-- shortcuts either a chord internal to the other vertices or a chord at v.
theorem triangle_of_chordal_cycle (hc : Chordal adj) (v : V)
    (p : List V) (hp : CycleAt adj v p) :
    ∃ x y, adj v x ∧ adj v y ∧ adj x y := by
  classical
  by_cases ht : ∃ x y, adj v x ∧ adj v y ∧ adj x y
  · exact ht
  exfalso
  have bad : ∀ n : Nat, ∀ q : List V, q.length = n → ¬ CycleAt adj v q := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro q hq hcy
      have hl := hcy.long
      by_cases htwo : q.length = 2
      · have he : q.length-1 = 1 := by omega
        have ha := hcy.last
        simp only [he] at ha
        exact ht ⟨(q[0]'(by omega)), (q[1]'(by omega)), hcy.first, ha,
          hcy.consecutive 0 (by omega)⟩
      apply hc v q hcy (by omega)
      · intro i j hi hj hij ha
        by_cases he : j = i+1
        · exact he
        obtain ⟨r, hr, hsmall⟩ := cycle_shortcut adj v q hcy i j (by omega) hj ha
        exact False.elim (ih r.length (by omega) r rfl hr)
      · intro i hi ha
        by_cases he : i=0 ∨ i+1=q.length
        · exact he
        have hr := cycle_prefix adj v q hcy i hi (by omega) ha
        have hsmall : (q.take (i+1)).length < q.length := by
          rw [List.length_take, Nat.min_eq_left (by omega)]
          omega
        exact False.elim (ih (q.take (i+1)).length (by omega) _ rfl hr)
  exact bad p.length p rfl hp

theorem chordal_cyclic_transfer (hc : Chordal adj)
    (hcy : ∀ v, (∃ w, adj v w) → ∃ p, CycleAt adj v p) :
    AllIndependentDominatingRestrained adj := by
  apply triangle_transfer adj
  intro v hv
  obtain ⟨p,hp⟩ := hcy v hv
  exact triangle_of_chordal_cycle adj hc v p hp

#print axioms triangle_of_chordal_cycle
#print axioms chordal_cyclic_transfer


section Parity
variable [DecidableRel adj]

def degreeOn (vs : List V) (x : V) : Nat := vs.countP (fun y => decide (adj x y))

theorem sum_map_plus (xs : List V) (f g : V → Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons,List.sum_cons,ih]; omega

theorem sum_map_even (xs : List V) (f : V → Nat) (h : ∀ x ∈ xs, f x % 2 = 0) :
    (xs.map f).sum % 2 = 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons]
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    omega

theorem sum_indicator (xs : List V) (p : V → Bool) :
    (xs.map (fun x => if p x then (1 : Nat) else 0)).sum = xs.countP p := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons,List.sum_cons,List.countP_cons,ih]; omega

theorem internal_degree_even (sym : ∀ x y, adj x y → adj y x)
    (irr : ∀ x, ¬ adj x x) (xs : List V) :
    (xs.map (degreeOn adj xs)).sum % 2 = 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons,degreeOn,List.countP_cons]
    have hmap : (xs.map (fun u => xs.countP (fun y => decide (adj u y)) +
          if decide (adj u x) = true then 1 else 0)).sum =
        (xs.map (fun u => xs.countP (fun y => decide (adj u y)))).sum +
        (xs.map (fun u => if decide (adj u x) = true then (1 : Nat) else 0)).sum :=
      sum_map_plus xs _ _
    have hmap' : xs.map (degreeOn adj (x::xs)) =
        xs.map (fun u => xs.countP (fun y => decide (adj u y)) +
          if decide (adj u x) = true then 1 else 0) := by
      apply List.map_congr_left
      intro u _
      simp only [degreeOn,List.countP_cons]
    rw [hmap',hmap,sum_indicator]
    have he : xs.countP (fun u => decide (adj u x)) = xs.countP (fun u => decide (adj x u)) := by
      apply List.countP_congr
      intro u _
      simp only [decide_eq_true_eq]
      exact ⟨sym u x, sym x u⟩
    rw [he]
    simp only [decide_eq_true_eq,irr,ite_false,Nat.add_zero]
    change (degreeOn adj xs x + ((xs.map (degreeOn adj xs)).sum + degreeOn adj xs x)) % 2 = 0
    omega

theorem degree_split (xs : List V) (s : V → Bool) (x : V) :
    degreeOn adj xs x = degreeOn adj (xs.filter s) x + degreeOn adj (xs.filter (fun y => !s y)) x := by
  simp only [degreeOn,List.countP_filter]
  induction xs with
  | nil => simp
  | cons y ys ih =>
    simp only [List.countP_cons]
    cases hs : s y <;> cases ha : decide (adj x y) <;> simp [hs,ha] at * <;> omega

theorem count_unique (xs : List V) (nd : xs.Nodup) (x : V) (hx : x ∈ xs)
    (p : V → Bool) (h : ∀ y ∈ xs, p y = true ↔ y = x) : xs.countP p = 1 := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    have hn := List.nodup_cons.mp nd
    by_cases he : y = x
    · subst y
      have hp := (h x (by simp)).mpr rfl
      have hz : ys.countP p = 0 := by
        apply List.countP_eq_zero.mpr
        intro z hz hzp
        have hez := (h z (by simp [hz])).mp hzp
        subst z
        exact hn.1 hz
      simp [hp,hz]
    · have hnot : p y ≠ true := fun hp => he ((h y (by simp)).mp hp)
      have hxt : x ∈ ys := by
        rcases List.mem_cons.mp hx with he' | ht
        · exact False.elim (he he'.symm)
        · exact ht
      have htail := ih hn.2 hxt (fun z hz => h z (by simp [hz]))
      simp [hnot,htail]

-- If a cut has no crossing edges except those incident with one outside
-- vertex, an even-degree graph cannot have exactly one such crossing edge.
theorem cut_second_neighbor
    (sym : ∀ x y, adj x y → adj y x) (irr : ∀ x, ¬ adj x x)
    (vs : List V) (nd : vs.Nodup) (cover : ∀ x, x ∈ vs)
    (even : ∀ x, degreeOn adj vs x % 2 = 0)
    (s : V → Bool) (v x : V) (hv : s v = false) (hx : s x = true)
    (ha : adj x v)
    (hcross : ∀ u w, s u = true → s w = false → adj u w → w = v) :
    ∃ y, s y = true ∧ y ≠ x ∧ adj y v := by
  classical
  by_cases hex : ∃ y, s y = true ∧ y ≠ x ∧ adj y v
  · exact hex
  exfalso
  let ins := vs.filter s
  let outs := vs.filter (fun y => !s y)
  have hndin : ins.Nodup := List.filter_sublist.nodup nd
  have hndout : outs.Nodup := List.filter_sublist.nodup nd
  have hxin : x ∈ ins := List.mem_filter.mpr ⟨cover x,hx⟩
  have hvout : v ∈ outs := List.mem_filter.mpr ⟨cover v,by simp [hv]⟩
  have hinside : ∀ y ∈ ins, s y = true := fun y hy => (List.mem_filter.mp hy).2
  have houtside : ∀ y ∈ outs, s y = false := by
    intro y hy
    have hh := (List.mem_filter.mp hy).2
    simpa using hh
  have hext : ∀ u ∈ ins, degreeOn adj outs u = (if adj u v then 1 else 0) := by
    intro u hu
    by_cases huv : adj u v
    · simp only [huv,ite_true,degreeOn]
      apply count_unique outs hndout v hvout
      intro w hw
      simp only [decide_eq_true_eq]
      exact ⟨hcross u w (hinside u hu) (houtside w hw), by intro h; subst w; exact huv⟩
    · simp only [huv,ite_false,degreeOn]
      apply List.countP_eq_zero.mpr
      intro w hw hwadj
      have h := hcross u w (hinside u hu) (houtside w hw) (of_decide_eq_true hwadj)
      subst w
      exact huv (of_decide_eq_true hwadj)
  have hsum : (ins.map (degreeOn adj vs)).sum =
      (ins.map (degreeOn adj ins)).sum + (ins.map (degreeOn adj outs)).sum := by
    rw [← sum_map_plus]
    exact congrArg List.sum (List.map_congr_left (fun u _ => degree_split adj vs s u))
  have hcrosssum : (ins.map (degreeOn adj outs)).sum = 1 := by
    rw [List.map_congr_left hext]
    -- Use the Boolean indicator so this is the same count in the finite cut.
    have hmap : ins.map (fun u => if adj u v then (1 : Nat) else 0) =
        ins.map (fun u => if decide (adj u v) then (1 : Nat) else 0) := by
      apply List.map_congr_left
      intro u _
      simp only [decide_eq_true_eq]
    rw [hmap,sum_indicator]
    apply count_unique ins hndin x hxin
    intro u hu
    simp only [decide_eq_true_eq]
    constructor
    · intro huv
      by_cases he : u = x
      · exact he
      · exact False.elim (hex ⟨u,hinside u hu,he,huv⟩)
    · intro he; subst u; exact ha
  have hev1 := sum_map_even ins (degreeOn adj vs) (fun u _ => even u)
  have hev2 := internal_degree_even adj sym irr ins
  omega

end Parity


-- Reachability in the graph with v deleted, witnessed by a simple path.
structure PathAvoid (v x y : V) (p : List V) : Prop where
  nonempty : 0 < p.length
  nodup : p.Nodup
  avoid : v ∉ p
  first : (p[0]'(by omega)) = x
  last : (p[p.length-1]'(by omega)) = y
  consecutive : ∀ i (hi : i+1 < p.length),
    adj (p[i]'(by omega)) p[i+1]

theorem singleton_path (v x : V) (hx : x ≠ v) : PathAvoid adj v x x [x] := by
  refine ⟨by simp, by simp, ?_, by simp, by simp, ?_⟩
  · simpa [eq_comm] using hx
  · intro i hi
    simp at hi

theorem path_step (v x y z : V) (p : List V) (hp : PathAvoid adj v x y p)
    (hz : z ≠ v) (ha : adj y z) : ∃ q, PathAvoid adj v x z q := by
  classical
  by_cases hm : z ∈ p
  · obtain ⟨i,hi,he⟩ := List.mem_iff_getElem.mp hm
    have hl : (p.take (i+1)).length = i+1 := by
      rw [List.length_take, Nat.min_eq_left (by omega)]
    refine ⟨p.take (i+1), ⟨by omega, (List.take_sublist _ _).nodup hp.nodup, ?_, ?_, ?_, ?_⟩⟩
    · exact fun h => hp.avoid ((List.take_sublist _ _).mem h)
    · simpa only [List.getElem_take] using hp.first
    · simpa only [List.getElem_take,hl,Nat.add_sub_cancel] using he
    · intro j hj
      simp only [List.getElem_take]
      exact hp.consecutive j (by omega)
  · have hl : (p ++ [z]).length = p.length+1 := by simp
    have hpos := hp.nonempty
    refine ⟨p ++ [z], ⟨by omega, ?_, ?_, ?_, ?_, ?_⟩⟩
    · apply List.nodup_append.mpr
      refine ⟨hp.nodup,by simp,?_⟩
      intro a ha b hb he
      have hbz : b=z := by simpa using hb
      subst b; subst a
      exact hm ha
    · simp [hp.avoid,Ne.symm hz]
    · rw [List.getElem_append_left hpos]
      exact hp.first
    · rw [List.getElem_append_right (by omega : p.length ≤ (p ++ [z]).length-1)]
      simp [hl]
    · intro i hi
      by_cases hlt : i+1 < p.length
      · rw [List.getElem_append_left (by omega : i < p.length), List.getElem_append_left hlt]
        exact hp.consecutive i hlt
      · rw [List.getElem_append_left (by omega : i < p.length),
          List.getElem_append_right (by omega : p.length ≤ i+1)]
        have he : i = p.length-1 := by omega
        have he' : p.length-1+1-p.length = 0 := by omega
        simp only [he,he',List.getElem_cons_zero]
        rw [hp.last]
        exact ha

-- The actual even-degree hypothesis of the original conjecture implies
-- the cycle-cover hypothesis; connectivity is not necessary.
theorem even_degree_cycle_cover [DecidableRel adj]
    (sym : ∀ x y, adj x y → adj y x) (irr : ∀ x, ¬ adj x x)
    (vs : List V) (nd : vs.Nodup) (cover : ∀ x, x ∈ vs)
    (even : ∀ x, degreeOn adj vs x % 2 = 0) :
    ∀ v, (∃ w, adj v w) → ∃ p, CycleAt adj v p := by
  classical
  intro v hv
  obtain ⟨x,hvx⟩ := hv
  have hxv : x ≠ v := by intro he; subst x; exact irr v hvx
  let s : V → Bool := fun y => decide (∃ p, PathAvoid adj v x y p)
  have hvout : s v = false := by
    apply decide_eq_false
    intro h
    obtain ⟨p,hp⟩ := h
    apply hp.avoid
    have hlen := hp.nonempty
    have hm := List.getElem_mem (l:=p) (n:=p.length-1) (by omega)
    rwa [hp.last] at hm
  have hxin : s x = true := by
    apply decide_eq_true
    exact ⟨[x],singleton_path adj v x hxv⟩
  have hcross : ∀ u w, s u = true → s w = false → adj u w → w = v := by
    intro u w hu hw ha
    by_cases h : w = v
    · exact h
    have hu' : ∃ p, PathAvoid adj v x u p := of_decide_eq_true hu
    obtain ⟨p,hp⟩ := hu'
    obtain ⟨q,hq⟩ := path_step adj v x u w p hp h ha
    have hw' : s w = true := decide_eq_true ⟨q,hq⟩
    rw [hw] at hw'
    contradiction
  obtain ⟨y,hy,hyx,hyv⟩ := cut_second_neighbor adj sym irr vs nd cover even s v x hvout hxin (sym v x hvx) hcross
  have hreach : ∃ p, PathAvoid adj v x y p := of_decide_eq_true hy
  obtain ⟨p,hp⟩ := hreach
  have hlen := hp.nonempty
  have htwo : 2 ≤ p.length := by
    by_cases he : p.length = 1
    · have hlast := hp.last
      have hindex : p.length-1 = 0 := by omega
      simp only [hindex] at hlast
      exact False.elim (hyx (hlast.symm.trans hp.first))
    · omega
  refine ⟨p,⟨htwo,hp.nodup,hp.avoid,?_,?_,hp.consecutive⟩⟩
  · rw [hp.first]
    exact hvx
  · rw [hp.last]
    exact sym y v hyv

theorem even_chordal_original [DecidableRel adj]
    (sym : ∀ x y, adj x y → adj y x) (irr : ∀ x, ¬ adj x x)
    (vs : List V) (nd : vs.Nodup) (cover : ∀ x, x ∈ vs)
    (even : ∀ x, degreeOn adj vs x % 2 = 0) (hc : Chordal adj) :
    AllIndependentDominatingRestrained adj :=
  chordal_cyclic_transfer adj hc (even_degree_cycle_cover adj sym irr vs nd cover even)

#print axioms cut_second_neighbor
#print axioms even_degree_cycle_cover
#print axioms even_chordal_original


-- Cardinality on an exhaustive duplicate-free vertex list is exact.
noncomputable def cardOn (vs : List V) (s : V → Prop) : Nat := by
  classical
  exact vs.countP (fun v => decide (s v))

def HasMinimum (vs : List V) (P : (V → Prop) → Prop) (n : Nat) : Prop :=
  (∃ s, P s ∧ cardOn vs s = n) ∧ ∀ s, P s → n ≤ cardOn vs s

theorem nat_has_least (P : Nat → Prop) (h : ∃ n, P n) :
    ∃ n, P n ∧ ∀ m, P m → n ≤ m := by
  classical
  obtain ⟨n,hn⟩ := h
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hsmall : ∃ m, m < n ∧ P m
    · obtain ⟨m,hm,hpm⟩ := hsmall
      exact ih m hm hpm
    · refine ⟨n,hn,?_⟩
      intro m hm
      by_cases hle : n ≤ m
      · exact hle
      · exact False.elim (hsmall ⟨m,by omega,hm⟩)

theorem has_minimum (vs : List V) (P : (V → Prop) → Prop)
    (h : ∃ s, P s) : ∃ n, HasMinimum vs P n := by
  have hcard : ∃ n, ∃ s, P s ∧ cardOn vs s = n := by
    obtain ⟨s,hs⟩ := h
    exact ⟨cardOn vs s,s,hs,rfl⟩
  obtain ⟨n,hn,hmin⟩ := nat_has_least _ hcard
  exact ⟨n,hn,fun s hs => hmin (cardOn vs s) ⟨s,hs,rfl⟩⟩

-- Full literal numerical inequality with existence of both exact minima.
-- This is stronger than the connected nontrivial source statement because
-- we permit disconnected graphs and isolated vertices as well.
theorem original_minima [DecidableRel adj]
    (sym : ∀ x y, adj x y → adj y x) (irr : ∀ x, ¬ adj x x)
    (vs : List V) (nd : vs.Nodup) (cover : ∀ x, x ∈ vs)
    (even : ∀ x, degreeOn adj vs x % 2 = 0) (hc : Chordal adj) :
    ∃ r i, HasMinimum vs (Restrained adj) r ∧
      HasMinimum vs (fun s => Independent adj s ∧ Dominating adj s) i ∧ r ≤ i := by
  have hr : ∃ s, Restrained adj s := by
    refine ⟨fun _ => True, ?_, ?_⟩ <;> intro v hv <;> exact False.elim (hv True.intro)
  have he : Independent adj (fun _ => False) := by
    intro x y hx; exact False.elim hx
  obtain ⟨s,hs,hd,_⟩ := independent_dominating_extension adj sym irr vs cover _ he
  obtain ⟨r,hrmin⟩ := has_minimum vs (Restrained adj) hr
  obtain ⟨i,himin⟩ := has_minimum vs (fun s => Independent adj s ∧ Dominating adj s) ⟨s,hs,hd⟩
  obtain ⟨t,ht,htcard⟩ := himin.1
  have hrt := even_chordal_original adj sym irr vs nd cover even hc t ht.1 ht.2
  refine ⟨r,i,hrmin,himin,?_⟩
  have hb := hrmin.2 t hrt
  omega

#print axioms original_minima

end Restrained32
