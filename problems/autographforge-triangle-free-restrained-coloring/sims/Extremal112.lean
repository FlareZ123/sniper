import Lean

namespace Extremal112

abbrev Adj (V : Type) := V → V → Prop
def Colorable {V : Type} (adj : Adj V) (k : Nat) : Prop :=
  ∃ f : V → Fin k, ∀ u v, adj u v → f u ≠ f v
def Symm {V : Type} (adj : Adj V) := ∀ u v, adj u v → adj v u
def Irrefl {V : Type} (adj : Adj V) := ∀ v, ¬ adj v v
def TriangleFree {V : Type} (adj : Adj V) :=
  ∀ u v w, adj u v → adj u w → adj v w → False
def Outside {V : Type} (d : Fin 4 → V) (v : V) := ∀ i, d i ≠ v
def Dom {V : Type} (adj : Adj V) (d : Fin 4 → V) :=
  ∀ v, Outside d v → ∃ i, adj v (d i)
def Indep {V : Type} (adj : Adj V) (d : Fin 4 → V) := ∀ i j, ¬ adj (d i) (d j)

def bit (m : Fin 16) (i : Fin 4) : Bool := m.val.testBit i.val
def mkMask (a b c d : Bool) : Fin 16 :=
  ⟨a.toNat + 2*b.toNat + 4*c.toNat + 8*d.toNat, by cases a <;> cases b <;> cases c <;> cases d <;> decide⟩

theorem fin4_cases : ∀ i : Fin 4, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by decide

theorem mkMask_spec : ∀ a b c d : Bool, ∀ i : Fin 4,
    bit (mkMask a b c d) i = (if i=0 then a else if i=1 then b else if i=2 then c else d) := by decide

theorem bit_ext : ∀ a b : Fin 16, (∀ i, bit a i = bit b i) → a = b := by decide

theorem bit_zero : ∀ i : Fin 4, bit 0 i = false := by decide

theorem bit_full : ∀ i : Fin 4, bit 15 i = true := by decide

def single (i : Fin 4) : Fin 16 := ⟨2^i.val, by have h := i.isLt; rcases fin4_cases i with h|h|h|h <;> rw [h] <;> decide⟩

-- Keep finite bit identities explicit; their proofs are kernel decisions.
theorem bit_single : ∀ i j : Fin 4, bit (single i) j = decide (i = j) := by decide

noncomputable def pat {V : Type} (adj : Adj V) (d : Fin 4 → V) (v : V) : Fin 16 := by
  classical
  exact mkMask (decide (adj v (d 0))) (decide (adj v (d 1)))
    (decide (adj v (d 2))) (decide (adj v (d 3)))

theorem pat_bit {V : Type} (adj : Adj V) (d : Fin 4 → V) (v : V) (i : Fin 4) :
    bit (pat adj d v) i = true ↔ adj v (d i) := by
  classical
  unfold pat
  rw [mkMask_spec]
  rcases fin4_cases i with h|h|h|h <;> subst i <;> simp

theorem pat_ne_zero {V : Type} {adj : Adj V} {d : Fin 4 → V} (hd : Dom adj d) {v : V}
    (hv : Outside d v) : pat adj d v ≠ 0 := by
  intro h
  obtain ⟨i,hi⟩ := hd v hv
  have hbit := (pat_bit adj d v i).2 hi
  rw [h,bit_zero] at hbit
  contradiction

def cyc (i : Fin 4) : Fin 4 := i + 1

theorem cyc_inj : ∀ i j : Fin 4, cyc i = cyc j → i=j := by decide

theorem cyclic_escape : ∀ a : Fin 16, a ≠ 0 → a ≠ 15 →
    ∃ i : Fin 4, bit a i = true ∧ bit a (cyc i) = false := by decide

/-- A missing full anchor pattern gives a 4-coloring, including when
    the anchors are not independent. -/
theorem full_missing_color {V : Type} {adj : Adj V} {d : Fin 4 → V}
    (hs : Symm adj) (hi : Irrefl adj) (ht : TriangleFree adj) (hd : Dom adj d)
    (hmiss : ∀ v, Outside d v → pat adj d v ≠ 15) : Colorable adj 4 := by
  classical
  let valid (v : V) (i : Fin 4) := d i = v ∨
    ∃ j, adj v (d j) ∧ ¬ adj v (d i) ∧ i = cyc j
  have hv : ∀ v, ∃ i, valid v i := by
    intro v
    by_cases h : ∃ i, d i = v
    · obtain ⟨i,h⟩ := h; exact ⟨i,Or.inl h⟩
    · have ho : Outside d v := fun i he => h ⟨i,he⟩
      obtain ⟨j,hj,hc⟩ := cyclic_escape (pat adj d v) (pat_ne_zero hd ho) (hmiss v ho)
      refine ⟨cyc j,Or.inr ⟨j,(pat_bit adj d v j).1 hj,?_,rfl⟩⟩
      intro hn; have := (pat_bit adj d v (cyc j)).2 hn; rw [hc] at this; contradiction
  let f (v : V) := Classical.choose (hv v)
  have hf v := Classical.choose_spec (hv v)
  refine ⟨f,?_⟩
  intro u v huv he
  have hu : valid u (f u) := hf u
  have hv' : valid v (f u) := he.symm ▸ hf v
  rcases hu with hu|⟨j,hj,hnj,hcj⟩ <;> rcases hv' with hv'|⟨l,hl,hnl,hcl⟩
  · exact hi (d (f u)) (by rw [← hu,← hv'] at huv; exact huv)
  · exact hnl (by rw [hu]; exact hs u v huv)
  · exact hnj (by rw [hv']; exact huv)
  · have hjl := cyc_inj j l (hcj.symm.trans hcl)
    exact ht u v (d j) huv hj (hjl ▸ hl)

theorem anchors_independent {V : Type} {adj : Adj V} {d : Fin 4 → V}
    (hs : Symm adj) (hi : Irrefl adj) (ht : TriangleFree adj) (hd : Dom adj d)
    (hnc : ¬ Colorable adj 4) : Indep adj d := by
  intro i j hij
  apply hnc (full_missing_color hs hi ht hd ?_)
  intro v hv hfull
  have h1 := (pat_bit adj d v i).1 (by rw [hfull,bit_full])
  have h2 := (pat_bit adj d v j).1 (by rw [hfull,bit_full])
  exact ht (d i) (d j) v hij (hs v _ h1) (hs v _ h2)

/-- Cycle on the nonempty bitmask `m`; all other indices go to its first element. -/
def phi (m : Fin 16) (i : Fin 4) : Fin 4 :=
  let is := (List.finRange 4).filter (bit m)
  let larger := is.filter (fun j => decide (i < j))
  if bit m i then larger.headD (is.headD 0) else is.headD 0

theorem pattern_escape : ∀ m a : Fin 16, m ≠ 0 → a ≠ 0 → a ≠ m →
    ∃ j : Fin 4, bit a j = true ∧ ∀ i : Fin 4, bit a i = true → phi m i ≠ j := by decide

theorem all_patterns {V : Type} {adj : Adj V} {d : Fin 4 → V}
    (hs : Symm adj) (hi : Irrefl adj) (ht : TriangleFree adj) (hd : Dom adj d)
    (hind : Indep adj d) (hnc : ¬ Colorable adj 4) (m : Fin 16) (hm : m ≠ 0) :
    ∃ v, Outside d v ∧ pat adj d v = m := by
  classical
  apply Classical.byContradiction
  intro hmiss
  apply hnc
  let valid (v : V) (j : Fin 4) :=
    (∃ i, d i=v ∧ phi m i=j) ∨ (adj v (d j) ∧ ∀ i, adj v (d i) → phi m i ≠ j)
  have hv : ∀ v, ∃ j, valid v j := by
    intro v
    by_cases h : ∃ i,d i=v
    · obtain ⟨i,h⟩ := h; exact ⟨phi m i,Or.inl ⟨i,h,rfl⟩⟩
    · have ho : Outside d v := fun i he => h ⟨i,he⟩
      obtain ⟨j,hj,he⟩ := pattern_escape m (pat adj d v) hm (pat_ne_zero hd ho)
        (fun h => hmiss ⟨v,ho,h⟩)
      exact ⟨j,Or.inr ⟨(pat_bit adj d v j).1 hj, fun i hn => he i ((pat_bit adj d v i).2 hn)⟩⟩
  let f v := Classical.choose (hv v)
  have hf v := Classical.choose_spec (hv v)
  refine ⟨f,?_⟩
  intro u v huv he
  have hu : valid u (f u) := hf u
  have hv' : valid v (f u) := he.symm ▸ hf v
  rcases hu with ⟨i,hi',he'⟩|⟨hj,hn⟩ <;> rcases hv' with ⟨l,hl,he''⟩|⟨hk,hn'⟩
  · exact hind i l (by rw [hi',hl]; exact huv)
  · exact hn' i (by rw [hi']; exact hs u v huv) he'
  · exact hn l (by rw [hl]; exact huv) he''
  · exact ht u v (d (f u)) huv hj hk


def Class {V : Type} (adj : Adj V) (d : Fin 4 → V) (m : Fin 16) (v : V) :=
  Outside d v ∧ pat adj d v = m

def Supported {V : Type} (adj : Adj V) (d : Fin 4 → V) (b : Fin 16) (v : V) :=
  (∃ i : Fin 4, bit b i = true ∧ d i = v) ∨
    (Outside d v ∧ ∀ i : Fin 4, adj v (d i) → bit b i = true)

theorem supported_extension {V : Type} {adj : Adj V} {d : Fin 4 → V}
    (hs : Symm adj) (ht : TriangleFree adj) (hd : Dom adj d) (hind : Indep adj d)
    (b : Fin 16) (i0 : Fin 4) (h0 : bit b i0 = true)
    (f : V → Fin 4) (hf : ∀ v, Supported adj d b v → bit b (f v) = true)
    (hcol : ∀ u v, Supported adj d b u → Supported adj d b v → adj u v → f u ≠ f v) :
    Colorable adj 4 := by
  classical
  let valid (v : V) (c : Fin 4) :=
    (Supported adj d b v ∧ c = f v) ∨
      (¬ Supported adj d b v ∧ ∃ i, d i = v ∧ c = i0) ∨
      (Outside d v ∧ bit b c = false ∧ adj v (d c))
  have hv : ∀ v, ∃ c, valid v c := by
    intro v
    by_cases h : Supported adj d b v
    · exact ⟨f v, Or.inl ⟨h,rfl⟩⟩
    · by_cases h' : ∃ i, d i = v
      · obtain ⟨i,hi⟩ := h'; exact ⟨i0,Or.inr (Or.inl ⟨h,i,hi,rfl⟩)⟩
      · have ho : Outside d v := fun i he => h' ⟨i,he⟩
        have hbad : ∃ i, adj v (d i) ∧ bit b i = false := by
          apply Classical.byContradiction
          intro hn
          apply h (Or.inr ⟨ho,?_⟩)
          intro i hi
          cases hbi : bit b i with
          | false => exact False.elim (hn ⟨i,hi,hbi⟩)
          | true => rfl
        obtain ⟨i,hi,hb⟩ := hbad
        exact ⟨i,Or.inr (Or.inr ⟨ho,hb,hi⟩)⟩
  let g v := Classical.choose (hv v)
  have hg v := Classical.choose_spec (hv v)
  refine ⟨g,?_⟩
  intro u v huv he
  have hu : valid u (g u) := hg u
  have hv' : valid v (g u) := he.symm ▸ hg v
  have no_cross {u v : V} (hu : Supported adj d b u) (hv : ¬ Supported adj d b v)
      (i : Fin 4) (hi : d i=v) (h : adj u v) : False := by
    rcases hu with ⟨j,hj,hju⟩|⟨hu,ha⟩
    · exact hind j i (by rw [hju,hi]; exact h)
    · have hbi := ha i (by rw [hi]; exact h)
      exact hv (Or.inl ⟨i,hbi,hi⟩)
  rcases hu with ⟨hu,hf'⟩|⟨hu,i,hi,he'⟩|⟨hu,hb,ha⟩ <;>
    rcases hv' with ⟨hv,hg'⟩|⟨hv,j,hj,he''⟩|⟨hv,hb',ha'⟩
  · exact hcol u v hu hv huv (hf'.symm.trans hg')
  · exact no_cross hu hv j hj huv
  · have hh := hf u hu; rw [←hf',hb'] at hh; contradiction
  · exact no_cross hv hu i hi (hs u v huv)
  · exact hind i j (by rw [hi,hj]; exact huv)
  · rw [he',h0] at hb'; contradiction
  · have hh := hf v hv; rw [←hg',hb] at hh; contradiction
  · rw [he'',h0] at hb; contradiction
  · exact ht u v (d (g u)) huv ha ha'

def pair (i j : Fin 4) : Fin 16 := mkMask (decide (i=0 ∨ j=0)) (decide (i=1 ∨ j=1)) (decide (i=2 ∨ j=2)) (decide (i=3 ∨ j=3))
theorem bit_pair : ∀ i j k : Fin 4, bit (pair i j) k = decide (k=i ∨ k=j) := by decide

theorem pair_supported_mask : ∀ i j : Fin 4, ∀ a : Fin 16, i ≠ j → a ≠ 0 →
    (∀ k, bit a k = true → bit (pair i j) k = true) →
    a = single i ∨ a = single j ∨ a = pair i j := by decide

theorem disjoint_pair_only : ∀ i j : Fin 4, ∀ a b : Fin 16,
    i≠j → a≠0 → b≠0 →
    (∀ k, bit a k = true → bit (pair i j) k = true) →
    (∀ k, bit b k = true → bit (pair i j) k = true) →
    (∀ k, bit a k = true → bit b k = false) →
    (a=single i ∧ b=single j) ∨ (a=single j ∧ b=single i) := by decide

theorem adj_disjoint {V : Type} {adj : Adj V} {d : Fin 4 → V}
    (ht : TriangleFree adj) {u v : V} (h : adj u v) (i : Fin 4)
    (ha : bit (pat adj d u) i = true) : bit (pat adj d v) i = false := by
  cases hh : bit (pat adj d v) i with
  | false => rfl
  | true => exact False.elim (ht u v (d i) h ((pat_bit adj d u i).1 ha) ((pat_bit adj d v i).1 hh))

/-- The subgraph supported on any anchor pair has a cross-edge between its
    two singleton classes. -/
theorem pair_edge {V : Type} {adj : Adj V} {d : Fin 4 → V}
    (hs : Symm adj) (ht : TriangleFree adj) (hd : Dom adj d) (hind : Indep adj d)
    (hnc : ¬ Colorable adj 4) (i j : Fin 4) (hij : i≠j) :
    ∃ u v, Class adj d (single i) u ∧ Class adj d (single j) v ∧ adj u v := by
  classical
  apply Classical.byContradiction
  intro hnone
  let f (v : V) : Fin 4 := if Outside d v then j else i
  have hbi : bit (pair i j) i = true := by rw [bit_pair]; simp
  have hbj : bit (pair i j) j = true := by rw [bit_pair]; simp
  apply hnc (supported_extension hs ht hd hind (pair i j) i hbi f ?_ ?_)
  · intro v hv; unfold f; split <;> assumption
  · intro u v hu hv huv
    rcases hu with ⟨a,ha,ha'⟩|⟨hu,ha⟩ <;> rcases hv with ⟨b,hb,hb'⟩|⟨hv,hb⟩
    · exact False.elim (hind a b (by rw [ha',hb']; exact huv))
    · have hh : ¬ Outside d u := fun h => h a ha'
      simp [f,hh,hv,hij]
    · have hh : ¬ Outside d v := fun h => h b hb'
      simp [f,hh,hu,Ne.symm hij]
    · have hh := disjoint_pair_only i j (pat adj d u) (pat adj d v) hij
        (pat_ne_zero hd hu) (pat_ne_zero hd hv)
        (fun k hk => ha k ((pat_bit adj d u k).1 hk))
        (fun k hk => hb k ((pat_bit adj d v k).1 hk)) (adj_disjoint ht huv)
      rcases hh with ⟨h1,h2⟩|⟨h1,h2⟩
      · exact False.elim (hnone ⟨u,v,⟨hu,h1⟩,⟨hv,h2⟩,huv⟩)
      · exact False.elim (hnone ⟨v,u,⟨hv,h2⟩,⟨hu,h1⟩,hs u v huv⟩)

def UniqueClass {V : Type} (adj : Adj V) (d : Fin 4 → V) (m : Fin 16) (u : V) :=
  Class adj d m u ∧ ∀ v, Class adj d m v → v = u

def replace {V : Type} (d : Fin 4 → V) (i : Fin 4) (u : V) (j : Fin 4) := if j=i then u else d j

theorem single_adj {V : Type} {adj : Adj V} {d : Fin 4 → V} {i : Fin 4} {u : V}
    (h : Class adj d (single i) u) (j : Fin 4) : adj u (d j) ↔ i=j := by
  rw [←pat_bit adj d u j, h.2, bit_single]; simp

theorem replace_indep {V : Type} {adj : Adj V} {d : Fin 4 → V}
    (hs : Symm adj) (hi : Irrefl adj) (hind : Indep adj d) {i : Fin 4} {u : V}
    (hu : Class adj d (single i) u) : Indep adj (replace d i u) := by
  intro a b hab
  unfold replace at hab
  split at hab <;> split at hab
  · exact hi u hab
  · rename_i h1 h2
    exact h2 ((single_adj hu b).1 hab).symm
  · rename_i h1 h2
    exact h1 ((single_adj hu a).1 (hs _ _ hab)).symm
  · exact hind a b hab

theorem replace_dom {V : Type} {adj : Adj V} {d : Fin 4 → V}
    (hs : Symm adj) (hd : Dom adj d) (hdi : Function.Injective d) {i : Fin 4} {u : V}
    (hu : UniqueClass adj d (single i) u) : Dom adj (replace d i u) := by
  classical
  intro v hv
  have hvi : u ≠ v := by simpa [replace] using hv i
  by_cases ho : Outside d v
  · by_cases h : ∃ j, j ≠ i ∧ adj v (d j)
    · obtain ⟨j,hj,ha⟩ := h
      exact ⟨j,by simpa [replace,hj] using ha⟩
    · obtain ⟨j,hj⟩ := hd v ho
      have hji : j=i := by
        by_cases he : j=i
        · exact he
        · exact False.elim (h ⟨j,he,hj⟩)
      have hp : pat adj d v = single i := by
        apply bit_ext
        intro k
        rw [bit_single]
        by_cases hk : k=i
        · subst k; rw [show i=i by rfl]; simpa [hji] using (pat_bit adj d v i).2 (hji ▸ hj)
        · have hb : bit (pat adj d v) k = false := by
            cases hb : bit (pat adj d v) k with
            | false => rfl
            | true => exact False.elim (h ⟨k,hk,(pat_bit adj d v k).1 hb⟩)
          rw [hb]; simp [Ne.symm hk]
      exact False.elim (hvi (hu.2 v ⟨ho,hp⟩).symm)
  · have h : ∃ j, d j=v := by
      obtain ⟨j,hj⟩ := Classical.not_forall.mp ho
      exact ⟨j, Classical.byContradiction hj⟩
    obtain ⟨j,hj⟩ := h
    have hji : j=i := by
      by_cases hne : j=i
      · exact hne
      · exact False.elim (hv j (by simpa [replace,hne] using hj))
    refine ⟨i,?_⟩
    simp only [replace, ↓reduceIte]
    rw [←hj,hji]
    exact hs u (d i) ((single_adj hu.1 i).2 rfl)

def addbit (m : Fin 16) (i : Fin 4) : Fin 16 := mkMask
  (bit m 0 || decide (i=0)) (bit m 1 || decide (i=1)) (bit m 2 || decide (i=2)) (bit m 3 || decide (i=3))

theorem addbit_spec : ∀ m : Fin 16, ∀ i j : Fin 4,
    bit (addbit m i) j = (bit m j || decide (i=j)) := by decide

theorem addbit_ne_zero : ∀ m : Fin 16, ∀ i : Fin 4, addbit m i ≠ 0 := by decide

theorem addbit_other : ∀ m : Fin 16, ∀ i : Fin 4, m≠0 → bit m i = false →
    ∃ j, j≠i ∧ bit (addbit m i) j = true := by decide

theorem replace_outside {V : Type} {d : Fin 4 → V} {i j : Fin 4} {u v : V}
    (hv : Outside (replace d i u) v) (hj : j≠i) : d j ≠ v := by
  simpa [replace,hj] using hv j

theorem exchange_neighbor {V : Type} {adj : Adj V} {d : Fin 4 → V}
    (hs : Symm adj) (hi : Irrefl adj) (ht : TriangleFree adj) (hd : Dom adj d)
    (hdi : Function.Injective d) (hind : Indep adj d) (hnc : ¬ Colorable adj 4)
    (i : Fin 4) (u : V) (hu : UniqueClass adj d (single i) u)
    (m : Fin 16) (hm : m≠0) (hmi : bit m i = false) :
    ∃ v, Class adj d m v ∧ adj u v := by
  let d' := replace d i u
  obtain ⟨v,hv,hp⟩ := all_patterns hs hi ht (replace_dom hs hd hdi hu)
    (replace_indep hs hi hind hu.1) hnc (addbit m i) (addbit_ne_zero m i)
  have hvi : adj v u := by
    have h := (pat_bit adj d' v i).1 (by rw [hp,addbit_spec]; simp)
    simpa [d',replace] using h
  have hvo : Outside d v := by
    intro j h
    by_cases hj : j=i
    · obtain ⟨k,hki,hk⟩ := addbit_other m i hm hmi
      have h2 := (pat_bit adj d' v k).1 (by rwa [hp])
      have h3 : adj v (d k) := by simpa [d',replace,hki] using h2
      exact hind j k (by rw [h]; exact h3)
    · exact replace_outside hv hj h
  have hno : ¬ adj v (d i) := fun hn => ht v u (d i) hvi hn ((single_adj hu.1 i).2 rfl)
  have hpm : pat adj d v = m := by
    apply bit_ext
    intro j
    by_cases hj : j=i
    · subst j; rw [hmi]; cases h : bit (pat adj d v) i with
      | false => rfl
      | true => exact False.elim (hno ((pat_bit adj d v i).1 h))
    · have h : bit (pat adj d v) j = bit (pat adj d' v) j := by
        have he : d' j = d j := by simp [d',replace,hj]
        cases h1 : bit (pat adj d v) j <;> cases h2 : bit (pat adj d' v) j <;> try rfl
        · have ha := (pat_bit adj d' v j).1 h2
          rw [he] at ha
          have hb := (pat_bit adj d v j).2 ha
          rw [h1] at hb
          contradiction
        · have ha := (pat_bit adj d v j).1 h1
          rw [←he] at ha
          have hb := (pat_bit adj d' v j).2 ha
          rw [h2] at hb
          contradiction
      rw [h,hp,addbit_spec]
      simp [Ne.symm hj]
  exact ⟨v,⟨hvo,hpm⟩,hs v u hvi⟩


noncomputable def category {V : Type} (adj : Adj V) (d : Fin 4 → V) (v : V) : Fin 16 := by
  classical
  exact if Outside d v then pat adj d v else 0

noncomputable def count {n : Nat} (adj : Adj (Fin n)) (d : Fin 4 → Fin n) (m : Fin 16) : Nat :=
  (List.finRange n).countP (fun v => decide (category adj d v = m))

theorem category_class {V : Type} {adj : Adj V} {d : Fin 4 → V} {m : Fin 16} {v : V} (hm : m≠0) :
    category adj d v = m ↔ Class adj d m v := by
  classical
  by_cases hv : Outside d v <;> simp [category,Class,hv, Ne.symm hm]

theorem category_zero {V : Type} {adj : Adj V} {d : Fin 4 → V} (hd : Dom adj d) (v : V) :
    category adj d v = 0 ↔ ∃ i,d i=v := by
  classical
  by_cases hv : Outside d v
  · simp [category,hv,pat_ne_zero hd hv]
    exact fun i => hv i
  · have hh : ∃ i,d i=v := by
      obtain ⟨i,hi⟩ := Classical.not_forall.mp hv
      exact ⟨i,Classical.byContradiction hi⟩
    simp [category,hv,hh]

noncomputable def fiber {n : Nat} (adj : Adj (Fin n)) (d : Fin 4 → Fin n) (m : Fin 16) :=
  (List.finRange n).filter (fun v => decide (category adj d v = m))

theorem count_eq_length {n : Nat} (adj : Adj (Fin n)) (d : Fin 4 → Fin n) (m : Fin 16) :
    count adj d m = (fiber adj d m).length := by simp [count,fiber,List.countP_eq_length_filter]

theorem mem_fiber {n : Nat} {adj : Adj (Fin n)} {d : Fin 4 → Fin n} {m : Fin 16} {v : Fin n} :
    v ∈ fiber adj d m ↔ category adj d v = m := by simp [fiber,List.mem_finRange]

theorem fiber_nodup {n : Nat} (adj : Adj (Fin n)) (d : Fin 4 → Fin n) (m : Fin 16) :
    (fiber adj d m).Nodup := (List.nodup_finRange n).filter _

theorem fiber_class {n : Nat} {adj : Adj (Fin n)} {d : Fin 4 → Fin n} {m : Fin 16} {v : Fin n} (hm : m≠0) :
    v ∈ fiber adj d m ↔ Class adj d m v := mem_fiber.trans (category_class hm)

theorem count_pos {n : Nat} {adj : Adj (Fin n)} {d : Fin 4 → Fin n} {m : Fin 16} (hm : m≠0)
    {v : Fin n} (hv : Class adj d m v) : 1 ≤ count adj d m := by
  rw [count_eq_length]
  have hsub : [v] ⊆ fiber adj d m := by simpa [List.Subset] using (fiber_class hm).2 hv
  exact List.Nodup.length_le_of_subset (by simp : [v].Nodup) hsub

theorem count_two {n : Nat} {adj : Adj (Fin n)} {d : Fin 4 → Fin n} {m : Fin 16} (hm : m≠0)
    {u v : Fin n} (hu : Class adj d m u) (hv : Class adj d m v) (hne : u≠v) : 2 ≤ count adj d m := by
  rw [count_eq_length]
  have hsub : [u,v] ⊆ fiber adj d m := by
    intro x hx
    simp at hx
    rcases hx with rfl|rfl
    · exact (fiber_class hm).2 hu
    · exact (fiber_class hm).2 hv
  exact List.Nodup.length_le_of_subset (by simp [hne] : [u,v].Nodup) hsub

theorem count_one_unique {n : Nat} {adj : Adj (Fin n)} {d : Fin 4 → Fin n} {m : Fin 16} (hm : m≠0)
    (hc : count adj d m = 1) {u : Fin n} (hu : Class adj d m u) : UniqueClass adj d m u := by
  refine ⟨hu,?_⟩
  intro v hv
  by_cases he : v=u
  · exact he
  · have := count_two hm hv hu he; omega

theorem unique_count_one {n : Nat} {adj : Adj (Fin n)} {d : Fin 4 → Fin n} {m : Fin 16} (hm : m≠0)
    {u : Fin n} (hu : UniqueClass adj d m u) : count adj d m = 1 := by
  have hpos := count_pos hm hu.1
  have hsub : fiber adj d m ⊆ [u] := by
    intro v hv
    simp [hu.2 v ((fiber_class hm).1 hv)]
  have hle := List.Nodup.length_le_of_subset (fiber_nodup adj d m) hsub
  rw [count_eq_length] at hpos ⊢
  simp at hle
  omega

theorem anchor_count {n : Nat} {adj : Adj (Fin n)} {d : Fin 4 → Fin n}
    (hd : Dom adj d) (hdi : Function.Injective d) : count adj d 0 = 4 := by
  let ds := (List.finRange 4).map d
  have hdn : ds.Nodup := List.pairwise_map.mpr ((List.nodup_finRange 4).imp (fun h he => h (hdi he)))
  have hdlen : ds.length=4 := by simp [ds]
  have hm (v : Fin n) : v ∈ fiber adj d 0 ↔ v ∈ ds := by
    rw [mem_fiber,category_zero hd]
    simp [ds,List.mem_finRange]
  have h1 := List.Nodup.length_le_of_subset (fiber_nodup adj d 0) (fun v hv => (hm v).1 hv)
  have h2 := List.Nodup.length_le_of_subset hdn (fun v hv => (hm v).2 hv)
  rw [count_eq_length]
  omega

def sum16 (f : Fin 16 → Nat) := ((List.finRange 16).map f).sum

theorem sum_map_add {A : Type} (xs : List A) (f g : A→Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum+(xs.map g).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons,List.sum_cons,ih]; omega

theorem indicator_sum : ∀ a : Fin 16, sum16 (fun m => if decide (a=m)=true then 1 else 0)=1 := by decide

theorem count_partition_aux {A : Type} (xs : List A) (f : A → Fin 16) :
    sum16 (fun m => xs.countP (fun x => decide (f x = m))) = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [sum16,List.countP_cons,List.length_cons]
    rw [sum_map_add]
    change sum16 (fun m => xs.countP (fun x => decide (f x = m))) +
      sum16 (fun m => if decide (f x=m)=true then 1 else 0) = xs.length + 1
    rw [ih,indicator_sum]

theorem count_partition {n : Nat} (adj : Adj (Fin n)) (d : Fin 4 → Fin n) :
    sum16 (count adj d) = n := by
  unfold count
  rw [count_partition_aux,List.length_finRange]

theorem sum_map_le {A : Type} (xs : List A) (f g : A→Nat)
    (h : ∀ a∈xs,f a≤g a) : (xs.map f).sum≤(xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs := ih (fun a ha => h a (by simp [ha]))
    simp only [List.map_cons,List.sum_cons]; omega

theorem sum_map_strict {A : Type} (xs : List A) (f g : A→Nat)
    (h : ∀ a∈xs,f a≤g a) (a : A) (ha : a∈xs) (hlt : f a<g a) :
    (xs.map f).sum<(xs.map g).sum := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs : ∀ b∈xs,f b≤g b := fun b hb => h b (by simp [hb])
    simp only [List.map_cons,List.sum_cons]
    simp at ha
    rcases ha with rfl|ha
    · have hle := sum_map_le xs f g hxs; omega
    · have hs := ih hxs ha; omega

theorem exact_of_sum16_le (f g : Fin 16→Nat) (h : ∀ m,f m≤g m)
    (hle : sum16 g≤sum16 f) : ∀ m,g m=f m := by
  intro m
  by_cases he : g m=f m
  · exact he
  · have hs : f m<g m := by have := h m; omega
    have hlt := sum_map_strict (List.finRange 16) f g (fun a _ => h a) m (List.mem_finRange m) hs
    unfold sum16 at hle
    omega


theorem single_ne_zero : ∀ i : Fin 4, single i ≠ 0 := by decide
theorem single_inj : ∀ i j : Fin 4, single i=single j → i=j := by decide

theorem count_three {n : Nat} {adj : Adj (Fin n)} {d : Fin 4 → Fin n} {m : Fin 16} (hm : m≠0)
    {u v w : Fin n} (hu : Class adj d m u) (hv : Class adj d m v) (hw : Class adj d m w)
    (huv : u≠v) (huw : u≠w) (hvw : v≠w) : 3≤count adj d m := by
  rw [count_eq_length]
  have hsub : [u,v,w] ⊆ fiber adj d m := by
    intro x hx
    simp at hx
    rcases hx with rfl|rfl|rfl
    · exact (fiber_class hm).2 hu
    · exact (fiber_class hm).2 hv
    · exact (fiber_class hm).2 hw
  exact List.Nodup.length_le_of_subset (by simp [huv,huw,hvw] : [u,v,w].Nodup) hsub

theorem unique_pair_edge {V : Type} {adj : Adj V} {d : Fin 4 → V}
    (hs : Symm adj) (ht : TriangleFree adj) (hd : Dom adj d) (hind : Indep adj d)
    (hnc : ¬ Colorable adj 4) {i j : Fin 4} (hij : i≠j) {u v : V}
    (hu : UniqueClass adj d (single i) u) (hv : UniqueClass adj d (single j) v) : adj u v := by
  obtain ⟨u',v',hu',hv',he⟩ := pair_edge hs ht hd hind hnc i j hij
  rw [hu.2 u' hu',hv.2 v' hv'] at he
  exact he

theorem two_uniques_double {n : Nat} {adj : Adj (Fin n)} {d : Fin 4 → Fin n}
    (hs : Symm adj) (hi : Irrefl adj) (ht : TriangleFree adj) (hd : Dom adj d)
    (hdi : Function.Injective d) (hind : Indep adj d) (hnc : ¬ Colorable adj 4)
    {i j : Fin 4} (hij : i≠j) {u v : Fin n}
    (hu : UniqueClass adj d (single i) u) (hv : UniqueClass adj d (single j) v)
    (m : Fin 16) (hm : m≠0) (hmi : bit m i=false) (hmj : bit m j=false) : 2≤count adj d m := by
  obtain ⟨x,hx,hux⟩ := exchange_neighbor hs hi ht hd hdi hind hnc i u hu m hm hmi
  obtain ⟨y,hy,hvy⟩ := exchange_neighbor hs hi ht hd hdi hind hnc j v hv m hm hmj
  have huv := unique_pair_edge hs ht hd hind hnc hij hu hv
  have hxy : x≠y := fun he => ht u v y huv (he ▸ hux) hvy
  exact count_two hm hx hy hxy

def baseNone (m : Fin 16) : Nat := if m=0 then 4 else if ∃ i : Fin 4, m=single i then 2 else 1
def baseOne (i : Fin 4) (m : Fin 16) : Nat :=
  if m=0 then 4 else if ∃ j : Fin 4, j≠i ∧ m=single j then 2 else 1
def baseTwo (i j : Fin 4) (m : Fin 16) : Nat :=
  if m=0 then 4 else if bit m i=false ∧ bit m j=false then 2 else 1

theorem baseNone_sum : sum16 baseNone=23 := by decide
theorem baseOne_sum : ∀ i : Fin 4, sum16 (baseOne i)=22 := by decide
theorem baseTwo_sum : ∀ i j : Fin 4, i≠j → sum16 (baseTwo i j)=22 := by decide

theorem count_all_pos {n : Nat} {adj : Adj (Fin n)} {d : Fin 4 → Fin n}
    (hs : Symm adj) (hi : Irrefl adj) (ht : TriangleFree adj) (hd : Dom adj d)
    (hind : Indep adj d) (hnc : ¬ Colorable adj 4) (m : Fin 16) (hm : m≠0) : 1≤count adj d m := by
  obtain ⟨v,hv,hp⟩ := all_patterns hs hi ht hd hind hnc m hm
  exact count_pos hm ⟨hv,hp⟩

theorem exists_unique_singleton {n : Nat} {adj : Adj (Fin n)} {d : Fin 4 → Fin n}
    (hs : Symm adj) (hi : Irrefl adj) (ht : TriangleFree adj) (hd : Dom adj d)
    (hdi : Function.Injective d) (hind : Indep adj d) (hnc : ¬ Colorable adj 4)
    (hn : n≤22) : ∃ i : Fin 4, count adj d (single i)=1 := by
  classical
  apply Classical.byContradiction
  intro hnone
  have h0 := anchor_count hd hdi
  have hge (m : Fin 16) : baseNone m≤count adj d m := by
    by_cases hm : m=0
    · subst m; simp [baseNone,h0]
    · have hp := count_all_pos hs hi ht hd hind hnc m hm
      unfold baseNone
      rw [if_neg hm]
      split
      · rename_i h; obtain ⟨j,rfl⟩ := h
        have hh : count adj d (single j)≠1 := fun he => hnone ⟨j,he⟩
        omega
      · exact hp
  have h := sum_map_le (List.finRange 16) baseNone (count adj d) (fun m _ => hge m)
  change sum16 baseNone≤sum16 (count adj d) at h
  rw [baseNone_sum,count_partition] at h
  omega

theorem one_profile {n : Nat} {adj : Adj (Fin n)} {d : Fin 4 → Fin n}
    (hs : Symm adj) (hi : Irrefl adj) (ht : TriangleFree adj) (hd : Dom adj d)
    (hdi : Function.Injective d) (hind : Indep adj d) (hnc : ¬ Colorable adj 4)
    (hn : n≤22) (i : Fin 4) (hother : ∀ j, j≠i → count adj d (single j)≠1) :
    ∀ m, count adj d m=baseOne i m := by
  have h0 := anchor_count hd hdi
  apply exact_of_sum16_le (baseOne i) (count adj d)
  · intro m
    by_cases hm : m=0
    · subst m; simp [baseOne,h0]
    · have hp := count_all_pos hs hi ht hd hind hnc m hm
      unfold baseOne; rw [if_neg hm]
      split
      · rename_i h; obtain ⟨j,hji,rfl⟩ := h
        have := hother j hji; omega
      · exact hp
  · rw [count_partition,baseOne_sum]; exact hn

theorem two_profile {n : Nat} {adj : Adj (Fin n)} {d : Fin 4 → Fin n}
    (hs : Symm adj) (hi : Irrefl adj) (ht : TriangleFree adj) (hd : Dom adj d)
    (hdi : Function.Injective d) (hind : Indep adj d) (hnc : ¬ Colorable adj 4)
    (hn : n≤22) {i j : Fin 4} (hij : i≠j) {u v : Fin n}
    (hu : UniqueClass adj d (single i) u) (hv : UniqueClass adj d (single j) v) :
    ∀ m, count adj d m=baseTwo i j m := by
  have h0 := anchor_count hd hdi
  apply exact_of_sum16_le (baseTwo i j) (count adj d)
  · intro m
    by_cases hm : m=0
    · subst m; simp [baseTwo,h0]
    · have hp := count_all_pos hs hi ht hd hind hnc m hm
      unfold baseTwo; rw [if_neg hm]
      split
      · rename_i h
        exact two_uniques_double hs hi ht hd hdi hind hnc hij hu hv m hm h.1 h.2
      · exact hp
  · rw [count_partition,baseTwo_sum i j hij]; exact hn

def omitMask (i : Fin 4) : Fin 16 := mkMask (decide (i≠0)) (decide (i≠1)) (decide (i≠2)) (decide (i≠3))
theorem omit_bit : ∀ i j : Fin 4, bit (omitMask i) j = decide (j≠i) := by decide

def Residual {V : Type} (adj : Adj V) (d : Fin 4 → V) (i : Fin 4) (u v : V) :=
  Outside d v ∧ Supported adj d (omitMask i) v ∧ ¬ adj u v

theorem residual_no_bit {V : Type} {adj : Adj V} {d : Fin 4 → V} {i : Fin 4} {u v : V}
    (hv : Residual adj d i u v) : bit (pat adj d v) i=false := by
  cases h : bit (pat adj d v) i with
  | false => rfl
  | true =>
    rcases hv.2.1 with ⟨j,hj,hj'⟩|⟨ho,ha⟩
    · exact False.elim (hv.1 j hj')
    · have hh := ha i ((pat_bit adj d v i).1 h)
      rw [omit_bit] at hh; simp at hh

theorem baseOne_le_two : ∀ i : Fin 4, ∀ m : Fin 16, m≠0 → baseOne i m≤2 := by decide

theorem baseOne_double : ∀ i : Fin 4, ∀ m : Fin 16,
    m≠0 → 2≤baseOne i m → ∃ j : Fin 4, j≠i ∧ m=single j := by decide

/-- The non-neighbors of the unique private neighbor in a one-profile
    supported subgraph have singleton types, and at most one per type. -/
theorem one_residual_type {n : Nat} {adj : Adj (Fin n)} {d : Fin 4 → Fin n}
    (hs : Symm adj) (hi : Irrefl adj) (ht : TriangleFree adj) (hd : Dom adj d)
    (hdi : Function.Injective d) (hind : Indep adj d) (hnc : ¬ Colorable adj 4)
    {i : Fin 4} {u : Fin n} (hu : UniqueClass adj d (single i) u)
    (hprofile : ∀ m,count adj d m=baseOne i m) {v : Fin n} (hv : Residual adj d i u v) :
    ∃ j : Fin 4, j≠i ∧ pat adj d v=single j := by
  let m := pat adj d v
  have hm := pat_ne_zero hd hv.1
  have hmi := residual_no_bit hv
  obtain ⟨w,hw,huw⟩ := exchange_neighbor hs hi ht hd hdi hind hnc i u hu m hm hmi
  have hvw : v≠w := fun he => hv.2.2 (he.symm ▸ huw)
  have htwo := count_two hm ⟨hv.1,rfl⟩ hw hvw
  rw [hprofile m] at htwo
  exact baseOne_double i m hm htwo

theorem one_residual_unique {n : Nat} {adj : Adj (Fin n)} {d : Fin 4 → Fin n}
    (hs : Symm adj) (hi : Irrefl adj) (ht : TriangleFree adj) (hd : Dom adj d)
    (hdi : Function.Injective d) (hind : Indep adj d) (hnc : ¬ Colorable adj 4)
    {i : Fin 4} {u : Fin n} (hu : UniqueClass adj d (single i) u)
    (hprofile : ∀ m,count adj d m=baseOne i m) {v w : Fin n}
    (hv : Residual adj d i u v) (hw : Residual adj d i u w)
    (hp : pat adj d v=pat adj d w) : v=w := by
  by_cases hvw : v=w
  · exact hvw
  · let m := pat adj d v
    have hm := pat_ne_zero hd hv.1
    have hmi := residual_no_bit hv
    obtain ⟨z,hz,huz⟩ := exchange_neighbor hs hi ht hd hdi hind hnc i u hu m hm hmi
    have hvz : v≠z := fun he => hv.2.2 (he.symm ▸ huz)
    have hwz : w≠z := fun he => hw.2.2 (he.symm ▸ huz)
    have hthree := count_three hm ⟨hv.1,rfl⟩ ⟨hw.1,hp.symm⟩ hz hvw hvz hwz
    rw [hprofile m] at hthree
    have htwo := baseOne_le_two i m hm
    omega

theorem baseTwo_present_j : ∀ i j : Fin 4, ∀ m : Fin 16, m≠0 → bit m j=true → baseTwo i j m=1 := by decide
theorem baseTwo_le_two : ∀ i j : Fin 4, ∀ m : Fin 16, m≠0 → baseTwo i j m≤2 := by decide

theorem two_residual_neighbor {n : Nat} {adj : Adj (Fin n)} {d : Fin 4 → Fin n}
    (hs : Symm adj) (hi : Irrefl adj) (ht : TriangleFree adj) (hd : Dom adj d)
    (hdi : Function.Injective d) (hind : Indep adj d) (hnc : ¬ Colorable adj 4)
    {i j : Fin 4} (hij : i≠j) {u z : Fin n}
    (hu : UniqueClass adj d (single i) u) (hz : UniqueClass adj d (single j) z)
    (hprofile : ∀ m,count adj d m=baseTwo i j m) {v : Fin n} (hv : Residual adj d i u v) : adj z v := by
  let m := pat adj d v
  have hm := pat_ne_zero hd hv.1
  have hmi := residual_no_bit hv
  obtain ⟨x,hx,hux⟩ := exchange_neighbor hs hi ht hd hdi hind hnc i u hu m hm hmi
  have hvx : v≠x := fun he => hv.2.2 (he.symm ▸ hux)
  have htwo := count_two hm ⟨hv.1,rfl⟩ hx hvx
  have hmj : bit m j=false := by
    cases hj : bit m j with
    | false => rfl
    | true =>
      rw [hprofile m,baseTwo_present_j i j m hm hj] at htwo
      omega
  obtain ⟨y,hy,hzy⟩ := exchange_neighbor hs hi ht hd hdi hind hnc j z hz m hm hmj
  have huz := unique_pair_edge hs ht hd hind hnc hij hu hz
  have hxy : x≠y := fun he => ht u z y huz (he ▸ hux) hzy
  by_cases hvy : v=y
  · exact hvy.symm ▸ hzy
  · have hthree := count_three hm ⟨hv.1,rfl⟩ hx hy hvx hvy hxy
    rw [hprofile m] at hthree
    have hle := baseTwo_le_two i j m hm
    omega


theorem four_excluded_core : ∀ i a b c d : Fin 4, ¬ (a≠i ∧ b≠i ∧ c≠i ∧ d≠i ∧
    a≠b ∧ a≠c ∧ a≠d ∧ b≠c ∧ b≠d ∧ c≠d) := by decide

theorem four_excluded (i a b c d : Fin 4) (ha : a≠i) (hb : b≠i) (hc : c≠i) (hd : d≠i)
    (hab : a≠b) (hac : a≠c) (had : a≠d) (hbc : b≠c) (hbd : b≠d) (hcd : c≠d) : False :=
  four_excluded_core i a b c d ⟨ha,hb,hc,hd,hab,hac,had,hbc,hbd,hcd⟩

/-- A triangle-free graph on at most three vertices is bipartite, expressed
    by an injection into the three indices other than i. -/
theorem small_bipartite {V : Type} {adj : Adj V} (hs : Symm adj) (hi : Irrefl adj) (ht : TriangleFree adj)
    (R : V→Prop) (g : V→Fin 4) (i : Fin 4)
    (hne : ∀ v,R v → g v≠i)
    (hinj : ∀ u v,R u → R v → g u=g v → u=v) :
    ∃ f : V→Bool, ∀ u v,R u → R v → adj u v → f u≠f v := by
  classical
  by_cases he : ∃ a b, R a ∧ R b ∧ adj a b
  · obtain ⟨a,b,ha,hb,hab⟩ := he
    let f (v : V) : Bool := decide (adj a v)
    refine ⟨f,?_⟩
    intro u v hu hv huv hf
    by_cases hau : adj a u
    · have hav : adj a v := by simpa [f,hau] using hf.symm
      exact ht a u v hau hav huv
    · have hav : ¬ adj a v := by simpa [f,hau] using hf.symm
      have hab' : a≠b := fun h => hi a (h.symm ▸ hab)
      have hau' : a≠u := fun h => hav (h.symm ▸ huv)
      have hav' : a≠v := fun h => hau (h.symm ▸ hs u v huv)
      have hbu : b≠u := fun h => hau (h ▸ hab)
      have hbv : b≠v := fun h => hav (h ▸ hab)
      have huv' : u≠v := fun h => hi u (h.symm ▸ huv)
      exact four_excluded i (g a) (g b) (g u) (g v)
        (hne a ha) (hne b hb) (hne u hu) (hne v hv)
        (fun h => hab' (hinj a b ha hb h)) (fun h => hau' (hinj a u ha hu h))
        (fun h => hav' (hinj a v ha hv h)) (fun h => hbu (hinj b u hb hu h))
        (fun h => hbv (hinj b v hb hv h)) (fun h => huv' (hinj u v hu hv h))
  · exact ⟨fun _ => false, fun u v hu hv huv => False.elim (he ⟨u,v,hu,hv,huv⟩)⟩

def colors3 (i : Fin 4) (j : Fin 3) : Fin 4 :=
  ⟨if j.val<i.val then j.val else j.val+1, by have := j.isLt; split <;> omega⟩
theorem colors3_inj : ∀ i : Fin 4, ∀ a b : Fin 3, colors3 i a=colors3 i b → a=b := by decide
theorem colors3_bit : ∀ i : Fin 4, ∀ a : Fin 3, bit (omitMask i) (colors3 i a)=true := by decide

def boolColor (b : Bool) : Fin 3 := if b then 1 else 0
theorem boolColor_inj : ∀ a b : Bool, boolColor a=boolColor b → a=b := by decide
theorem boolColor_ne_two : ∀ a : Bool, boolColor a≠2 := by decide

/-- Color the independent neighborhood of u with the third color; color the
    residual outside vertices in two colors and extend to the independent
    anchor set whenever each anchor's residual neighbors are monochromatic. -/
theorem residual_three_color {V : Type} {adj : Adj V} {d : Fin 4 → V}
    (hs : Symm adj) (ht : TriangleFree adj) (hd : Dom adj d) (hind : Indep adj d)
    (i : Fin 4) (u : V) (g : V→Bool)
    (hg : ∀ v w, Residual adj d i u v → Residual adj d i u w → adj v w → g v≠g w)
    (hmon : ∀ a v w, Residual adj d i u v → Residual adj d i u w →
      adj (d a) v → adj (d a) w → g v=g w) : Colorable adj 4 := by
  classical
  let P (v : V) := ∃ w, Residual adj d i u w ∧ adj v w ∧ g w=true
  let c (v : V) : Bool := if Outside d v then g v else !(decide (P v))
  let f0 (v : V) : Fin 3 := if adj u v then 2 else boolColor (c v)
  let f (v : V) := colors3 i (f0 v)
  apply supported_extension hs ht hd hind (omitMask i) (colors3 i 0) (colors3_bit i 0) f
  · intro v hv; exact colors3_bit i (f0 v)
  · intro v w hv hw hvw he
    have he0 := colors3_inj i (f0 v) (f0 w) he
    by_cases huv : adj u v <;> by_cases huw : adj u w
    · exact ht u v w huv huw hvw
    · have hh : (2 : Fin 3)=boolColor (c w) := by simpa [f0,huv,huw] using he0
      exact boolColor_ne_two (c w) hh.symm
    · have hh : boolColor (c v)=(2 : Fin 3) := by simpa [f0,huv,huw] using he0
      exact boolColor_ne_two (c v) hh
    · have hec := boolColor_inj (c v) (c w) (by simpa [f0,huv,huw] using he0)
      have no_edge {x y : V} (hx : ¬ Outside d x) (hy : ¬ Outside d y) (hxy : adj x y) : False := by
        obtain ⟨a,ha⟩ := Classical.not_forall.mp hx
        obtain ⟨b,hb⟩ := Classical.not_forall.mp hy
        have ha' : d a=x := Classical.byContradiction ha
        have hb' : d b=y := Classical.byContradiction hb
        exact hind a b (by rw [ha',hb']; exact hxy)
      have cross {x y : V} (hx : ¬ Outside d x) (hy : Residual adj d i u y) (hxy : adj x y) : c x≠c y := by
        obtain ⟨a,ha⟩ := Classical.not_forall.mp hx
        have ha' : d a=x := Classical.byContradiction ha
        intro hce
        have hce' : Bool.not (decide (P x)) = g y := by
          simpa only [c,if_neg hx,if_pos hy.1] using hce
        cases hgy : g y with
        | true =>
          have hp : P x := ⟨y,hy,hxy,hgy⟩
          simp [hp,hgy] at hce'
        | false =>
          have hp : P x := by
            by_cases hp : P x
            · exact hp
            · simp [hp,hgy] at hce'
          obtain ⟨z,hz,hxz,hgz⟩ := hp
          have hh := hmon a y z hy hz (by rwa [ha']) (by rwa [ha'])
          rw [hgy,hgz] at hh
          contradiction
      by_cases hov : Outside d v <;> by_cases how : Outside d w
      · have hh : g v=g w := by simpa [c,hov,how] using hec
        exact hg v w ⟨hov,hv,huv⟩ ⟨how,hw,huw⟩ hvw hh
      · exact cross how ⟨hov,hv,huv⟩ (hs v w hvw) hec.symm
      · exact cross hov ⟨how,hw,huw⟩ hvw hec
      · exact no_edge hov how hvw

theorem one_profile_color {n : Nat} {adj : Adj (Fin n)} {d : Fin 4 → Fin n}
    (hs : Symm adj) (hi : Irrefl adj) (ht : TriangleFree adj) (hd : Dom adj d)
    (hdi : Function.Injective d) (hind : Indep adj d) (hnc : ¬ Colorable adj 4)
    {i : Fin 4} {u : Fin n} (hu : UniqueClass adj d (single i) u)
    (hprofile : ∀ m,count adj d m=baseOne i m) : Colorable adj 4 := by
  classical
  have htype (v : Fin n) (hv : Residual adj d i u v) :=
    one_residual_type hs hi ht hd hdi hind hnc hu hprofile hv
  have huniq (v w : Fin n) (hv : Residual adj d i u v) (hw : Residual adj d i u w)
      (hp : pat adj d v=pat adj d w) := one_residual_unique hs hi ht hd hdi hind hnc hu hprofile hv hw hp
  let g (v : Fin n) : Fin 4 := if h : Residual adj d i u v then Classical.choose (htype v h) else i
  have hg (v : Fin n) (hv : Residual adj d i u v) : g v≠i ∧ pat adj d v=single (g v) := by
    simp only [g, dif_pos hv]
    exact Classical.choose_spec (htype v hv)
  have hginj (v w : Fin n) (hv : Residual adj d i u v) (hw : Residual adj d i u w) (he : g v=g w) : v=w := by
    apply huniq v w hv hw
    rw [(hg v hv).2,(hg w hw).2,he]
  obtain ⟨f,hf⟩ := small_bipartite hs hi ht (Residual adj d i u) g i
    (fun v hv => (hg v hv).1) hginj
  apply residual_three_color hs ht hd hind i u f hf
  intro a v w hv hw hav haw
  have h1 := (pat_bit adj d v a).2 (hs _ _ hav)
  have h2 := (pat_bit adj d w a).2 (hs _ _ haw)
  rw [(hg v hv).2,bit_single] at h1
  rw [(hg w hw).2,bit_single] at h2
  have he1 : g v=a := by simpa using h1
  have he2 : g w=a := by simpa using h2
  rw [hginj v w hv hw (he1.trans he2.symm)]

theorem two_profile_color {n : Nat} {adj : Adj (Fin n)} {d : Fin 4 → Fin n}
    (hs : Symm adj) (hi : Irrefl adj) (ht : TriangleFree adj) (hd : Dom adj d)
    (hdi : Function.Injective d) (hind : Indep adj d) (hnc : ¬ Colorable adj 4)
    {i j : Fin 4} (hij : i≠j) {u z : Fin n}
    (hu : UniqueClass adj d (single i) u) (hz : UniqueClass adj d (single j) z)
    (hprofile : ∀ m,count adj d m=baseTwo i j m) : Colorable adj 4 := by
  apply residual_three_color hs ht hd hind i u (fun _ => false)
  · intro v w hv hw hvw
    exact False.elim (ht z v w
      (two_residual_neighbor hs hi ht hd hdi hind hnc hij hu hz hprofile hv)
      (two_residual_neighbor hs hi ht hd hdi hind hnc hij hu hz hprofile hw) hvw)
  · intros; rfl

/-- Full lower bound: every triangle-free finite simple graph on at most 22
    vertices with a dominating set enumerated injectively by Fin 4 is
    4-colorable. No structural hypotheses are assumed beyond these. -/
theorem at_most_22_colorable {n : Nat} (adj : Adj (Fin n)) (d : Fin 4 → Fin n)
    (hs : Symm adj) (hi : Irrefl adj) (ht : TriangleFree adj) (hd : Dom adj d)
    (hdi : Function.Injective d) (hn : n≤22) : Colorable adj 4 := by
  classical
  apply Classical.byContradiction
  intro hnc
  have hind := anchors_independent hs hi ht hd hnc
  obtain ⟨i,hi1⟩ := exists_unique_singleton hs hi ht hd hdi hind hnc hn
  obtain ⟨u,huo,hup⟩ := all_patterns hs hi ht hd hind hnc (single i) (single_ne_zero i)
  have hu := count_one_unique (single_ne_zero i) hi1 (show Class adj d (single i) u from ⟨huo,hup⟩)
  by_cases hj : ∃ j : Fin 4, j≠i ∧ count adj d (single j)=1
  · obtain ⟨j,hji,hj1⟩ := hj
    obtain ⟨z,hzo,hzp⟩ := all_patterns hs hi ht hd hind hnc (single j) (single_ne_zero j)
    have hz := count_one_unique (single_ne_zero j) hj1 (show Class adj d (single j) z from ⟨hzo,hzp⟩)
    have hprof := two_profile hs hi ht hd hdi hind hnc hn (Ne.symm hji) hu hz
    exact hnc (two_profile_color hs hi ht hd hdi hind hnc (Ne.symm hji) hu hz hprof)
  · have hother : ∀ j : Fin 4, j≠i → count adj d (single j)≠1 := fun j hji hc => hj ⟨j,hji,hc⟩
    have hprof := one_profile hs hi ht hd hdi hind hnc hn i hother
    exact hnc (one_profile_color hs hi ht hd hdi hind hnc hu hprof)

theorem order_lower_bound {n : Nat} (adj : Adj (Fin n)) (d : Fin 4 → Fin n)
    (hs : Symm adj) (hi : Irrefl adj) (ht : TriangleFree adj) (hd : Dom adj d)
    (hdi : Function.Injective d) (hnc : ¬ Colorable adj 4) : 23≤n := by
  by_cases h : 23≤n
  · exact h
  · exact False.elim (hnc (at_most_22_colorable adj d hs hi ht hd hdi (by omega)))

#print axioms pattern_escape
#print axioms all_patterns
#print axioms supported_extension
#print axioms pair_edge
#print axioms exchange_neighbor
#print axioms count_partition
#print axioms one_profile
#print axioms two_profile
#print axioms one_residual_type
#print axioms two_residual_neighbor
#print axioms small_bipartite
#print axioms residual_three_color
#print axioms at_most_22_colorable
#print axioms order_lower_bound

end Extremal112
