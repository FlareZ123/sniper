import Std

namespace SparseHub4

-- A cycle is an injective orbit of one successor with exactly its cycle arcs.
-- Orbit connectedness plus the non-three-period condition rules out triangles;
-- asymmetry separately rules out loops and directed digons.
inductive Reach {I : Type} (next : I → I) (i : I) : I → Prop where
  | refl : Reach next i i
  | step {j : I} : Reach next i j → Reach next i (next j)

structure LongCycle (V : Type) (A : V → V → Prop) where
  I : Type
  start : I
  next : I → I
  connected : ∀ i j, Reach next i j
  vertex : I → V
  inj : Function.Injective vertex
  induced : ∀ i j, A (vertex i) (vertex j) ↔ next i = j
  notThree : ∀ i, next (next (next i)) ≠ i

def Asym {V : Type} (A : V → V → Prop) : Prop :=
  ∀ x y, A x y → ¬ A y x

def NoTT {V : Type} (A : V → V → Prop) : Prop :=
  ∀ x y z, A x y → A x z → A y z → False

def C3 {V : Type} (A : V → V → Prop) : Prop :=
  Asym A ∧ NoTT A ∧ (∀ _ : LongCycle V A, False)

def Indep {V : Type} (A : V → V → Prop) (J : V → Prop) : Prop :=
  ∀ x y, J x → J y → ¬ A x y

def glue {H E V : Type} (B : H → H → Prop) (G : V → V → Prop)
    (u v : E → H) (J : E → V → Prop) : Sum H (E × V) → Sum H (E × V) → Prop
  | .inl a, .inl b => B a b
  | .inl a, .inr (e,x) => a = v e ∧ J e x
  | .inr (e,x), .inl a => a = u e ∧ J e x
  | .inr (e,x), .inr (f,y) => e = f ∧ G x y

theorem glue_asym {H E V : Type} {B : H → H → Prop} {G : V → V → Prop}
    {u v : E → H} {J : E → V → Prop} (hB : Asym B) (hG : Asym G)
    (he : ∀ e, B (u e) (v e)) : Asym (glue B G u v J) := by
  intro a b hab hba
  cases a with
  | inl a =>
    cases b with
    | inl b => exact hB a b hab hba
    | inr p =>
      obtain ⟨e,x⟩ := p
      simp [glue] at hab hba
      have h : u e = v e := hba.1.symm.trans hab.1
      have hn := hB _ _ (he e)
      have he' := he e
      rw [h] at hn he'
      exact hn he'
  | inr p =>
    obtain ⟨e,x⟩ := p
    cases b with
    | inl b =>
      simp [glue] at hab hba
      have h : u e = v e := hab.1.symm.trans hba.1
      have hn := hB _ _ (he e)
      have he' := he e
      rw [h] at hn he'
      exact hn he'
    | inr p =>
      obtain ⟨f,y⟩ := p
      simp [glue] at hab hba
      exact hG _ _ hab.2 hba.2

theorem glue_noTT {H E V : Type} {B : H → H → Prop} {G : V → V → Prop}
    {u v : E → H} {J : E → V → Prop} (hB : Asym B) (tB : NoTT B) (tG : NoTT G)
    (he : ∀ e, B (u e) (v e)) (hJ : ∀ e, Indep G (J e)) : NoTT (glue B G u v J) := by
  intro a b c hab hac hbc
  have hloop : ∀ x, ¬ B x x := fun x h => hB x x h h
  cases a with
  | inl a =>
    cases b with
    | inl b =>
      cases c with
      | inl c => exact tB a b c hab hac hbc
      | inr c =>
        obtain ⟨e,z⟩ := c
        simp [glue] at hab hac hbc
        rw [hac.1, hbc.1] at hab
        exact hloop _ hab
    | inr b =>
      obtain ⟨e,y⟩ := b
      cases c with
      | inl c =>
        simp [glue] at hab hac hbc
        rw [hab.1, hbc.1] at hac
        exact hB _ _ (he e) hac
      | inr c =>
        obtain ⟨f,z⟩ := c
        simp [glue] at hab hac hbc
        rw [← hbc.1] at hac
        exact hJ e y z hab.2 hac.2 hbc.2
  | inr a =>
    obtain ⟨e,x⟩ := a
    cases b with
    | inl b =>
      cases c with
      | inl c =>
        simp [glue] at hab hac hbc
        rw [hab.1, hac.1] at hbc
        exact hloop _ hbc
      | inr c =>
        obtain ⟨f,z⟩ := c
        simp [glue] at hab hac hbc
        rw [← hac.1] at hbc
        exact hJ e x z hab.2 hbc.2 hac.2
    | inr b =>
      obtain ⟨f,y⟩ := b
      cases c with
      | inl c =>
        simp [glue] at hab hac hbc
        rw [← hab.1] at hbc
        exact hJ e x y hac.2 hbc.2 hab.2
      | inr c =>
        obtain ⟨g,z⟩ := c
        simp [glue] at hab hac hbc
        exact tG x y z hab.2 hac.2 hbc.2

-- A forward-invariant subset of a connected successor orbit is the whole orbit.
theorem orbit_all {I : Type} {next : I → I} (conn : ∀ i j, Reach next i j)
    {P : I → Prop} (start : I) (hs : P start) (step : ∀ i, P i → P (next i)) : ∀ i, P i := by
  intro i
  have h := conn start i
  induction h with
  | refl => exact hs
  | step _ ih => exact step _ ih

def inChild {H E V : Type} (e : E) (x : Sum H (E × V)) : Prop :=
  ∃ y : V, x = .inr (e,y)

theorem glue_exit {H E V : Type} {B : H → H → Prop} {G : V → V → Prop}
    {u v : E → H} {J : E → V → Prop} {e : E} {x y : Sum H (E × V)}
    (hx : inChild e x) (hy : ¬ inChild e y) (ha : glue B G u v J x y) :
    ∃ z, x = .inr (e,z) ∧ y = .inl (u e) ∧ J e z := by
  obtain ⟨z,rfl⟩ := hx
  cases y with
  | inl a => exact ⟨z,rfl,congrArg Sum.inl ha.1,ha.2⟩
  | inr b =>
    obtain ⟨f,w⟩ := b
    simp [glue] at ha
    exact False.elim (hy ⟨w, by rw [ha.1]⟩)

theorem glue_entry {H E V : Type} {B : H → H → Prop} {G : V → V → Prop}
    {u v : E → H} {J : E → V → Prop} {e : E} {x y : Sum H (E × V)}
    (hx : ¬ inChild e x) (hy : inChild e y) (ha : glue B G u v J x y) :
    ∃ z, x = .inl (v e) ∧ y = .inr (e,z) ∧ J e z := by
  obtain ⟨z,rfl⟩ := hy
  cases x with
  | inl a => exact ⟨z,congrArg Sum.inl ha.1,rfl,ha.2⟩
  | inr b =>
    obtain ⟨f,w⟩ := b
    simp [glue] at ha
    exact False.elim (hx ⟨w, by rw [ha.1]⟩)

theorem glue_noLong {H E V : Type} {B : H → H → Prop} {G : V → V → Prop}
    {u v : E → H} {J : E → V → Prop}
    (hB : ∀ _ : LongCycle H B, False) (hG : ∀ _ : LongCycle V G, False)
    (he : ∀ e, B (u e) (v e)) : ∀ _ : LongCycle (Sum H (E × V)) (glue B G u v J), False := by
  classical
  intro C
  by_cases hall : ∀ i : C.I, ∃ a : H, C.vertex i = .inl a
  · let f : C.I → H := fun i => Classical.choose (hall i)
    have hf : ∀ i, C.vertex i = .inl (f i) := fun i => Classical.choose_spec (hall i)
    apply hB
    refine ⟨C.I,C.start,C.next,C.connected,f,?_,?_,C.notThree⟩
    · intro i j hij
      apply C.inj
      rw [hf i,hf j,hij]
    · intro i j
      have h := C.induced i j
      rw [hf i,hf j] at h
      exact h
  · have hn : ∃ i : C.I, ¬ (∃ a : H, C.vertex i = .inl a) := by
      apply Classical.byContradiction
      intro hn
      exact hall (fun i => Classical.byContradiction (fun h => hn ⟨i,h⟩))
    obtain ⟨i,hi⟩ := hn
    cases hv : C.vertex i with
    | inl a => exact hi ⟨a,hv⟩
    | inr p =>
      obtain ⟨e,x⟩ := p
      have hci : inChild e (C.vertex i) := ⟨x,hv⟩
      by_cases hc : ∀ j : C.I, inChild e (C.vertex j)
      · let f : C.I → V := fun j => Classical.choose (hc j)
        have hf : ∀ j, C.vertex j = .inr (e,f j) := fun j => Classical.choose_spec (hc j)
        apply hG
        refine ⟨C.I,C.start,C.next,C.connected,f,?_,?_,C.notThree⟩
        · intro a b hab
          apply C.inj
          rw [hf a,hf b,hab]
        · intro a b
          have h := C.induced a b
          rw [hf a,hf b] at h
          simpa [glue] using h
      · have hn : ∃ j : C.I, ¬ inChild e (C.vertex j) := by
          apply Classical.byContradiction
          intro hn
          exact hc (fun j => Classical.byContradiction (fun h => hn ⟨j,h⟩))
        obtain ⟨j,hj⟩ := hn
        have hex : ∃ a : C.I, inChild e (C.vertex a) ∧ ¬ inChild e (C.vertex (C.next a)) := by
          apply Classical.byContradiction
          intro hn
          have hstep : ∀ a : C.I, inChild e (C.vertex a) → inChild e (C.vertex (C.next a)) := by
            intro a ha
            exact Classical.byContradiction (fun h => hn ⟨a,ha,h⟩)
          exact hj (orbit_all C.connected i hci hstep j)
        have hen : ∃ b : C.I, ¬ inChild e (C.vertex b) ∧ inChild e (C.vertex (C.next b)) := by
          apply Classical.byContradiction
          intro hn
          have hstep : ∀ b : C.I, ¬ inChild e (C.vertex b) → ¬ inChild e (C.vertex (C.next b)) := by
            intro b hb hbn
            exact hn ⟨b,hb,hbn⟩
          exact (orbit_all C.connected j hj hstep i) hci
        obtain ⟨a,ha,han⟩ := hex
        obtain ⟨b,hb,hbn⟩ := hen
        obtain ⟨z,hz,hu,hJz⟩ := glue_exit ha han ((C.induced a (C.next a)).2 rfl)
        obtain ⟨w,hv',hw,hJw⟩ := glue_entry hb hbn ((C.induced b (C.next b)).2 rfl)
        have hvz : C.next b = a := (C.induced b a).1 (by rw [hv',hz]; exact ⟨rfl,hJz⟩)
        have huv : C.next (C.next a) = b := (C.induced (C.next a) b).1 (by rw [hu,hv']; exact he e)
        exact C.notThree a (by rw [huv,hvz])

theorem glue_C3 {H E V : Type} {B : H → H → Prop} {G : V → V → Prop}
    {u v : E → H} {J : E → V → Prop} (hB : C3 B) (hG : C3 G)
    (he : ∀ e, B (u e) (v e)) (hJ : ∀ e, Indep G (J e)) : C3 (glue B G u v J) :=
  ⟨glue_asym hB.1 hG.1 he, glue_noTT hB.1 hB.2.1 hG.2.1 he hJ,
   glue_noLong hB.2.2 hG.2.2 he⟩

#print axioms glue_C3

-- The graph at height n consists of a hub and one copy of the preceding
-- graph for each indexed hub arc. At height zero it is the base graph.
def TreeV (H E V : Type) : Nat → Type
  | 0 => V
  | n+1 => Sum H (E × TreeV H E V n)

def Path (E : Type) : Nat → Type
  | 0 => Unit
  | n+1 => E × Path E n

def leaf {H E V : Type} : (n : Nat) → TreeV H E V n → Option V
  | 0, x => some x
  | n+1, .inl _ => none
  | n+1, .inr (_,x) => leaf n x

def embed {H E V : Type} : (n : Nat) → Path E n → V → TreeV H E V n
  | 0, _, x => x
  | n+1, (e,p), x => .inr (e, embed n p x)

def treeArc {H E V : Type} (B : H → H → Prop) (G : V → V → Prop)
    (u v : E → H) (P : Nat → V → Prop) : (n : Nat) → TreeV H E V n → TreeV H E V n → Prop
  | 0 => G
  | n+1 => glue B (treeArc B G u v P n) u v
      (fun _ x => ∃ a : V, leaf n x = some a ∧ P n a)

theorem leaf_embed {H E V : Type} (n : Nat) (p : Path E n) (x : V) :
    leaf n (embed (H := H) n p x) = some x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    obtain ⟨e,p⟩ := p
    exact ih p

theorem leaf_arc {H E V : Type} {B : H → H → Prop} {G : V → V → Prop}
    {u v : E → H} {P : Nat → V → Prop} (n : Nat) {x y : TreeV H E V n} {a b : V}
    (hx : leaf n x = some a) (hy : leaf n y = some b)
    (ha : treeArc B G u v P n x y) : G a b := by
  induction n with
  | zero =>
    change some x = some a at hx
    change some y = some b at hy
    have hxa := Option.some.inj hx
    have hyb := Option.some.inj hy
    change G x y at ha
    rw [hxa,hyb] at ha
    exact ha
  | succ n ih =>
    cases x with
    | inl x => simp [leaf] at hx
    | inr x =>
      obtain ⟨e,x⟩ := x
      cases y with
      | inl y => simp [leaf] at hy
      | inr y =>
        obtain ⟨f,y⟩ := y
        simp [leaf] at hx hy
        simp [treeArc,glue] at ha
        exact ih hx hy ha.2

theorem embed_arc {H E V : Type} {B : H → H → Prop} {G : V → V → Prop}
    {u v : E → H} {P : Nat → V → Prop} (n : Nat) (p : Path E n) (a b : V) :
    treeArc B G u v P n (embed n p a) (embed n p b) ↔ G a b := by
  induction n with
  | zero => rfl
  | succ n ih =>
    obtain ⟨e,p⟩ := p
    simpa [treeArc,glue,embed] using ih p

theorem tree_C3 {H E V : Type} {B : H → H → Prop} {G : V → V → Prop}
    {u v : E → H} {P : Nat → V → Prop} (hB : C3 B) (hG : C3 G)
    (he : ∀ e, B (u e) (v e)) (hP : ∀ n, Indep G (P n)) (n : Nat) :
    C3 (treeArc B G u v P n) := by
  induction n with
  | zero => exact hG
  | succ n ih =>
    apply glue_C3 hB ih he
    intro e x y hx hy ha
    obtain ⟨a,hxa,hpa⟩ := hx
    obtain ⟨b,hyb,hpb⟩ := hy
    exact hP n a b hpa hpb (leaf_arc n hxa hyb ha)

def TriColor {V K : Type} (A : V → V → Prop) (c : V → K) : Prop :=
  ∀ x y z, A x y → A y z → A z x → c x = c y → c y = c z → False

theorem block_all {H E V K : Type} {B : H → H → Prop} {G : V → V → Prop}
    {u v : E → H} {P : Nat → V → Prop}
    (he : ∀ e, B (u e) (v e))
    (force : ∀ c : H → K, ∃ e, c (u e) = c (v e)) (n : Nat)
    (c : TreeV H E V n → K) (hc : TriColor (treeArc B G u v P n) c) :
    ∃ p : Path E n, ∀ j < n, ∃ a : K, ∀ x : V, P j x → c (embed n p x) ≠ a := by
  induction n with
  | zero => exact ⟨(), fun j hj => False.elim (Nat.not_lt_zero j hj)⟩
  | succ n ih =>
    obtain ⟨e,hec⟩ := force (fun h => c (.inl h))
    let cc : TreeV H E V n → K := fun x => c (.inr (e,x))
    have hcc : TriColor (treeArc B G u v P n) cc := by
      intro x y z hxy hyz hzx h1 h2
      exact hc (.inr (e,x)) (.inr (e,y)) (.inr (e,z))
        ⟨rfl,hxy⟩ ⟨rfl,hyz⟩ ⟨rfl,hzx⟩ h1 h2
    obtain ⟨p,hp⟩ := ih cc hcc
    refine ⟨(e,p), ?_⟩
    intro j hj
    by_cases h : j < n
    · exact hp j h
    · have hje : j = n := by omega
      subst j
      refine ⟨c (.inl (v e)), ?_⟩
      intro x hx hcx
      have hx' : ∃ a : V, leaf n (embed (H := H) n p x) = some a ∧ P n a :=
        ⟨x,leaf_embed n p x,hx⟩
      exact hc (.inl (u e)) (.inl (v e)) (.inr (e,embed n p x))
        (he e) ⟨rfl,hx'⟩ ⟨rfl,hx'⟩ hec hcx.symm

#print axioms tree_C3
#print axioms block_all

-- Literal finite directed-cycle interface; next is cyclic successor on Fin n.
def finNext {n : Nat} (hn : 0 < n) (i : Fin n) : Fin n :=
  if h : i.val + 1 < n then ⟨i.val + 1,h⟩ else ⟨0,hn⟩

theorem reach_trans {I : Type} {next : I → I} {i j l : I}
    (hij : Reach next i j) (hjl : Reach next j l) : Reach next i l := by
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
    have hd' : i.val + d < n := by omega
    have h := Reach.step (ih hd')
    have he : finNext hn ⟨i.val+d,hd'⟩ = ⟨i.val+(d+1),hd⟩ := by
      apply Fin.ext
      simp [finNext, show i.val + d + 1 < n by omega]
      omega
    rw [he] at h
    exact h

theorem finReach_all {n : Nat} (hn : 0 < n) (i j : Fin n) : Reach (finNext hn) i j := by
  by_cases h : i.val ≤ j.val
  · have hd : i.val + (j.val-i.val) < n := by omega
    have hh := finReach_inc hn i (j.val-i.val) hd
    have he : (⟨i.val+(j.val-i.val),hd⟩ : Fin n) = j := Fin.ext (by change i.val+(j.val-i.val) = j.val; omega)
    rw [he] at hh
    exact hh
  · have hlast : i.val + (n-1-i.val) < n := by omega
    have hl := Reach.step (finReach_inc hn i (n-1-i.val) hlast)
    have he : finNext hn ⟨i.val+(n-1-i.val),hlast⟩ = ⟨0,hn⟩ := by
      apply Fin.ext
      simp [finNext, show ¬ (i.val+(n-1-i.val)+1 < n) by omega]
    rw [he] at hl
    have hj := finReach_inc hn ⟨0,hn⟩ j.val (by simpa using j.isLt)
    have he' : (⟨0+j.val, by simpa using j.isLt⟩ : Fin n) = j := Fin.ext (by change 0+j.val = j.val; omega)
    exact reach_trans hl (he' ▸ hj)

theorem finNext_val {n : Nat} (hn : 0 < n) (i : Fin n) :
    (finNext hn i).val = if i.val+1<n then i.val+1 else 0 := by
  unfold finNext
  split <;> rfl

theorem finNext_notThree {n : Nat} (hn : 4 ≤ n) (i : Fin n) :
    let next := finNext (by omega : 0 < n)
    next (next (next i)) ≠ i := by
  dsimp
  intro h
  have hv := congrArg Fin.val h
  simp only [finNext_val] at hv
  repeat' split at hv
  all_goals omega

theorem literal_no_long_cycle {V : Type} {A : V → V → Prop} (h : C3 A)
    {n : Nat} (hn : 4 ≤ n) (f : Fin n → V) (inj : Function.Injective f)
    (induced : ∀ i j, A (f i) (f j) ↔ finNext (by omega : 0 < n) i = j) : False := by
  exact h.2.2 ⟨Fin n,⟨0,by omega⟩,finNext (by omega),finReach_all (by omega),f,inj,induced,
    finNext_notThree hn⟩

-- Coordinates enumerate exactly the increasing q-element subsets of [r].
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

-- A monochromatic coordinate exists for every map of the probe labels to k colors.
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

def baseArc {V : Type} {q r : Nat} (F : V → V → Prop) :
    (Coord q r × V) → (Coord q r × V) → Prop := fun x y => x.1 = y.1 ∧ F x.2 y.2

def sparse {V : Type} {q r : Nat} (p : V → Fin q) (i : Nat) (x : Coord q r × V) : Prop :=
  pick x.1 (p x.2) = i

def Proper {V K : Type} (A : V → V → Prop) (p : V → K) : Prop :=
  ∀ x y, A x y → p x ≠ p y

theorem sparse_indep {V : Type} {q r : Nat} {F : V → V → Prop} {p : V → Fin q}
    (hp : Proper F p) (i : Nat) : Indep (baseArc (q := q) (r := r) F) (sparse p i) := by
  intro x y hx hy ha
  have he : x.1 = y.1 := ha.1
  have h : pick x.1 (p x.2) = pick x.1 (p y.2) := by
    rw [hx,he,hy]
  exact hp _ _ ha.2 (pick_injective x.1 h)

theorem base_C3 {V : Type} {q r : Nat} {F : V → V → Prop} (hF : C3 F) :
    C3 (baseArc (q := q) (r := r) F) := by
  refine ⟨?_,?_,?_⟩
  · intro x y hxy hyx
    exact hF.1 _ _ hxy.2 hyx.2
  · intro x y z hxy hxz hyz
    exact hF.2.1 _ _ _ hxy.2 hxz.2 hyz.2
  · intro C
    have hsame : ∀ i : C.I, (C.vertex i).1 = (C.vertex C.start).1 := by
      apply orbit_all C.connected (P := fun i => (C.vertex i).1 = (C.vertex C.start).1) C.start rfl
      intro i hi
      have ha := ((C.induced i (C.next i)).2 rfl).1
      exact ha.symm.trans hi
    apply hF.2.2
    refine ⟨C.I,C.start,C.next,C.connected,fun i => (C.vertex i).2,?_,?_,C.notThree⟩
    · intro i j hij
      apply C.inj
      exact Prod.ext ((hsame i).trans (hsame j).symm) hij
    · intro i j
      constructor
      · intro h
        exact (C.induced i j).1 ⟨(hsame i).trans (hsame j).symm,h⟩
      · intro h
        exact ((C.induced i j).2 h).2

-- Missing a color in every sparse probe forces a whole coordinate copy to miss a color.
theorem sparse_contradiction {V : Type} {q k r : Nat} (hq : 0 < q) (hr : k*(q-1) < r)
    (p : V → Fin q) (c : Coord q r × V → Fin k)
    (allColors : ∀ C : Coord q r, ∀ a : Fin k, ∃ x : V, c (C,x) = a)
    (miss : ∀ j < r, ∃ a : Fin k, ∀ x, sparse p j x → c x ≠ a) : False := by
  classical
  let f : Nat → Nat := fun j => if h : j < r then (Classical.choose (miss j h)).val else 0
  have hf : ∀ j < r, f j < k := by
    intro j hj
    simpa [f,hj] using (Classical.choose (miss j hj)).isLt
  obtain ⟨C,a,ha,hC⟩ := monochromatic_coord hq hr f hf
  obtain ⟨x,hx⟩ := allColors C ⟨a,ha⟩
  let j := pick C (p x)
  have hj : j < r := pick_lt C (p x)
  have hja : f j = a := hC j (pick_mem C (p x))
  have he : Classical.choose (miss j hj) = ⟨a,ha⟩ := Fin.ext (by simpa [f,hj] using hja)
  exact Classical.choose_spec (miss j hj) (C,x) rfl (hx.trans he.symm)

-- Omitting one color from a (k+1)-palette allows a k-color relabeling.
theorem all_colors {V : Type} {A : V → V → Prop} {k : Nat}
    (noK : ∀ c : V → Fin k, ¬ TriColor A c)
    (c : V → Fin (k+1)) (hc : TriColor A c) (a : Fin (k+1)) : ∃ x, c x = a := by
  apply Classical.byContradiction
  intro hno
  have hne : ∀ x, (c x).val ≠ a.val := by
    intro x h
    exact hno ⟨x,Fin.ext h⟩
  let f : V → Fin k := fun x => ⟨if (c x).val < a.val then (c x).val else (c x).val-1, by
    have hh := (c x).isLt
    have ha := a.isLt
    have h := hne x
    split <;> omega⟩
  have hInj : ∀ x y, f x = f y → c x = c y := by
    intro x y h
    apply Fin.ext
    have hh := congrArg Fin.val h
    have hnx := hne x
    have hny := hne y
    simp only [f] at hh
    split at hh <;> split at hh <;> omega
  apply noK f
  intro x y z hxy hyz hzx h1 h2
  exact hc x y z hxy hyz hzx (hInj x y h1) (hInj y z h2)

-- The actual finite recursive construction excludes every (k+1)-triangle coloring.
theorem sparse_step_noColor {H E V : Type} {B : H → H → Prop} {F : V → V → Prop}
    {u v : E → H} {q k r : Nat} (hq : 0 < q) (hr : (k+1)*(q-1) < r)
    (p : V → Fin q) (he : ∀ e, B (u e) (v e))
    (force : ∀ c : H → Fin (k+1), ∃ e, c (u e) = c (v e))
    (noK : ∀ c : V → Fin k, ¬ TriColor F c) :
    ∀ c : TreeV H E (Coord q r × V) r → Fin (k+1),
      ¬ TriColor (treeArc B (baseArc F) u v (sparse p) r) c := by
  intro c hc
  obtain ⟨path,miss⟩ := block_all he force r c hc
  let f : Coord q r × V → Fin (k+1) := fun x => c (embed r path x)
  have hF : ∀ C : Coord q r, TriColor F (fun x => f (C,x)) := by
    intro C x y z hxy hyz hzx h1 h2
    exact hc _ _ _ ((embed_arc r path (C,x) (C,y)).2 ⟨rfl,hxy⟩)
      ((embed_arc r path (C,y) (C,z)).2 ⟨rfl,hyz⟩)
      ((embed_arc r path (C,z) (C,x)).2 ⟨rfl,hzx⟩) h1 h2
  exact sparse_contradiction hq hr p f (fun C => all_colors noK _ (hF C)) miss

#print axioms literal_no_long_cycle
#print axioms monochromatic_coord
#print axioms sparse_indep
#print axioms base_C3
#print axioms sparse_step_noColor


-- A palette of q+2 can color q classes distinctly with two forbidden colors per class.
theorem greedy_prefix (q : Nat) (a b : Nat → Nat) (m : Nat) (hm : m ≤ q) :
    ∃ f : Nat → Nat, (∀ i < m, f i < q+2 ∧ f i ≠ a i ∧ f i ≠ b i) ∧
      (∀ i < m, ∀ j < m, f i = f j → i = j) := by
  induction m with
  | zero => exact ⟨fun _ => 0, by simp, by simp⟩
  | succ m ih =>
    obtain ⟨f,hf,hi⟩ := ih (by omega)
    let used := a m :: b m :: (List.range m).map f
    have hc : ∃ c < q+2, c ∉ used := by
      apply Classical.byContradiction
      intro hn
      have hs : List.range (q+2) ⊆ used := by
        intro i hi
        apply Classical.byContradiction
        intro hno
        exact hn ⟨i,List.mem_range.mp hi,hno⟩
      have hlen := List.Nodup.length_le_of_subset List.nodup_range hs
      simp [used] at hlen
      omega
    obtain ⟨c,hc,hcu⟩ := hc
    have hca : c ≠ a m := fun h => hcu (by simp [used,h])
    have hcb : c ≠ b m := fun h => hcu (by simp [used,h])
    have hcf : ∀ i < m, c ≠ f i := by
      intro i hmi heq
      apply hcu
      simp only [used,List.mem_cons,List.mem_map]
      exact Or.inr (Or.inr ⟨i,List.mem_range.mpr hmi,heq.symm⟩)
    let g : Nat → Nat := fun i => if i = m then c else f i
    refine ⟨g,?_,?_⟩
    · intro i hi'
      by_cases he : i = m
      · subst i
        simpa [g] using And.intro hc (And.intro hca hcb)
      · simpa [g,he] using hf i (by omega)
    · intro i hi' j hj' heq
      by_cases h1 : i=m <;> by_cases h2 : j=m
      · omega
      · subst i
        exact False.elim (hcf j (by omega) (by simpa [g,h2] using heq))
      · subst j
        exact False.elim (hcf i (by omega) (by simpa [g,h1] using heq.symm))
      · exact hi i (by omega) j (by omega) (by simpa [g,h1,h2] using heq)

theorem greedy_avoid (q : Nat) (a b : Fin q → Fin (q+2)) :
    ∃ f : Fin q → Fin (q+2), Function.Injective f ∧
      (∀ i, f i ≠ a i ∧ f i ≠ b i) := by
  let aa : Nat → Nat := fun i => if h : i<q then (a ⟨i,h⟩).val else 0
  let bb : Nat → Nat := fun i => if h : i<q then (b ⟨i,h⟩).val else 0
  obtain ⟨f,hf,hi⟩ := greedy_prefix q aa bb q (Nat.le_refl q)
  let ff : Fin q → Fin (q+2) := fun i => ⟨f i.val,(hf _ i.isLt).1⟩
  refine ⟨ff,?_,?_⟩
  · intro i j h
    exact Fin.ext (hi _ i.isLt _ j.isLt (congrArg Fin.val h))
  · intro i
    have ha := (hf _ i.isLt).2.1
    have hb := (hf _ i.isLt).2.2
    exact ⟨fun h => ha (by simpa [ff,aa,i.isLt] using congrArg Fin.val h),
      fun h => hb (by simpa [ff,bb,i.isLt] using congrArg Fin.val h)⟩

-- Index levels from bottom to top; the outermost hub is at level n.
def edgeAt {E : Type} : (n : Nat) → Path E n → Fin n → E
  | 0, _, i => Fin.elim0 i
  | n+1, (e,p), i => if h : i.val<n then edgeAt n p ⟨i.val,h⟩ else e

def colorTree {H E V K : Type} : (n : Nat) → (H → K) →
    (Path E n → V → K) → TreeV H E V n → K
  | 0, _, lcol, x => lcol () x
  | n+1, hcol, _, .inl h => hcol h
  | n+1, hcol, lcol, .inr (e,x) => colorTree n hcol (fun p => lcol (e,p)) x

theorem leaf_to_embed {H E V : Type} (n : Nat) (x : TreeV H E V n) (a : V)
    (hx : leaf n x = some a) : ∃ p : Path E n, x = embed n p a := by
  induction n with
  | zero => exact ⟨(),Option.some.inj hx⟩
  | succ n ih =>
    cases x with
    | inl h => simp [leaf] at hx
    | inr z =>
      obtain ⟨e,x⟩ := z
      obtain ⟨p,hp⟩ := ih x hx
      exact ⟨(e,p),by rw [hp]; rfl⟩

theorem colorTree_embed {H E V K : Type} (n : Nat) (hcol : H → K)
    (lcol : Path E n → V → K) (p : Path E n) (x : V) :
    colorTree n hcol lcol (embed n p x) = lcol p x := by
  induction n with
  | zero => cases p; rfl
  | succ n ih =>
    obtain ⟨e,p⟩ := p
    exact ih _ p

theorem tree_proper {H E V K : Type} {B : H → H → Prop} {G : V → V → Prop}
    {u v : E → H} {P : Nat → V → Prop} (n : Nat) (hcol : H → K)
    (lcol : Path E n → V → K) (hh : Proper B hcol)
    (hl : ∀ p, Proper G (lcol p))
    (hc : ∀ (p : Path E n) (j : Fin n) (a : V), P j.val a →
      lcol p a ≠ hcol (u (edgeAt n p j)) ∧ lcol p a ≠ hcol (v (edgeAt n p j))) :
    Proper (treeArc B G u v P n) (colorTree n hcol lcol) := by
  induction n with
  | zero => exact hl ()
  | succ n ih =>
    have child : ∀ e : E, Proper (treeArc B G u v P n) (colorTree n hcol (fun p => lcol (e,p))) := by
      intro e
      apply ih _ (fun p => hl (e,p))
      intro p j a h
      have h' := hc (e,p) ⟨j.val,by omega⟩ a h
      simpa [edgeAt,j.isLt] using h'
    intro x y hxy hEq
    cases x with
    | inl x =>
      cases y with
      | inl y => exact hh x y hxy hEq
      | inr z =>
        obtain ⟨e,y⟩ := z
        obtain ⟨h1,a,hy,hP⟩ := hxy
        obtain ⟨p,hp⟩ := leaf_to_embed n y a hy
        subst y
        subst x
        have h' := (hc (e,p) ⟨n,by omega⟩ a hP).2
        change hcol (v e) = colorTree n hcol (fun p => lcol (e,p)) (embed n p a) at hEq
        rw [colorTree_embed] at hEq
        exact h' (by simpa [edgeAt] using hEq.symm)
    | inr z =>
      obtain ⟨e,x⟩ := z
      cases y with
      | inl y =>
        obtain ⟨h1,a,hx,hP⟩ := hxy
        obtain ⟨p,hp⟩ := leaf_to_embed n x a hx
        subst x
        subst y
        have h' := (hc (e,p) ⟨n,by omega⟩ a hP).1
        change colorTree n hcol (fun p => lcol (e,p)) (embed n p a) = hcol (u e) at hEq
        rw [colorTree_embed] at hEq
        exact h' (by simpa [edgeAt] using hEq)
      | inr z =>
        obtain ⟨f,y⟩ := z
        obtain ⟨hef,hxy'⟩ := hxy
        subst f
        exact child e x y hxy' hEq

theorem sparse_step_proper {H E V : Type} {B : H → H → Prop} {F : V → V → Prop}
    {u v : E → H} {q r : Nat} (p : V → Fin q) (hp : Proper F p)
    (hcol : H → Fin (q+2)) (hh : Proper B hcol) :
    ∃ c : TreeV H E (Coord q r × V) r → Fin (q+2),
      Proper (treeArc B (baseArc F) u v (sparse p) r) c := by
  classical
  let aa : Path E r → Coord q r → Fin q → Fin (q+2) := fun path C j =>
    hcol (u (edgeAt r path ⟨pick C j,pick_lt C j⟩))
  let bb : Path E r → Coord q r → Fin q → Fin (q+2) := fun path C j =>
    hcol (v (edgeAt r path ⟨pick C j,pick_lt C j⟩))
  let f : Path E r → Coord q r → Fin q → Fin (q+2) := fun path C =>
    Classical.choose (greedy_avoid q (aa path C) (bb path C))
  have hf : ∀ path C, Function.Injective (f path C) ∧
      ∀ j, f path C j ≠ aa path C j ∧ f path C j ≠ bb path C j :=
    fun path C => Classical.choose_spec (greedy_avoid q (aa path C) (bb path C))
  let lcol : Path E r → Coord q r × V → Fin (q+2) := fun path x => f path x.1 (p x.2)
  refine ⟨colorTree r hcol lcol,tree_proper r hcol lcol hh ?_ ?_⟩
  · intro path x y hxy heq
    have he : x.1 = y.1 := hxy.1
    have h' : f path x.1 (p x.2) = f path x.1 (p y.2) := by
      change f path x.1 (p x.2) = f path y.1 (p y.2) at heq
      rw [← he] at heq
      exact heq
    exact hp _ _ hxy.2 ((hf path x.1).1 h')
  · intro path j x hx
    have hj : (⟨pick x.1 (p x.2),pick_lt x.1 (p x.2)⟩ : Fin r) = j := Fin.ext hx
    have h := (hf path x.1).2 (p x.2)
    simpa [lcol,aa,bb,hj] using h

-- A proper q-coloring pairs its colors into a triangle-free coloring with ceil(q/2) colors.
theorem proper_pair {V : Type} {A : V → V → Prop} {q : Nat}
    (p : V → Fin q) (hp : Proper A p) :
    ∃ c : V → Fin ((q+1)/2), TriColor A c := by
  let c : V → Fin ((q+1)/2) := fun x => ⟨(p x).val/2, by have h := (p x).isLt; omega⟩
  refine ⟨c,?_⟩
  intro x y z hxy hyz hzx h1 h2
  have hxy' := congrArg Fin.val h1
  have hyz' := congrArg Fin.val h2
  have nxy : (p x).val ≠ (p y).val := fun h => hp x y hxy (Fin.ext h)
  have nyz : (p y).val ≠ (p z).val := fun h => hp y z hyz (Fin.ext h)
  have nzx : (p z).val ≠ (p x).val := fun h => hp z x hzx (Fin.ext h)
  change (p x).val/2 = (p y).val/2 at hxy'
  change (p y).val/2 = (p z).val/2 at hyz'
  omega

-- All three structural assertions about the actual recursive graph.
theorem sparse_step {H E V : Type} {B : H → H → Prop} {F : V → V → Prop}
    {u v : E → H} {q k r : Nat} (hq : 0 < q) (hr : (k+1)*(q-1) < r)
    (p : V → Fin q) (hp : Proper F p) (hB : C3 B) (hF : C3 F)
    (he : ∀ e, B (u e) (v e)) (force : ∀ c : H → Fin (k+1), ∃ e, c (u e) = c (v e))
    (noK : ∀ c : V → Fin k, ¬ TriColor F c) (hcol : H → Fin (q+2)) (hh : Proper B hcol) :
    C3 (treeArc B (baseArc (q:=q) (r:=r) F) u v (sparse p) r) ∧
    (∀ c : TreeV H E (Coord q r × V) r → Fin (k+1),
      ¬ TriColor (treeArc B (baseArc F) u v (sparse p) r) c) ∧
    (∃ c : TreeV H E (Coord q r × V) r → Fin (q+2),
      Proper (treeArc B (baseArc F) u v (sparse p) r) c) :=
  ⟨tree_C3 hB (base_C3 hF) he (sparse_indep hp) r,
   sparse_step_noColor hq hr p he force noK,
   sparse_step_proper p hp hcol hh⟩

#print axioms greedy_avoid
#print axioms tree_proper
#print axioms sparse_step_proper
#print axioms proper_pair
#print axioms sparse_step

end SparseHub4
