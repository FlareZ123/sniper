import Std

set_option maxHeartbeats 2000000
set_option maxRecDepth 8192
set_option linter.unusedSimpArgs false
namespace Outer42

local instance : Std.Commutative (fun (x y : Bool) => x ^^ y) := ⟨Bool.xor_comm⟩
local instance : Std.Associative (fun (x y : Bool) => x ^^ y) := ⟨Bool.xor_assoc⟩

abbrev Label := BitVec 8
abbrev Vertex := BitVec 10

def bil (x y : Label) : Bool :=
  (x.getLsbD 0 && y.getLsbD 1) ^^
  (x.getLsbD 1 && y.getLsbD 0) ^^
  (x.getLsbD 2 && y.getLsbD 3) ^^
  (x.getLsbD 3 && y.getLsbD 2) ^^
  (x.getLsbD 4 && y.getLsbD 5) ^^
  (x.getLsbD 5 && y.getLsbD 4) ^^
  (x.getLsbD 6 && y.getLsbD 7) ^^
  (x.getLsbD 7 && y.getLsbD 6)

theorem bil_xor (x y t : Label) : bil (x ^^^ y) t = (bil x t ^^ bil y t) := by
  simp only [bil, BitVec.getLsbD_xor, Bool.and_xor_distrib_right]
  ac_rfl

theorem bil_symm (x y : Label) : bil x y = bil y x := by
  unfold bil
  ac_rfl

theorem bil_diag (x : Label) : bil x x = false := by
  simp [bil, Bool.and_comm]

theorem bil_zero (x : Label) : bil x 0 = false := by
  simp [bil]

theorem xor_cancel (x y : Label) : y ^^^ (x ^^^ y) = x := by
  rw [BitVec.xor_comm x y, ← BitVec.xor_assoc]; simp

def bits (n : Nat) : List (BitVec n) := (List.finRange (2^n)).map BitVec.ofFin

theorem bits_len (n : Nat) : (bits n).length = 2^n := by simp [bits]

theorem bits_mem {n : Nat} (x : BitVec n) : x ∈ bits n := by
  apply List.mem_map.mpr
  exact ⟨x.toFin, List.mem_finRange _, BitVec.ofFin_toFin x⟩

theorem nodup_map_inj {α β : Type} (f : α → β) (l : List α) (h : l.Nodup)
    (inj : ∀ x y, f x = f y → x = y) : (l.map f).Nodup := by
  apply List.pairwise_map.mpr
  exact h.imp (fun ne eq => ne (inj _ _ eq))

theorem bits_nodup (n : Nat) : (bits n).Nodup := by
  apply nodup_map_inj _ _ (List.nodup_finRange _) 
  intro x y h
  exact congrArg BitVec.toFin h

def words : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (words n).map (false :: ·) ++ (words n).map (true :: ·)

theorem words_len (n : Nat) : (words n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [words, ih, Nat.pow_succ]; omega

theorem words_mem (s : List Bool) : s ∈ words s.length := by
  induction s with
  | nil => simp [words]
  | cons b s ih =>
    cases b <;> simp [words, List.mem_append, List.mem_map, ih]

def sig (T : List Label) (x : Label) : List Bool := T.map (bil x)

noncomputable def rep (T : List Label) (s : List Bool) : Label := by
  classical
  exact if h : ∃ x, sig T x = s then Classical.choose h else 0

theorem rep_correct (T : List Label) (x : Label) : sig T (rep T (sig T x)) = sig T x := by
  classical
  unfold rep
  rw [dite_eq_left ⟨x, rfl⟩]
  exact Classical.choose_spec (show ∃ y, sig T y = sig T x from ⟨x, rfl⟩)

theorem flatMap_constant_length {α β : Type} (l : List α) (f : α → List β)
    (k : Nat) (h : ∀ a, (f a).length = k) : (l.flatMap f).length = l.length * k := by
  induction l with
  | nil => simp
  | cons a l ih => simp [List.flatMap_cons, h, ih, Nat.succ_mul, Nat.add_comm]

/-- The kernel of a binary signature map controls all its cosets. -/
theorem coset_bound (T L : List Label)
    (hk : ∀ k : Label, (∀ t ∈ T, bil k t = false) → k ∈ L) :
    256 ≤ 2^T.length * L.length := by
  classical
  let C := (words T.length).flatMap (fun s => L.map (fun k => rep T s ^^^ k))
  have sub : bits 8 ⊆ C := by
    intro x _
    let y := rep T (sig T x)
    have he : sig T y = sig T x := rep_correct T x
    have hb : ∀ t ∈ T, bil (x ^^^ y) t = false := by
      intro t ht
      have hh := (List.map_inj_left.mp he) t ht
      rw [bil_xor, hh]
      cases bil x t <;> rfl
    have km := hk (x ^^^ y) hb
    apply List.mem_flatMap.mpr
    refine ⟨sig T x, ?_, List.mem_map.mpr ⟨x ^^^ y, km, xor_cancel x y⟩⟩
    have hs := words_mem (sig T x)
    simpa [sig] using hs
  have hc := (bits_nodup 8).length_le_of_subset sub
  rw [bits_len] at hc
  have hlen : C.length = 2^T.length * L.length := by
    dsimp [C]
    rw [flatMap_constant_length _ _ L.length, words_len]
    intro a
    simp
  rw [hlen] at hc
  exact hc

/-- Five arbitrary selected labels cannot dominate a binary symplectic layer.
    This counts all cosets, not finite search over selected sets. -/
theorem five_labels_escape (T : List Label) (hT : T.length ≤ 5) :
    ∃ x : Label, x ≠ 0 ∧ x ∉ T ∧ ∀ t ∈ T, bil x t = false := by
  classical
  apply Classical.byContradiction
  intro h
  have hk : ∀ k : Label, (∀ t ∈ T, bil k t = false) → k ∈ (0 :: T) := by
    intro k hz
    by_cases h0 : k = 0
    · simp [h0]
    by_cases hm : k ∈ T
    · simp [hm]
    exact False.elim (h ⟨k, h0, hm, hz⟩)
  have hc := coset_bound T (0 :: T) hk
  have hp : 2^T.length ≤ 32 := Nat.pow_le_pow_right (by decide : 0 < 2) hT
  have hupper : 2^T.length * (T.length + 1) ≤ 32 * 6 :=
    Nat.mul_le_mul hp (by omega)
  simp only [List.length_cons] at hc
  omega

def orth (T : List Label) (x : Label) : Prop := ∀ t ∈ T, bil x t = false

theorem xor_distinct (a b : Label) (ha : a ≠ 0) (hb : b ≠ 0) (hab : b ≠ a) :
    a ^^^ b ≠ 0 ∧ a ≠ a ^^^ b ∧ b ≠ a ^^^ b := by
  refine ⟨?_, ?_, ?_⟩
  · intro h; exact hab ((BitVec.xor_eq_zero_iff.mp h).symm)
  · intro h; have h' : a ^^^ (0 : Label) = a ^^^ b := by simpa using h
    exact hb ((BitVec.xor_right_inj a).mp h').symm
  · intro h; have h' : (0 : Label) ^^^ b = a ^^^ b := by simpa using h
    exact ha ((BitVec.xor_left_inj b).mp h').symm

/-- A rank-free six-label obstruction: two independent kernel elements and
    their sum consume three selected labels, so one signature bit is redundant. -/
theorem six_labels_escape (T : List Label) (hT : T.length ≤ 6) :
    ∃ x : Label, x ≠ 0 ∧ x ∉ T ∧ orth T x := by
  classical
  have hp : 2^T.length ≤ 64 := Nat.pow_le_pow_right (by decide : 0 < 2) hT
  have htwo : ∃ a : Label, a ≠ 0 ∧ orth T a := by
    apply Classical.byContradiction
    intro h
    have hk : ∀ k : Label, orth T k → k ∈ ([0] : List Label) := by
      intro k hk
      by_cases h0 : k = 0
      · simp [h0]
      exact False.elim (h ⟨k, h0, hk⟩)
    have hc := coset_bound T [0] hk
    simp at hc
    omega
  obtain ⟨a, ha, hoa⟩ := htwo
  have hthree : ∃ b : Label, b ≠ 0 ∧ b ≠ a ∧ orth T b := by
    apply Classical.byContradiction
    intro h
    have hk : ∀ k : Label, orth T k → k ∈ ([0,a] : List Label) := by
      intro k hk
      by_cases h0 : k = 0
      · simp [h0]
      by_cases he : k = a
      · simp [he]
      exact False.elim (h ⟨k, h0, he, hk⟩)
    have hc := coset_bound T [0,a] hk
    have hh := Nat.mul_le_mul_right 2 hp
    simp only [List.length_cons, List.length_nil] at hc
    omega
  obtain ⟨b, hb, hba, hob⟩ := hthree
  let c := a ^^^ b
  have ⟨hc, hac, hbc⟩ := xor_distinct a b ha hb hba
  have hoc : orth T c := by
    intro t ht
    simp only [c, bil_xor, hoa t ht, hob t ht]
    rfl
  apply Classical.byContradiction
  intro h
  have hk : ∀ k : Label, orth T k → k ∈ (0 :: T) := by
    intro k hz
    by_cases h0 : k = 0
    · simp [h0]
    by_cases hm : k ∈ T
    · simp [hm]
    exact False.elim (h ⟨k, h0, hm, hz⟩)
  have ham : a ∈ T := (List.mem_cons.mp (hk a hoa)).resolve_left ha
  have hbm : b ∈ T := (List.mem_cons.mp (hk b hob)).resolve_left hb
  have hcm : c ∈ T := by
    have hcn : c ≠ 0 := hc
    exact (List.mem_cons.mp (hk c hoc)).resolve_left hcn
  let U := T.erase c
  have hU : U.length ≤ 5 := by
    dsimp [U]
    rw [List.length_erase_of_mem hcm]
    omega
  have hau : a ∈ U := (List.mem_erase_of_ne hac).mpr ham
  have hbu : b ∈ U := (List.mem_erase_of_ne hbc).mpr hbm
  have hku : ∀ k : Label, orth U k → k ∈ (0 :: T) := by
    intro k hu
    apply hk
    intro t ht
    by_cases htc : t = c
    · rw [htc]
      change bil k (a ^^^ b) = false
      rw [bil_symm k, bil_xor, bil_symm a k, bil_symm b k, hu a hau, hu b hbu]
      rfl
    · exact hu t ((List.mem_erase_of_ne htc).mpr ht)
  have hh := coset_bound U (0 :: T) hku
  have hpU : 2^U.length ≤ 32 := Nat.pow_le_pow_right (by decide : 0 < 2) hU
  have hupper : 2^U.length * (T.length + 1) ≤ 32 * 7 :=
    Nat.mul_le_mul hpU (by omega)
  simp only [List.length_cons] at hh
  omega

def side (v : Vertex) : Bool := v.getLsbD 9
def layer (v : Vertex) : Bool := v.getLsbD 8
def label (v : Vertex) : Label := v.extractLsb' 0 8
def mk (a l : Bool) (x : Label) : Vertex := BitVec.ofBool a ++ (BitVec.ofBool l ++ x)

@[simp] theorem side_mk (a l : Bool) (x : Label) : side (mk a l x) = a := by
  unfold side mk
  rw [BitVec.getLsbD_append, ite_eq_right (by decide)]
  simp [BitVec.getLsbD_ofBool]

@[simp] theorem layer_mk (a l : Bool) (x : Label) : layer (mk a l x) = l := by
  unfold layer mk
  rw [BitVec.getLsbD_append, ite_eq_left (by decide), BitVec.getLsbD_append, ite_eq_right (by decide)]
  simp [BitVec.getLsbD_ofBool]

@[simp] theorem label_mk (a l : Bool) (x : Label) : label (mk a l x) = x := by
  apply BitVec.eq_of_getLsbD_eq_iff.mpr
  intro i hi
  unfold label mk
  rw [BitVec.getLsbD_extractLsb', BitVec.getLsbD_append, ite_eq_left (by omega), BitVec.getLsbD_append, ite_eq_left (by omega)]
  simp [hi]

@[simp] theorem mk_parts (v : Vertex) : mk (side v) (layer v) (label v) = v := by
  apply BitVec.eq_of_getLsbD_eq_iff.mpr
  intro i hi
  unfold mk
  rw [BitVec.getLsbD_append]
  by_cases h : i < 8
  · rw [ite_eq_left (by omega), BitVec.getLsbD_append, ite_eq_left h]
    simp [label, h]
  · have hh : i = 8 ∨ i = 9 := by omega
    rcases hh with rfl | rfl
    · rw [ite_eq_left (by decide), BitVec.getLsbD_append, ite_eq_right (by decide)]
      simp [BitVec.getLsbD_ofBool, layer]
    · rw [ite_eq_right (by decide)]
      simp [BitVec.getLsbD_ofBool, side]

theorem vertex_eq (u v : Vertex) : u = v ↔ side u = side v ∧ layer u = layer v ∧ label u = label v := by
  constructor
  · intro h; subst v; exact ⟨rfl,rfl,rfl⟩
  · rintro ⟨ha,hl,hx⟩
    rw [← mk_parts u, ← mk_parts v, ha, hl, hx]

def connector (v : Vertex) : Vertex := mk (side v) (layer v) 0

def adj (u v : Vertex) : Bool :=
  u != v &&
  (if side u == side v then
    if label u == label v then true
    else if label u == 0 || label v == 0 then layer u == layer v
    else bil (label u) (label v)
  else label u == 0 && label v == 0)

@[simp] theorem adj_self (v : Vertex) : adj v v = false := by simp [adj]

theorem adj_symm (u v : Vertex) : adj u v = adj v u := by
  unfold adj
  rw [@bne_comm Vertex _ _ v u, @BEq.comm Bool _ _ (side v) (side u), @BEq.comm Label _ _ (label v) (label u),
    Bool.or_comm (label v == 0) (label u == 0), @BEq.comm Bool _ _ (layer v) (layer u),
    bil_symm (label v) (label u), Bool.and_comm (label v == 0) (label u == 0)]

theorem cross_zero (u v : Vertex) (h : adj u v = true) (hs : side u ≠ side v) : label u = 0 := by
  simp [adj, hs] at h
  exact h.2.1

theorem connector_of_zero (v : Vertex) (h : label v = 0) : connector v = v := by
  simp [connector, ← h]

theorem core_adjacent (v : Vertex) (h : label v ≠ 0) : adj v (connector v) = true := by
  have hne : v ≠ mk (side v) (layer v) 0 := by
    intro he
    have he' := congrArg label he
    exact h (by simpa using he')
  have hne' : v ≠ mk (side v) (layer v) 0#8 := hne
  simp [adj, connector, h, hne']

theorem connector_adjacent (u v : Vertex) (hu : label u = 0) (hv : label v = 0)
    (hne : u ≠ v) : adj u v = true := by
  simp [adj, hu, hv, hne]

theorem core_neighbors (a l : Bool) (x : Label) (u : Vertex) (hx : x ≠ 0)
    (h : adj (mk a l x) u = true) :
    side u = a ∧ (label u = x ∨ u = mk a l 0 ∨ bil x (label u) = true) := by
  change x ≠ 0#8 at hx
  by_cases hs : side u = a
  · refine ⟨hs, ?_⟩
    by_cases he : label u = x
    · exact Or.inl he
    by_cases hz : label u = 0#8
    · have hh : mk a l x ≠ u ∧ l = layer u := by
        simpa [adj, hs, hx, hz, he, Ne.symm he, Ne.symm hx] using h
      exact Or.inr (Or.inl ((vertex_eq _ _).mpr (by simp [hs,hh.2.symm,hz])))
    · have hh : mk a l x ≠ u ∧ bil x (label u) = true := by
        simpa [adj, hs, hx, hz, he, Ne.symm he, Ne.symm hz] using h
      exact Or.inr (Or.inr hh.2)
  · have hc := cross_zero _ _ h (by simpa using Ne.symm hs)
    exact False.elim (hx (by simpa using hc))

inductive Reach (D : List Vertex) : Vertex → Vertex → Prop
  | refl {u} : u ∉ D → Reach D u u
  | step {u v w} : u ∉ D → adj u v = true → Reach D v w → Reach D u w

theorem reach_trans {D : List Vertex} {u v w : Vertex} (p : Reach D u v) (q : Reach D v w) : Reach D u w := by
  induction p with
  | refl => exact q
  | step h ha _ ih => exact Reach.step h ha (ih q)

def ConnectedOutside (D : List Vertex) : Prop := ∀ u v, u ∉ D → v ∉ D → Reach D u v

def Dominating (D : List Vertex) : Prop := ∀ v, v ∈ D ∨ ∃ u ∈ D, adj v u = true

def Outer (D : List Vertex) : Prop := Dominating D ∧ ConnectedOutside D

def TotalDom (D : List Vertex) : Prop := ∀ v, ∃ u ∈ D, adj v u = true

theorem empty_reach_edge (u v : Vertex) (ha : adj u v = true) : Reach [] u v :=
  Reach.step (by simp) ha (Reach.refl (by simp))

theorem reach_to_connector (v : Vertex) : Reach [] v (connector v) := by
  by_cases h : label v = 0
  · rw [connector_of_zero v h]
    exact Reach.refl (by simp)
  exact empty_reach_edge _ _ (core_adjacent v h)

theorem reach_from_connector (v : Vertex) : Reach [] (connector v) v := by
  by_cases h : label v = 0
  · rw [connector_of_zero v h]
    exact Reach.refl (by simp)
  apply empty_reach_edge
  rw [adj_symm]
  exact core_adjacent v h

theorem graph_connected : ConnectedOutside [] := by
  intro u v _ _
  apply reach_trans (reach_to_connector u)
  apply reach_trans _ (reach_from_connector v)
  by_cases h : connector u = connector v
  · rw [h]; exact Reach.refl (by simp)
  apply empty_reach_edge
  exact connector_adjacent _ _ (by simp [connector]) (by simp [connector]) h

def connectors : List Vertex := [mk false false 0, mk false true 0, mk true false 0, mk true true 0]

@[simp] theorem connectors_mem (a l : Bool) : mk a l 0 ∈ connectors := by
  cases a <;> cases l <;> decide

theorem total_witness : TotalDom connectors := by
  intro v
  by_cases h : label v = 0
  · refine ⟨mk (side v) (!layer v) 0, connectors_mem _ _, ?_⟩
    apply connector_adjacent _ _ h (by simp)
    intro he
    have hl := congrArg layer he
    simp at hl
  · exact ⟨connector v, connectors_mem _ _, core_adjacent v h⟩

def DRDom (f : Vertex → Nat) : Prop :=
  ∀ v, f v ≤ 3 ∧
    (f v = 0 → (∃ u, adj v u = true ∧ f u = 3) ∨
      (∃ u w, u ≠ w ∧ adj v u = true ∧ adj v w = true ∧ f u = 2 ∧ f w = 2)) ∧
    (f v = 1 → ∃ u, adj v u = true ∧ 2 ≤ f u)

def weight (f : Vertex → Nat) : Nat := ((bits 10).map f).sum

def drWitness (v : Vertex) : Nat := if label v = 0 then 3 else 0

theorem dr_valid : DRDom drWitness := by
  intro v
  by_cases h : label v = 0
  · simp [drWitness, h]
  · simp only [drWitness, h, ↓reduceIte]
    refine ⟨by decide, fun _ => Or.inl ⟨connector v, core_adjacent v h, ?_⟩, by intro he; contradiction⟩
    simp [connector]

theorem dr_weight : weight drWitness = 12 := by decide

theorem reach_stays {D : List Vertex} {u v : Vertex} (p : Reach D u v) (a : Bool)
    (ha : ∀ l, mk a l 0 ∈ D) (hs : side u = a) : side v = a := by
  induction p with
  | refl _ => exact hs
  | @step u v w hu e p ih =>
    apply ih
    by_cases h : side v = a
    · exact h
    have hz := cross_zero u v e (by intro eq; exact h (eq.symm.trans hs))
    have heq : mk a (layer u) 0 = u := by rw [← hs, ← hz, mk_parts]
    exact False.elim (hu (heq ▸ ha (layer u)))

def smallSide (a : Bool) : List Vertex :=
  [mk a false 1, mk a false 2, mk a false 3, mk a false 4, mk a false 5,
   mk a false 6, mk a false 7, mk a false 8, mk a false 9, mk a false 10, mk a false 11, mk a false 12, mk a false 13, mk a false 14]

theorem smallSide_nodup (a : Bool) : (smallSide a).Nodup := by cases a <;> decide

theorem smallSide_side (a : Bool) (v : Vertex) (h : v ∈ smallSide a) : side v = a := by
  simp [smallSide] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp

theorem survivor (D : List Vertex) (hD : D.length ≤ 13) (a : Bool) : ∃ v, side v = a ∧ v ∉ D := by
  classical
  apply Classical.byContradiction
  intro h
  have sub : smallSide a ⊆ D := by
    intro v hv
    by_cases hm : v ∈ D
    · exact hm
    exact False.elim (h ⟨v, smallSide_side a v hv, hm⟩)
  have hh := (smallSide_nodup a).length_le_of_subset sub
  have hn : (smallSide a).length = 14 := rfl
  omega

theorem retained_connector (D : List Vertex) (hD : D.length ≤ 13)
    (hC : ConnectedOutside D) (a : Bool) : ∃ l, mk a l 0 ∉ D := by
  classical
  apply Classical.byContradiction
  intro h
  have hall : ∀ l, mk a l 0 ∈ D := by
    intro l
    by_cases hm : mk a l 0 ∈ D
    · exact hm
    exact False.elim (h ⟨l, hm⟩)
  obtain ⟨u, hu, hdu⟩ := survivor D hD a
  obtain ⟨v, hv, hdv⟩ := survivor D hD (!a)
  have hh := reach_stays (hC u v hdu hdv) a hall hu
  cases a <;> simp_all

def onSide (D : List Vertex) (a : Bool) : List Vertex := D.filter (fun v => side v == a)

theorem side_sum (D : List Vertex) : (onSide D false).length + (onSide D true).length = D.length := by
  induction D with
  | nil => rfl
  | cons v D ih =>
    cases h : side v <;> simp [onSide, h] at * <;> omega

theorem side_mem {D : List Vertex} {a : Bool} {v : Vertex} (hv : v ∈ D) (ha : side v = a) :
    v ∈ onSide D a := by simp [onSide, hv, ha]

theorem small_side_not_dominating (D : List Vertex) (a l : Bool)
    (hl : mk a l 0 ∉ D) (hn : (onSide D a).length ≤ 6) : ¬ Dominating D := by
  intro hdom
  let T := (onSide D a).map label
  have hT : T.length ≤ 6 := by simpa [T] using hn
  obtain ⟨x, hx, hxm, horth⟩ := six_labels_escape T hT
  let v := mk a l x
  have hv : v ∉ D := by
    intro hm
    have hxmem : label v ∈ T := List.mem_map.mpr ⟨v, side_mem hm (by simp [v]), rfl⟩
    exact hxm (by simpa [v] using hxmem)
  rcases hdom v with hm | ⟨u, hu, he⟩
  · exact hv hm
  have ⟨hs, hc⟩ := core_neighbors a l x u hx he
  have hmem : label u ∈ T := List.mem_map.mpr ⟨u, side_mem hu hs, rfl⟩
  rcases hc with h | h | h
  · exact hxm (h ▸ hmem)
  · exact hl (h ▸ hu)
  · rw [horth _ hmem] at h
    contradiction

theorem outer_lower (D : List Vertex) (h : Outer D) : 14 ≤ D.length := by
  by_cases hD : D.length ≤ 13
  · have hs := side_sum D
    have hside : ∃ a : Bool, (onSide D a).length ≤ 6 := by
      by_cases h0 : (onSide D false).length ≤ 6
      · exact ⟨false, h0⟩
      exact ⟨true, by omega⟩
    obtain ⟨a, ha⟩ := hside
    obtain ⟨l, hl⟩ := retained_connector D hD h.2 a
    exact False.elim (small_side_not_dominating D a l hl ha h.1)
  omega



def pivot (x : Label) : Label :=
  if x.getLsbD 0 then 2 else if x.getLsbD 1 then 1 else
  if x.getLsbD 2 then 8 else if x.getLsbD 3 then 4 else
  if x.getLsbD 4 then 32 else if x.getLsbD 5 then 16 else
  if x.getLsbD 6 then 128 else 64

theorem pivot_works (x : Label) (hx : x ≠ 0) : bil x (pivot x) = true := by
  unfold pivot
  split <;> rename_i h0
  · simpa [bil, BitVec.getLsbD_ofNat] using h0
  split <;> rename_i h1
  · simpa [bil, BitVec.getLsbD_ofNat] using h1
  split <;> rename_i h2
  · simpa [bil, BitVec.getLsbD_ofNat] using h2
  split <;> rename_i h3
  · simpa [bil, BitVec.getLsbD_ofNat] using h3
  split <;> rename_i h4
  · simpa [bil, BitVec.getLsbD_ofNat] using h4
  split <;> rename_i h5
  · simpa [bil, BitVec.getLsbD_ofNat] using h5
  split <;> rename_i h6
  · simpa [bil, BitVec.getLsbD_ofNat] using h6
  have h7 : x.getLsbD 7 = true := by
    apply Classical.byContradiction
    intro hn
    apply hx
    apply BitVec.eq_of_getLsbD_eq_iff.mpr
    intro i hi
    have hh : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 := by omega
    rcases hh with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp_all
  simpa [bil, BitVec.getLsbD_ofNat] using h7

theorem bil_xor_right (x y z : Label) : bil x (y ^^^ z) = (bil x y ^^ bil x z) := by
  rw [bil_symm x, bil_xor, bil_symm y x, bil_symm z x]

theorem xor_right_cancel (x y : Label) : (x ^^^ y) ^^^ y = x := by
  rw [BitVec.xor_assoc]; simp

theorem translate_perm (z : Label) : ((bits 8).map (fun y => y ^^^ z)).Perm (bits 8) := by
  apply (List.perm_ext_iff_of_nodup (nodup_map_inj _ _ (bits_nodup 8) ?_) (bits_nodup 8)).2
  · intro y
    constructor
    · intro _; exact bits_mem y
    · intro _; exact List.mem_map.mpr ⟨y ^^^ z, bits_mem _, xor_right_cancel y z⟩
  · intro x y he
    have h := congrArg (fun t => t ^^^ z) he
    simpa only [xor_right_cancel] using h

theorem bil_count (x : Label) (hx : x ≠ 0) : (bits 8).countP (bil x) = 128 := by
  let z := pivot x
  have p := translate_perm z
  have h := p.countP_eq (bil x)
  rw [List.countP_map] at h
  have hfun : (bil x ∘ fun y => y ^^^ z) = fun y => !(bil x y) := by
    funext y
    simp only [Function.comp_apply, bil_xor_right, z, pivot_works x hx]
    cases bil x y <;> rfl
  rw [hfun] at h
  have hs := List.length_eq_countP_add_countP (bil x) (l := bits 8)
  rw [bits_len] at hs
  have hnot : (fun a : Label => decide (¬ bil x a = true)) = (fun a => !(bil x a)) := by
    funext a; cases bil x a <;> decide
  rw [hnot] at hs
  omega

def fullLayer (a l : Bool) : List Vertex := (bits 8).map (mk a l)

theorem fullLayer_nodup (a l : Bool) : (fullLayer a l).Nodup := by
  apply nodup_map_inj _ _ (bits_nodup 8)
  intro x y h
  simpa only [label_mk] using congrArg label h

theorem fullLayer_mem (a l : Bool) (v : Vertex) : v ∈ fullLayer a l ↔ side v = a ∧ layer v = l := by
  constructor
  · intro h
    obtain ⟨x, _, rfl⟩ := List.mem_map.mp h
    simp
  · rintro ⟨ha, hl⟩
    apply List.mem_map.mpr
    exact ⟨label v, bits_mem _, by rw [← ha, ← hl, mk_parts]⟩

def layers : List Vertex := fullLayer false false ++ fullLayer false true ++ fullLayer true false ++ fullLayer true true

theorem layers_nodup : layers.Nodup := by
  simp only [layers, List.nodup_append, fullLayer_nodup, true_and, List.mem_append, fullLayer_mem]
  constructor
  · constructor
    · intro a ha b hb heq
      subst b
      simp_all
    · intro a ha b hb heq
      subst b
      simp_all
  · intro a ha b hb heq
    subst b
    simp_all

theorem layers_mem (v : Vertex) : v ∈ layers := by
  simp only [layers, List.mem_append, fullLayer_mem]
  cases hs : side v <;> cases hl : layer v <;> simp

theorem layers_perm : layers.Perm (bits 10) := by
  apply (List.perm_ext_iff_of_nodup layers_nodup (bits_nodup 10)).2
  intro v
  exact ⟨fun _ => bits_mem v, fun _ => layers_mem v⟩

theorem count_eq_label (z : Label) : (bits 8).countP (fun x => x == z) = 1 := by
  exact (bits_nodup 8).count_of_mem (bits_mem z)

theorem count_neq_label (z : Label) : (bits 8).countP (fun x => x != z) = 255 := by
  have h := List.length_eq_countP_add_countP (fun (x : Label) => x == z) (l := bits 8)
  rw [bits_len, count_eq_label] at h
  have hnot : (fun x : Label => decide (¬ (x == z) = true)) = (fun x => x != z) := by
    funext x; by_cases he : x = z <;> simp [he]
  rw [hnot] at h
  omega

theorem count_disjoint_or {α : Type} (L : List α) (p q : α → Bool)
    (h : ∀ x, p x = true → q x = false) :
    L.countP (fun x => p x || q x) = L.countP p + L.countP q := by
  induction L with
  | nil => rfl
  | cons a L ih =>
    rw [List.countP_cons, List.countP_cons, List.countP_cons, ih]
    cases hp : p a <;> cases hq : q a <;> simp_all <;> omega

theorem count_bil_or (x z : Label) (hx : x ≠ 0) (hz : bil x z = false) :
    (bits 8).countP (fun y => (y == z) || bil x y) = 129 := by
  rw [count_disjoint_or _ _ _ (fun y h => by simpa [beq_iff_eq.mp h] using hz)]
  rw [count_eq_label, bil_count x hx]

theorem adj_layer_formula (v : Vertex) (a l : Bool) (x : Label) :
    adj v (mk a l x) =
      if label v == 0 then
        if side v == a && layer v == l then x != 0 else x == 0
      else
        if side v != a then false else
        if layer v == l then (x == 0) || bil (label v) x
        else (x == label v) || bil (label v) x := by
  have he : v = mk a l x ↔ side v = a ∧ layer v = l ∧ label v = x := by simp [vertex_eq]
  simp only [adj, side_mk, layer_mk, label_mk, bne_eq, Bool.beq_eq_decide_eq, he]
  by_cases hz : label v = 0#8 <;> by_cases hs : side v = a <;> by_cases hl : layer v = l <;>
    by_cases hx : x = 0#8 <;> by_cases heq : label v = x <;>
    simp_all [bil_diag, bil_zero]
  · exact ⟨Ne.symm hz, bil_zero _⟩
  · exact Ne.symm heq

def degree (v : Vertex) : Nat := (bits 10).countP (adj v)

theorem layer_degree_zero (v : Vertex) (a l : Bool) (h : label v = 0) :
    (fullLayer a l).countP (adj v) = if side v == a && layer v == l then 255 else 1 := by
  rw [fullLayer, List.countP_map]
  have he : (adj v ∘ mk a l) = fun x => if side v == a && layer v == l then x != 0 else x == 0 := by
    funext x
    simp [Function.comp_apply, adj_layer_formula, h]
  rw [he]
  by_cases hh : (side v == a && layer v == l) = true
  · simp [hh, count_neq_label]
  · simp [hh, count_eq_label]

theorem layer_degree_nonzero (v : Vertex) (a l : Bool) (h : label v ≠ 0) :
    (fullLayer a l).countP (adj v) = if side v == a then 129 else 0 := by
  rw [fullLayer, List.countP_map]
  have he : (adj v ∘ mk a l) = fun x => if side v != a then false else
      if layer v == l then (x == 0) || bil (label v) x else (x == label v) || bil (label v) x := by
    funext x
    rw [Function.comp_apply, adj_layer_formula]
    have hb : (label v == 0) = false := by simpa only [beq_eq_false_iff_ne] using h
    simp only [hb, Bool.false_eq_true, ite_false]
  rw [he]
  by_cases ha : side v = a
  · by_cases hl : layer v = l
    · simp [ha, hl]
      exact count_bil_or (label v) 0 h (bil_zero (label v))
    · simp [ha, hl]
      exact count_bil_or (label v) (label v) h (bil_diag (label v))
  · simp [ha]

theorem graph_regular (v : Vertex) : degree v = 258 := by
  unfold degree
  rw [← layers_perm.countP_eq (adj v)]
  simp only [layers, List.countP_append]
  by_cases h : label v = 0
  · rw [layer_degree_zero _ _ _ h, layer_degree_zero _ _ _ h,
      layer_degree_zero _ _ _ h, layer_degree_zero _ _ _ h]
    cases ha : side v <;> cases hl : layer v <;> decide
  · rw [layer_degree_nonzero _ _ _ h, layer_degree_nonzero _ _ _ h,
      layer_degree_nonzero _ _ _ h, layer_degree_nonzero _ _ _ h]
    cases ha : side v <;> decide


def selectedSide (a : Bool) : List Vertex :=
  [mk a false 1, mk a true 4, mk a true 8, mk a true 16,
   mk a true 32, mk a true 64, mk a true 128]

def outerWitness : List Vertex := selectedSide false ++ selectedSide true

theorem outer_witness_nodup : outerWitness.Nodup := by decide

theorem outer_witness_length : outerWitness.length = 14 := rfl

theorem outerDomCheck (v : Vertex) : outerWitness.any (fun u => (v == u) || adj v u) = true := by
  have hc : (bits 10).all (fun w => outerWitness.any (fun u => (w == u) || adj w u)) = true := by decide
  exact List.all_eq_true.mp hc v (bits_mem v)

theorem outer_witness_dom : Dominating outerWitness := by
  intro v
  obtain ⟨u, hu, he⟩ := List.any_eq_true.mp (outerDomCheck v)
  rcases Bool.or_eq_true_iff.mp he with h | h
  · exact Or.inl (beq_iff_eq.mp h ▸ hu)
  · exact Or.inr ⟨u, hu, h⟩

theorem keep_connector (a l : Bool) : mk a l 0 ∉ outerWitness := by cases a <;> cases l <;> decide

theorem kept_reach_to_connector (D : List Vertex) (v : Vertex) (hv : v ∉ D)
    (hc : ∀ a l, mk a l 0 ∉ D) : Reach D v (connector v) := by
  by_cases h : label v = 0
  · rw [connector_of_zero v h]
    exact Reach.refl hv
  exact Reach.step hv (core_adjacent v h) (Reach.refl (hc _ _))

theorem kept_reach_from_connector (D : List Vertex) (v : Vertex) (hv : v ∉ D)
    (hc : ∀ a l, mk a l 0 ∉ D) : Reach D (connector v) v := by
  by_cases h : label v = 0
  · rw [connector_of_zero v h]
    exact Reach.refl hv
  apply Reach.step (hc _ _) _ (Reach.refl hv)
  rw [adj_symm]
  exact core_adjacent v h

theorem kept_connected (D : List Vertex) (hc : ∀ a l, mk a l 0 ∉ D) : ConnectedOutside D := by
  intro u v hu hv
  apply reach_trans (kept_reach_to_connector D u hu hc)
  apply reach_trans _ (kept_reach_from_connector D v hv hc)
  by_cases h : connector u = connector v
  · rw [h]; exact Reach.refl (hc _ _)
  exact Reach.step (hc _ _) (connector_adjacent _ _ (by simp [connector]) (by simp [connector]) h)
    (Reach.refl (hc _ _))

theorem outer_witness : Outer outerWitness := ⟨outer_witness_dom, kept_connected _ keep_connector⟩

def neighbors (v : Vertex) : List Vertex := (bits 10).filter (adj v)

theorem neighbors_len (v : Vertex) : (neighbors v).length = 258 := by
  rw [neighbors, ← List.countP_eq_length_filter]
  exact graph_regular v

theorem total_lower (D : List Vertex) (h : TotalDom D) : 4 ≤ D.length := by
  have sub : bits 10 ⊆ D.flatMap neighbors := by
    intro v _
    obtain ⟨u, hu, he⟩ := h v
    apply List.mem_flatMap.mpr
    refine ⟨u, hu, List.mem_filter.mpr ⟨bits_mem v, ?_⟩⟩
    rw [adj_symm]
    exact he
  have hh := (bits_nodup 10).length_le_of_subset sub
  rw [bits_len, flatMap_constant_length _ _ 258 neighbors_len] at hh
  omega

def MinTotal (n : Nat) : Prop :=
  (∃ D : List Vertex, D.Nodup ∧ D.length = n ∧ TotalDom D) ∧
  ∀ D : List Vertex, D.Nodup → TotalDom D → n ≤ D.length

def MinOuter (n : Nat) : Prop :=
  (∃ D : List Vertex, D.Nodup ∧ D.length = n ∧ Outer D ∧ (∃ v, v ∉ D)) ∧
  ∀ D : List Vertex, D.Nodup → Outer D → n ≤ D.length

theorem exact_total : MinTotal 4 := by
  exact ⟨⟨connectors, by decide, rfl, total_witness⟩, fun D _ h => total_lower D h⟩

theorem exact_outer : MinOuter 14 := by
  exact ⟨⟨outerWitness, outer_witness_nodup, outer_witness_length, outer_witness,
    ⟨mk false false 0, keep_connector _ _⟩⟩, fun D _ h => outer_lower D h⟩


def sumOver {α : Type} (L : List α) (f : α → Nat) : Nat := (L.map f).sum

theorem sumOver_mono {α : Type} (L : List α) (f g : α → Nat)
    (h : ∀ x ∈ L, f x ≤ g x) : sumOver L f ≤ sumOver L g := by
  induction L with
  | nil => exact Nat.le_refl _
  | cons a L ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp [sumOver] at *
    omega

theorem sumOver_add {α : Type} (L : List α) (f g : α → Nat) :
    sumOver L (fun x => f x + g x) = sumOver L f + sumOver L g := by
  induction L with
  | nil => rfl
  | cons a L ih => simp [sumOver] at *; omega

theorem sumOver_const {α : Type} (L : List α) (k : Nat) :
    sumOver L (fun _ => k) = k * L.length := by
  induction L with
  | nil => simp [sumOver]
  | cons a L ih => simp [sumOver] at *; rw [Nat.mul_succ]; omega

theorem sumOver_mul {α : Type} (L : List α) (f : α → Nat) (k : Nat) :
    sumOver L (fun x => k * f x) = k * sumOver L f := by
  induction L with
  | nil => simp [sumOver]
  | cons a L ih => simp [sumOver, Nat.mul_add] at *; omega

theorem sumOver_count {α : Type} (L : List α) (p : α → Bool) (k : Nat) :
    sumOver L (fun x => if p x then k else 0) = k * L.countP p := by
  induction L with
  | nil => simp [sumOver]
  | cons a L ih =>
    rw [List.countP_cons]
    cases h : p a <;> simp [sumOver, h, Nat.mul_add] at * <;> omega

theorem sumOver_swap {α β : Type} (A : List α) (B : List β) (f : α → β → Nat) :
    sumOver A (fun x => sumOver B (f x)) = sumOver B (fun y => sumOver A (fun x => f x y)) := by
  induction A with
  | nil =>
    change 0 = sumOver B (fun _ => 0)
    rw [sumOver_const]; simp
  | cons a A ih =>
    change sumOver B (f a) + sumOver A (fun x => sumOver B (f x)) =
      sumOver B (fun y => f a y + sumOver A (fun x => f x y))
    rw [sumOver_add, ih]

theorem sumOver_one {α : Type} (L : List α) (f : α → Nat) (u : α) (hu : u ∈ L) :
    f u ≤ sumOver L f := by
  induction L with
  | nil => simp at hu
  | cons a L ih =>
    rcases List.mem_cons.mp hu with rfl | hu
    · simp [sumOver]
    · have h := ih hu
      simp [sumOver] at *; omega

theorem sumOver_two {α : Type} (L : List α) (f : α → Nat) (u w : α)
    (hu : u ∈ L) (hw : w ∈ L) (hne : u ≠ w) : f u + f w ≤ sumOver L f := by
  induction L with
  | nil => simp at hu
  | cons a L ih =>
    rcases List.mem_cons.mp hu with he | hu <;> rcases List.mem_cons.mp hw with he' | hw
    · exact False.elim (hne (he.trans he'.symm))
    · subst u
      have hh := sumOver_one L f w hw
      simp [sumOver] at *; omega
    · subst w
      have hh := sumOver_one L f u hu
      simp [sumOver] at *; omega
    · have hh := ih hu hw
      simp [sumOver] at *; omega

-- A six-unit certificate of domination at each vertex; each donor of
-- weight 0,1,2,3 can spend at most 518 times its weight in the regular graph.
def mass (f : Vertex → Nat) (u v : Vertex) : Nat :=
  (if v == u then (if f u = 0 then 0 else 6) else 0) +
  (if adj u v then (if f u = 3 then 6 else if f u = 2 then 3 else 0) else 0)

theorem mass_column (f : Vertex → Nat) (hf : DRDom f) (v : Vertex) :
    6 ≤ sumOver (bits 10) (fun u => mass f u v) := by
  by_cases hv : f v = 0
  · rcases (hf v).2.1 hv with ⟨u, hu, h3⟩ | ⟨u,w,hne,hu,hw,h2u,h2w⟩
    · have hb := sumOver_one (bits 10) (fun u => mass f u v) u (bits_mem u)
      have ha : adj u v = true := (adj_symm u v).trans hu
      have hm : 6 ≤ mass f u v := by simp [mass, ha, h3]
      omega
    · have hb := sumOver_two (bits 10) (fun u => mass f u v) u w (bits_mem u) (bits_mem w) hne
      have hau : adj u v = true := (adj_symm u v).trans hu
      have haw : adj w v = true := (adj_symm w v).trans hw
      have hmu : 3 ≤ mass f u v := by simp [mass, hau, h2u]
      have hmw : 3 ≤ mass f w v := by simp [mass, haw, h2w]
      omega
  · have hb := sumOver_one (bits 10) (fun u => mass f u v) v (bits_mem v)
    have hm : mass f v v = 6 := by simp [mass, hv]
    omega

theorem mass_row (f : Vertex → Nat) (hf : DRDom f) (u : Vertex) :
    sumOver (bits 10) (mass f u) ≤ 518 * f u := by
  unfold mass
  rw [sumOver_add, sumOver_count, sumOver_count]
  have he : (bits 10).countP (fun v => v == u) = 1 :=
    (bits_nodup 10).count_of_mem (bits_mem u)
  have hd : (bits 10).countP (adj u) = 258 := graph_regular u
  rw [he, hd]
  have hu := (hf u).1
  have hh : f u = 0 ∨ f u = 1 ∨ f u = 2 ∨ f u = 3 := by omega
  rcases hh with h | h | h | h <;> simp [h]

theorem dr_lower (f : Vertex → Nat) (hf : DRDom f) : 12 ≤ weight f := by
  have h1 := sumOver_mono (bits 10) (fun _ => 6)
    (fun v => sumOver (bits 10) (fun u => mass f u v)) (fun v _ => mass_column f hf v)
  rw [sumOver_const, bits_len, sumOver_swap] at h1
  have h2 := sumOver_mono (bits 10) (fun u => sumOver (bits 10) (mass f u))
    (fun u => 518 * f u) (fun u _ => mass_row f hf u)
  rw [sumOver_mul] at h2
  have h3 : sumOver (bits 10) f = weight f := rfl
  rw [h3] at h2
  change 6144 ≤ sumOver (bits 10) (fun u => sumOver (bits 10) (mass f u)) at h1
  omega

def MinDR (n : Nat) : Prop :=
  (∃ f : Vertex → Nat, DRDom f ∧ weight f = n) ∧
  ∀ f : Vertex → Nat, DRDom f → n ≤ weight f

theorem exact_dr : MinDR 12 := ⟨⟨drWitness, dr_valid, dr_weight⟩, dr_lower⟩

/-- The actual graph counterexample: all vertices are enumerated once;
    degree counts use the symmetric irreflexive adjacency; connectivity uses
    walks in the induced complement; all three numbers are attained minima. -/
theorem original_counterexample :
    (bits 10).Nodup ∧ (∀ v : Vertex, v ∈ bits 10) ∧ (bits 10).length = 1024 ∧
    (∀ v, adj v v = false) ∧ (∀ u v, adj u v = adj v u) ∧
    ConnectedOutside [] ∧ (∀ v, degree v = 258) ∧
    MinTotal 4 ∧ MinOuter 14 ∧ MinDR 12 ∧ 14 > 2 * 4 - 2 ∧ 14 > 12 - 2 := by
  exact ⟨bits_nodup 10, bits_mem, bits_len 10, adj_self, adj_symm, graph_connected,
    graph_regular, exact_total, exact_outer, exact_dr, by decide, by decide⟩

#print axioms six_labels_escape
#print axioms graph_regular
#print axioms outer_lower
#print axioms exact_total
#print axioms exact_outer
#print axioms exact_dr
#print axioms original_counterexample
end Outer42
