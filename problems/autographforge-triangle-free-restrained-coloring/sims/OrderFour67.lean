import ExtremalPalette67

namespace OrderFour67
open Pattern67 Extremal67

-- All 16 masks, including mask zero for the anchors.
def bit (m : Fin 16) (i : Fin 4) : Bool := m.val.testBit i.val

def single (i : Fin 4) : Fin 16 := ⟨2^i.val, by have := i.isLt; have : 2^i.val ≤ 2^3 := Nat.pow_le_pow_right (by decide) (by omega); omega⟩

theorem single_bit : ∀ i j : Fin 4, bit (single i) j = decide (j = i) := by decide

def encode (a b c d : Bool) : Fin 16 :=
  ⟨(if a then 1 else 0)+(if b then 2 else 0)+(if c then 4 else 0)+(if d then 8 else 0), by
    cases a <;> cases b <;> cases c <;> cases d <;> decide⟩

theorem encode_bit : ∀ (a b c d : Bool) (i : Fin 4), bit (encode a b c d) i =
    (if i=0 then a else if i=1 then b else if i=2 then c else d) := by decide

theorem fin4_cases : ∀ i : Fin 4, i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by decide

noncomputable def mask {V : Type} (adj : Graph V) (d : Fin 4 → V) (v : V) : Fin 16 := by
  classical
  exact encode (decide (adj v (d 0))) (decide (adj v (d 1)))
    (decide (adj v (d 2))) (decide (adj v (d 3)))

theorem mask_spec {V : Type} (adj : Graph V) (d : Fin 4 → V) (v : V) (i : Fin 4) :
    adj v (d i) ↔ bit (mask adj d v) i = true := by
  classical
  unfold mask
  rw [encode_bit]
  rcases fin4_cases i with h|h|h|h <;> subst i <;> simp

theorem mask_eq_iff {V : Type} (adj : Graph V) (d : Fin 4 → V) (v : V) (m : Fin 16) :
    mask adj d v = m ↔ ∀ i, adj v (d i) ↔ bit m i = true := by
  constructor
  · intro h i
    rw [←h]
    exact mask_spec adj d v i
  · intro h
    apply mask_inj (k:=4)
    intro i
    have hb := (mask_spec adj d v i).symm.trans (h i)
    change (bit (mask adj d v) i) = bit m i
    cases h1 : bit (mask adj d v) i <;> cases h2 : bit m i <;> simp_all

theorem mask0_anchor {V : Type} (adj : Graph V) (d : Fin 4 → V)
    (indep : Indep adj d) (dom : Dom adj d) (v : V) :
    mask adj d v = 0 ↔ ∃ i, d i = v := by
  classical
  constructor
  · intro h
    apply Classical.byContradiction
    intro hn
    obtain ⟨i,hi⟩ := dom v (fun j hj => hn ⟨j,hj⟩)
    have hb := ((mask_eq_iff adj d v 0).mp h i).mp hi
    have hz : bit 0 i = false := by simp [bit]
    rw [hz] at hb
    contradiction
  · rintro ⟨i,hi⟩
    apply (mask_eq_iff adj d v 0).mpr
    intro j
    have hz : bit 0 j = false := by simp [bit]
    rw [hz]
    simp only [Bool.false_eq_true, iff_false]
    exact hi ▸ indep i j

theorem private_mask {V : Type} (adj : Graph V) (d : Fin 4 → V)
    (indep : Indep adj d) (i : Fin 4) (v : V) :
    Private adj d i v ↔ mask adj d v = single i := by
  constructor
  · intro h
    apply (mask_eq_iff adj d v (single i)).mpr
    intro j
    rw [single_bit]
    simpa using h.2 j
  · intro h
    have hp : ∀ j, adj v (d j) ↔ j=i := by
      intro j
      have hh := (mask_eq_iff adj d v (single i)).mp h j
      rw [single_bit] at hh
      simpa using hh
    refine ⟨?_,hp⟩
    intro j hj
    exact indep j i (hj.symm ▸ (hp i).mpr rfl)

noncomputable def cls {n : Nat} (adj : Graph (Fin n)) (d : Fin 4 → Fin n) (m : Fin 16) : List (Fin n) :=
  (List.finRange n).filter (fun v => decide (mask adj d v = m))

noncomputable def card {n : Nat} (adj : Graph (Fin n)) (d : Fin 4 → Fin n) (m : Fin 16) : Nat :=
  (cls adj d m).length

theorem mem_cls {n : Nat} (adj : Graph (Fin n)) (d : Fin 4 → Fin n) (m : Fin 16) (v : Fin n) :
    v ∈ cls adj d m ↔ mask adj d v = m := by
  simp [cls,List.mem_finRange]

theorem cls_nodup {n : Nat} (adj : Graph (Fin n)) (d : Fin 4 → Fin n) (m : Fin 16) :
    (cls adj d m).Nodup := (List.filter_sublist).nodup (List.nodup_finRange n)

theorem card0 {n : Nat} (adj : Graph (Fin n)) (d : Fin 4 → Fin n)
    (dinj : Function.Injective d) (indep : Indep adj d) (dom : Dom adj d) : card adj d 0 = 4 := by
  have sub1 : cls adj d 0 ⊆ List.ofFn d := by
    intro v hv
    exact List.mem_ofFn.mpr ((mask0_anchor adj d indep dom v).mp ((mem_cls adj d 0 v).mp hv))
  have sub2 : List.ofFn d ⊆ cls adj d 0 := by
    intro v hv
    exact (mem_cls adj d 0 v).mpr ((mask0_anchor adj d indep dom v).mpr (List.mem_ofFn.mp hv))
  have h1 := (cls_nodup adj d 0).length_le_of_subset sub1
  have h2 := (ofFn_nodup d dinj).length_le_of_subset sub2
  simp only [List.length_ofFn] at h1 h2
  unfold card
  omega

theorem card_pos {n : Nat} (adj : Graph (Fin n)) (d : Fin 4 → Fin n)
    (symm : ∀ u v, adj u v → adj v u)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (dinj : Function.Injective d) (indep : Indep adj d) (dom : Dom adj d)
    (noColor : ¬ Colorable adj 4) (m : Fin 16) (hm : m ≠ 0) : 0 < card adj d m := by
  have hne : ∃ i : Fin 4, bit m i = true := mask_nonempty (k:=4) m (fun h => hm (Fin.ext h))
  obtain ⟨v,hv⟩ := all_patterns adj d symm tri dinj indep dom noColor _ hne
  have he := (mask_eq_iff adj d v m).mpr hv.2
  exact List.length_pos_of_mem ((mem_cls adj d m v).mpr he)

theorem card_two_ge {n : Nat} (adj : Graph (Fin n)) (d : Fin 4 → Fin n) (m : Fin 16)
    (u v : Fin n) (hne : u ≠ v) (hu : mask adj d u = m) (hv : mask adj d v = m) :
    2 ≤ card adj d m := by
  have nd : ([u,v] : List (Fin n)).Nodup := by simp [hne]
  have sub : [u,v] ⊆ cls adj d m := by
    intro a ha
    have hh : a = u ∨ a = v := by simpa using ha
    rcases hh with h|h <;> subst a
    · exact (mem_cls adj d m u).mpr hu
    · exact (mem_cls adj d m v).mpr hv
  exact nd.length_le_of_subset sub

theorem card_one {n : Nat} (adj : Graph (Fin n)) (d : Fin 4 → Fin n) (m : Fin 16)
    (h : card adj d m = 1) : ∃ u, ∀ v, mask adj d v = m ↔ v = u := by
  obtain ⟨u,hu⟩ := List.length_eq_one_iff.mp h
  exact ⟨u,fun v => by rw [←mem_cls,hu]; simp⟩

theorem card_two {n : Nat} (adj : Graph (Fin n)) (d : Fin 4 → Fin n) (m : Fin 16)
    (h : card adj d m = 2) : ∃ u v, u ≠ v ∧ ∀ w, mask adj d w = m ↔ w = u ∨ w = v := by
  have hh : (cls adj d m).length = 2 := h
  cases he : cls adj d m with
  | nil => simp [he] at hh
  | cons u l =>
    rw [he,List.length_cons] at hh
    have hlen : l.length = 1 := by omega
    obtain ⟨v,hv⟩ := List.length_eq_one_iff.mp hlen
    have nd := cls_nodup adj d m
    rw [he,hv] at nd
    refine ⟨u,v,by simpa using nd,?_⟩
    intro w
    rw [←mem_cls,he,hv]
    simp

def sum16 (f : Fin 16 → Nat) : Nat :=
  f 0+f 1+f 2+f 3+f 4+f 5+f 6+f 7+f 8+f 9+f 10+f 11+f 12+f 13+f 14+f 15

theorem onehot : ∀ a : Fin 16, sum16 (fun j => if a=j then 1 else 0) = 1 := by decide

theorem count_partition16 {V : Type} (f : V → Fin 16) (l : List V) :
    sum16 (fun j => l.countP (fun v => decide (f v=j))) = l.length := by
  induction l with
  | nil => simp [sum16]
  | cons a l ih =>
    have h := onehot (f a)
    simp only [sum16,List.countP_cons,decide_eq_true_eq,List.length_cons] at *
    omega

theorem sum_card {n : Nat} (adj : Graph (Fin n)) (d : Fin 4 → Fin n) : sum16 (card adj d) = n := by
  have h := count_partition16 (mask adj d) (List.finRange n)
  simp only [List.countP_eq_length_filter,List.length_finRange] at h
  exact h

-- All patterns not containing either of two unique private anchors have at
-- least two vertices: they have neighbors at opposite ends of a fixed edge.
theorem two_unique_multiplicity {n : Nat} (adj : Graph (Fin n)) (d : Fin 4 → Fin n)
    (symm : ∀ u v, adj u v → adj v u) (irrefl : ∀ v, ¬ adj v v)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (dinj : Function.Injective d) (indep : Indep adj d) (dom : Dom adj d)
    (noColor : ¬ Colorable adj 4) (i j : Fin 4) (hij : i ≠ j)
    (u v : Fin n) (hu : Private adj d i u) (hv : Private adj d j v)
    (uu : ∀ x, Private adj d i x → x=u) (uv : ∀ x, Private adj d j x → x=v)
    (m : Fin 16) (hm : m ≠ 0) (hmi : bit m i = false) (hmj : bit m j = false) :
    2 ≤ card adj d m := by
  obtain ⟨x,y,hx,hy,hxy⟩ := pair_edge adj d symm tri indep dom noColor i j hij
  have huv : adj u v := by rw [←uu x hx,←uv y hy]; exact hxy
  have hne : ∃ a : Fin 4, bit m a = true := mask_nonempty (k:=4) m (fun h => hm (Fin.ext h))
  obtain ⟨a,ha,haa⟩ := unique_private_neighbors adj d symm irrefl tri dinj indep dom noColor i u hu uu _ hne (by simp [hmi])
  obtain ⟨b,hb,hbb⟩ := unique_private_neighbors adj d symm irrefl tri dinj indep dom noColor j v hv uv _ hne (by simp [hmj])
  exact card_two_ge adj d m a b (fun h => tri u v a huv haa (h.symm ▸ hbb))
    ((mask_eq_iff adj d a m).mpr ha.2) ((mask_eq_iff adj d b m).mpr hb.2)

-- Unique/two-point classes, now in terms of actual graph vertices.
theorem card_of_unique {n : Nat} (adj : Graph (Fin n)) (d : Fin 4 → Fin n) (m : Fin 16)
    (u : Fin n) (hu : mask adj d u = m) (uniq : ∀ v, mask adj d v = m → v = u) :
    card adj d m = 1 := by
  have sub : cls adj d m ⊆ [u] := by
    intro v hv
    have he := uniq v ((mem_cls adj d m v).mp hv)
    simp [he]
  have h1 := (cls_nodup adj d m).length_le_of_subset sub
  have h2 := List.length_pos_of_mem ((mem_cls adj d m u).mpr hu)
  change card adj d m ≤ 1 at h1
  change 0 < card adj d m at h2
  omega

theorem two_exact {n : Nat} (adj : Graph (Fin n)) (d : Fin 4 → Fin n) (m : Fin 16)
    (h : card adj d m = 2) (u v : Fin n) (hne : u ≠ v)
    (hu : mask adj d u = m) (hv : mask adj d v = m) :
    ∀ w, mask adj d w = m → w = u ∨ w = v := by
  obtain ⟨a,b,hab,hall⟩ := card_two adj d m h
  intro w hw
  rcases (hall u).mp hu with h1|h1 <;> rcases (hall v).mp hv with h2|h2
  · exact False.elim (hne (h1.trans h2.symm))
  · simpa [h1,h2] using (hall w).mp hw
  · have hh := (hall w).mp hw
    rw [h1,h2]
    exact hh.symm
  · exact False.elim (hne (h1.trans h2.symm))

theorem budget_two (f : Fin 16 → Nat) (hs : sum16 f ≤ 22) (h0 : f 0 = 4)
    (hp : ∀ m, m ≠ 0 → 0 < f m) (h4 : 2 ≤ f 4) (h8 : 2 ≤ f 8) (h12 : 2 ≤ f 12) :
    f 3 = 1 ∧ f 4 = 2 ∧ f 8 = 2 := by
  have h1 := hp 1 (by decide)
  have h2 := hp 2 (by decide)
  have h3 := hp 3 (by decide)
  have h5 := hp 5 (by decide)
  have h6 := hp 6 (by decide)
  have h7 := hp 7 (by decide)
  have h9 := hp 9 (by decide)
  have h10 := hp 10 (by decide)
  have h11 := hp 11 (by decide)
  have h13 := hp 13 (by decide)
  have h14 := hp 14 (by decide)
  have h15 := hp 15 (by decide)
  unfold sum16 at hs
  omega

-- Re-enumeration transports the graph predicates and private classes.
theorem relabel {V : Type} (adj : Graph V) (d : Fin 4 → V)
    (dinj : Function.Injective d) (indep : Indep adj d) (dom : Dom adj d)
    (e : Fin 4 → Fin 4) (ei : Function.Injective e) (es : Function.Surjective e) :
    Function.Injective (d ∘ e) ∧ Indep adj (d ∘ e) ∧ Dom adj (d ∘ e) ∧
      ∀ i v, Private adj (d ∘ e) i v ↔ Private adj d (e i) v := by
  have out : ∀ v, Outside (d ∘ e) v ↔ Outside d v := by
    intro v
    constructor
    · intro h i
      obtain ⟨j,hj⟩ := es i
      have hh := h j
      change d (e j) ≠ v at hh
      rwa [hj] at hh
    · intro h i
      exact h (e i)
  refine ⟨fun _ _ h => ei (dinj h),fun i j => indep (e i) (e j),?_,?_⟩
  · intro v hv
    obtain ⟨i,hi⟩ := dom v ((out v).mp hv)
    obtain ⟨j,hj⟩ := es i
    exact ⟨j,by change adj v (d (e j)); rwa [hj]⟩
  · intro i v
    constructor
    · intro h
      refine ⟨(out v).mp h.1,?_⟩
      intro a
      obtain ⟨b,hb⟩ := es a
      have he := h.2 b
      change (adj v (d (e b)) ↔ b=i) at he
      rw [←hb]
      exact he.trans ⟨fun h => h ▸ rfl,fun h => ei h⟩
    · intro h
      refine ⟨(out v).mpr h.1,?_⟩
      intro a
      exact (h.2 (e a)).trans ⟨fun h => ei h,fun h => h ▸ rfl⟩

def transposition (a b x : Fin 4) : Fin 4 := if x=a then b else if x=b then a else x

def permPair (a b x : Fin 4) : Fin 4 :=
  transposition 0 a (transposition 1 (transposition 0 a b) x)

theorem permPair_inj : ∀ a b, Function.Injective (permPair a b) := by unfold Function.Injective; decide
theorem permPair_surj : ∀ a b, Function.Surjective (permPair a b) := by unfold Function.Surjective; decide
theorem permPair_spec : ∀ a b, a ≠ b → permPair a b 0 = a ∧ permPair a b 1 = b := by decide

theorem unique_card_private {n : Nat} (adj : Graph (Fin n)) (d : Fin 4 → Fin n)
    (indep : Indep adj d) (i : Fin 4) :
    card adj d (single i) = 1 ↔ ∃ u, Private adj d i u ∧ ∀ v, Private adj d i v → v=u := by
  constructor
  · intro h
    obtain ⟨u,hu⟩ := card_one adj d (single i) h
    exact ⟨u,(private_mask adj d indep i u).mpr ((hu u).mpr rfl),
      fun v hv => (hu v).mp ((private_mask adj d indep i v).mp hv)⟩
  · rintro ⟨u,hu,uniq⟩
    exact card_of_unique adj d (single i) u ((private_mask adj d indep i u).mp hu)
      (fun v hv => uniq v ((private_mask adj d indep i v).mpr hv))

-- If the supported triple were bipartite outside its anchors, the global
-- extension lemma would give four colors. The following finite color-case
-- lemma describes that explicit bipartite coloring.
def triColor (m : Fin 16) (a z : Bool) : Fin 3 :=
  if m=0 then 2 else if m=1 then 0 else if m=2 then 1 else if m=3 then
    (if z then 0 else 1) else if m=4 then (if a then 1 else 0) else if m=5 then 0 else if m=6 then 1 else 0

def Disjoint (m q : Fin 16) : Prop := ∀ i : Fin 4, ¬ (bit m i = true ∧ bit q i = true)

theorem tri_bad : ∀ (m q : Fin 16) (a b z : Bool), m.val ≤ q.val → q.val < 8 →
    Disjoint m q → triColor m a z = triColor q b z →
    (m=0 ∧ q=0) ∨ (m=1 ∧ q=4 ∧ b=false) ∨ (m=2 ∧ q=4 ∧ b=true) ∨
    (m=3 ∧ q=4 ∧ b≠z) := by unfold Disjoint; decide

theorem bit3_bound : ∀ m : Fin 16, bit m 3 = false → m.val < 8 := by decide

theorem edge_disjoint {V : Type} (adj : Graph V) (d : Fin 4 → V)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    {u v : V} (h : adj u v) : Disjoint (mask adj d u) (mask adj d v) := by
  intro i hi
  exact tri u v (d i) h ((mask_spec adj d u i).mpr hi.1) ((mask_spec adj d v i).mpr hi.2)

theorem small_mask_bound {V : Type} (adj : Graph V) (d : Fin 4 → V)
    (indep : Indep adj d) (dom : Dom adj d) {v : V} (h : Small adj d 3 v) :
    (mask adj d v).val < 8 := by
  rcases h with ⟨i,hi,he⟩ | ⟨_,hs⟩
  · rw [(mask0_anchor adj d indep dom v).mpr ⟨i,he⟩]
    decide
  · apply bit3_bound
    cases he : bit (mask adj d v) 3
    · rfl
    · have hlt := hs 3 ((mask_spec adj d v 3).mpr he)
      exact False.elim ((by decide : ¬ (3:Fin 4).val < 3) hlt)

-- With a,b unique and exactly two c-vertices, the unique ab-pattern vertex
-- must see both c-vertices; otherwise the explicit supported triple coloring works.
theorem complete_to_two {n : Nat} (adj : Graph (Fin n)) (d : Fin 4 → Fin n)
    (symm : ∀ u v, adj u v → adj v u) (irrefl : ∀ v, ¬ adj v v)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (dinj : Function.Injective d) (indep : Indep adj d) (dom : Dom adj d)
    (noColor : ¬ Colorable adj 4) (h1 : card adj d 1 = 1) (h2 : card adj d 2 = 1)
    (h3 : card adj d 3 = 1) (h4 : card adj d 4 = 2) (x : Fin n) (hx : mask adj d x = 3) :
    ∀ w, Private adj d 2 w → adj x w := by
  classical
  obtain ⟨u,hu,uu⟩ := (unique_card_private adj d indep 0).mp h1
  obtain ⟨v,hv,uv⟩ := (unique_card_private adj d indep 1).mp h2
  obtain ⟨p,q,hp,hq,hpq⟩ := pair_edge adj d symm tri indep dom noColor 0 1 (by decide)
  have huv : adj u v := by rw [←uu p hp,←uv q hq]; exact hpq
  obtain ⟨w0,hw0,ha⟩ := unique_private_neighbors adj d symm irrefl tri dinj indep dom noColor 0 u hu uu
    (fun j => j=(2:Fin 4)) ⟨2,rfl⟩ (by decide)
  obtain ⟨w1,hw1,hb⟩ := unique_private_neighbors adj d symm irrefl tri dinj indep dom noColor 1 v hv uv
    (fun j => j=(2:Fin 4)) ⟨2,rfl⟩ (by decide)
  have hne : w0 ≠ w1 := fun h => tri u v w0 huv ha (h.symm ▸ hb)
  have hw0m : mask adj d w0 = 4 := (private_mask adj d indep 2 w0).mp hw0
  have hw1m : mask adj d w1 = 4 := (private_mask adj d indep 2 w1).mp hw1
  have hall := two_exact adj d 4 h4 w0 w1 hne hw0m hw1m
  have hna : ¬ adj u w1 := fun h => tri u v w1 huv h hb
  obtain ⟨x',hx'⟩ := card_one adj d 3 h3
  have ux : ∀ y, mask adj d y = 3 → y=x := fun y hy => ((hx' y).mp hy).trans ((hx' x).mp hx).symm
  have both : adj x w0 ∧ adj x w1 := by
    apply Classical.byContradiction
    intro hn
    let z := decide (adj x w0)
    let g : Fin n → Fin 3 := fun t => triColor (mask adj d t) (decide (adj u t)) z
    have ordered : ∀ p q, Small adj d 3 p → Small adj d 3 q → adj p q →
        (mask adj d p).val ≤ (mask adj d q).val → g p ≠ g q := by
      intro p q hp hq he hle heq
      have hbad := tri_bad (mask adj d p) (mask adj d q) (decide (adj u p)) (decide (adj u q)) z
        hle (small_mask_bound adj d indep dom hq) (edge_disjoint adj d tri he) heq
      rcases hbad with ⟨hm,hq0⟩ | ⟨hm,hq4,hb'⟩ | ⟨hm,hq4,hb'⟩ | ⟨hm,hq4,hb'⟩
      · obtain ⟨i,hi⟩ := (mask0_anchor adj d indep dom p).mp hm
        obtain ⟨j,hj⟩ := (mask0_anchor adj d indep dom q).mp hq0
        exact indep i j (hi.symm ▸ hj.symm ▸ he)
      · have pe : p=u := uu p ((private_mask adj d indep 0 p).mpr hm)
        have hbad' : ¬ adj u q := by simpa using hb'
        exact hbad' (pe ▸ he)
      · have pe : p=v := uv p ((private_mask adj d indep 1 p).mpr hm)
        exact tri u v q huv (of_decide_eq_true hb') (pe ▸ he)
      · have pe : p=x := ux p hm
        have he' : adj x q := pe ▸ he
        rcases hall q hq4 with h|h
        · subst q
          have hz : z=true := decide_eq_true he'
          exact hb' ((decide_eq_true ha).trans hz.symm)
        · subst q
          have hz : z=true := by
            cases hzz : z
            · have hf : decide (adj u w1) = false := decide_eq_false hna
              exact False.elim (hb' (hf.trans hzz.symm))
            · rfl
          exact hn ⟨of_decide_eq_true hz,he'⟩
    apply noColor
    apply hereditary_extension (m:=3) (by decide) (by decide) adj d symm tri indep g
    intro p q hp hq he
    by_cases hle : (mask adj d p).val ≤ (mask adj d q).val
    · exact ordered p q hp hq he hle
    · exact Ne.symm (ordered q p hq hp (symm _ _ he) (by omega))
  intro w hw
  rcases hall w ((private_mask adj d indep 2 w).mp hw) with h|h
  · exact h.symm ▸ both.1
  · exact h.symm ▸ both.2

#print axioms mask_eq_iff
#print axioms card0
#print axioms card_pos
#print axioms sum_card
#print axioms two_unique_multiplicity
#print axioms relabel
#print axioms complete_to_two
end OrderFour67
