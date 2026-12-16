import LarsonClosure101

/-! Capacity identity over integer weights (which includes rational weights
    after common-denominator scaling). The edge-list coefficients are
    nonnegative, the vertex list has no repetitions and enumerates V.
    Optimality/existence of a fractional matching attaining total slack d
    is proved separately by the doubled-network max-flow construction.
    These declarations prove the exact equality conditions, not merely
    finite examples. -/
namespace LarsonCapacity101
variable {V : Type}
abbrev SV (V : Type) := V → Prop

def sm (l : List V) (f : V → Int) : Int := (l.map f).sum

theorem sm_add (l : List V) (f g : V → Int) :
    sm l (fun x => f x + g x) = sm l f + sm l g := by
  induction l with
  | nil => simp [sm]
  | cons a l ih =>
    simp only [sm, List.map_cons, List.sum_cons] at *
    omega

theorem sm_sub (l : List V) (f g : V → Int) :
    sm l (fun x => f x - g x) = sm l f - sm l g := by
  induction l with
  | nil => simp [sm]
  | cons a l ih =>
    simp only [sm, List.map_cons, List.sum_cons] at *
    omega

theorem sm_congr (l : List V) (f g : V → Int) (h : ∀ x ∈ l, f x = g x) :
    sm l f = sm l g := by
  unfold sm
  rw [List.map_congr_left h]

theorem sm_nonneg (l : List V) (f : V → Int) (h : ∀ x ∈ l, 0 ≤ f x) : 0 ≤ sm l f := by
  induction l with
  | nil => simp [sm]
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun x hx => h x (by simp [hx]))
    simp only [sm, List.map_cons, List.sum_cons] at *
    omega

theorem sm_zero_iff (l : List V) (f : V → Int) (h : ∀ x ∈ l, 0 ≤ f x) :
    sm l f = 0 ↔ ∀ x ∈ l, f x = 0 := by
  induction l with
  | nil => simp [sm]
  | cons a l ih =>
    have ha := h a (by simp)
    have hh : ∀ x ∈ l, 0 ≤ f x := fun x hx => h x (by simp [hx])
    have hl := sm_nonneg l f hh
    have he := ih hh
    constructor
    · intro hz x hx
      have hs : f a + sm l f = 0 := by simpa [sm] using hz
      have hza : f a = 0 := by omega
      have hzl : sm l f = 0 := by omega
      rcases List.mem_cons.mp hx with rfl | hx
      · exact hza
      · exact he.mp hzl x hx
    · intro hz
      have hza := hz a (by simp)
      have hzl := he.mpr (fun x hx => hz x (by simp [hx]))
      simp [sm,hza,show (l.map f).sum = 0 from hzl]

noncomputable def take (p : Prop) (c : Int) : Int := by
  classical
  exact if p then c else 0

@[simp] theorem take_true (p : Prop) (c : Int) (h : p) : take p c = c := by
  simp [take,h]
@[simp] theorem take_false (p : Prop) (c : Int) (h : ¬ p) : take p c = 0 := by
  simp [take,h]

theorem take_add (p : Prop) (a b : Int) : take p (a+b) = take p a + take p b := by
  classical
  by_cases h : p <;> simp [h]

theorem take_and (p q : Prop) (c : Int) : take p (take q c) = take (p ∧ q) c := by
  classical
  by_cases hp : p <;> by_cases hq : q <;> simp [hp,hq]

structure Link (V : Type) where
  u : V
  v : V
  cap : Int

def Independent (edge : V → V → Prop) (s : SV V) : Prop :=
  ∀ u v, s u → s v → ¬ edge u v

def Neigh (edge : V → V → Prop) (s : SV V) (v : V) : Prop := ∃ u, s u ∧ edge u v

noncomputable def inc (e : Link V) (s : SV V) : Int :=
  take (s e.u) e.cap + take (s e.v) e.cap

noncomputable def wgt (slack : V → Int) (links : List (Link V)) (v : V) : Int :=
  slack v + sm links (fun e => take (v = e.u) e.cap + take (v = e.v) e.cap)

noncomputable def mass (verts : List V) (w : V → Int) (s : SV V) : Int :=
  sm verts (fun v => take (s v) (w v))

-- A nodup list counts a specified vertex once if present, zero otherwise.
theorem sm_one (verts : List V) (nd : verts.Nodup) (s : SV V) (x : V) (c : Int) :
    sm verts (fun v => take (s v ∧ v = x) c) = take (x ∈ verts ∧ s x) c := by
  classical
  induction verts with
  | nil => simp [sm,take]
  | cons a l ih =>
    have hn := List.nodup_cons.mp nd
    have hi := ih hn.2
    change take (s a ∧ a = x) c + sm l (fun v => take (s v ∧ v = x) c) = _
    rw [hi]
    by_cases hax : a = x
    · subst x
      simp [hn.1]
    · have hxa : x ≠ a := Ne.symm hax
      simp [hax,hxa]

theorem sm_swap {W : Type} (l : List V) (k : List W) (f : V → W → Int) :
    sm l (fun v => sm k (fun e => f v e)) = sm k (fun e => sm l (fun v => f v e)) := by
  induction l with
  | nil =>
    induction k with
    | nil => simp [sm]
    | cons a k ih => simp [sm] at *; exact ih
  | cons a l ih =>
    change sm k (fun e => f a e) + sm l (fun v => sm k (fun e => f v e)) = _
    rw [ih]
    symm
    exact sm_add k (fun e => f a e) (fun e => sm l (fun v => f v e))

theorem take_sm (p : Prop) (l : List V) (f : V → Int) :
    take p (sm l f) = sm l (fun x => take p (f x)) := by
  classical
  by_cases hp : p
  · simp [hp]
  · simp [hp]
    induction l with
    | nil => simp [sm]
    | cons a l ih => simp [sm] at *; exact ih

-- Exact correspondence between vertex-sum weights and incidence-sum weights.
theorem mass_incidence (verts : List V) (nd : verts.Nodup) (all : ∀ v, v ∈ verts)
    (slack : V → Int) (links : List (Link V)) (s : SV V) :
    mass verts (wgt slack links) s =
      mass verts slack s + sm links (fun e => inc e s) := by
  unfold mass wgt
  have he : sm verts (fun v => take (s v) (slack v +
      sm links (fun e => take (v = e.u) e.cap + take (v = e.v) e.cap))) =
    sm verts (fun v => take (s v) (slack v) +
      sm links (fun e => take (s v ∧ v = e.u) e.cap + take (s v ∧ v = e.v) e.cap)) := by
    apply sm_congr
    intro v _
    rw [take_add,take_sm]
    congr 1
    apply sm_congr
    intro e _
    rw [take_add,take_and,take_and]
  rw [he,sm_add,sm_swap]
  congr 1
  apply sm_congr
  intro e _
  rw [sm_add,sm_one verts nd,sm_one verts nd]
  simp [all,inc]

theorem no_neigh_selected {edge : V → V → Prop} {s : SV V}
    (hi : Independent edge s) (v : V) (hv : s v) : ¬ Neigh edge s v := by
  rintro ⟨u,hu,he⟩
  exact hi u v hu hv he

noncomputable def slackGap (edge : V → V → Prop) (s : SV V) (slack : V → Int) (v : V) : Int :=
  slack v - take (s v) (slack v) + take (Neigh edge s v) (slack v)

noncomputable def linkGap (edge : V → V → Prop) (s : SV V) (e : Link V) : Int :=
  inc e (Neigh edge s) - inc e s

theorem slack_gap {edge : V → V → Prop} {s : SV V} (hi : Independent edge s)
    (slack : V → Int) (v : V) (h : 0 ≤ slack v) :
    0 ≤ slackGap edge s slack v ∧
      (slackGap edge s slack v = 0 ↔ (0 < slack v → s v)) := by
  classical
  by_cases hs : s v
  · have hn := no_neigh_selected hi v hs
    simp [slackGap,hs,hn]
  · by_cases hn : Neigh edge s v
    · simp [slackGap,hs,hn]; omega
    · simp [slackGap,hs,hn]; omega

theorem link_gap {edge : V → V → Prop} {s : SV V}
    (sym : ∀ u v, edge u v → edge v u) (hi : Independent edge s)
    (e : Link V) (he : edge e.u e.v) (hc : 0 ≤ e.cap) :
    0 ≤ linkGap edge s e ∧
      (linkGap edge s e = 0 ↔ (0 < e.cap →
        (Neigh edge s e.u → s e.v) ∧ (Neigh edge s e.v → s e.u))) := by
  classical
  by_cases hu : s e.u
  · have hnv : Neigh edge s e.v := ⟨e.u,hu,he⟩
    have hnu := no_neigh_selected hi e.u hu
    have hv : ¬ s e.v := fun hv => hi e.u e.v hu hv he
    simp [linkGap,inc,hu,hv,hnv,hnu]
  · by_cases hv : s e.v
    · have hnu : Neigh edge s e.u := ⟨e.v,hv,sym _ _ he⟩
      have hnv := no_neigh_selected hi e.v hv
      simp [linkGap,inc,hu,hv,hnu,hnv]
    · by_cases hnu : Neigh edge s e.u <;> by_cases hnv : Neigh edge s e.v <;>
        simp [linkGap,inc,hu,hv,hnu,hnv] <;> omega

-- The exact nonnegative gap decomposition, prior to any optimality premise.
theorem total_gap (verts : List V) (nd : verts.Nodup) (all : ∀ v, v ∈ verts)
    (slack : V → Int) (links : List (Link V)) (edge : V → V → Prop) (s : SV V) :
    sm verts slack - (mass verts (wgt slack links) s -
      mass verts (wgt slack links) (Neigh edge s)) =
      sm verts (slackGap edge s slack) + sm links (linkGap edge s) := by
  rw [mass_incidence verts nd all, mass_incidence verts nd all]
  unfold slackGap linkGap mass
  rw [sm_add,sm_sub,sm_sub]
  omega

def Good (verts : List V) (slack : V → Int) (links : List (Link V))
    (edge : V → V → Prop) (s : SV V) : Prop :=
  (∀ v ∈ verts, 0 < slack v → s v) ∧
  (∀ e ∈ links, 0 < e.cap →
    (Neigh edge s e.u → s e.v) ∧ (Neigh edge s e.v → s e.u))

theorem gap_characterization (verts : List V) (nd : verts.Nodup) (all : ∀ v, v ∈ verts)
    (slack : V → Int) (links : List (Link V)) (edge : V → V → Prop) (s : SV V)
    (sym : ∀ u v, edge u v → edge v u) (hi : Independent edge s)
    (hsl : ∀ v, 0 ≤ slack v) (hln : ∀ e ∈ links, 0 ≤ e.cap ∧ edge e.u e.v) :
    mass verts (wgt slack links) s - mass verts (wgt slack links) (Neigh edge s) ≤ sm verts slack ∧
    (mass verts (wgt slack links) s - mass verts (wgt slack links) (Neigh edge s) = sm verts slack ↔
      Good verts slack links edge s) := by
  have hs : ∀ v ∈ verts, 0 ≤ slackGap edge s slack v :=
    fun v _ => (slack_gap hi slack v (hsl v)).1
  have hl : ∀ e ∈ links, 0 ≤ linkGap edge s e :=
    fun e he => (link_gap sym hi e (hln e he).2 (hln e he).1).1
  have hs0 := sm_nonneg verts (slackGap edge s slack) hs
  have hl0 := sm_nonneg links (linkGap edge s) hl
  have hgap := total_gap verts nd all slack links edge s
  constructor
  · omega
  · constructor
    · intro h
      have hz1 : sm verts (slackGap edge s slack) = 0 := by omega
      have hz2 : sm links (linkGap edge s) = 0 := by omega
      refine ⟨?_,?_⟩
      · intro v hv
        exact (slack_gap hi slack v (hsl v)).2.mp ((sm_zero_iff _ _ hs).mp hz1 v hv)
      · intro e he
        exact (link_gap sym hi e (hln e he).2 (hln e he).1).2.mp ((sm_zero_iff _ _ hl).mp hz2 e he)
    · rintro ⟨h1,h2⟩
      have hz1 := (sm_zero_iff verts (slackGap edge s slack) hs).mpr
        (fun v hv => (slack_gap hi slack v (hsl v)).2.mpr (h1 v hv))
      have hz2 := (sm_zero_iff links (linkGap edge s) hl).mpr
        (fun e he => (link_gap sym hi e (hln e he).2 (hln e he).1).2.mpr (h2 e he))
      omega

def Support (links : List (Link V)) (u v : V) : Prop :=
  ∃ e ∈ links, 0 < e.cap ∧ ((u = e.u ∧ v = e.v) ∨ (u = e.v ∧ v = e.u))

def Imp (edge : V → V → Prop) (links : List (Link V)) (u v : V) : Prop :=
  ∃ t, edge u t ∧ Support links t v

theorem good_iff_horn (verts : List V) (all : ∀ v, v ∈ verts)
    (slack : V → Int) (links : List (Link V)) (edge : V → V → Prop) (s : SV V) :
    Good verts slack links edge s ↔
      (∀ v, 0 < slack v → s v) ∧ (∀ u v, s u → Imp edge links u v → s v) := by
  constructor
  · rintro ⟨hp,hq⟩
    refine ⟨fun v => hp v (all v),?_⟩
    intro u v hu h
    obtain ⟨t,het,e,he,hc,heq⟩ := h
    rcases heq with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact (hq e he hc).1 ⟨u,hu,het⟩
    · exact (hq e he hc).2 ⟨u,hu,het⟩
  · rintro ⟨hp,hq⟩
    refine ⟨fun v _ => hp v,?_⟩
    intro e he hc
    constructor
    · rintro ⟨u,hu,het⟩
      exact hq u e.v hu ⟨e.u,het,e,he,hc,Or.inl ⟨rfl,rfl⟩⟩
    · rintro ⟨u,hu,het⟩
      exact hq u e.u hu ⟨e.v,het,e,he,hc,Or.inr ⟨rfl,rfl⟩⟩

theorem exact_horn_characterization (verts : List V) (nd : verts.Nodup) (all : ∀ v, v ∈ verts)
    (slack : V → Int) (links : List (Link V)) (edge : V → V → Prop) (s : SV V)
    (sym : ∀ u v, edge u v → edge v u) (hi : Independent edge s)
    (hsl : ∀ v, 0 ≤ slack v) (hln : ∀ e ∈ links, 0 ≤ e.cap ∧ edge e.u e.v) :
    mass verts (wgt slack links) s - mass verts (wgt slack links) (Neigh edge s) = sm verts slack ↔
      (∀ v, 0 < slack v → s v) ∧ (∀ u v, s u → Imp edge links u v → s v) :=
  (gap_characterization verts nd all slack links edge s sym hi hsl hln).2.trans
    (good_iff_horn verts all slack links edge s)

/-! Transfer from the exact capacity equality to genuine critical sets,
    maximal critical weight, and the invariant formulas. The explicit
    attainability premise is the max-flow/min-cut theorem in the manuscript. -/

def Crit (verts : List V) (w : V → Int) (edge : V → V → Prop) (s : SV V) : Prop :=
  Independent edge s ∧ ∀ t, Independent edge t →
    mass verts w t - mass verts w (Neigh edge t) ≤
    mass verts w s - mass verts w (Neigh edge s)

def MaxCrit (verts : List V) (w : V → Int) (edge : V → V → Prop) (s : SV V) : Prop :=
  Crit verts w edge s ∧ ∀ t, Crit verts w edge t → mass verts w t ≤ mass verts w s

theorem support_sym (links : List (Link V)) : ∀ u v, Support links u v → Support links v u := by
  intro u v h
  obtain ⟨e,he,hc,h⟩ := h
  rcases h with ⟨hu,hv⟩ | ⟨hu,hv⟩
  · exact ⟨e,he,hc,Or.inr ⟨hv,hu⟩⟩
  · exact ⟨e,he,hc,Or.inl ⟨hv,hu⟩⟩

theorem support_edge (links : List (Link V)) (edge : V → V → Prop)
    (sym : ∀ u v, edge u v → edge v u) (hln : ∀ e ∈ links, 0 ≤ e.cap ∧ edge e.u e.v) :
    ∀ u v, Support links u v → edge u v := by
  intro u v h
  obtain ⟨e,he,_,h⟩ := h
  rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact (hln e he).2
  · exact sym _ _ (hln e he).2

theorem positive_weight_cover (slack : V → Int) (links : List (Link V))
    (hsl : ∀ v, 0 ≤ slack v) (hc : ∀ e ∈ links, 0 ≤ e.cap)
    (pos : ∀ v, 0 < wgt slack links v) :
    ∀ v, 0 < slack v ∨ ∃ u, Support links v u := by
  classical
  intro v
  by_cases hs : 0 < slack v
  · exact Or.inl hs
  · right
    apply Classical.byContradiction
    intro hn
    have hz : slack v = 0 := by have := hsl v; omega
    have he : ∀ e ∈ links, take (v = e.u) e.cap + take (v = e.v) e.cap = 0 := by
      intro e he
      by_cases h : 0 < e.cap
      · have hu : v ≠ e.u := by
          intro hEq
          exact hn ⟨e.v,e,he,h,Or.inl ⟨hEq,rfl⟩⟩
        have hv : v ≠ e.v := by
          intro hEq
          exact hn ⟨e.u,e,he,h,Or.inr ⟨hEq,rfl⟩⟩
        simp [hu,hv]
      · have hz' : e.cap = 0 := by have := hc e he; omega
        simp [hz',take]
    have hsum : sm links (fun e => take (v = e.u) e.cap + take (v = e.v) e.cap) = 0 := by
      have hh := sm_congr links _ (fun _ => 0) he
      rw [hh]
      have hzero : ∀ l : List (Link V), sm l (fun _ => 0) = 0 := by
        intro l
        induction l with
        | nil => simp [sm]
        | cons a l ih => simpa [sm] using ih
      exact hzero links
    have hw := pos v
    simp [wgt,hz,hsum] at hw

theorem crit_iff_valid (verts : List V) (nd : verts.Nodup) (all : ∀ v, v ∈ verts)
    (slack : V → Int) (links : List (Link V)) (edge : V → V → Prop)
    (sym : ∀ u v, edge u v → edge v u) (hsl : ∀ v, 0 ≤ slack v)
    (hln : ∀ e ∈ links, 0 ≤ e.cap ∧ edge e.u e.v)
    (attains : ∃ t, Independent edge t ∧
      mass verts (wgt slack links) t - mass verts (wgt slack links) (Neigh edge t) = sm verts slack)
    (s : SV V) : Crit verts (wgt slack links) edge s ↔
      LarsonClosure101.Valid edge (LarsonClosure101.FromSupport edge (Support links)) (fun v => 0 < slack v) s := by
  constructor
  · rintro ⟨hi,hcrit⟩
    obtain ⟨t,ht,hte⟩ := attains
    have hl := hcrit t ht
    have hu := (gap_characterization verts nd all slack links edge s sym hi hsl hln).1
    have he : mass verts (wgt slack links) s - mass verts (wgt slack links) (Neigh edge s) = sm verts slack := by omega
    have hh := (exact_horn_characterization verts nd all slack links edge s sym hi hsl hln).mp he
    exact ⟨hh.1,hh.2,hi⟩
  · rintro ⟨hp,hq,hi⟩
    refine ⟨hi,?_⟩
    have he := (exact_horn_characterization verts nd all slack links edge s sym hi hsl hln).mpr ⟨hp,hq⟩
    intro t ht
    have h := (gap_characterization verts nd all slack links edge t sym ht hsl hln).1
    omega

theorem mass_union_disjoint (verts : List V) (w : V → Int) (s t : SV V)
    (disj : ∀ v, s v → ¬ t v) :
    mass verts w (fun v => s v ∨ t v) = mass verts w s + mass verts w t := by
  classical
  unfold mass
  rw [← sm_add]
  apply sm_congr
  intro v _
  by_cases hs : s v
  · have ht := disj v hs
    simp [hs,ht]
  · by_cases ht : t v <;> simp [hs,ht]

theorem mass_congr (verts : List V) (w : V → Int) (s t : SV V) (h : ∀ v, s v ↔ t v) :
    mass verts w s = mass verts w t := by
  unfold mass
  apply sm_congr
  intro v _
  rw [propext (h v)]

theorem mass_mono (verts : List V) (w : V → Int) (hw : ∀ v, 0 ≤ w v)
    (s t : SV V) (h : ∀ v, s v → t v) : mass verts w s ≤ mass verts w t := by
  classical
  unfold mass
  have hn : ∀ v ∈ verts, 0 ≤ take (t v) (w v) - take (s v) (w v) := by
    intro v _
    by_cases hs : s v
    · have ht := h v hs
      simp [hs,ht]
    · by_cases ht : t v <;> simp [hs,ht,hw]
  have he := sm_nonneg verts _ hn
  rw [sm_sub] at he
  omega

theorem mass_strict (verts : List V) (all : ∀ v, v ∈ verts) (w : V → Int) (hw : ∀ v, 0 < w v)
    (s t : SV V) (h : ∀ v, s v → t v) (proper : ∃ v, t v ∧ ¬ s v) :
    mass verts w s < mass verts w t := by
  classical
  have hm := mass_mono verts w (fun v => Int.le_of_lt (hw v)) s t h
  by_cases hlt : mass verts w s < mass verts w t
  · exact hlt
  exfalso
  have he : mass verts w s = mass verts w t := by omega
  unfold mass at he
  have hz : sm verts (fun v => take (t v) (w v) - take (s v) (w v)) = 0 := by rw [sm_sub]; omega
  have hn : ∀ v ∈ verts, 0 ≤ take (t v) (w v) - take (s v) (w v) := by
    intro v _
    by_cases hs : s v
    · have ht := h v hs
      simp [hs,ht]
    · by_cases ht : t v <;> simp [hs,ht,Int.le_of_lt (hw v)]
  obtain ⟨v,hv,hnv⟩ := proper
  have hh := (sm_zero_iff verts _ hn).mp hz v (all v)
  simp [hv,hnv] at hh
  have := hw v
  omega

theorem maximal_same_weight (verts : List V) (nd : verts.Nodup) (all : ∀ v, v ∈ verts)
    (slack : V → Int) (links : List (Link V)) (edge : V → V → Prop)
    (sym : ∀ u v, edge u v → edge v u) (hsl : ∀ v, 0 ≤ slack v)
    (hln : ∀ e ∈ links, 0 ≤ e.cap ∧ edge e.u e.v) (pos : ∀ v, 0 < wgt slack links v)
    {s t : SV V}
    (hs : LarsonClosure101.Maximal edge (LarsonClosure101.FromSupport edge (Support links)) (fun v => 0 < slack v) s)
    (ht : LarsonClosure101.Maximal edge (LarsonClosure101.FromSupport edge (Support links)) (fun v => 0 < slack v) t) :
    mass verts (wgt slack links) s = mass verts (wgt slack links) t := by
  have hcover := positive_weight_cover slack links hsl (fun e he => (hln e he).1) pos
  have hN := LarsonClosure101.maximal_same_neighborhood sym (support_sym links)
    (support_edge links edge sym hln) hcover hs ht
  have hmass := mass_congr verts (wgt slack links) _ _ hN
  change mass verts (wgt slack links) (fun v => s v ∨ Neigh edge s v) =
    mass verts (wgt slack links) (fun v => t v ∨ Neigh edge t v) at hmass
  rw [mass_union_disjoint _ _ _ _ (no_neigh_selected hs.1.2.2),
      mass_union_disjoint _ _ _ _ (no_neigh_selected ht.1.2.2)] at hmass
  have hS := (exact_horn_characterization verts nd all slack links edge s sym hs.1.2.2 hsl hln).mpr ⟨hs.1.1,hs.1.2.1⟩
  have hT := (exact_horn_characterization verts nd all slack links edge t sym ht.1.2.2 hsl hln).mpr ⟨ht.1.1,ht.1.2.1⟩
  omega

theorem maxcrit_iff_maximal (verts : List V) (nd : verts.Nodup) (all : ∀ v, v ∈ verts)
    (slack : V → Int) (links : List (Link V)) (edge : V → V → Prop)
    (sym : ∀ u v, edge u v → edge v u) (hsl : ∀ v, 0 ≤ slack v)
    (hln : ∀ e ∈ links, 0 ≤ e.cap ∧ edge e.u e.v) (pos : ∀ v, 0 < wgt slack links v)
    (attains : ∃ t, Independent edge t ∧
      mass verts (wgt slack links) t - mass verts (wgt slack links) (Neigh edge t) = sm verts slack)
    (s : SV V) : MaxCrit verts (wgt slack links) edge s ↔
      LarsonClosure101.Maximal edge (LarsonClosure101.FromSupport edge (Support links)) (fun v => 0 < slack v) s := by
  have hc := crit_iff_valid verts nd all slack links edge sym hsl hln attains
  constructor
  · rintro ⟨hs,hm⟩
    refine ⟨(hc s).mp hs,?_⟩
    intro t ht hst v hv
    classical
    by_cases h : s v
    · exact h
    · have hlt := mass_strict verts all (wgt slack links) pos s t hst ⟨v,hv,h⟩
      have hle := hm t ((hc t).mpr ht)
      omega
  · intro hs
    refine ⟨(hc s).mpr hs.1,?_⟩
    intro t ht
    obtain ⟨q,hq,htq⟩ := LarsonClosure101.finite_maximal_extend verts all t ((hc t).mp ht)
    have hle := mass_mono verts (wgt slack links) (fun v => Int.le_of_lt (pos v)) t q htq
    have he := maximal_same_weight verts nd all slack links edge sym hsl hln pos hs hq
    omega

theorem weighted_nucleus_formula (verts : List V) (nd : verts.Nodup) (all : ∀ v, v ∈ verts)
    (slack : V → Int) (links : List (Link V)) (edge : V → V → Prop)
    (sym : ∀ u v, edge u v → edge v u) (hsl : ∀ v, 0 ≤ slack v)
    (hln : ∀ e ∈ links, 0 ≤ e.cap ∧ edge e.u e.v) (pos : ∀ v, 0 < wgt slack links v)
    (attains : ∃ t, Independent edge t ∧
      mass verts (wgt slack links) t - mass verts (wgt slack links) (Neigh edge t) = sm verts slack)
    (x : V) :
    (∀ s, MaxCrit verts (wgt slack links) edge s → s x) ↔
      (∃ s, Crit verts (wgt slack links) edge s ∧ s x) ∧
      ¬ Neigh edge (fun y => ∃ s, Crit verts (wgt slack links) edge s ∧ s y) x := by
  have hc := crit_iff_valid verts nd all slack links edge sym hsl hln attains
  have hm := maxcrit_iff_maximal verts nd all slack links edge sym hsl hln pos attains
  have hv : ∃ s, LarsonClosure101.Valid edge (LarsonClosure101.FromSupport edge (Support links)) (fun v => 0 < slack v) s := by
    obtain ⟨s,hi,he⟩ := attains
    have hh := (exact_horn_characterization verts nd all slack links edge s sym hi hsl hln).mp he
    exact ⟨s,hh.1,hh.2,hi⟩
  have h := LarsonClosure101.nucleus_isolated_feasible sym (support_sym links) hv
    (fun s hs => LarsonClosure101.finite_maximal_extend verts all s hs) x
  have hd : ∀ y, LarsonClosure101.Feasible edge (LarsonClosure101.FromSupport edge (Support links)) (fun v => 0 < slack v) y ↔
      ∃ s, Crit verts (wgt slack links) edge s ∧ s y := by
    intro y
    constructor <;> rintro ⟨s,hs,hy⟩
    · exact ⟨s,(hc s).mpr hs,hy⟩
    · exact ⟨s,(hc s).mp hs,hy⟩
  constructor
  · intro hcore
    have h0 := h.mp (fun s hs => hcore s ((hm s).mpr hs))
    refine ⟨(hd x).mp h0.1,?_⟩
    rintro ⟨y,hy,ey⟩
    exact h0.2 ⟨y,(hd y).mpr hy,ey⟩
  · rintro ⟨hx,hn⟩ s hs
    have h0 : ¬ LarsonClosure101.Neighborhood edge
      (LarsonClosure101.Feasible edge (LarsonClosure101.FromSupport edge (Support links)) (fun v => 0 < slack v)) x := by
      rintro ⟨y,hy,ey⟩
      exact hn ⟨y,(hd y).mp hy,ey⟩
    exact h.mpr ⟨(hd x).mpr hx,h0⟩ s ((hm s).mp hs)

#print axioms crit_iff_valid
#print axioms positive_weight_cover
#print axioms maximal_same_weight
#print axioms maxcrit_iff_maximal
#print axioms weighted_nucleus_formula
#print axioms mass_incidence
#print axioms slack_gap
#print axioms link_gap
#print axioms total_gap
#print axioms gap_characterization
#print axioms good_iff_horn
#print axioms exact_horn_characterization
end LarsonCapacity101
