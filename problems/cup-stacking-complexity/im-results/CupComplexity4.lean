import Std

/-! Explicit eccentricity-three graph reduction from perfect 3-dimensional matching.
`Adj` is the edge relation of the constructed graph; `Valid` restricts the
unbounded index representation to the intended finite vertex set. The `Legal`
constructors encode precisely the four possible final-move group shapes. -/
namespace CupComplexity4

inductive V where
  | t | a
  | y (c j : Nat) | z (c j : Nat)
  | s (c x k : Nat)
  | b (c x i : Nat) | h (c x i : Nat) | w (c x i j : Nat)
  deriving DecidableEq, Repr

open V

structure Input where
  q : Nat
  d : Nat → Nat
  yy : Nat → Nat → Nat
  zz : Nat → Nat → Nat
  positive : ∀ x, x < q → 0 < d x
  yBound : ∀ x k, x < q → k < d x → yy x k < q
  zBound : ∀ x k, x < q → k < d x → zz x k < q

def Valid (I : Input) : V → Prop
  | t | a => True
  | y c j | z c j => c < 3 ∧ j < I.q
  | s c x k => c < 3 ∧ x < I.q ∧ k < I.d x
  | b c x i | h c x i => c < 3 ∧ x < I.q ∧ i < I.d x - 1
  | w c x i j => c < 3 ∧ x < I.q ∧ i < I.d x - 1 ∧ j < 3

def Adj (I : Input) : V → V → Prop
  | t, a | a, t => True
  | a, y .. | y .., a | a, z .. | z .., a | a, b .. | b .., a => True
  | s c x k, y c' j | y c' j, s c x k => c = c' ∧ I.yy x k = j
  | s c x k, z c' j | z c' j, s c x k => c = c' ∧ I.zz x k = j
  | s c x _, h c' x' _ | h c' x' _, s c x _ => c = c' ∧ x = x'
  | b c x i, h c' x' i' | h c' x' i', b c x i => c = c' ∧ x = x' ∧ i = i'
  | b c x i, w c' x' i' _ | w c' x' i' _, b c x i => c = c' ∧ x = x' ∧ i = i'
  | _, _ => False

def Layer : V → Nat
  | t => 0 | a => 1 | y .. | z .. | b .. => 2 | _ => 3

def Copy : V → Option Nat
  | t | a => none
  | y c _ | z c _ | s c .. | b c .. | h c .. | w c .. => some c

def Dist2 (I : Input) (u v : V) : Prop :=
  u ≠ v ∧ ¬ Adj I u v ∧ ∃ m, Valid I m ∧ Adj I u m ∧ Adj I m v

inductive Legal (I : Input) : List V → Prop where
  | one : Legal I [a]
  | two (u r : V) : Layer r = 2 → Adj I u r → Legal I [u,r]
  | star (u v r : V) : Layer r = 3 → Adj I u r → Adj I v r → Legal I [u,v,r]
  | chain (u v r : V) : Layer r = 3 → Adj I u v → Dist2 I v r → Legal I [u,v,r]

theorem adj_symm {I : Input} {u v : V} (h : Adj I u v) : Adj I v u := by
  cases u <;> cases v <;> simp_all [Adj]

theorem adj_irrefl (I : Input) (u : V) : ¬ Adj I u u := by cases u <;> simp [Adj]

theorem layer_step {I : Input} {u v : V} (e : Adj I u v) : Layer u ≤ Layer v + 1 := by
  cases u <;> cases v <;> simp_all [Adj, Layer]

-- Exact distance from t: a lower bound along every walk, and an explicit walk
-- of that length to each valid vertex.
inductive Walk (I : Input) : V → V → Nat → Prop where
  | nil (u) : Walk I u u 0
  | cons {u v r n} : Valid I u → Adj I u v → Walk I v r n → Walk I u r (n+1)

theorem walk_lower {I : Input} {u v : V} {n : Nat} (p : Walk I u v n) : Layer u ≤ Layer v + n := by
  induction p with
  | nil => simp
  | cons hv e p ih => have h := layer_step e; omega

theorem walk_to_t (I : Input) (u : V) (hu : Valid I u) : Walk I u t (Layer u) := by
  have haT : Walk I a t 1 := Walk.cons (by simp [Valid]) (by simp [Adj]) (Walk.nil t)
  cases u with
  | t => exact Walk.nil t
  | a => exact haT
  | y c j => exact Walk.cons hu (by simp [Adj]) haT
  | z c j => exact Walk.cons hu (by simp [Adj]) haT
  | b c x i => exact Walk.cons hu (by simp [Adj]) haT
  | s c x k =>
    simp [Valid] at hu
    have hy : Valid I (y c (I.yy x k)) := ⟨hu.1, I.yBound x k hu.2.1 hu.2.2⟩
    exact Walk.cons hu (by simp [Adj]) (Walk.cons hy (by simp [Adj]) haT)
  | h c x i => exact Walk.cons hu (by simp [Adj]) (Walk.cons (show Valid I (b c x i) from hu) (by simp [Adj]) haT)
  | w c x i j =>
    have hb : Valid I (b c x i) := ⟨hu.1, hu.2.1, hu.2.2.1⟩
    exact Walk.cons hu (by simp [Adj]) (Walk.cons hb (by simp [Adj]) haT)

theorem exact_layer (I : Input) (u : V) (hu : Valid I u) :
    Walk I u t (Layer u) ∧ ∀ n, Walk I u t n → Layer u ≤ n := by
  exact ⟨walk_to_t I u hu, fun n p => by simpa [Layer] using walk_lower p⟩

-- Pendant-neighbor lemma and its exact two-step consequence.
theorem w_neighbor {I : Input} {c x i j : Nat} {u : V}
    (e : Adj I (w c x i j) u) : u = b c x i := by
  cases u <;> simp_all [Adj]

theorem w_dist2 {I : Input} {c x i j : Nat} {u : V}
    (e : Dist2 I u (w c x i j)) : u = a ∨ u = h c x i ∨ ∃ j', u = w c x i j' := by
  obtain ⟨_, _, m, _, e1, e2⟩ := e
  have hm := w_neighbor (adj_symm e2)
  subst m
  cases u <;> simp_all [Adj]

theorem h_neighbor {I : Input} {c x i : Nat} {u : V}
    (e : Adj I u (h c x i)) : u = b c x i ∨ ∃ k, u = s c x k := by
  cases u <;> simp_all [Adj]

theorem legal_len {I : Input} {g : List V} (l : Legal I g) : 1 ≤ g.length ∧ g.length ≤ 3 := by
  cases l <;> simp

-- The decisive local lemma: every pendant leaf outside its b-group and
-- outside the hub group must receive a size-two pile made of its own h and
-- an occurrence having the designated first coordinate.
theorem forced_leaf {I : Input} {c x i j : Nat} {g : List V}
    (l : Legal I g) (hw : w c x i j ∈ g) (ha : a ∉ g) (hb : b c x i ∉ g) :
    ∃ k, g = [s c x k, h c x i, w c x i j] := by
  cases l with
  | one => simp at hw
  | two u r hr e =>
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
    rcases hw with eq | eq
    · subst u; have he := w_neighbor e; subst r; simp at hb
    · subst r; simp [Layer] at hr
  | star u v r hr e1 e2 =>
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
    rcases hw with eq | eq | eq
    · subst u; have he := w_neighbor e1; subst r; simp at hb
    · subst v; have he := w_neighbor e2; subst r; simp at hb
    · subst r; have he := w_neighbor (adj_symm e1); subst u; simp at hb
  | chain u v r hr e1 e2 =>
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
    rcases hw with eq | eq | eq
    · subst u; have he := w_neighbor e1; subst v; simp at hb
    · subst v; have he := w_neighbor (adj_symm e1); subst u; simp at hb
    · subst r
      rcases w_dist2 e2 with hv | hv | ⟨j', hv⟩
      · subst v; simp at ha
      · subst v
        rcases h_neighbor e1 with hu | ⟨k, hu⟩
        · subst u; simp at hb
        · subst u; exact ⟨k, rfl⟩
      · subst v; have he := w_neighbor (adj_symm e1); subst u; simp at hb

-- All final groups not containing the single hub are inside one copy.
theorem adj_same_copy {I : Input} {u v : V} {c : Nat} (e : Adj I u v)
    (hu : Copy u = some c) (hv : v ≠ a) : Copy v = some c := by
  cases u <;> cases v <;> simp_all [Adj, Copy]

theorem adj_far_copy {I : Input} {u v : V} {c : Nat} (e : Adj I u v)
    (hv : Copy v = some c) (hr : Layer v = 3) : Copy u = some c := by
  have h := adj_symm e
  cases u <;> cases v <;> simp_all [Adj, Copy, Layer]

theorem dist2_far_copy {I : Input} {u v : V} {c : Nat} (e : Dist2 I u v)
    (hu : u ≠ a) (hv : Copy v = some c) (hr : Layer v = 3) : Copy u = some c := by
  obtain ⟨_, _, m, _, e1, e2⟩ := e
  have hm := adj_far_copy e2 hv hr
  exact adj_same_copy (adj_symm e1) hm hu

theorem layer_has_copy {u : V} (h : Layer u = 2 ∨ Layer u = 3) : ∃ c, Copy u = some c := by
  cases u <;> simp_all [Layer, Copy]

theorem legal_same_copy {I : Input} {g : List V} (l : Legal I g) (ha : a ∉ g) :
    ∃ c, ∀ u ∈ g, Copy u = some c := by
  cases l with
  | one => simp at ha
  | two u r hr e =>
    obtain ⟨c, hc⟩ := layer_has_copy (Or.inl hr)
    have hu : u ≠ a := by intro h; subst u; simp at ha
    have huc := adj_same_copy (adj_symm e) hc hu
    exact ⟨c, by simp [hc,huc]⟩
  | star u v r hr e1 e2 =>
    obtain ⟨c,hc⟩ := layer_has_copy (Or.inr hr)
    have huc := adj_far_copy e1 hc hr
    have hvc := adj_far_copy e2 hc hr
    exact ⟨c, by simp [hc,huc,hvc]⟩
  | chain u v r hr e1 e2 =>
    obtain ⟨c,hc⟩ := layer_has_copy (Or.inr hr)
    have hv : v ≠ a := by intro h; subst v; simp at ha
    have hu : u ≠ a := by intro h; subst u; simp at ha
    have hvc := dist2_far_copy e2 hv hc hr
    have huc := adj_same_copy (adj_symm e1) hvc hu
    exact ⟨c, by simp [hc,huc,hvc]⟩

def Good (I : Input) (v : V) : Prop := Valid I v ∧ v ≠ t

-- A partition is represented by the group containing each vertex. Coherence
-- ensures that sharing any member is exactly being in the same group.
structure Part (I : Input) where
  g : V → List V
  self : ∀ v, Good I v → v ∈ g v
  legal : ∀ v, Good I v → Legal I (g v)
  nodup : ∀ v, Good I v → (g v).Nodup
  good : ∀ v, Good I v → ∀ u ∈ g v, Good I u
  coh : ∀ v, Good I v → ∀ u ∈ g v, g u = g v

def Clean {I : Input} (P : Part I) (c : Nat) : Prop :=
  ∀ v, Good I v → Copy v = some c → a ∉ P.g v

theorem avoid_two (u v : Option Nat) : ∃ c, c < 3 ∧ some c ≠ u ∧ some c ≠ v := by
  cases u <;> cases v <;> simp
  · exact ⟨0, by decide⟩
  · rename_i k
    by_cases h : k = 0
    · exact ⟨1, by omega⟩
    · exact ⟨0, by omega⟩
  · rename_i k
    by_cases h : k = 0
    · exact ⟨1, by omega⟩
    · exact ⟨0, by omega⟩
  · rename_i k l
    by_cases h0 : k = 0 ∨ l = 0
    · by_cases h1 : k = 1 ∨ l = 1
      · exact ⟨2, by omega⟩
      · exact ⟨1, by omega⟩
    · exact ⟨0, by omega⟩

theorem legal_avoid_copy {I : Input} {g : List V} (l : Legal I g) (ha : a ∈ g) :
    ∃ c, c < 3 ∧ ∀ u ∈ g, Copy u ≠ some c := by
  cases l with
  | one => exact ⟨0, by decide, by simp [Copy]⟩
  | two u r hr e =>
    simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
    rcases ha with h | h
    · subst u; obtain ⟨c,hc,hrc,_⟩ := avoid_two (Copy r) none
      exact ⟨c,hc, by simp [show Copy a = none from rfl, Ne.symm hrc]⟩
    · subst r; simp [Layer] at hr
  | star u v r hr e1 e2 =>
    simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
    rcases ha with h | h | h
    · subst u; obtain ⟨c,hc,hv,hr⟩ := avoid_two (Copy v) (Copy r)
      exact ⟨c,hc, by simp [show Copy a = none from rfl, Ne.symm hv, Ne.symm hr]⟩
    · subst v; obtain ⟨c,hc,hu,hr⟩ := avoid_two (Copy u) (Copy r)
      exact ⟨c,hc, by simp [show Copy a = none from rfl, Ne.symm hu, Ne.symm hr]⟩
    · subst r; simp [Layer] at hr
  | chain u v r hr e1 e2 =>
    simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
    rcases ha with h | h | h
    · subst u; obtain ⟨c,hc,hv,hr⟩ := avoid_two (Copy v) (Copy r)
      exact ⟨c,hc, by simp [show Copy a = none from rfl, Ne.symm hv, Ne.symm hr]⟩
    · subst v; obtain ⟨c,hc,hu,hr⟩ := avoid_two (Copy u) (Copy r)
      exact ⟨c,hc, by simp [show Copy a = none from rfl, Ne.symm hu, Ne.symm hr]⟩
    · subst r; simp [Layer] at hr

theorem clean_exists {I : Input} (P : Part I) : ∃ c, c < 3 ∧ Clean P c := by
  have ha : Good I a := by simp [Good, Valid]
  obtain ⟨c,hc,havoid⟩ := legal_avoid_copy (P.legal a ha) (P.self a ha)
  refine ⟨c,hc,?_⟩
  intro v hv hvc ham
  have he := P.coh v hv a ham
  have hm := P.self v hv
  rw [← he] at hm
  exact havoid v hm hvc

-- A generic list cardinality lemma, used to exclude any extra member when
-- three known distinct vertices already occupy a final group of size <=3.
theorem no_extra {α : Type} {base g : List α} (nd : base.Nodup)
    (sub : base ⊆ g) (len : g.length ≤ base.length) : g ⊆ base := by
  classical
  intro u hu
  by_cases hm : u ∈ base
  · exact hm
  · have hn : (u :: base).Nodup := List.nodup_cons.mpr ⟨hm, nd⟩
    have hs : u :: base ⊆ g := by
      intro v hv
      rcases List.mem_cons.mp hv with e | e
      · subst v; exact hu
      · exact sub e
    have hl := hn.length_le_of_subset hs
    simp at hl
    omega

-- Every clean dummy unit reserves exactly one triple occurrence of its x.
structure UnitWitness {I : Input} (P : Part I) (c x i : Nat) where
  k : Nat
  j : Nat
  kBound : k < I.d x
  jBound : j < 3
  gh : P.g (h c x i) = [s c x k, h c x i, w c x i j]
  gb : ∀ u ∈ P.g (b c x i), u = b c x i ∨ ∃ j' < 3, u = w c x i j'
  gw : ∀ j' < 3, P.g (w c x i j') = P.g (b c x i) ∨ P.g (w c x i j') = P.g (h c x i)

theorem unit_witness {I : Input} (P : Part I) {c x i : Nat}
    (hc : c < 3) (hx : x < I.q) (hi : i < I.d x - 1) (cl : Clean P c) :
    Nonempty (UnitWitness P c x i) := by
  classical
  have hb : Good I (b c x i) := by simp [Good,Valid,hc,hx,hi]
  have hh : Good I (h c x i) := by simp [Good,Valid,hc,hx,hi]
  have hw (j : Nat) (hj : j < 3) : Good I (w c x i j) := by simp [Good,Valid,hc,hx,hi,hj]
  have bmem := P.self _ hb
  have blen := (legal_len (P.legal _ hb)).2
  have outside : ∃ j < 3, w c x i j ∉ P.g (b c x i) := by
    by_cases h0 : w c x i 0 ∈ P.g (b c x i)
    · by_cases h1 : w c x i 1 ∈ P.g (b c x i)
      · by_cases h2 : w c x i 2 ∈ P.g (b c x i)
        · have nd : ([b c x i, w c x i 0, w c x i 1, w c x i 2] : List V).Nodup := by simp
          have hs : [b c x i, w c x i 0, w c x i 1, w c x i 2] ⊆ P.g (b c x i) := by
            intro u hu
            simp only [List.mem_cons,List.not_mem_nil,or_false] at hu
            rcases hu with e | e | e | e <;> subst u <;> assumption
          have hl := nd.length_le_of_subset hs
          simp at hl
          omega
        · exact ⟨2, by decide,h2⟩
      · exact ⟨1,by decide,h1⟩
    · exact ⟨0,by decide,h0⟩
  obtain ⟨j,hj,hout⟩ := outside
  have bnot (j' : Nat) (hj' : j' < 3) (ho : w c x i j' ∉ P.g (b c x i)) : b c x i ∉ P.g (w c x i j') := by
    intro hm
    have e := P.coh _ (hw j' hj') _ hm
    apply ho
    rw [e]
    exact P.self _ (hw j' hj')
  have force (j' : Nat) (hj' : j' < 3) (ho : w c x i j' ∉ P.g (b c x i)) :
      ∃ k, P.g (w c x i j') = [s c x k,h c x i,w c x i j'] :=
    forced_leaf (P.legal _ (hw j' hj')) (P.self _ (hw j' hj')) (cl _ (hw j' hj') rfl) (bnot j' hj' ho)
  obtain ⟨k,hgw⟩ := force j hj hout
  have hgh : P.g (h c x i) = [s c x k,h c x i,w c x i j] := by
    have e := P.coh _ (hw j hj) (h c x i) (by simp [hgw])
    exact e.trans hgw
  have hk : k < I.d x := (P.good _ hh (s c x k) (by simp [hgh])).1.2.2
  have others (j' : Nat) (hj' : j' < 3) (hne : j' ≠ j) : w c x i j' ∈ P.g (b c x i) := by
    by_cases hm : w c x i j' ∈ P.g (b c x i)
    · exact hm
    · obtain ⟨k',hg⟩ := force j' hj' hm
      have e := P.coh _ (hw j' hj') (h c x i) (by simp [hg])
      rw [hgh,hg] at e
      simp at e
      exact False.elim (hne e.2.symm)
  have gbOnly : ∀ u ∈ P.g (b c x i), u = b c x i ∨ ∃ j' < 3, u = w c x i j' := by
    have helper (p r : Nat) (hp : p < 3) (hr : r < 3) (hpn : p ≠ j) (hrn : r ≠ j) (hpr : p ≠ r) :
        P.g (b c x i) ⊆ [b c x i,w c x i p,w c x i r] := by
      have nd : ([b c x i,w c x i p,w c x i r] : List V).Nodup := by simp [hpr]
      have sub : [b c x i,w c x i p,w c x i r] ⊆ P.g (b c x i) := by
        intro u hu
        simp only [List.mem_cons,List.not_mem_nil,or_false] at hu
        rcases hu with e | e | e
        · subst u; exact bmem
        · subst u; exact others p hp hpn
        · subst u; exact others r hr hrn
      exact no_extra nd sub (by simpa using blen)
    have ex : ∃ p r, p < 3 ∧ r < 3 ∧ p ≠ j ∧ r ≠ j ∧ p ≠ r := by
      by_cases h0 : j = 0
      · exact ⟨1,2,by omega,by omega,by omega,by omega,by omega⟩
      · by_cases h1 : j = 1
        · exact ⟨0,2,by omega,by omega,by omega,by omega,by omega⟩
        · exact ⟨0,1,by omega,by omega,by omega,by omega,by omega⟩
    obtain ⟨p,r,hp,hr,hpn,hrn,hpr⟩ := ex
    intro u hu
    have hm := helper p r hp hr hpn hrn hpr hu
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hm
    rcases hm with he | he | he
    · exact Or.inl he
    · exact Or.inr ⟨p,hp,he⟩
    · exact Or.inr ⟨r,hr,he⟩
  refine ⟨⟨k,j,hk,hj,hgh,gbOnly,?_⟩⟩
  intro j' hj'
  by_cases he : j' = j
  · subst j'; exact Or.inr (hgw.trans hgh.symm)
  · exact Or.inl (P.coh _ hb _ (others j' hj' he))


theorem nodup_map_on {α β : Type} (f : α → β) (l : List α) (nd : l.Nodup)
    (inj : ∀ u ∈ l, ∀ v ∈ l, f u = f v → u = v) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at nd
    rw [List.map_cons, List.nodup_cons]
    refine ⟨?_,ih nd.2 (fun u hu v hv e => inj u (by simp [hu]) v (by simp [hv]) e)⟩
    intro hm
    obtain ⟨b,hb,he⟩ := List.mem_map.mp hm
    have e := inj b (by simp [hb]) a (by simp) he
    subst b
    exact nd.1 hb

-- Exactly one unused occurrence after injectively reserving d-1 of d.
theorem unique_missing (d : Nat) (dp : 0 < d) (f : Nat → Nat)
    (fb : ∀ i < d-1, f i < d) (fi : ∀ i < d-1, ∀ j < d-1, f i = f j → i=j) :
    ∃ k, k < d ∧ (∀ i < d-1, k ≠ f i) ∧
      ∀ l < d, (∀ i < d-1, l ≠ f i) → l=k := by
  classical
  let L := (List.range (d-1)).map f
  have ln : L.Nodup := nodup_map_on f _ List.nodup_range (by
    intro i hi j hj e
    exact fi i (List.mem_range.mp hi) j (List.mem_range.mp hj) e)
  have sub : L ⊆ List.range d := by
    intro u hu
    obtain ⟨i,hi,e⟩ := List.mem_map.mp hu
    subst u
    exact List.mem_range.mpr (fb i (List.mem_range.mp hi))
  have ll : L.length = d-1 := by simp [L]
  have ex : ∃ k, k<d ∧ k∉L := by
    by_cases h : ∃ k, k<d ∧ k∉L
    · exact h
    · have hsub : List.range d ⊆ L := by
        intro u hu
        by_cases hm : u∈L
        · exact hm
        · exact False.elim (h ⟨u,List.mem_range.mp hu,hm⟩)
      have hlen := List.nodup_range.length_le_of_subset hsub
      simp [ll] at hlen
      omega
  obtain ⟨k,hk,hkn⟩ := ex
  have avoid (u : Nat) : u∉L ↔ ∀ i < d-1, u ≠ f i := by
    constructor
    · intro hn i hi he
      apply hn
      exact List.mem_map.mpr ⟨i,List.mem_range.mpr hi,he.symm⟩
    · intro hn hm
      obtain ⟨i,hi,e⟩ := List.mem_map.mp hm
      exact hn i (List.mem_range.mp hi) e.symm
  refine ⟨k,hk,(avoid k).mp hkn,?_⟩
  intro u hu huv
  by_cases he : u=k
  · exact he
  · have hun := (avoid u).mpr huv
    have nd : (u::k::L).Nodup := by simp [List.nodup_cons,he,hun,hkn,ln]
    have hs : u::k::L ⊆ List.range d := by
      intro v hv
      simp only [List.mem_cons] at hv
      rcases hv with e | e | e
      · subst v; exact List.mem_range.mpr hu
      · subst v; exact List.mem_range.mpr hk
      · exact sub e
    have hlen := nd.length_le_of_subset hs
    simp [ll] at hlen
    omega

noncomputable def UW {I : Input} (P : Part I) {c x i : Nat}
    (hc : c < 3) (cl : Clean P c) (hx : x < I.q) (hi : i < I.d x - 1) : UnitWitness P c x i :=
  Classical.choice (unit_witness P hc hx hi cl)

noncomputable def reserve {I : Input} (P : Part I) {c : Nat} (hc : c < 3) (cl : Clean P c)
    (x i : Nat) : Nat :=
  if hi : x < I.q ∧ i < I.d x - 1 then (UW P hc cl hi.1 hi.2).k else 0

theorem reserve_eq {I : Input} (P : Part I) {c x i : Nat} (hc : c < 3) (cl : Clean P c)
    (hx : x < I.q) (hi : i < I.d x - 1) : reserve P hc cl x i = (UW P hc cl hx hi).k := by
  simp [reserve,hx,hi]

theorem reserve_bound {I : Input} (P : Part I) {c x i : Nat} (hc : c < 3) (cl : Clean P c)
    (hx : x < I.q) (hi : i < I.d x - 1) : reserve P hc cl x i < I.d x := by
  rw [reserve_eq P hc cl hx hi]
  exact (UW P hc cl hx hi).kBound

theorem reserve_inj {I : Input} (P : Part I) {c x i j : Nat} (hc : c < 3) (cl : Clean P c)
    (hx : x < I.q) (hi : i < I.d x - 1) (hj : j < I.d x - 1)
    (e : reserve P hc cl x i = reserve P hc cl x j) : i=j := by
  rw [reserve_eq P hc cl hx hi,reserve_eq P hc cl hx hj] at e
  let ui := UW P hc cl hx hi
  let uj := UW P hc cl hx hj
  have hki : ui.k = uj.k := e
  have ghi : Good I (h c x i) := by simp [Good,Valid,hc,hx,hi]
  have ghj : Good I (h c x j) := by simp [Good,Valid,hc,hx,hj]
  have e1 := P.coh _ ghi (s c x ui.k) (by simp [ui.gh])
  have e2 := P.coh _ ghj (s c x uj.k) (by simp [uj.gh])
  rw [← hki] at e2
  have ee := e1.symm.trans e2
  rw [ui.gh,uj.gh] at ee
  simp at ee
  exact ee.2.1

theorem selected_exists {I : Input} (P : Part I) {c x : Nat} (hc : c < 3) (cl : Clean P c)
    (hx : x < I.q) : ∃ k, k < I.d x ∧ (∀ i < I.d x-1, k ≠ reserve P hc cl x i) ∧
      ∀ l < I.d x, (∀ i < I.d x-1, l ≠ reserve P hc cl x i) → l=k :=
  unique_missing _ (I.positive x hx) (reserve P hc cl x)
    (fun _i hi => reserve_bound P hc cl hx hi)
    (fun _i hi _j hj e => reserve_inj P hc cl hx hi hj e)

noncomputable def selected {I : Input} (P : Part I) {c : Nat} (hc : c < 3) (cl : Clean P c) (x : Nat) : Nat :=
  if hx : x < I.q then Classical.choose (selected_exists P hc cl hx) else 0

theorem selected_spec {I : Input} (P : Part I) {c x : Nat} (hc : c < 3) (cl : Clean P c)
    (hx : x < I.q) : selected P hc cl x < I.d x ∧
      (∀ i < I.d x-1, selected P hc cl x ≠ reserve P hc cl x i) ∧
      ∀ l < I.d x, (∀ i < I.d x-1, l ≠ reserve P hc cl x i) → l=selected P hc cl x := by
  rw [selected,dite_eq_left hx]
  exact Classical.choose_spec (selected_exists P hc cl hx)

-- Residual labels in the clean copy: the two element classes and one
-- unused occurrence for each x.
def Residual (I : Input) (c : Nat) (sel : Nat → Nat) : V → Prop
  | y c' j | z c' j => c'=c ∧ j<I.q
  | s c' x k => c'=c ∧ x<I.q ∧ k=sel x
  | _ => False

def residualList (I : Input) (c : Nat) (sel : Nat → Nat) : List V :=
  (List.range I.q).map (y c) ++ (List.range I.q).map (z c) ++
  (List.range I.q).map (fun x => s c x (sel x))

theorem mem_residual {I : Input} {c : Nat} {sel : Nat → Nat} {u : V} :
    u∈residualList I c sel ↔ Residual I c sel u := by
  cases u <;> simp [residualList,Residual,List.mem_map,List.mem_range,eq_comm, and_comm] <;> grind

theorem residual_nodup (I : Input) (c : Nat) (sel : Nat → Nat) : (residualList I c sel).Nodup := by
  have hy : ((List.range I.q).map (y c)).Nodup := nodup_map_on _ _ List.nodup_range (by simp)
  have hz : ((List.range I.q).map (z c)).Nodup := nodup_map_on _ _ List.nodup_range (by simp)
  have hs : ((List.range I.q).map (fun x => s c x (sel x))).Nodup := nodup_map_on _ _ List.nodup_range (by simp; grind)
  simp [residualList,List.nodup_append,hy,hz,hs,List.mem_map]
  grind

theorem residual_length (I : Input) (c : Nat) (sel : Nat → Nat) : (residualList I c sel).length = 3*I.q := by
  simp [residualList]
  omega

theorem residual_good {I : Input} (P : Part I) {c : Nat} (hc : c < 3) (cl : Clean P c) {u : V}
    (hr : Residual I c (selected P hc cl) u) : Good I u ∧ Copy u = some c := by
  cases u <;> simp_all [Residual,Good,Valid,Copy]
  · rename_i c' x k
    obtain ⟨h1,h2,h3⟩ := hr
    subst c'; subst k
    exact (selected_spec P hc cl h2).1

-- No residual vertex can lie in either group of a dummy unit.
theorem residual_not_b {I : Input} (P : Part I) {c x i : Nat} (hc : c < 3) (cl : Clean P c)
    (hx : x<I.q) (hi : i<I.d x-1) {u : V} (hr : Residual I c (selected P hc cl) u) :
    u ∉ P.g (b c x i) := by
  intro hu
  rcases (UW P hc cl hx hi).gb u hu with he | ⟨j,_,he⟩ <;> subst u <;> simp [Residual] at hr

theorem residual_not_h {I : Input} (P : Part I) {c x i : Nat} (hc : c < 3) (cl : Clean P c)
    (hx : x<I.q) (hi : i<I.d x-1) {u : V} (hr : Residual I c (selected P hc cl) u) :
    u ∉ P.g (h c x i) := by
  intro hu
  let unit := UW P hc cl hx hi
  rw [unit.gh] at hu
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hu
  rcases hu with he | he | he
  · subst u
    have e : unit.k = selected P hc cl x := hr.2.2
    have er := reserve_eq P hc cl hx hi
    exact (selected_spec P hc cl hx).2.1 i hi (e.symm.trans er.symm)
  · subst u; simp [Residual] at hr
  · subst u; simp [Residual] at hr

theorem residual_closed {I : Input} (P : Part I) {c : Nat} (hc : c < 3) (cl : Clean P c) {u : V}
    (hu : Residual I c (selected P hc cl) u) :
    ∀ v∈P.g u, Residual I c (selected P hc cl) v := by
  have ⟨hgu,hcu⟩ := residual_good P hc cl hu
  have hnot := cl u hgu hcu
  obtain ⟨c',hcopy⟩ := legal_same_copy (P.legal u hgu) hnot
  have hcc := hcopy u (P.self u hgu)
  rw [hcu] at hcc
  have he : c'=c := (Option.some.inj hcc).symm
  subst c'
  intro v hv
  have hgv := P.good u hgu v hv
  have hcv := hcopy v hv
  have e := P.coh u hgu v hv
  have hum : u∈P.g v := by rw [e]; exact P.self u hgu
  cases v with
  | t => simp [Good] at hgv
  | a => simp [Copy] at hcv
  | y c' j =>
    have he : c'=c := Option.some.inj hcv
    subst c'; exact ⟨rfl,hgv.1.2⟩
  | z c' j =>
    have he : c'=c := Option.some.inj hcv
    subst c'; exact ⟨rfl,hgv.1.2⟩
  | s c' x k =>
    have he : c'=c := Option.some.inj hcv
    subst c'
    have hx : x<I.q := hgv.1.2.1
    have hk : k<I.d x := hgv.1.2.2
    by_cases hsel : k=selected P hc cl x
    · exact ⟨rfl,hx,hsel⟩
    · have ex : ∃ i<I.d x-1, k=reserve P hc cl x i := by
        classical
        by_cases ex : ∃ i<I.d x-1, k=reserve P hc cl x i
        · exact ex
        · have hn : ∀ i<I.d x-1, k≠reserve P hc cl x i := fun i hi e => ex ⟨i,hi,e⟩
          exact False.elim (hsel ((selected_spec P hc cl hx).2.2 k hk hn))
      obtain ⟨i,hi,he⟩ := ex
      let unit := UW P hc cl hx hi
      have he' : k=unit.k := he.trans (reserve_eq P hc cl hx hi)
      have gh : Good I (h c x i) := by simp [Good,Valid,hc,hx,hi]
      have eq := P.coh _ gh (s c x k) (by simp [unit.gh,he'])
      rw [eq] at hum
      exact False.elim (residual_not_h P hc cl hx hi hu hum)
  | b c' x i =>
    have he : c'=c := Option.some.inj hcv
    subst c'
    exact False.elim (residual_not_b P hc cl hgv.1.2.1 hgv.1.2.2 hu hum)
  | h c' x i =>
    have he : c'=c := Option.some.inj hcv
    subst c'
    exact False.elim (residual_not_h P hc cl hgv.1.2.1 hgv.1.2.2 hu hum)
  | w c' x i j =>
    have he : c'=c := Option.some.inj hcv
    subst c'
    rcases (UW P hc cl hgv.1.2.1 hgv.1.2.2.1).gw j hgv.1.2.2.2 with he | he
    · rw [he] at hum
      exact False.elim (residual_not_b P hc cl hgv.1.2.1 hgv.1.2.2.1 hu hum)
    · rw [he] at hum
      exact False.elim (residual_not_h P hc cl hgv.1.2.1 hgv.1.2.2.1 hu hum)


theorem residual_edge {I : Input} {c : Nat} {sel : Nat → Nat} {u v : V}
    (hu : Residual I c sel u) (hv : Residual I c sel v) (e : Adj I u v) :
    ∃ x<I.q, u=s c x (sel x) ∨ v=s c x (sel x) := by
  cases u <;> cases v <;> simp_all [Residual,Adj] <;> grind

theorem residual_has_s {I : Input} {c : Nat} {sel : Nat → Nat} {g : List V}
    (l : Legal I g) (hs : ∀ u∈g, Residual I c sel u) :
    ∃ x<I.q, s c x (sel x)∈g := by
  cases l with
  | one => have h := hs a (by simp); simp [Residual] at h
  | two u r hr e =>
    obtain ⟨x,hx,he⟩ := residual_edge (hs u (by simp)) (hs r (by simp)) e
    exact ⟨x,hx,by rcases he with he | he <;> simp [← he]⟩
  | star u v r hr e1 e2 =>
    obtain ⟨x,hx,he⟩ := residual_edge (hs u (by simp)) (hs r (by simp)) e1
    exact ⟨x,hx,by rcases he with he | he <;> simp [← he]⟩
  | chain u v r hr e1 e2 =>
    obtain ⟨x,hx,he⟩ := residual_edge (hs u (by simp)) (hs v (by simp)) e1
    exact ⟨x,hx,by rcases he with he | he <;> simp [← he]⟩

theorem flatMap_bound {α β : Type} (l : List α) (f : α → List β)
    (hb : ∀ x∈l, (f x).length ≤ 3) : (l.flatMap f).length ≤ 3*l.length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have h1 := hb a (by simp)
    have h2 := ih (fun x hx => hb x (by simp [hx]))
    simp only [List.flatMap_cons,List.length_append,List.length_cons]
    omega

theorem flatMap_all_three {α β : Type} (l : List α) (f : α → List β)
    (hb : ∀ x∈l, (f x).length ≤ 3) (hl : (l.flatMap f).length = 3*l.length) :
    ∀ x∈l, (f x).length = 3 := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have h1 := hb a (by simp)
    have h2 : ∀ x∈l, (f x).length ≤ 3 := fun x hx => hb x (by simp [hx])
    have h3 := flatMap_bound l f h2
    simp only [List.flatMap_cons,List.length_append,List.length_cons] at hl
    have ea : (f a).length=3 := by omega
    have el : (l.flatMap f).length=3*l.length := by omega
    intro x hx
    rcases List.mem_cons.mp hx with e | e
    · subst x; exact ea
    · exact ih h2 el x e

-- A nodup subset of equal length is a permutation, even if nodup of the
-- second list has not been assumed.
theorem perm_of_full_subset {α : Type} [DecidableEq α] {R L : List α}
    (nd : R.Nodup) (hs : R⊆L) (hl : R.length=L.length) : R.Perm L := by
  induction R generalizing L with
  | nil => have e : L=[] := List.length_eq_zero_iff.mp hl.symm; subst L; exact List.Perm.refl _
  | cons a R ih =>
    have han := (List.nodup_cons.mp nd).1
    have hrn := (List.nodup_cons.mp nd).2
    have ha : a∈L := hs (by simp)
    have sub : R ⊆ L.erase a := by
      intro u hu
      have hne : u≠a := by intro e; subst u; exact han hu
      exact (List.mem_erase_of_ne hne).mpr (hs (by simp [hu]))
    have ll : R.length=(L.erase a).length := by
      rw [List.length_erase_of_mem ha]
      simp at hl
      omega
    exact ((ih hrn sub ll).cons a).trans (List.perm_cons_erase ha).symm

theorem flatMap_disjoint {α β : Type} {l : List α} {f : α → List β}
    (nd : (l.flatMap f).Nodup) {x z : α} (hx : x∈l) (hz : z∈l) (hne : x≠z)
    {u : β} (hu : u∈f x) (hv : u∈f z) : False := by
  induction l with
  | nil => simp at hx
  | cons a l ih =>
    rw [List.flatMap_cons,List.nodup_append] at nd
    rcases List.mem_cons.mp hx with ex | ex
    · subst x
      rcases List.mem_cons.mp hz with ez | ez
      · subst z; exact hne rfl
      · exact nd.2.2 u hu u (List.mem_flatMap.mpr ⟨z,ez,hv⟩) rfl
    · rcases List.mem_cons.mp hz with ez | ez
      · subst z
        exact nd.2.2 u hv u (List.mem_flatMap.mpr ⟨x,ex,hu⟩) rfl
      · exact ih nd.2.1 ex ez

-- Every selected occurrence owns a distinct size-three group. The flattened
-- list of these q groups is exactly a permutation of the 3q residual labels.
theorem residual_packing {I : Input} (P : Part I) {c : Nat} (hc : c<3) (cl : Clean P c) :
    let sel := selected P hc cl
    let f := fun x => P.g (s c x (sel x))
    let L := (List.range I.q).flatMap f
    L.Nodup ∧ (∀ x<I.q, (f x).length=3) ∧ residualList I c sel ⊆ L := by
  dsimp
  let sel := selected P hc cl
  let f := fun x => P.g (s c x (sel x))
  let L := (List.range I.q).flatMap f
  let R := residualList I c sel
  change L.Nodup ∧ (∀ x<I.q, (f x).length=3) ∧ R⊆L
  have sub : R⊆L := by
    intro u hu
    have hr := mem_residual.mp hu
    have hgu := (residual_good P hc cl hr).1
    obtain ⟨x,hx,hm⟩ := residual_has_s (P.legal u hgu) (residual_closed P hc cl hr)
    have e := P.coh u hgu _ hm
    exact List.mem_flatMap.mpr ⟨x,List.mem_range.mpr hx,by
      change u∈P.g (s c x (sel x)); rw [e]; exact P.self u hgu⟩
  have hb : ∀ x∈List.range I.q, (f x).length≤3 := by
    intro x hx
    have hgu := (residual_good P hc cl (show Residual I c sel (s c x (sel x)) from ⟨rfl,List.mem_range.mp hx,rfl⟩)).1
    exact (legal_len (P.legal _ hgu)).2
  have hRn := residual_nodup I c sel
  have hRlen := residual_length I c sel
  have hlo := hRn.length_le_of_subset sub
  have hhi := flatMap_bound (List.range I.q) f hb
  change L.length≤3*(List.range I.q).length at hhi
  simp at hhi
  have eq : L.length=3*I.q := by omega
  have hperm := perm_of_full_subset hRn sub (hRlen.trans eq.symm)
  exact ⟨hperm.nodup hRn,fun x hx => flatMap_all_three _ f hb (by simpa only [List.length_range] using eq) x (List.mem_range.mpr hx),sub⟩

theorem residual_only_one_s {I : Input} (P : Part I) {c x : Nat} (hc : c<3) (cl : Clean P c)
    (hx : x<I.q) {x' : Nat} (hx' : x'<I.q)
    (hm : s c x' (selected P hc cl x')∈P.g (s c x (selected P hc cl x))) : x'=x := by
  classical
  by_cases e : x'=x
  · exact e
  · obtain ⟨nd,_,_⟩ := residual_packing P hc cl
    have hgood := (residual_good P hc cl (show Residual I c (selected P hc cl) (s c x' (selected P hc cl x')) from ⟨rfl,hx',rfl⟩)).1
    have self := P.self _ hgood
    exact False.elim (flatMap_disjoint nd (List.mem_range.mpr hx') (List.mem_range.mpr hx) e self hm)

-- Residual legal triple containing only one occurrence must be its designated
-- star. This covers all possible orders of the two star leaves.
theorem designated_star {I : Input} {c x : Nat} {sel : Nat→Nat} {g : List V}
    (l : Legal I g) (len : g.length=3) (nd : g.Nodup)
    (hg : ∀ u∈g, Residual I c sel u)
    (hs : ∀ x'<I.q, s c x' (sel x')∈g → x'=x) :
    y c (I.yy x (sel x))∈g ∧ z c (I.zz x (sel x))∈g ∧ s c x (sel x)∈g := by
  have elem (u : V) (hu : Residual I c sel u) (hn : u ≠ s c x (sel x))
      (hm : u∈g) : (∃ j, u=y c j) ∨ ∃ j,u=z c j := by
    cases u <;> simp_all [Residual] <;> grind
  cases l with
  | one => simp at len
  | two u r hr e => simp at len
  | star u v r hr e1 e2 =>
    have hres := hg r (by simp)
    have rs : r=s c x (sel x) := by
      cases r <;> simp_all [Residual,Layer] <;> grind
    subst r
    have hu : u≠s c x (sel x) := fun he => by subst u; exact adj_irrefl I _ e1
    have hv : v≠s c x (sel x) := fun he => by subst v; exact adj_irrefl I _ e2
    rcases elem u (hg u (by simp)) hu (by simp) with ⟨j,he⟩ | ⟨j,he⟩ <;> subst u
    · rcases elem v (hg v (by simp)) hv (by simp) with ⟨k,he⟩ | ⟨k,he⟩ <;> subst v
      · simp [Adj] at e1 e2; have e : j=k := e1.symm.trans e2; subst k; simp at nd; exact False.elim (nd e)
      · simp [Adj] at e1 e2; subst j; subst k; simp
    · rcases elem v (hg v (by simp)) hv (by simp) with ⟨k,he⟩ | ⟨k,he⟩ <;> subst v
      · simp [Adj] at e1 e2; subst j; subst k; simp
      · simp [Adj] at e1 e2; have e : j=k := e1.symm.trans e2; subst k; simp at nd; exact False.elim (nd e)
  | chain u v r hr e1 e2 =>
    have hres := hg r (by simp)
    have rs : r=s c x (sel x) := by
      cases r <;> simp_all [Residual,Layer] <;> grind
    subst r
    have nd' := List.nodup_cons.mp nd
    have hu : u≠s c x (sel x) := by intro e; subst u; exact nd'.1 (by simp)
    have hv : v≠s c x (sel x) := by intro e; subst v; exact (List.nodup_cons.mp nd'.2).1 (by simp)
    rcases elem u (hg u (by simp)) hu (by simp) with ⟨j,he⟩ | ⟨j,he⟩ <;> subst u <;>
      rcases elem v (hg v (by simp)) hv (by simp) with ⟨k,he⟩ | ⟨k,he⟩ <;> subst v <;> simp [Adj] at e1

-- Exact perfect-matching statement: one occurrence for every first
-- coordinate, with each y and z appearing exactly once.
def Perfect (I : Input) : Prop := ∃ sel : Nat → Nat,
  (∀ x<I.q, sel x<I.d x) ∧
  (∀ y'<I.q, ∃ x<I.q, I.yy x (sel x)=y' ∧ ∀ x'<I.q, I.yy x' (sel x')=y' → x'=x) ∧
  (∀ z'<I.q, ∃ x<I.q, I.zz x (sel x)=z' ∧ ∀ x'<I.q, I.zz x' (sel x')=z' → x'=x)

theorem partition_implies_perfect (I : Input) (P : Part I) : Perfect I := by
  obtain ⟨c,hc,cl⟩ := clean_exists P
  let sel := selected P hc cl
  obtain ⟨nd,hlen,hcover⟩ := residual_packing P hc cl
  have star (x : Nat) (hx : x<I.q) :
      y c (I.yy x (sel x))∈P.g (s c x (sel x)) ∧ z c (I.zz x (sel x))∈P.g (s c x (sel x)) ∧ s c x (sel x)∈P.g (s c x (sel x)) := by
    have hr : Residual I c sel (s c x (sel x)) := ⟨rfl,hx,rfl⟩
    have hgood := (residual_good P hc cl hr).1
    exact designated_star (P.legal _ hgood) (hlen x hx) (P.nodup _ hgood)
      (residual_closed P hc cl hr) (fun x' hx' hm => residual_only_one_s P hc cl hx hx' hm)
  refine ⟨sel,fun x hx => (selected_spec P hc cl hx).1,?_,?_⟩
  · intro j hj
    have hr : Residual I c sel (y c j) := ⟨rfl,hj⟩
    obtain ⟨x,hx,hm⟩ := List.mem_flatMap.mp (hcover (mem_residual.mpr hr))
    have hxb := List.mem_range.mp hx
    have hst := star x hxb
    have nd3 : ([y c (I.yy x (sel x)),z c (I.zz x (sel x)),s c x (sel x)] : List V).Nodup := by simp
    have sub : [y c (I.yy x (sel x)),z c (I.zz x (sel x)),s c x (sel x)] ⊆ P.g (s c x (sel x)) := by
      intro u hu
      simp only [List.mem_cons,List.not_mem_nil,or_false] at hu
      rcases hu with e | e | e
      · subst u; exact hst.1
      · subst u; exact hst.2.1
      · subst u; exact hst.2.2
    have only := no_extra nd3 sub (by rw [show (P.g (s c x (sel x))).length = 3 from hlen x hxb]; exact Nat.le_refl 3)
    have he := only hm
    simp at he
    refine ⟨x,hxb,he.symm,?_⟩
    intro x' hx' e
    by_cases ex : x'=x
    · exact ex
    · have hst' := (star x' hx').1
      rw [e] at hst'
      exact False.elim (flatMap_disjoint nd (List.mem_range.mpr hx') hx ex hst' hm)
  · intro j hj
    have hr : Residual I c sel (z c j) := ⟨rfl,hj⟩
    obtain ⟨x,hx,hm⟩ := List.mem_flatMap.mp (hcover (mem_residual.mpr hr))
    have hxb := List.mem_range.mp hx
    have hst := star x hxb
    have nd3 : ([y c (I.yy x (sel x)),z c (I.zz x (sel x)),s c x (sel x)] : List V).Nodup := by simp
    have sub : [y c (I.yy x (sel x)),z c (I.zz x (sel x)),s c x (sel x)] ⊆ P.g (s c x (sel x)) := by
      intro u hu
      simp only [List.mem_cons,List.not_mem_nil,or_false] at hu
      rcases hu with e | e | e
      · subst u; exact hst.1
      · subst u; exact hst.2.1
      · subst u; exact hst.2.2
    have only := no_extra nd3 sub (by rw [show (P.g (s c x (sel x))).length = 3 from hlen x hxb]; exact Nat.le_refl 3)
    have he := only hm
    simp at he
    refine ⟨x,hxb,he.symm,?_⟩
    intro x' hx' e
    by_cases ex : x'=x
    · exact ex
    · have hst' := (star x' hx').2.1
      rw [e] at hst'
      exact False.elim (flatMap_disjoint nd (List.mem_range.mpr hx') hx ex hst' hm)


-- Forward construction. Choose inverse maps for both matched coordinates.
structure MatchData (I : Input) where
  sel : Nat → Nat
  yi : Nat → Nat
  zi : Nat → Nat
  sb : ∀ x<I.q, sel x<I.d x
  yib : ∀ j<I.q, yi j<I.q
  zib : ∀ j<I.q, zi j<I.q
  yright : ∀ j<I.q, I.yy (yi j) (sel (yi j))=j
  zright : ∀ j<I.q, I.zz (zi j) (sel (zi j))=j
  yleft : ∀ x<I.q, yi (I.yy x (sel x))=x
  zleft : ∀ x<I.q, zi (I.zz x (sel x))=x

theorem perfect_data {I : Input} (hm : Perfect I) : Nonempty (MatchData I) := by
  obtain ⟨sel,sb,hy,hz⟩ := hm
  let yi := fun j => if hj : j<I.q then Classical.choose (hy j hj) else 0
  let zi := fun j => if hj : j<I.q then Classical.choose (hz j hj) else 0
  have yspec (j : Nat) (hj : j<I.q) : yi j<I.q ∧ I.yy (yi j) (sel (yi j))=j ∧
      ∀ x'<I.q, I.yy x' (sel x')=j → x'=yi j := by
    simp only [yi,dite_eq_left hj]
    exact Classical.choose_spec (hy j hj)
  have zspec (j : Nat) (hj : j<I.q) : zi j<I.q ∧ I.zz (zi j) (sel (zi j))=j ∧
      ∀ x'<I.q, I.zz x' (sel x')=j → x'=zi j := by
    simp only [zi,dite_eq_left hj]
    exact Classical.choose_spec (hz j hj)
  exact ⟨⟨sel,yi,zi,sb,fun j hj => (yspec j hj).1,fun j hj => (zspec j hj).1,
    fun j hj => (yspec j hj).2.1,fun j hj => (zspec j hj).2.1,
    fun x hx => ((yspec _ (I.yBound x _ hx (sb x hx))).2.2 x hx rfl).symm,
    fun x hx => ((zspec _ (I.zBound x _ hx (sb x hx))).2.2 x hx rfl).symm⟩⟩

-- Bijection between [0,d-1) and [0,d) minus a selected index p.
def skip (p i : Nat) := if i<p then i else i+1
def drop (p k : Nat) := if k<p then k else k-1

theorem skip_spec {d p i : Nat} (hp : p<d) (hi : i<d-1) :
    skip p i<d ∧ skip p i≠p ∧ drop p (skip p i)=i := by
  unfold skip drop
  split <;> rename_i hh
  · simp [hh]; omega
  · have hh' : ¬ i+1<p := by omega
    simp [hh']; omega

theorem drop_spec {d p k : Nat} (hp : p<d) (hk : k<d) (hn : k≠p) :
    drop p k<d-1 ∧ skip p (drop p k)=k := by
  unfold skip drop
  split <;> rename_i hh
  · simp [hh]; omega
  · have hh' : ¬ k-1<p := by omega
    simp [hh']; omega

def starG {I : Input} (M : MatchData I) (c x : Nat) : List V :=
  [y c (I.yy x (M.sel x)),z c (I.zz x (M.sel x)),s c x (M.sel x)]
def unitG (c x i k : Nat) : List V := [s c x k,h c x i,w c x i 0]
def localG (c x i : Nat) : List V := [b c x i,w c x i 1,w c x i 2]

def groupOf {I : Input} (M : MatchData I) : V → List V
  | t => []
  | a => [a]
  | y c j => starG M c (M.yi j)
  | z c j => starG M c (M.zi j)
  | s c x k => if k=M.sel x then starG M c x else unitG c x (drop (M.sel x) k) k
  | b c x i => localG c x i
  | h c x i => unitG c x i (skip (M.sel x) i)
  | w c x i j => if j=0 then unitG c x i (skip (M.sel x) i) else localG c x i

def Cert (I : Input) (f : V→List V) (g : List V) : Prop :=
  Legal I g ∧ g.Nodup ∧ ∀ u∈g, Good I u ∧ f u=g

theorem star_cert {I : Input} (M : MatchData I) {c x : Nat} (hc : c<3) (hx : x<I.q) :
    Cert I (groupOf M) (starG M c x) := by
  have sb := M.sb x hx
  have hy := I.yBound x _ hx sb
  have hz := I.zBound x _ hx sb
  refine ⟨Legal.star _ _ _ (by simp [Layer]) (by simp [Adj]) (by simp [Adj]),by simp [starG],?_⟩
  intro u hu
  simp only [starG,List.mem_cons,List.not_mem_nil,or_false] at hu
  rcases hu with e | e | e
  · subst u; exact ⟨by simp [Good,Valid,hc,hy],by simp [groupOf,M.yleft x hx]⟩
  · subst u; exact ⟨by simp [Good,Valid,hc,hz],by simp [groupOf,M.zleft x hx]⟩
  · subst u; exact ⟨by simp [Good,Valid,hc,hx,sb],by simp [groupOf]⟩

theorem unit_cert {I : Input} (M : MatchData I) {c x i : Nat} (hc : c<3) (hx : x<I.q) (hi : i<I.d x-1) :
    Cert I (groupOf M) (unitG c x i (skip (M.sel x) i)) := by
  let k := skip (M.sel x) i
  have ⟨kb,kn,ki⟩ := skip_spec (M.sb x hx) hi
  have dist : Dist2 I (h c x i) (w c x i 0) := by
    refine ⟨by simp,by simp [Adj],b c x i,by simp [Valid,hc,hx,hi],by simp [Adj],by simp [Adj]⟩
  refine ⟨Legal.chain _ _ _ (by simp [Layer]) (by simp [Adj]) dist,by simp [unitG],?_⟩
  intro u hu
  change u∈unitG c x i k at hu
  simp only [unitG,List.mem_cons,List.not_mem_nil,or_false] at hu
  rcases hu with e | e | e
  · subst u
    refine ⟨by simp [Good,Valid,hc,hx,k,kb],?_⟩
    simp [groupOf,k,kn,ki]
  · subst u; exact ⟨by simp [Good,Valid,hc,hx,hi],rfl⟩
  · subst u; exact ⟨by simp [Good,Valid,hc,hx,hi],by simp [groupOf]⟩

theorem local_cert {I : Input} (M : MatchData I) {c x i : Nat} (hc : c<3) (hx : x<I.q) (hi : i<I.d x-1) :
    Cert I (groupOf M) (localG c x i) := by
  have dist : Dist2 I (w c x i 1) (w c x i 2) := by
    refine ⟨by simp,by simp [Adj],b c x i,by simp [Valid,hc,hx,hi],by simp [Adj],by simp [Adj]⟩
  refine ⟨Legal.chain _ _ _ (by simp [Layer]) (by simp [Adj]) dist,by simp [localG],?_⟩
  intro u hu
  simp only [localG,List.mem_cons,List.not_mem_nil,or_false] at hu
  rcases hu with e | e | e <;> subst u <;> simp [Good,Valid,hc,hx,hi,groupOf]

theorem forward_cert {I : Input} (M : MatchData I) (u : V) (hu : Good I u) :
    u∈groupOf M u ∧ Cert I (groupOf M) (groupOf M u) := by
  cases u with
  | t => simp [Good] at hu
  | a => exact ⟨by simp [groupOf],Legal.one,by simp [groupOf],by simp [groupOf,Good,Valid]⟩
  | y c j =>
    have ⟨hc,hj⟩ := hu.1
    have hx := M.yib j hj
    exact ⟨by simp [groupOf,starG,M.yright j hj],star_cert M hc hx⟩
  | z c j =>
    have ⟨hc,hj⟩ := hu.1
    have hx := M.zib j hj
    exact ⟨by simp [groupOf,starG,M.zright j hj],star_cert M hc hx⟩
  | s c x k =>
    have ⟨hc,hx,hk⟩ := hu.1
    by_cases he : k=M.sel x
    · subst k; simpa [groupOf,starG] using And.intro (show s c x (M.sel x)∈starG M c x by simp [starG]) (star_cert M hc hx)
    · have ⟨hi,hki⟩ := drop_spec (M.sb x hx) hk he
      have cc := unit_cert M hc hx hi
      rw [hki] at cc
      exact ⟨by simp [groupOf,he,unitG],by simpa [groupOf,he] using cc⟩
  | b c x i =>
    have ⟨hc,hx,hi⟩ := hu.1
    exact ⟨by simp [groupOf,localG],local_cert M hc hx hi⟩
  | h c x i =>
    have ⟨hc,hx,hi⟩ := hu.1
    exact ⟨by simp [groupOf,unitG],unit_cert M hc hx hi⟩
  | w c x i j =>
    have ⟨hc,hx,hi,hj⟩ := hu.1
    by_cases he : j=0
    · subst j; exact ⟨by simp [groupOf,unitG],by simpa [groupOf] using unit_cert M hc hx hi⟩
    · have hj' : j=1 ∨ j=2 := by omega
      rcases hj' with hj' | hj' <;> subst j <;> exact ⟨by simp [groupOf,localG],by simpa [groupOf] using local_cert M hc hx hi⟩

theorem perfect_implies_partition (I : Input) (hm : Perfect I) : Nonempty (Part I) := by
  obtain ⟨M⟩ := perfect_data hm
  exact ⟨⟨groupOf M,fun v hv => (forward_cert M v hv).1,fun v hv => (forward_cert M v hv).2.1,
    fun v hv => (forward_cert M v hv).2.2.1,
    fun v hv u hu => ((forward_cert M v hv).2.2.2 u hu).1,
    fun v hv u hu => ((forward_cert M v hv).2.2.2 u hu).2⟩⟩

-- Full combinatorial reduction, universally quantified over every valid
-- perfect-3DM input (zero-degree instances treated separately in manuscript).
theorem exact_reduction (I : Input) : Nonempty (Part I) ↔ Perfect I := by
  constructor
  · intro h; obtain ⟨P⟩ := h; exact partition_implies_perfect I P
  · exact perfect_implies_partition I

#print axioms exact_layer
#print axioms forced_leaf
#print axioms legal_same_copy
#print axioms clean_exists
#print axioms unit_witness
#print axioms unique_missing
#print axioms residual_closed
#print axioms residual_packing
#print axioms designated_star
#print axioms partition_implies_perfect
#print axioms perfect_implies_partition
#print axioms exact_reduction

end CupComplexity4
