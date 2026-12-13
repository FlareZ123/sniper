import Std

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

/-! Literal finite simple graph model for the C8 common-pair question.
    Edge names are separate from vertex names, so all incidence arguments
    remain valid for loopless multigraphs as well. -/
namespace PaletteLiteral145

variable {V E A B : Type} [DecidableEq V] [DecidableEq E]

def xorSum (xs : List A) (f : A → Bool) : Bool :=
  xs.foldr (fun x b => f x ^^ b) false

@[simp] theorem xorSum_nil (f : A → Bool) : xorSum [] f = false := rfl
@[simp] theorem xorSum_cons (x : A) (xs : List A) (f : A → Bool) :
    xorSum (x :: xs) f = (f x ^^ xorSum xs f) := rfl

theorem xorSum_congr (xs : List A) {f g : A → Bool}
    (h : ∀ a ∈ xs, f a = g a) : xorSum xs f = xorSum xs g := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [xorSum_cons]
    rw [h a (by simp), ih (fun x hx => h x (by simp [hx]))]

@[simp] theorem xorSum_zero (xs : List A) : xorSum xs (fun _ => false) = false := by
  induction xs <;> simp_all

theorem xorSum_xor (xs : List A) (f g : A → Bool) :
    xorSum xs (fun x => f x ^^ g x) = (xorSum xs f ^^ xorSum xs g) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [xorSum_cons, ih]
    cases f a <;> cases g a <;> cases xorSum xs f <;> cases xorSum xs g <;> decide

theorem xorSum_and (xs : List A) (f : A → Bool) (b : Bool) :
    xorSum xs (fun x => f x && b) = (xorSum xs f && b) := by
  cases b <;> simp

theorem xorSum_exchange (xs : List A) (ys : List B) (f : A → B → Bool) :
    xorSum xs (fun x => xorSum ys (f x)) =
      xorSum ys (fun y => xorSum xs (fun x => f x y)) := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [xorSum_cons, ih]
    rw [xorSum_xor]

def delta [DecidableEq A] (a b : A) : Bool := decide (a = b)

theorem xorSum_delta [DecidableEq A] (xs : List A) (hn : xs.Nodup)
    (a : A) (f : A → Bool) :
    xorSum xs (fun x => f x && delta x a) = (if a ∈ xs then f a else false) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x ∉ xs := (List.nodup_cons.mp hn).1
    have ht : xs.Nodup := (List.nodup_cons.mp hn).2
    simp only [xorSum_cons, ih ht, List.mem_cons]
    by_cases h : x = a
    · subst a
      simp [delta, hx]
    · have h' : a ≠ x := Ne.symm h
      simp [delta, h, h']

structure Graph (V E : Type) where
  vertices : List V
  edges : List E
  src : E → V
  dst : E → V
  vertex_nodup : vertices.Nodup
  edge_nodup : edges.Nodup
  src_mem : ∀ e ∈ edges, src e ∈ vertices
  dst_mem : ∀ e ∈ edges, dst e ∈ vertices
  loopless : ∀ e ∈ edges, src e ≠ dst e

variable (G : Graph V E)

def Simple : Prop := ∀ e ∈ G.edges, ∀ e' ∈ G.edges,
  ((G.src e = G.src e' ∧ G.dst e = G.dst e') ∨
   (G.src e = G.dst e' ∧ G.dst e = G.src e')) → e = e'

def incidence (e : E) (v : V) : Bool :=
  delta (G.src e) v || delta (G.dst e) v

def redParity (b : E → Bool) (v : V) : Bool :=
  xorSum G.edges (fun e => b e && incidence G e v)

theorem incidence_xor (e : E) (he : e ∈ G.edges) (v : V) :
    incidence G e v = (delta (G.src e) v ^^ delta (G.dst e) v) := by
  by_cases hs : G.src e = v <;> by_cases hd : G.dst e = v
  · exact False.elim (G.loopless e he (hs.trans hd.symm))
  all_goals simp [incidence, delta, hs, hd]

theorem redParity_zero (v : V) : redParity G (fun _ => false) v = false := by
  simp [redParity]

theorem redParity_xor (b c : E → Bool) (v : V) :
    redParity G (fun e => b e ^^ c e) v = (redParity G b v ^^ redParity G c v) := by
  unfold redParity
  rw [← xorSum_xor]
  apply xorSum_congr
  intro e he
  change ((b e ^^ c e) && incidence G e v) = _
  cases b e <;> cases c e <;> cases incidence G e v <;> decide

theorem redParity_single (e : E) (he : e ∈ G.edges) (v : V) :
    redParity G (fun x => delta x e) v =
      (delta (G.src e) v ^^ delta (G.dst e) v) := by
  unfold redParity
  calc
    xorSum G.edges (fun x => delta x e && incidence G x v) =
      xorSum G.edges (fun x => incidence G x v && delta x e) := by
        apply xorSum_congr
        intro x hx
        rw [Bool.and_comm]
    _ = incidence G e v := by rw [xorSum_delta _ G.edge_nodup]; simp [he]
    _ = _ := incidence_xor G e he v

inductive Linked (G : Graph V E) : V → V → Prop
  | refl (v) : Linked G v v
  | edge (e : E) (he : e ∈ G.edges) : Linked G (G.src e) (G.dst e)
  | symm {u v} : Linked G u v → Linked G v u
  | trans {u v w} : Linked G u v → Linked G v w → Linked G u w

theorem linked_pair {u v : V} (h : Linked G u v) :
    ∃ b : E → Bool, ∀ x, redParity G b x = (delta u x ^^ delta v x) := by
  induction h with
  | refl v => exact ⟨fun _ => false, by intro x; simp [redParity_zero]⟩
  | edge e he => exact ⟨fun x => delta x e, redParity_single G e he⟩
  | symm h ih =>
    obtain ⟨b,hb⟩ := ih
    exact ⟨b, fun x => (hb x).trans (Bool.xor_comm _ _)⟩
  | @trans u v w huv hvw ih1 ih2 =>
    obtain ⟨b,hb⟩ := ih1
    obtain ⟨c,hc⟩ := ih2
    refine ⟨fun e => b e ^^ c e, ?_⟩
    intro x
    rw [redParity_xor, hb, hc]
    cases delta u x <;> cases delta v x <;> cases delta w x <;> decide

theorem superpose (xs : List V) (q : V → V → Bool)
    (h : ∀ u ∈ xs, ∃ b : E → Bool, ∀ v, redParity G b v = q u v) :
    ∃ b : E → Bool, ∀ v, redParity G b v = xorSum xs (fun u => q u v) := by
  induction xs with
  | nil => exact ⟨fun _ => false, fun v => redParity_zero G v⟩
  | cons u xs ih =>
    obtain ⟨b,hb⟩ := h u (by simp)
    obtain ⟨c,hc⟩ := ih (fun x hx => h x (by simp [hx]))
    exact ⟨fun e => b e ^^ c e, fun v => by rw [redParity_xor, hb, hc, xorSum_cons]⟩

-- Root choice is deterministic in the vertex-list order; no connectivity
-- or component-order assumption is needed for the parity realization lemma.
noncomputable def root (u : V) : V := by
  classical
  exact (G.vertices.find? (fun v => decide (Linked G u v))).getD u


theorem linked_root (u : V) : Linked G u (root G u) := by
  classical
  unfold root
  cases h : G.vertices.find? (fun v => decide (Linked G u v)) with
  | none => simpa [h] using Linked.refl (G := G) u
  | some v =>
    have hvb := @List.find?_some V (fun x => decide (Linked G u x)) v G.vertices h
    have hv : Linked G u v := of_decide_eq_true hvb
    simpa [h] using hv

theorem root_eq_of_linked {u v : V} (hu : u ∈ G.vertices) (h : Linked G u v) :
    root G u = root G v := by
  classical
  have hp : (fun x => decide (Linked G u x)) = (fun x => decide (Linked G v x)) := by
    funext x
    by_cases hx : Linked G u x
    · have hy : Linked G v x := Linked.trans (Linked.symm h) hx
      simp [hx, hy]
    · have hy : ¬ Linked G v x := fun hy => hx (Linked.trans h hy)
      simp [hx, hy]
  unfold root
  rw [← hp]
  cases he : G.vertices.find? (fun x => decide (Linked G u x)) with
  | none =>
    have hfalse := (List.find?_eq_none.mp he) u hu
    exact False.elim (hfalse (by simp [Linked.refl]))
  | some x => simp

noncomputable def componentParity (p : V → Bool) (v : V) : Bool := by
  classical
  exact xorSum G.vertices (fun u => p u && decide (Linked G u v))

theorem delta_comm [DecidableEq A] (x y : A) : delta x y = delta y x := by
  simp [delta, eq_comm]

theorem xorSum_weighted_incidence (e : E) (he : e ∈ G.edges) (f : V → Bool) :
    xorSum G.vertices (fun v => incidence G e v && f v) =
      (f (G.src e) ^^ f (G.dst e)) := by
  calc
    xorSum G.vertices (fun v => incidence G e v && f v) =
      xorSum G.vertices (fun v => (f v && delta v (G.src e)) ^^ (f v && delta v (G.dst e))) := by
        apply xorSum_congr
        intro v hv
        rw [incidence_xor G e he, delta_comm v (G.src e), delta_comm v (G.dst e)]
        cases f v <;> cases delta (G.src e) v <;> cases delta (G.dst e) v <;> decide
    _ = _ := by
      rw [xorSum_xor, xorSum_delta _ G.vertex_nodup, xorSum_delta _ G.vertex_nodup]
      simp [G.src_mem e he, G.dst_mem e he]

theorem redParity_component_even (b : E → Bool) (v : V) :
    componentParity G (redParity G b) v = false := by
  classical
  unfold componentParity redParity
  calc
    xorSum G.vertices (fun u => xorSum G.edges (fun e => b e && incidence G e u) && decide (Linked G u v)) =
        xorSum G.vertices (fun u => xorSum G.edges (fun e => incidence G e u && (b e && decide (Linked G u v)))) := by
      apply xorSum_congr
      intro u hu
      rw [← xorSum_and]
      apply xorSum_congr
      intro e he
      cases b e <;> cases incidence G e u <;> cases decide (Linked G u v) <;> decide
    _ = xorSum G.edges (fun e => xorSum G.vertices (fun u => incidence G e u && (b e && decide (Linked G u v)))) :=
      xorSum_exchange _ _ _
    _ = xorSum G.edges (fun _ => false) := by
      apply xorSum_congr
      intro e he
      rw [xorSum_weighted_incidence G e he]
      have h : Linked G (G.src e) (G.dst e) := Linked.edge e he
      by_cases hs : Linked G (G.src e) v
      · have hd : Linked G (G.dst e) v := Linked.trans (Linked.symm h) hs
        simp [hs, hd]
      · have hd : ¬ Linked G (G.dst e) v := fun hd => hs (Linked.trans h hd)
        simp [hs, hd]
    _ = false := xorSum_zero _

theorem parity_realization (p : V → Bool) :
    (∃ b : E → Bool, ∀ v ∈ G.vertices, redParity G b v = p v) ↔
    (∀ v ∈ G.vertices, componentParity G p v = false) := by
  classical
  constructor
  · rintro ⟨b,hb⟩ v hv
    calc
      componentParity G p v = componentParity G (redParity G b) v := by
        unfold componentParity
        apply xorSum_congr
        intro u hu
        rw [hb u hu]
      _ = false := redParity_component_even G b v
  · intro hp
    obtain ⟨b,hb⟩ := superpose G G.vertices
      (fun u v => p u && (delta u v ^^ delta (root G u) v)) (by
        intro u hu
        cases hpu : p u with
        | false => exact ⟨fun _ => false, by intro x; simp [hpu, redParity_zero]⟩
        | true =>
          obtain ⟨c,hc⟩ := linked_pair G (linked_root G u)
          exact ⟨c, by intro x; simp [hpu, hc x]⟩)
    refine ⟨b, ?_⟩
    intro v hv
    rw [hb v]
    have hdist : xorSum G.vertices (fun u => p u && (delta u v ^^ delta (root G u) v)) =
        xorSum G.vertices (fun u => (p u && delta u v) ^^ (p u && delta (root G u) v)) := by
      apply xorSum_congr
      intro u hu
      cases p u <;> cases delta u v <;> cases delta (root G u) v <;> decide
    rw [hdist, xorSum_xor, xorSum_delta _ G.vertex_nodup]
    simp only [hv, ite_true]
    have hz : xorSum G.vertices (fun u => p u && delta (root G u) v) = false := by
      by_cases h : ∃ u ∈ G.vertices, root G u = v
      · obtain ⟨u,hu,hur⟩ := h
        have huv : Linked G u v := by simpa [hur] using linked_root G u
        have hvr : root G v = v := (root_eq_of_linked G hu huv).symm.trans hur
        calc
          xorSum G.vertices (fun x => p x && delta (root G x) v) = componentParity G p v := by
            unfold componentParity
            apply xorSum_congr
            intro x hx
            by_cases hxl : Linked G x v
            · have hxr := (root_eq_of_linked G hx hxl).trans hvr
              simp [delta, hxr, hxl]
            · have hxr : root G x ≠ v := fun hxr => hxl (by simpa [hxr] using linked_root G x)
              simp [delta, hxr, hxl]
          _ = false := hp v hv
      · calc
          xorSum G.vertices (fun u => p u && delta (root G u) v) = xorSum G.vertices (fun _ => false) := by
            apply xorSum_congr
            intro u hu
            have hur : root G u ≠ v := fun hur => h ⟨u,hu,hur⟩
            simp [delta, hur]
          _ = false := xorSum_zero _
    rw [hz, Bool.xor_false]


/-! Incidence sums are defined from the literal edge list, not supplied as
    independent degree or residue data. -/
def degree (v : V) : Nat := G.edges.countP (fun e => incidence G e v)
def redCount (b : E → Bool) (v : V) : Nat := G.edges.countP (fun e => b e && incidence G e v)
def blueCount (b : E → Bool) (v : V) : Nat := G.edges.countP (fun e => !b e && incidence G e v)

def weightedSum (b : E → Bool) (v : V) (a c : Nat) : Nat :=
  (G.edges.map (fun e => if incidence G e v then (if b e then c else a) else 0)).sum

theorem count_partition_aux (xs : List A) (b i : A → Bool) :
    xs.countP i = xs.countP (fun e => b e && i e) + xs.countP (fun e => !b e && i e) := by
  induction xs with
  | nil => rfl
  | cons e xs ih =>
    simp only [List.countP_cons, ih]
    cases b e <;> cases i e <;> simp <;> omega

theorem count_partition (b : E → Bool) (v : V) :
    degree G v = redCount G b v + blueCount G b v :=
  count_partition_aux _ _ _

theorem redCount_le_degree (b : E → Bool) (v : V) : redCount G b v ≤ degree G v := by
  have h := count_partition G b v
  omega

theorem literal_sum_aux (xs : List A) (b i : A → Bool) (a c : Nat) :
    (xs.map (fun e => if i e then (if b e then c else a) else 0)).sum =
      xs.countP (fun e => !b e && i e) * a + xs.countP (fun e => b e && i e) * c := by
  induction xs with
  | nil => simp
  | cons e xs ih =>
    simp only [List.map_cons, List.sum_cons, List.countP_cons, ih]
    cases b e <;> cases i e <;> simp [Nat.add_mul] <;> omega

theorem literal_sum_eq_counts (b : E → Bool) (v : V) (a c : Nat) :
    weightedSum G b v a c = (degree G v - redCount G b v) * a + redCount G b v * c := by
  unfold weightedSum
  rw [literal_sum_aux]
  have h := count_partition G b v
  have hb : blueCount G b v = degree G v - redCount G b v := by omega
  exact congrArg (fun x => x * a + redCount G b v * c) hb

theorem xorSum_countP (xs : List A) (f : A → Bool) :
    xorSum xs f = decide (xs.countP f % 2 = 1) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [xorSum_cons, ih, List.countP_cons]
    cases hx : f x with
    | false => simp
    | true =>
      simp only [Bool.true_xor, ite_true]
      by_cases h : xs.countP f % 2 = 1
      · have h' : (xs.countP f + 1) % 2 ≠ 1 := by omega
        simp [h, h']
      · have h' : (xs.countP f + 1) % 2 = 1 := by omega
        simp [h, h']

theorem redParity_count (b : E → Bool) (v : V) :
    redParity G b v = decide (redCount G b v % 2 = 1) :=
  xorSum_countP _ _

def degreeParity (v : V) : Bool := decide (degree G v % 2 = 1)
def halfDegreeParity (v : V) : Bool := decide (degree G v / 2 % 2 = 1)

theorem decide_mod2_eq {x y : Nat} :
    decide (x % 2 = 1) = decide (y % 2 = 1) ↔ x % 2 = y % 2 := by
  by_cases hx : x % 2 = 1 <;> by_cases hy : y % 2 = 1 <;> simp [hx, hy] <;> omega

theorem coord_mod2_eq {d r d' r' a c : Nat}
    (hr : r ≤ d) (hr' : r' ≤ d') (hd : d % 2 = d' % 2) (hb : r % 2 = r' % 2) :
    ((d-r)*a+r*c)%2 = ((d'-r')*a+r'*c)%2 := by
  have h : (d-r)%2 = (d'-r')%2 := by omega
  rw [Nat.add_mod ((d-r)*a) (r*c) 2, Nat.add_mod ((d'-r')*a) (r'*c) 2]
  rw [Nat.mul_mod (d-r) a 2, Nat.mul_mod r c 2, Nat.mul_mod (d' - r') a 2, Nat.mul_mod r' c 2, h, hb]

abbrev ELabel := Fin 2 × Fin 2

def elementaryWeight (a c : ELabel) (b : E → Bool) (v : V) : Nat × Nat :=
  (weightedSum G b v a.1.val c.1.val % 2, weightedSum G b v a.2.val c.2.val % 2)

def ElementaryFeasible : Prop := ∃ (a c : ELabel) (b : E → Bool),
  ∀ e ∈ G.edges, elementaryWeight G a c b (G.src e) ≠ elementaryWeight G a c b (G.dst e)

def HProper (p : V → Bool) : Prop := ∀ e ∈ G.edges,
  degreeParity G (G.src e) = degreeParity G (G.dst e) → p (G.src e) ≠ p (G.dst e)

def ElementaryParityCriterion : Prop := ∃ p : V → Bool, HProper G p ∧
  ∀ v ∈ G.vertices, componentParity G p v = false

theorem elementaryWeight_eq_of_parities (a c : ELabel) (b : E → Bool) (u v : V)
    (hd : degreeParity G u = degreeParity G v) (hr : redParity G b u = redParity G b v) :
    elementaryWeight G a c b u = elementaryWeight G a c b v := by
  have hd' : degree G u % 2 = degree G v % 2 := decide_mod2_eq.mp hd
  have hr' : redCount G b u % 2 = redCount G b v % 2 := by
    rw [redParity_count, redParity_count] at hr
    exact decide_mod2_eq.mp hr
  unfold elementaryWeight
  simp only [literal_sum_eq_counts]
  exact Prod.ext
    (coord_mod2_eq (redCount_le_degree G b u) (redCount_le_degree G b v) hd' hr')
    (coord_mod2_eq (redCount_le_degree G b u) (redCount_le_degree G b v) hd' hr')

def independentA : ELabel := (1,0)
def independentB : ELabel := (0,1)

theorem independentWeight (b : E → Bool) (v : V) :
    elementaryWeight G independentA independentB b v =
      ((degree G v - redCount G b v)%2, redCount G b v % 2) := by
  unfold elementaryWeight independentA independentB
  simp [literal_sum_eq_counts]

theorem parities_eq_of_independentWeight (b : E → Bool) (u v : V)
    (h : elementaryWeight G independentA independentB b u = elementaryWeight G independentA independentB b v) :
    degreeParity G u = degreeParity G v ∧ redParity G b u = redParity G b v := by
  rw [independentWeight, independentWeight] at h
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp only at h1 h2
  have hdu := redCount_le_degree G b u
  have hdv := redCount_le_degree G b v
  constructor
  · apply decide_mod2_eq.mpr
    omega
  · rw [redParity_count, redParity_count]
    exact decide_mod2_eq.mpr h2

theorem elementary_iff_parity : ElementaryFeasible G ↔ ElementaryParityCriterion G := by
  constructor
  · rintro ⟨a,c,b,hb⟩
    refine ⟨redParity G b, ?_, ?_⟩
    · intro e he hd hr
      exact hb e he (elementaryWeight_eq_of_parities G a c b _ _ hd hr)
    · intro v hv
      exact redParity_component_even G b v
  · rintro ⟨p,hp,hpar⟩
    obtain ⟨b,hb⟩ := (parity_realization G p).mpr hpar
    refine ⟨independentA,independentB,b,?_⟩
    intro e he h
    obtain ⟨hd,hr⟩ := parities_eq_of_independentWeight G b _ _ h
    rw [hb _ (G.src_mem e he), hb _ (G.dst_mem e he)] at hr
    exact hp e he hd hr

def cyclicWeight8 (b : E → Bool) (v : V) : Nat := weightedSum G b v 1 3 % 8
def halfResidue (b : E → Bool) (v : V) : Nat := (degree G v / 2 + redCount G b v) % 4

def CommonPairFeasible : Prop := ∃ b : E → Bool, ∀ e ∈ G.edges,
    cyclicWeight8 G b (G.src e) ≠ cyclicWeight8 G b (G.dst e)

theorem cyclicWeight8_eq (b : E → Bool) (v : V) :
    cyclicWeight8 G b v = (degree G v + 2 * redCount G b v) % 8 := by
  unfold cyclicWeight8
  rw [literal_sum_eq_counts]
  have h := redCount_le_degree G b v
  congr 1
  omega

theorem cyclicWeight8_half (b : E → Bool) (v : V) :
    cyclicWeight8 G b v = degree G v % 2 + 2 * halfResidue G b v := by
  rw [cyclicWeight8_eq]
  unfold halfResidue
  omega

theorem cyclicWeight8_eq_iff (b : E → Bool) (u v : V) :
    cyclicWeight8 G b u = cyclicWeight8 G b v ↔
    degreeParity G u = degreeParity G v ∧ halfResidue G b u = halfResidue G b v := by
  rw [cyclicWeight8_half, cyclicWeight8_half]
  change _ ↔ (decide (degree G u % 2 = 1) = decide (degree G v % 2 = 1) ∧ _)
  rw [decide_mod2_eq]
  omega

theorem mod2_add_bit (a b : Nat) :
    decide ((a+b)%2=1) = (decide (a%2=1) ^^ decide (b%2=1)) := by
  by_cases ha : a%2=1 <;> by_cases hb : b%2=1
  · have h : (a+b)%2≠1 := by omega
    simp [ha,hb,h]
  · have h : (a+b)%2=1 := by omega
    simp [ha,hb,h]
  · have h : (a+b)%2=1 := by omega
    simp [ha,hb,h]
  · have h : (a+b)%2≠1 := by omega
    simp [ha,hb,h]

theorem halfResidue_middle (b : E → Bool) (v : V) :
    decide (halfResidue G b v % 2 = 1) = (halfDegreeParity G v ^^ redParity G b v) := by
  unfold halfResidue halfDegreeParity
  rw [redParity_count, Nat.mod_mod_of_dvd _ (by decide : 2 ∣ 4), mod2_add_bit]

theorem componentParity_xor (p q : V → Bool) (v : V) :
    componentParity G (fun u => p u ^^ q u) v =
      (componentParity G p v ^^ componentParity G q v) := by
  classical
  unfold componentParity
  rw [← xorSum_xor]
  apply xorSum_congr
  intro u hu
  change ((p u ^^ q u) && decide (Linked G u v)) = _
  cases p u <;> cases q u <;> cases decide (Linked G u v) <;> decide

theorem common_of_middle (p : V → Bool) (hp : HProper G p)
    (hpar : ∀ v ∈ G.vertices, componentParity G (fun u => halfDegreeParity G u ^^ p u) v = false) :
    CommonPairFeasible G := by
  obtain ⟨b,hb⟩ := (parity_realization G _).mpr hpar
  have hmid : ∀ v ∈ G.vertices, decide (halfResidue G b v % 2 = 1) = p v := by
    intro v hv
    rw [halfResidue_middle, hb v hv]
    cases halfDegreeParity G v <;> cases p v <;> decide
  refine ⟨b,?_⟩
  intro e he h
  obtain ⟨hd,hr⟩ := (cyclicWeight8_eq_iff G b _ _).mp h
  have heq : p (G.src e) = p (G.dst e) := by
    rw [← hmid _ (G.src_mem e he), ← hmid _ (G.dst_mem e he), hr]
  exact hp e he hd heq

theorem common_of_even_halfDegreeParity (he : ElementaryFeasible G)
    (hB : ∀ v ∈ G.vertices, componentParity G (halfDegreeParity G) v = false) : CommonPairFeasible G := by
  obtain ⟨p,hp,hpar⟩ := (elementary_iff_parity G).mp he
  apply common_of_middle G p hp
  intro v hv
  rw [componentParity_xor, hB v hv, hpar v hv]
  rfl


theorem total_redParity_even (b : E → Bool) : xorSum G.vertices (redParity G b) = false := by
  unfold redParity
  rw [xorSum_exchange]
  calc
    xorSum G.edges (fun e => xorSum G.vertices (fun u => b e && incidence G e u)) =
        xorSum G.edges (fun _ => false) := by
      apply xorSum_congr
      intro e he
      have h : xorSum G.vertices (fun u => b e && incidence G e u) =
          xorSum G.vertices (fun u => incidence G e u && b e) := by
        apply xorSum_congr
        intro u hu
        rw [Bool.and_comm]
      rw [h, xorSum_weighted_incidence G e he]
      exact Bool.xor_self _
    _ = false := xorSum_zero _

theorem nodup_filter_aux [DecidableEq A] (xs : List A) (p : A → Bool) (h : xs.Nodup) :
    (xs.filter p).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x ∉ xs := (List.nodup_cons.mp h).1
    have ht : xs.Nodup := (List.nodup_cons.mp h).2
    rw [List.filter_cons]
    by_cases hp : p x = true
    · simp only [hp, ite_true, List.nodup_cons]
      exact ⟨fun hm => hx (List.mem_filter.mp hm).1, ih ht⟩
    · simp [hp, ih ht]

def sameParityGraph : Graph V E where
  vertices := G.vertices
  edges := G.edges.filter (fun e => decide (degreeParity G (G.src e) = degreeParity G (G.dst e)))
  src := G.src
  dst := G.dst
  vertex_nodup := G.vertex_nodup
  edge_nodup := nodup_filter_aux _ _ G.edge_nodup
  src_mem e he := G.src_mem e (List.mem_filter.mp he).1
  dst_mem e he := G.dst_mem e (List.mem_filter.mp he).1
  loopless e he := G.loopless e (List.mem_filter.mp he).1

theorem sameParityGraph_edge (e : E) (he : e ∈ G.edges)
    (hd : degreeParity G (G.src e) = degreeParity G (G.dst e)) :
    e ∈ (sameParityGraph G).edges := by
  change e ∈ G.edges.filter _
  exact List.mem_filter.mpr ⟨he, by simp [hd]⟩

def Connected : Prop := ∀ u ∈ G.vertices, ∀ v ∈ G.vertices, Linked G u v

theorem componentParity_connected (hc : Connected G) (p : V → Bool) (v : V)
    (hv : v ∈ G.vertices) : componentParity G p v = xorSum G.vertices p := by
  classical
  unfold componentParity
  apply xorSum_congr
  intro u hu
  simp [hc u hu v hv]

noncomputable def hIndicator (v u : V) : Bool := by
  classical
  exact decide (Linked (sameParityGraph G) u v)

theorem hIndicator_eq_on_edge (v : V) (e : E) (he : e ∈ G.edges)
    (hd : degreeParity G (G.src e) = degreeParity G (G.dst e)) :
    hIndicator G v (G.src e) = hIndicator G v (G.dst e) := by
  classical
  have h : Linked (sameParityGraph G) (G.src e) (G.dst e) :=
    Linked.edge e (sameParityGraph_edge G e he hd)
  unfold hIndicator
  by_cases hs : Linked (sameParityGraph G) (G.src e) v
  · have ht := Linked.trans (Linked.symm h) hs
    simp [hs,ht]
  · have ht : ¬ Linked (sameParityGraph G) (G.dst e) v := fun ht => hs (Linked.trans h ht)
    simp [hs,ht]

theorem flip_h_component (p : V → Bool) (hp : HProper G p) (v : V) :
    HProper G (fun u => p u ^^ hIndicator G v u) := by
  intro e he hd h
  have hi := hIndicator_eq_on_edge G v e he hd
  change (p (G.src e) ^^ hIndicator G v (G.src e)) = (p (G.dst e) ^^ hIndicator G v (G.dst e)) at h
  rw [hi] at h
  exact hp e he hd (by
    cases hq : hIndicator G v (G.dst e) <;> simpa [hq] using h)

theorem connected_common_of_odd_H_component (hc : Connected G) (he : ElementaryFeasible G)
    (v : V) (hv : v ∈ G.vertices) (hodd : xorSum G.vertices (hIndicator G v) = true) :
    CommonPairFeasible G := by
  obtain ⟨p,hp,hpar⟩ := (elementary_iff_parity G).mp he
  have hp0 : xorSum G.vertices p = false := (componentParity_connected G hc p v hv).symm.trans (hpar v hv)
  by_cases hB : xorSum G.vertices (halfDegreeParity G) = true
  · apply common_of_middle G (fun u => p u ^^ hIndicator G v u) (flip_h_component G p hp v)
    intro u hu
    rw [componentParity_connected G hc _ u hu, xorSum_xor, xorSum_xor, hB, hp0, hodd]
    rfl
  · apply common_of_even_halfDegreeParity G he
    intro u hu
    rw [componentParity_connected G hc _ u hu]
    cases hb : xorSum G.vertices (halfDegreeParity G) <;> simp_all

theorem connected_counterexample_reduction (hc : Connected G) (he : ElementaryFeasible G)
    (hbad : ¬ CommonPairFeasible G) :
    xorSum G.vertices (halfDegreeParity G) = true ∧
    (∀ v ∈ G.vertices, xorSum G.vertices (hIndicator G v) = false) ∧
    (∃ v ∈ G.vertices, componentParity (sameParityGraph G) (halfDegreeParity G) v = true) := by
  have hB : xorSum G.vertices (halfDegreeParity G) = true := by
    cases h : xorSum G.vertices (halfDegreeParity G)
    · exact False.elim (hbad (common_of_even_halfDegreeParity G he (fun v hv =>
        (componentParity_connected G hc _ v hv).trans h)))
    · rfl
  refine ⟨hB, ?_, ?_⟩
  · intro v hv
    cases h : xorSum G.vertices (hIndicator G v)
    · rfl
    · exact False.elim (hbad (connected_common_of_odd_H_component G hc he v hv h))
  · by_cases hex : ∃ v ∈ G.vertices, componentParity (sameParityGraph G) (halfDegreeParity G) v = true
    · exact hex
    · exfalso
      have hp : ∀ v ∈ (sameParityGraph G).vertices,
          componentParity (sameParityGraph G) (halfDegreeParity G) v = false := by
        intro v hv
        cases h : componentParity (sameParityGraph G) (halfDegreeParity G) v
        · rfl
        · exact False.elim (hex ⟨v,hv,h⟩)
      obtain ⟨b,hb⟩ := (parity_realization (sameParityGraph G) _).mpr hp
      have hzero := total_redParity_even (sameParityGraph G) b
      have hEq : xorSum G.vertices (halfDegreeParity G) =
          xorSum (sameParityGraph G).vertices (redParity (sameParityGraph G) b) := by
        apply xorSum_congr
        intro v hv
        exact (hb v hv).symm
      rw [hEq, hzero] at hB
      contradiction

-- The exact domain restriction from the original question: finite simple
-- graphs without a connected component of order 1 or 2. Empty graphs are
-- vacuously feasible, and no maximum-degree or order bound is introduced.
noncomputable def Admissible : Prop := by
  classical
  exact ∀ v ∈ G.vertices, 3 ≤ G.vertices.countP (fun u => decide (Linked G u v))

def CommonPairClaim : Prop := Simple G → Admissible G → ElementaryFeasible G → CommonPairFeasible G

-- This is the actual unbounded conjecture, not a theorem proved in this file.
-- The following checks are of the exact model and proved reductions only.
#print axioms parity_realization
#print axioms elementary_iff_parity
#print axioms cyclicWeight8_eq_iff
#print axioms common_of_middle
#print axioms connected_counterexample_reduction

end PaletteLiteral145
