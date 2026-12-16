import Std

namespace SparseCycle27

-- A connected successor orbit with exactly its successor arcs.  For a
-- finite simple oriented graph, Fin m with cyclic successor describes an
-- induced directed cycle of length m.  The abstract form permits transport
-- between the orbit of a join and the orbit of its layer cycle.
inductive Reach {I : Type} (s : I → I) (i : I) : I → Prop where
  | refl : Reach s i i
  | step {j : I} : Reach s i j → Reach s i (s j)

theorem orbit_all {I : Type} {s : I → I} (conn : ∀ i j, Reach s i j)
    {P : I → Prop} (i : I) (hi : P i) (hs : ∀ j, P j → P (s j)) : ∀ j, P j := by
  intro j
  induction conn i j with
  | refl => exact hi
  | step _ ih => exact hs _ ih

structure InducedOrbit (V : Type) (E : V → V → Prop) where
  I : Type
  start : I
  next : I → I
  connected : ∀ i j, Reach next i j
  vertex : I → V
  inj : Function.Injective vertex
  induced : ∀ i j, E (vertex i) (vertex j) ↔ next i = j

def Asym {V : Type} (E : V → V → Prop) : Prop :=
  ∀ x y, E x y → ¬ E y x

def Indep {V : Type} (E : V → V → Prop) (P : V → Prop) : Prop :=
  ∀ x y, P x → P y → ¬ E x y

def join {B V : Type} (s : B → B) (J : V → Prop) (E : V → V → Prop)
    (x y : B × V) : Prop :=
  (x.1 = y.1 ∧ E x.2 y.2) ∨ (s x.1 = y.1 ∧ J x.2 ∧ J y.2)

theorem join_asym {B V : Type} {s : B → B} {J : V → Prop} {E : V → V → Prop}
    (hfix : ∀ b, s b ≠ b) (h2 : ∀ b, s (s b) ≠ b) (hE : Asym E) :
    Asym (join s J E) := by
  intro x y hxy hyx
  rcases hxy with ⟨h, e⟩ | ⟨h, _, _⟩
  · rcases hyx with ⟨_, e'⟩ | ⟨h', _, _⟩
    · exact hE _ _ e e'
    · exact hfix y.1 (h'.trans h)
  · rcases hyx with ⟨h', _⟩ | ⟨h', _, _⟩
    · exact hfix x.1 (h.trans h')
    · exact h2 x.1 (by rw [h, h'])

theorem join_same {B V : Type} {s : B → B} {J : V → Prop} {E : V → V → Prop}
    (hfix : ∀ b, s b ≠ b) (b : B) (x y : V) :
    join s J E (b,x) (b,y) ↔ E x y := by
  simp [join, hfix b]

theorem join_preserves_other_indep {B V : Type} {s : B → B} {J P : V → Prop}
    {E : V → V → Prop} (hP : Indep E P) (hdisj : ∀ x, P x → ¬ J x) :
    Indep (join s J E) (fun x => P x.2) := by
  intro x y hx hy he
  rcases he with ⟨_, h⟩ | ⟨_, h, _⟩
  · exact hP _ _ hx hy h
  · exact hdisj _ hx h

-- A join cycle is internal to one copy, or its layer map is bijective
-- and conjugates its successor to the layer successor.
theorem join_orbit_dichotomy {B V : Type} {s : B → B} {J : V → Prop}
    {E : V → V → Prop} (_hfix : ∀ b, s b ≠ b)
    (hc : ∀ b b', Reach s b b') (C : InducedOrbit (B × V) (join s J E)) :
    (∃ b, ∀ i, (C.vertex i).1 = b) ∨
    ((Function.Injective (fun i => (C.vertex i).1) ∧ Function.Surjective (fun i => (C.vertex i).1)) ∧
      ∀ i, (C.vertex (C.next i)).1 = s (C.vertex i).1) := by
  classical
  by_cases hall : ∃ b, ∀ i, (C.vertex i).1 = b
  · exact Or.inl hall
  right
  let Exit (b : B) : Prop := ∃ i : C.I,
    (C.vertex i).1 = b ∧ (C.vertex (C.next i)).1 ≠ b
  have hexit : ∀ i : C.I, Exit (C.vertex i).1 := by
    intro i
    apply Classical.byContradiction
    intro hn
    have hs : ∀ j : C.I, (C.vertex j).1 = (C.vertex i).1 →
        (C.vertex (C.next j)).1 = (C.vertex i).1 := by
      intro j hj
      apply Classical.byContradiction
      intro h
      exact hn ⟨j,hj,h⟩
    exact hall ⟨(C.vertex i).1, orbit_all C.connected i rfl hs⟩
  have hevery : ∀ b, Exit b := by
    apply orbit_all hc (C.vertex C.start).1 (hexit C.start)
    intro b hb
    obtain ⟨i, hi, hni⟩ := hb
    have ha := (C.induced i (C.next i)).2 rfl
    rcases ha with ⟨h, _⟩ | ⟨h, _, _⟩
    · exact False.elim (hni (h.symm.trans hi))
    · rw [← hi, h]
      exact hexit (C.next i)
  let rep : B → C.I := fun b => Classical.choose (hevery b)
  have hr : ∀ b, (C.vertex (rep b)).1 = b ∧
      (C.vertex (C.next (rep b))).1 ≠ b := fun b => Classical.choose_spec (hevery b)
  have hJ : ∀ b, J (C.vertex (rep b)).2 := by
    intro b
    have ha := (C.induced (rep b) (C.next (rep b))).2 rfl
    rcases ha with ⟨h, _⟩ | ⟨_, h, _⟩
    · exact False.elim ((hr b).2 (h.symm.trans (hr b).1))
    · exact h
  have hstep : ∀ b, C.next (rep b) = rep (s b) := by
    intro b
    apply (C.induced _ _).1
    exact Or.inr ⟨by rw [(hr b).1,(hr (s b)).1], hJ b, hJ (s b)⟩
  have hsurj : Function.Surjective rep := by
    change ∀ i, ∃ b, rep b = i
    apply orbit_all C.connected (P := fun i => ∃ b, rep b = i) (rep (C.vertex C.start).1)
    · exact ⟨_, rfl⟩
    · intro i hi
      obtain ⟨b,rfl⟩ := hi
      exact ⟨s b,(hstep b).symm⟩
  constructor
  · constructor
    · intro i j hij
      obtain ⟨b,rfl⟩ := hsurj i
      obtain ⟨d,rfl⟩ := hsurj j
      change (C.vertex (rep b)).1 = (C.vertex (rep d)).1 at hij
      rw [(hr b).1,(hr d).1] at hij
      rw [hij]
    · intro b
      exact ⟨rep b,(hr b).1⟩
  · intro i
    obtain ⟨b,rfl⟩ := hsurj i
    rw [hstep, (hr b).1, (hr (s b)).1]

-- The internal case really is an induced orbit in the original copy.
theorem internal_orbit {B V : Type} {s : B → B} {J : V → Prop}
    {E : V → V → Prop} (hfix : ∀ b, s b ≠ b)
    (C : InducedOrbit (B × V) (join s J E)) (b : B)
    (h : ∀ i, (C.vertex i).1 = b) : ∃ D : InducedOrbit V E,
      D.I = C.I := by
  let vertex : C.I → V := fun i => (C.vertex i).2
  refine ⟨⟨C.I,C.start,C.next,C.connected,vertex,?_,?_⟩,rfl⟩
  · intro i j hij
    apply C.inj
    exact Prod.ext ((h i).trans (h j).symm) hij
  · intro i j
    have he := C.induced i j
    have hi : C.vertex i = (b,vertex i) := Prod.ext (h i) rfl
    have hj : C.vertex j = (b,vertex j) := Prod.ext (h j) rfl
    rw [hi,hj,join_same hfix] at he
    exact he

def NoMono {V C : Type} (E : V → V → Prop) (col : V → C) : Prop :=
  ∀ D : InducedOrbit V E, ¬ ∃ c : C, ∀ i, col (D.vertex i) = c

theorem noMono_copy {B V C : Type} {s : B → B} {J : V → Prop}
    {E : V → V → Prop} (hfix : ∀ b, s b ≠ b) (col : B × V → C)
    (hm : NoMono (join s J E) col) (b : B) :
    NoMono E (fun v => col (b,v)) := by
  intro D hmono
  let D' : InducedOrbit (B × V) (join s J E) := by
    refine ⟨D.I,D.start,D.next,D.connected,fun i => (b,D.vertex i),?_,?_⟩
    · intro i j h
      exact D.inj (congrArg Prod.snd h)
    · intro i j
      rw [join_same hfix]
      exact D.induced i j
  exact hm D' hmono

-- If all t selected sets are rainbow, a monochromatic induced layer
-- orbit exists.  Hence at least one copy misses a color.
theorem join_probe_missing {B V C : Type} {s : B → B} {J : V → Prop}
    {E : V → V → Prop} (b0 : B) (c0 : C) (_hfix : ∀ b, s b ≠ b)
    (hc : ∀ b b', Reach s b b') (hE : Asym E)
    (col : B × V → C) (hm : NoMono (join s J E) col) :
    ∃ b c, ∀ v, J v → col (b,v) ≠ c := by
  classical
  apply Classical.byContradiction
  intro hn
  have hf : ∀ b : B, ∃ v : V, J v ∧ col (b,v) = c0 := by
    intro b
    apply Classical.byContradiction
    intro h
    apply hn
    exact ⟨b,c0,fun v hv hcol => h ⟨v,hv,hcol⟩⟩
  let v : B → V := fun b => Classical.choose (hf b)
  have hv : ∀ b, J (v b) ∧ col (b,v b) = c0 := fun b => Classical.choose_spec (hf b)
  let D : InducedOrbit (B × V) (join s J E) := by
    refine ⟨B,b0,s,hc,fun b => (b,v b),?_,?_⟩
    · intro b d h
      exact congrArg Prod.fst h
    · intro b d
      change ((b = d ∧ E (v b) (v d)) ∨ (s b = d ∧ J (v b) ∧ J (v d))) ↔ s b = d
      constructor
      · intro h
        rcases h with ⟨rfl,he⟩ | ⟨h,_,_⟩
        · exact False.elim (hE _ _ he he)
        · exact h
      · intro h
        exact Or.inr ⟨h,(hv b).1,(hv d).1⟩
  exact hm D ⟨c0, fun b => (hv b).2⟩

-- Vertices in a join tower remember a sequence of layer choices and
-- their initial vertex; each probe is processed only once.
def TowerV (B V : Type) : Nat → Type
  | 0 => V
  | n+1 => B × TowerV B V n

def Route (B : Type) : Nat → Type
  | 0 => Unit
  | n+1 => B × Route B n

def baseOf {B V : Type} : (n : Nat) → TowerV B V n → V
  | 0, v => v
  | n+1, x => baseOf n x.2

def embed {B V : Type} : (n : Nat) → Route B n → V → TowerV B V n
  | 0, _, v => v
  | n+1, p, v => (p.1,embed n p.2 v)

theorem base_embed {B V : Type} (n : Nat) (p : Route B n) (v : V) :
    baseOf n (embed n p v) = v := by
  induction n with
  | zero => rfl
  | succ n ih => exact ih p.2

def towerArc {B V : Type} (s : B → B) (probe : V → Nat) (E : V → V → Prop) :
    (n : Nat) → TowerV B V n → TowerV B V n → Prop
  | 0 => E
  | n+1 => join s (fun v => probe (baseOf n v) = n) (towerArc s probe E n)

theorem tower_asym {B V : Type} {s : B → B} {probe : V → Nat} {E : V → V → Prop}
    (hfix : ∀ b, s b ≠ b) (h2 : ∀ b, s (s b) ≠ b) (hE : Asym E) (n : Nat) :
    Asym (towerArc s probe E n) := by
  induction n with
  | zero => exact hE
  | succ n ih => exact join_asym hfix h2 ih

theorem tower_unused_indep {B V : Type} {s : B → B} {probe : V → Nat}
    {E : V → V → Prop} (h : ∀ j, Indep E (fun v => probe v = j))
    (n j : Nat) (hn : n ≤ j) :
    Indep (towerArc s probe E n) (fun v => probe (baseOf n v) = j) := by
  induction n with
  | zero => exact h j
  | succ n ih =>
    apply join_preserves_other_indep (ih (by omega))
    intro x hx hx'
    exact (by omega : j ≠ n) (hx.symm.trans hx')

theorem tower_select_path {B V C : Type} {s : B → B} {probe : V → Nat}
    {E : V → V → Prop} (b0 : B) (c0 : C) (hfix : ∀ b, s b ≠ b)
    (h2 : ∀ b, s (s b) ≠ b) (hc : ∀ b b', Reach s b b') (hE : Asym E)
    (n : Nat) (col : TowerV B V n → C) (hm : NoMono (towerArc s probe E n) col) :
    ∃ p : Route B n, ∀ j, j < n → ∃ c : C, ∀ v, probe v = j → col (embed n p v) ≠ c := by
  induction n with
  | zero => exact ⟨(), fun j hj => False.elim (by omega)⟩
  | succ n ih =>
    have he := tower_asym (probe := probe) hfix h2 hE n
    change NoMono (join s (fun v => probe (baseOf n v) = n) (towerArc s probe E n)) col at hm
    obtain ⟨b,c,hmiss⟩ := join_probe_missing b0 c0 hfix hc he col hm
    obtain ⟨p,hp⟩ := ih (fun v => col (b,v)) (noMono_copy hfix col hm b)
    refine ⟨(b,p),?_⟩
    intro j hj
    by_cases h : j = n
    · subst j
      exact ⟨c,fun v hv => hmiss (embed n p v) (by rwa [base_embed])⟩
    · exact hp j (by omega)

theorem tower_base_noMono {B V C : Type} {s : B → B} {probe : V → Nat}
    {E : V → V → Prop} (hfix : ∀ b, s b ≠ b) (n : Nat)
    (col : TowerV B V n → C) (hm : NoMono (towerArc s probe E n) col)
    (p : Route B n) : NoMono E (fun v => col (embed n p v)) := by
  induction n with
  | zero => exact hm
  | succ n ih =>
    change NoMono (join s (fun v => probe (baseOf n v) = n) (towerArc s probe E n)) col at hm
    exact ih (fun v => col (p.1,v)) (noMono_copy hfix col hm p.1) p.2

theorem tower_forces_new_color {B V C : Type} {s : B → B} {probe : V → Nat}
    {E : V → V → Prop} (b0 : B) (c0 : C) (hfix : ∀ b, s b ≠ b)
    (h2 : ∀ b, s (s b) ≠ b) (hc : ∀ b b', Reach s b b') (hE : Asym E)
    (r : Nat) (hrainbow : ∀ col : V → C, NoMono E col →
      ∃ j, j < r ∧ ∀ c : C, ∃ v, probe v = j ∧ col v = c) :
    ∀ col : TowerV B V r → C, ¬ NoMono (towerArc s probe E r) col := by
  intro col hm
  obtain ⟨p,hp⟩ := tower_select_path b0 c0 hfix h2 hc hE r col hm
  obtain ⟨j,hj,hr⟩ := hrainbow _ (tower_base_noMono hfix r col hm p)
  obtain ⟨c,hc'⟩ := hp j hj
  obtain ⟨v,hv,hcol⟩ := hr c
  exact hc' v hv hcol

-- Proper-coloring condition on the join, given lists disjoint at
-- adjacent layer indices. Hall's theorem and the random-list existence
-- argument establishing suitable lists are separate analytic lemmas.
def Proper {V C : Type} (E : V → V → Prop) (col : V → C) : Prop :=
  ∀ x y, E x y → col x ≠ col y

theorem join_proper {B V C : Type} {s : B → B} {J : V → Prop}
    {E : V → V → Prop} (col : B × V → C) (A : B → C → Prop)
    (hlocal : ∀ b, Proper E (fun v => col (b,v)))
    (hcompat : ∀ b v, J v → A b (col (b,v)))
    (hdisj : ∀ b c, A b c → ¬ A (s b) c) : Proper (join s J E) col := by
  intro x y hxy hcol
  rcases hxy with ⟨h,he⟩ | ⟨h,hx,hy⟩
  · obtain ⟨b,v⟩ := x
    obtain ⟨d,w⟩ := y
    change b = d at h
    subst d
    exact hlocal b _ _ he hcol
  · have hA := hcompat x.1 x.2 hx
    have hB := hcompat y.1 y.2 hy
    change A x.1 (col x) at hA
    change A y.1 (col y) at hB
    rw [← h, ← hcol] at hB
    exact hdisj x.1 _ hA hB

#print axioms join_asym
#print axioms join_preserves_other_indep
#print axioms join_orbit_dichotomy
#print axioms internal_orbit
#print axioms join_probe_missing
#print axioms tower_unused_indep
#print axioms tower_forces_new_color
#print axioms join_proper

-- Cardinality condition: every induced orbit has exactly the size of B.
-- Using a bijection rather than a numeric Fintype.card permits Std-only proofs.
def OrbitSize {V : Type} (E : V → V → Prop) (B : Type) : Prop :=
  ∀ C : InducedOrbit V E, ∃ f : C.I → B, Function.Injective f ∧ Function.Surjective f

theorem join_size {B V : Type} {s : B → B} {J : V → Prop} {E : V → V → Prop}
    (hfix : ∀ b, s b ≠ b) (hc : ∀ b b', Reach s b b')
    (hE : OrbitSize E B) : OrbitSize (join s J E) B := by
  intro C
  rcases join_orbit_dichotomy hfix hc C with ⟨b,hb⟩ | ⟨hs,_⟩
  · obtain ⟨D,hD⟩ := internal_orbit hfix C b hb
    have h := hE D
    rw [hD] at h
    exact h
  · exact ⟨_,hs⟩

theorem tower_size {B V : Type} {s : B → B} {probe : V → Nat} {E : V → V → Prop}
    (hfix : ∀ b, s b ≠ b) (hc : ∀ b b', Reach s b b')
    (hE : OrbitSize E B) (n : Nat) : OrbitSize (towerArc s probe E n) B := by
  induction n with
  | zero => exact hE
  | succ n ih => exact join_size hfix hc ih

def NoTT {V : Type} (E : V → V → Prop) : Prop :=
  ∀ x y z, E x y → E x z → E y z → False

theorem join_noTT {B V : Type} {s : B → B} {J : V → Prop} {E : V → V → Prop}
    (hfix : ∀ b, s b ≠ b) (h2 : ∀ b, s (s b) ≠ b)
    (hE : NoTT E) (hJ : Indep E J) : NoTT (join s J E) := by
  have same : ∀ {x y : B × V}, x.1 = y.1 → join s J E x y → E x.2 y.2 := by
    intro x y he ha
    rcases ha with ⟨_,h⟩ | ⟨h,_,_⟩
    · exact h
    · exact False.elim (hfix x.1 (h.trans he.symm))
  have diff : ∀ {x y : B × V}, x.1 ≠ y.1 → join s J E x y →
      s x.1 = y.1 ∧ J x.2 ∧ J y.2 := by
    intro x y he ha
    rcases ha with ⟨h,_⟩ | h
    · exact False.elim (he h)
    · exact h
  intro x y z hxy hxz hyz
  by_cases e1 : x.1 = y.1
  · by_cases e2 : x.1 = z.1
    · exact hE _ _ _ (same e1 hxy) (same e2 hxz) (same (e1.symm.trans e2) hyz)
    · have h1 := diff e2 hxz
      have h2' := diff (fun h => e2 (e1.trans h)) hyz
      exact hJ _ _ h1.2.1 h2'.2.1 (same e1 hxy)
  · have h1 := diff e1 hxy
    by_cases e2 : x.1 = z.1
    · have h2' := diff (fun h => e1 (e2.trans h.symm)) hyz
      exact h2 x.1 (by rw [h1.1,h2'.1,← e2])
    · have h2' := diff e2 hxz
      have e3 := h1.1.symm.trans h2'.1
      exact hJ _ _ h1.2.2 h2'.2.2 (same e3 hyz)

theorem tower_noTT {B V : Type} {s : B → B} {probe : V → Nat} {E : V → V → Prop}
    (hfix : ∀ b, s b ≠ b) (h2 : ∀ b, s (s b) ≠ b)
    (hE : NoTT E) (hI : ∀ j, Indep E (fun v => probe v = j)) (n : Nat) :
    NoTT (towerArc s probe E n) := by
  induction n with
  | zero => exact hE
  | succ n ih => exact join_noTT hfix h2 ih (tower_unused_indep hI n n (Nat.le_refl n))

-- Literal cyclic successor.  This interface checks the intended cycle
-- length on Fin t, rather than only an informal abstract orbit condition.
def finNext {n : Nat} (hn : 0 < n) (i : Fin n) : Fin n :=
  if h : i.val + 1 < n then ⟨i.val + 1,h⟩ else ⟨0,hn⟩

theorem finNext_val {n : Nat} (hn : 0 < n) (i : Fin n) :
    (finNext hn i).val = if i.val+1<n then i.val+1 else 0 := by
  unfold finNext
  split <;> rfl

theorem reach_trans {I : Type} {s : I → I} {i j l : I}
    (hij : Reach s i j) (hjl : Reach s j l) : Reach s i l := by
  induction hjl with
  | refl => exact hij
  | step _ ih => exact Reach.step ih

theorem finReach_inc {n : Nat} (hn : 0 < n) (i : Fin n) (d : Nat)
    (hd : i.val + d < n) : Reach (finNext hn) i ⟨i.val + d,hd⟩ := by
  induction d with
  | zero =>
    have he : (⟨i.val + 0,hd⟩ : Fin n) = i := Fin.ext (by change i.val + 0 = i.val; omega)
    rw [he]
    exact Reach.refl
  | succ d ih =>
    have hlt : i.val + d < n := by omega
    have he : finNext hn ⟨i.val+d,hlt⟩ = ⟨i.val+(d+1),hd⟩ := by
      apply Fin.ext
      simp [finNext,hd,Nat.add_assoc]
    rw [← he]
    exact Reach.step (ih hlt)

theorem finReach_all {n : Nat} (hn : 0 < n) (i j : Fin n) : Reach (finNext hn) i j := by
  by_cases h : i.val ≤ j.val
  · have hlt : i.val+(j.val-i.val)<n := by omega
    have he : (⟨i.val+(j.val-i.val),hlt⟩ : Fin n) = j := Fin.ext (by change i.val+(j.val-i.val) = j.val; omega)
    rw [← he]
    exact finReach_inc hn i _ _
  · have hlast : i.val + (n-1-i.val) < n := by omega
    let last : Fin n := ⟨n-1,by omega⟩
    have he : (⟨i.val+(n-1-i.val),hlast⟩ : Fin n) = last := Fin.ext (by dsimp [last]; omega)
    have hr : Reach (finNext hn) i last := by rw [← he]; exact finReach_inc hn i _ _
    have hz : finNext hn last = ⟨0,hn⟩ := by
      apply Fin.ext
      simp [finNext,last,show ¬ n-1+1<n by omega]
    have hr0 : Reach (finNext hn) i ⟨0,hn⟩ := by rw [← hz]; exact Reach.step hr
    have hrj := finReach_inc hn ⟨0,hn⟩ j.val (by simp)
    have he' : (⟨0+j.val, by simp⟩ : Fin n) = j := Fin.ext (by simp)
    rw [he'] at hrj
    exact reach_trans hr0 hrj

theorem finNext_no1 {n : Nat} (hn : 3 ≤ n) (i : Fin n) : finNext (by omega) i ≠ i := by
  intro h
  have hv := congrArg Fin.val h
  simp only [finNext_val] at hv
  split at hv <;> omega

theorem finNext_no2 {n : Nat} (hn : 3 ≤ n) (i : Fin n) :
    finNext (by omega) (finNext (by omega) i) ≠ i := by
  intro h
  have hv := congrArg Fin.val h
  simp only [finNext_val] at hv
  repeat' split at hv
  all_goals omega

theorem literal_size {V : Type} {E : V → V → Prop} {t m : Nat}
    (hm : 3 ≤ m) (hE : OrbitSize E (Fin t)) (f : Fin m → V) (hinj : Function.Injective f)
    (hi : ∀ i j, E (f i) (f j) ↔ finNext (by omega : 0 < m) i = j) :
    ∃ g : Fin m → Fin t, Function.Injective g ∧ Function.Surjective g :=
  hE ⟨Fin m,⟨0,by omega⟩,finNext (by omega),finReach_all (by omega),f,hinj,hi⟩

-- A finite injection Fin m → Fin t implies m ≤ t by an elementary
-- no-duplicates argument on the mapped list of all m indices.
theorem fin_inj_le {m t : Nat} (g : Fin m → Fin t) (hg : Function.Injective g) : m ≤ t := by
  let xs := (List.finRange m).map (fun i => (g i).val)
  have hi : Function.Injective (fun i : Fin m => (g i).val) := fun _ _ h => hg (Fin.ext h)
  have hnd : xs.Nodup := by
    rw [List.nodup_iff_pairwise_ne]
    unfold xs
    rw [List.pairwise_map]
    exact (List.nodup_iff_pairwise_ne.mp (List.nodup_finRange m)).imp (fun h he => h (hi he))
  have hsub : xs ⊆ List.range t := by
    intro x hx
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp hx
    exact List.mem_range.mpr (g i).isLt
  have hh := List.Nodup.length_le_of_subset hnd hsub
  simpa [xs] using hh

theorem literal_exact_length {V : Type} {E : V → V → Prop} {t m : Nat}
    (hm : 3 ≤ m) (hE : OrbitSize E (Fin t)) (f : Fin m → V) (hinj : Function.Injective f)
    (hi : ∀ i j, E (f i) (f j) ↔ finNext (by omega : 0 < m) i = j) : m = t := by
  obtain ⟨g,hg,hs⟩ := literal_size hm hE f hinj hi
  have h1 := fin_inj_le g hg
  let rev : Fin t → Fin m := fun j => Classical.choose (hs j)
  have hr : ∀ j, g (rev j) = j := fun j => Classical.choose_spec (hs j)
  have hrev : Function.Injective rev := by
    intro i j h
    rw [← hr i, ← hr j,h]
  have h2 := fin_inj_le rev hrev
  omega

-- A proper coloring of every base coordinate is selected separately per
-- route.  All crossing arcs only use the single label of both endpoints.
def routeOf {B V : Type} : (n : Nat) → TowerV B V n → Route B n
  | 0, _ => ()
  | n+1, x => (x.1,routeOf n x.2)

def branch {B : Type} : (n : Nat) → Route B n → Nat → Option B
  | 0, _, _ => none
  | n+1, p, j => if j = n then some p.1 else branch n p.2 j

theorem branch_some_lt {B : Type} {n : Nat} {p : Route B n} {j : Nat} {b : B}
    (h : branch n p j = some b) : j<n := by
  induction n with
  | zero => simp [branch] at h
  | succ n ih =>
    by_cases hj : j=n
    · omega
    · have h' : branch n p.2 j = some b := by simpa [branch,hj] using h
      have := ih h'
      omega

theorem tower_proper {B V C : Type} {s : B → B} {probe : V → Nat} {E : V → V → Prop}
    (A : Nat → B → C → Prop) (hd : ∀ j b c, A j b c → ¬ A j (s b) c)
    (n : Nat) (col : TowerV B V n → C)
    (hloc : ∀ p : Route B n, Proper E (fun v => col (embed n p v)))
    (hcomp : ∀ x j b, probe (baseOf n x) = j → branch n (routeOf n x) j = some b → A j b (col x)) :
    Proper (towerArc s probe E n) col := by
  induction n with
  | zero => exact hloc ()
  | succ n ih =>
    apply join_proper col (A n) _ _ (hd n)
    · intro b
      apply ih (fun v => col (b,v))
      · intro p
        exact hloc (b,p)
      · intro x j d hp hb
        have hj := branch_some_lt hb
        exact hcomp (b,x) j d hp (by simpa [branch,routeOf,show j≠n by omega] using hb)
    · intro b v hv
      exact hcomp (b,v) n b hv (by simp [branch,routeOf])

#print axioms tower_size
#print axioms tower_noTT
#print axioms finReach_all
#print axioms literal_exact_length
#print axioms tower_proper

-- The coordinate system and its pigeonhole proof adapt the sparse-coordinate
-- construction of Agent 4; the forcing tower here uses cyclic joins instead
-- of triangle hubs and applies to every cyclic layer length.
structure Coord (q r : Nat) where
  xs : List Nat
  size : xs.length = q
  inc : xs.Pairwise (· < ·)
  within : ∀ i ∈ xs, i < r

def pick {q r : Nat} (C : Coord q r) (j : Fin q) : Nat :=
  C.xs[j.val]'(by rw [C.size]; exact j.isLt)

theorem pick_mem {q r : Nat} (C : Coord q r) (j : Fin q) : pick C j ∈ C.xs :=
  List.getElem_mem _

theorem pick_lt {q r : Nat} (C : Coord q r) (j : Fin q) : pick C j < r :=
  C.within _ (pick_mem C j)

theorem pick_injective {q r : Nat} (C : Coord q r) : Function.Injective (pick C) := by
  intro i j h
  apply Fin.ext
  have hnd : C.xs.Nodup := C.inc.imp (fun h => Nat.ne_of_lt h)
  exact hnd.eq_of_getElem_eq (by rw [C.size]; exact i.isLt) (by rw [C.size]; exact j.isLt) h

private theorem flatMap_bound {α β : Type} (L : List α) (F : α → List β)
    (b : Nat) (h : ∀ i ∈ L, (F i).length ≤ b) : (L.flatMap F).length ≤ L.length * b := by
  induction L with
  | nil => simp
  | cons a t ih =>
    simp only [List.flatMap_cons, List.length_append, List.length_cons, Nat.add_mul, Nat.one_mul]
    have h1 := h a (by simp)
    have h2 := ih (fun i hi => h i (by simp [hi]))
    omega

theorem monochromatic_coord {q k r : Nat} (hq : 0 < q) (hr : k * (q-1) < r)
    (f : Nat → Nat) (hf : ∀ j < r, f j < k) :
    ∃ C : Coord q r, ∃ a < k, ∀ j ∈ C.xs, f j = a := by
  classical
  let cls : Nat → List Nat := fun a => (List.range r).filter (fun j => f j == a)
  have hmem : ∀ a j, j ∈ cls a ↔ j < r ∧ f j = a := by
    intro a j
    simp [cls]
  have hsub : List.range r ⊆ (List.range k).flatMap cls := by
    intro i hi
    have hir := List.mem_range.mp hi
    exact List.mem_flatMap.mpr ⟨f i, List.mem_range.mpr (hf i hir),(hmem _ _).mpr ⟨hir,rfl⟩⟩
  have hcover := List.Nodup.length_le_of_subset List.nodup_range hsub
  have hex : ∃ a < k, q ≤ (cls a).length := by
    apply Classical.byContradiction
    intro hno
    have hbound := flatMap_bound (List.range k) cls (q-1) (by
      intro a ha
      have hak := List.mem_range.mp ha
      have hh : ¬ q ≤ (cls a).length := fun h => hno ⟨a,hak,h⟩
      omega)
    simp only [List.length_range] at hcover hbound
    omega
  obtain ⟨a,ha,hsize⟩ := hex
  let xs := (cls a).take q
  have hs : xs.length = q := by simp [xs,List.length_take,Nat.min_eq_left hsize]
  have hinc : xs.Pairwise (· < ·) := List.Pairwise.take (List.Pairwise.filter _ List.pairwise_lt_range)
  have hwithin : ∀ j ∈ xs, j < r := fun j hj => ((hmem a j).mp (List.mem_of_mem_take hj)).1
  refine ⟨⟨xs,hs,hinc,hwithin⟩,a,ha,?_⟩
  intro j hj
  exact ((hmem a j).mp (List.mem_of_mem_take hj)).2

def baseArc {V : Type} {q r : Nat} (E : V → V → Prop) :
    (Coord q r × V) → (Coord q r × V) → Prop := fun x y => x.1 = y.1 ∧ E x.2 y.2

def sparse {V : Type} {q r : Nat} (p : V → Fin q) (x : Coord q r × V) : Nat :=
  pick x.1 (p x.2)

theorem sparse_indep {V : Type} {q r : Nat} {E : V → V → Prop} {p : V → Fin q}
    (hp : Proper E p) (j : Nat) : Indep (baseArc (q:=q) (r:=r) E) (fun v => sparse p v=j) := by
  intro x y hx hy he
  have heq : pick x.1 (p x.2) = pick x.1 (p y.2) := by
    have h := hx.trans hy.symm
    change pick x.1 (p x.2) = pick y.1 (p y.2) at h
    rw [← he.1] at h
    exact h
  exact hp _ _ he.2 (pick_injective x.1 heq)

theorem base_asym {V : Type} {q r : Nat} {E : V → V → Prop} (h : Asym E) :
    Asym (baseArc (q:=q) (r:=r) E) := fun _ _ he he' => h _ _ he.2 he'.2

theorem base_noTT {V : Type} {q r : Nat} {E : V → V → Prop} (h : NoTT E) :
    NoTT (baseArc (q:=q) (r:=r) E) := fun _ _ _ a b c => h _ _ _ a.2 b.2 c.2

theorem base_size {V B : Type} {q r : Nat} {E : V → V → Prop} (h : OrbitSize E B) :
    OrbitSize (baseArc (q:=q) (r:=r) E) B := by
  intro C
  have hsame : ∀ i : C.I, (C.vertex i).1 = (C.vertex C.start).1 := by
    apply orbit_all C.connected (P:=fun i => (C.vertex i).1 = (C.vertex C.start).1) C.start rfl
    intro i hi
    exact (((C.induced i (C.next i)).2 rfl).1).symm.trans hi
  let D : InducedOrbit V E := by
    refine ⟨C.I,C.start,C.next,C.connected,fun i => (C.vertex i).2,?_,?_⟩
    · intro i j hij
      apply C.inj
      exact Prod.ext ((hsame i).trans (hsame j).symm) hij
    · intro i j
      constructor
      · intro he
        exact (C.induced i j).1 ⟨(hsame i).trans (hsame j).symm,he⟩
      · intro he
        exact ((C.induced i j).2 he).2
  exact h D

theorem base_noMono_copy {V K : Type} {q r : Nat} {E : V → V → Prop}
    (col : Coord q r × V → K) (hm : NoMono (baseArc E) col) (C : Coord q r) :
    NoMono E (fun v => col (C,v)) := by
  intro D hmono
  let D' : InducedOrbit (Coord q r × V) (baseArc E) := by
    refine ⟨D.I,D.start,D.next,D.connected,fun i => (C,D.vertex i),?_,?_⟩
    · intro i j h
      exact D.inj (congrArg Prod.snd h)
    · intro i j
      change (C=C ∧ E (D.vertex i) (D.vertex j)) ↔ D.next i=j
      simp [D.induced]
  exact hm D' hmono

-- A coloring by k+1 colors which misses one color relabels to k colors.
theorem all_colors {V : Type} {E : V → V → Prop} {k : Nat}
    (hno : ∀ col : V → Fin k, ¬ NoMono E col)
    (col : V → Fin (k+1)) (hm : NoMono E col) : ∀ a, ∃ v, col v = a := by
  intro a
  apply Classical.byContradiction
  intro hn
  have hne : ∀ v, (col v).val ≠ a.val := fun v h => hn ⟨v,Fin.ext h⟩
  let relabel : V → Fin k := fun v => if h : (col v).val < a.val then
      ⟨(col v).val,by have := a.isLt; omega⟩ else
      ⟨(col v).val-1,by have := (col v).isLt; have := hne v; omega⟩
  have hinj : ∀ x y, relabel x = relabel y → col x = col y := by
    intro x y h
    apply Fin.ext
    have hv := congrArg Fin.val h
    simp only [relabel] at hv
    split at hv <;> split at hv <;> simp only [Fin.val_mk] at hv <;> have := hne x <;> have := hne y <;> omega
  apply hno relabel
  intro D hmono
  obtain ⟨b,hb⟩ := hmono
  apply hm D
  exact ⟨col (D.vertex D.start),fun i => hinj _ _ ((hb i).trans (hb D.start).symm)⟩

theorem sparse_rainbow {V : Type} {E : V → V → Prop} {q k r : Nat}
    (hq : 0 < q) (hr : (k+1)*(q-1)<r) (p : V → Fin q)
    (hno : ∀ col : V → Fin k, ¬ NoMono E col)
    (col : Coord q r × V → Fin (k+1)) (hm : NoMono (baseArc E) col) :
    ∃ j, j<r ∧ ∀ c : Fin (k+1), ∃ v, sparse p v=j ∧ col v=c := by
  classical
  apply Classical.byContradiction
  intro hn
  have miss : ∀ j<r, ∃ c : Fin (k+1), ∀ v, sparse p v=j → col v≠c := by
    intro j hj
    apply Classical.byContradiction
    intro h
    apply hn
    refine ⟨j,hj,?_⟩
    intro c
    apply Classical.byContradiction
    intro hc
    exact h ⟨c,fun v hv he => hc ⟨v,hv,he⟩⟩
  let f : Nat → Nat := fun j => if h : j<r then (Classical.choose (miss j h)).val else 0
  have hf : ∀ j<r, f j<k+1 := by
    intro j hj
    simp [f,hj]
  obtain ⟨C,a,ha,hC⟩ := monochromatic_coord hq hr f hf
  obtain ⟨v,hv⟩ := all_colors hno _ (base_noMono_copy col hm C) ⟨a,ha⟩
  let j := pick C (p v)
  have hj : j<r := pick_lt C (p v)
  have hja : f j=a := hC j (pick_mem C (p v))
  have he : Classical.choose (miss j hj) = ⟨a,ha⟩ := Fin.ext (by simpa [f,hj] using hja)
  exact Classical.choose_spec (miss j hj) (C,v) rfl (hv.trans he.symm)

-- Whole recursive step with the literal source class and the actual
-- sparse coordinate graph, not an oracle for rainbow probes.
theorem sparse_cycle_step {V : Type} {E : V → V → Prop} {t q k r : Nat}
    (ht : 3≤t) (hq : 0<q) (hr : (k+1)*(q-1)<r) (p : V → Fin q)
    (hA : Asym E) (hTT : NoTT E) (hsize : OrbitSize E (Fin t)) (hp : Proper E p)
    (hno : ∀ col : V → Fin k, ¬ NoMono E col) :
    let G := towerArc (finNext (by omega : 0<t)) (sparse (r:=r) p) (baseArc E) r
    Asym G ∧ NoTT G ∧ OrbitSize G (Fin t) ∧
      (∀ col : TowerV (Fin t) (Coord q r × V) r → Fin (k+1), ¬ NoMono G col) := by
  dsimp
  have h1 := finNext_no1 ht
  have h2 := finNext_no2 ht
  have hc := finReach_all (by omega : 0<t)
  exact ⟨tower_asym h1 h2 (base_asym hA) r,
    tower_noTT h1 h2 (base_noTT hTT) (sparse_indep hp) r,
    tower_size h1 hc (base_size hsize) r,
    tower_forces_new_color ⟨0,by omega⟩ ⟨0,by omega⟩ h1 h2 hc (base_asym hA) r
      (sparse_rainbow hq hr p hno)⟩

theorem route_embed {B V : Type} (n : Nat) (p : Route B n) (v : V) :
    routeOf n (embed n p v) = p := by
  induction n with
  | zero => cases p; rfl
  | succ n ih =>
    change (p.1,routeOf n (embed n p.2 v))=p
    rw [ih]
    cases p; rfl

theorem sparse_cycle_palette {B V : Type} {E : V → V → Prop} {s : B → B} {q r Q : Nat}
    (p : V → Fin q) (hp : Proper E p) (A : Nat → B → Fin Q → Prop)
    (hd : ∀ j b c, A j b c → ¬ A j (s b) c)
    (hassign : ∀ path : Route B r, ∀ C : Coord q r,
      ∃ g : Fin q → Fin Q, Function.Injective g ∧
        ∀ j b, branch r path (pick C j)=some b → A (pick C j) b (g j)) :
    ∃ col : TowerV B (Coord q r × V) r → Fin Q,
      Proper (towerArc s (sparse p) (baseArc E) r) col := by
  let g : Route B r → Coord q r → Fin q → Fin Q := fun path C => Classical.choose (hassign path C)
  have hg : ∀ path C, Function.Injective (g path C) ∧
      ∀ j b, branch r path (pick C j)=some b → A (pick C j) b (g path C j) :=
    fun path C => Classical.choose_spec (hassign path C)
  let col : TowerV B (Coord q r × V) r → Fin Q :=
    fun x => g (routeOf r x) (baseOf r x).1 (p (baseOf r x).2)
  refine ⟨col,tower_proper A hd r col ?_ ?_⟩
  · intro path x y he hcol
    change g (routeOf r (embed r path x)) (baseOf r (embed r path x)).1 (p (baseOf r (embed r path x)).2) =
      g (routeOf r (embed r path y)) (baseOf r (embed r path y)).1 (p (baseOf r (embed r path y)).2) at hcol
    rw [route_embed,route_embed,base_embed,base_embed,he.1] at hcol
    exact hp _ _ he.2 ((hg path y.1).1 hcol)
  · intro x j b hj hb
    subst j
    exact (hg (routeOf r x) (baseOf r x).1).2 (p (baseOf r x).2) b hb

#print axioms monochromatic_coord
#print axioms sparse_rainbow
#print axioms sparse_cycle_step
#print axioms sparse_cycle_palette

end SparseCycle27
