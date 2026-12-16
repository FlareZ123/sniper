import ShadowGap59

/-! Graph-level low-cost and half-domination lemmas for the bipartite case.
The matching theorem uses a supplied perfect matching; ShadowGap59Hall
constructs that matching from the graph hypotheses in the kernel. -/
namespace ShadowGap59
open Classical
noncomputable section
local instance (p : Prop) : Decidable p := Classical.propDecidable p

theorem bool_eq_of_ne_same {a b c : Bool} (ha : a ≠ c) (hb : b ≠ c) : a = b := by
  cases a <;> cases b <;> cases c <;> simp_all

theorem card_triple {n} {a b c : Fin n} (hab : a ≠ b) (hac : a ≠ c)
    (hbc : b ≠ c) : card (fun x => x = a ∨ x = b ∨ x = c) = 3 := by
  rw [card_disjoint (P := fun x => x = a) (Q := fun x => x = b ∨ x = c)
    (fun x hx => by
      rcases hx.2 with h | h
      · exact hab (hx.1.symm.trans h)
      · exact hac (hx.1.symm.trans h)), card_singleton, card_pair hbc]

theorem card_three_only {n} {D : VSet n} {a b c : Fin n} (ha : D a) (hb : D b) (hc : D c)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) (hcard : card D ≤ 3) :
    ∀ x, D x → x = a ∨ x = b ∨ x = c := by
  intro x hx
  apply Classical.byContradiction
  intro hn
  have hdis : ∀ z, ¬ ((z = a ∨ z = b ∨ z = c) ∧ z = x) := by
    intro z hz
    exact hn (hz.2 ▸ hz.1)
  have he : card (fun z => (z = a ∨ z = b ∨ z = c) ∨ z = x) = 4 := by
    rw [card_disjoint hdis,card_triple hab hac hbc,card_singleton]
  have hm := card_mono (P := fun z => (z = a ∨ z = b ∨ z = c) ∨ z = x)
    (Q := D) (fun z hz => by
      rcases hz with (h | h | h) | h <;> subst z <;> assumption)
  omega

namespace Graph
variable {n : Nat} (G : Graph n)

def shadowed (D : VSet n) (v : Fin n) : Prop :=
  D v ∧ ∀ w, ¬ G.outside D v w
def bipartite (col : Fin n → Bool) : Prop :=
  ∀ ⦃v w⦄, G.adj v w → col v ≠ col w
def erase (D : VSet n) (v : Fin n) : VSet n := fun x => D x ∧ x ≠ v

theorem shadow_contains_neighbors {D : VSet n} {v w} (hv : G.shadowed D v) (hw : G.adj v w) :
    D w := by
  apply Classical.byContradiction
  intro h
  exact hv.2 w ⟨hw,h⟩

theorem leaf_not_support {E : VSet n} (hE : G.shadowless E) {v} (hl : G.leaf v) :
    ¬ G.support v := by
  intro hs
  exact G.leaves_outside hE v hl (G.supports_forced (G.shadowless_cert hE) v hs)

-- A shadowed vertex can be deleted if it has no shadowed neighbor.
theorem erase_shadow {D E : VSet n} (hD : G.certified D) (hE : G.shadowless E)
    {v} (hv : G.shadowed D v) (hn : ∀ w, G.adj v w → ¬ G.shadowed D w) :
    G.certified (erase D v) := by
  constructor
  · intro x
    by_cases hxd : D x
    · by_cases hxe : x = v
      · subst x
        obtain ⟨w,hw⟩ := G.has_neighbor hE v
        exact Or.inr ⟨w,⟨G.shadow_contains_neighbors hv hw,fun h => G.loopless v (h ▸ hw)⟩,hw⟩
      · exact Or.inl ⟨hxd,hxe⟩
    · obtain h | ⟨w,hw,ha⟩ := hD.1 x
      · exact False.elim (hxd h)
      · have hwv : w ≠ v := by
          intro h
          subst w
          exact hxd (G.shadow_contains_neighbors hv (G.symm ha))
        exact Or.inr ⟨w,⟨hw,hwv⟩,ha⟩
  · intro x hx
    obtain hz | ht := hD.2 x hx.1
    · left
      intro w hw
      have hdw := G.shadow_contains_neighbors (D := D) (v := x) (w := w) ⟨hx.1,hz⟩ hw.1
      have hwv : w ≠ v := by
        intro h
        subst w
        exact hn x (G.symm hw.1) ⟨hx.1,hz⟩
      exact hw.2 ⟨hdw,hwv⟩
    · right
      exact G.twoOut_antitone (fun z hz => hz.1) ht

theorem shadow_edge_of_minimal {D E : VSet n} (hD : G.minimalCert D)
    (hE : G.shadowless E) (hn : ¬ G.shadowless D) :
    ∃ v w, G.adj v w ∧ G.shadowed D v ∧ G.shadowed D w := by
  have hex : ∃ v, G.shadowed D v := by
    apply Classical.byContradiction
    intro h
    apply hn
    refine ⟨hD.1.1,?_⟩
    intro v hv
    obtain hz | ht := hD.1.2 v hv
    · exact False.elim (h ⟨v,hv,hz⟩)
    · exact ht
  obtain ⟨v,hv⟩ := hex
  apply Classical.byContradiction
  intro h
  have hn' : ∀ w, G.adj v w → ¬ G.shadowed D w :=
    fun w hw hs => h ⟨v,w,hw,hv,hs⟩
  have hc := hD.2 _ (G.erase_shadow hD.1 hE hv hn')
  have hd := card_drop hv.1
  unfold erase at hc
  omega

-- In a bipartite graph, the neighborhoods of adjacent vertices are disjoint.
-- If an adjacent shadowed pair has no leaf, its two neighborhoods account
-- for at least four selected vertices.
theorem small_shadow_edge_has_leaf {D : VSet n} {col : Fin n → Bool} (hb : G.bipartite col)
    {v w} (ha : G.adj v w) (hv : G.shadowed D v) (hw : G.shadowed D w)
    (hs : card D ≤ 3) : G.leaf v ∨ G.leaf w := by
  by_cases hlv : G.leaf v
  · exact Or.inl hlv
  by_cases hlw : G.leaf w
  · exact Or.inr hlw
  have hnv : ∃ x, G.adj v x ∧ x ≠ w := by
    apply Classical.byContradiction
    intro h
    apply hlv
    refine ⟨w,ha,?_⟩
    intro x hx
    apply Classical.byContradiction
    intro hn
    exact h ⟨x,hx,hn⟩
  have hnw : ∃ y, G.adj w y ∧ y ≠ v := by
    apply Classical.byContradiction
    intro h
    apply hlw
    refine ⟨v,G.symm ha,?_⟩
    intro y hy
    apply Classical.byContradiction
    intro hn
    exact h ⟨y,hy,hn⟩
  obtain ⟨x,hx,hxw⟩ := hnv
  obtain ⟨y,hy,hyv⟩ := hnw
  have hc1 := two_points_le (P := G.adj v) hx ha hxw
  have hc2 := two_points_le (P := G.adj w) hy (G.symm ha) hyv
  have hdis : ∀ z, ¬ (G.adj v z ∧ G.adj w z) := by
    intro z hz
    exact hb ha (bool_eq_of_ne_same (hb hz.1) (hb hz.2))
  have hsum := card_disjoint hdis
  have hm := card_mono (P := fun z => G.adj v z ∨ G.adj w z) (Q := D)
    (fun z hz => by
      rcases hz with h | h
      · exact G.shadow_contains_neighbors hv h
      · exact G.shadow_contains_neighbors hw h)
  omega

theorem small_shadow_leaf_edge_impossible {D E : VSet n} {col : Fin n → Bool}
    (hD : G.minimalCert D) (hE : G.shadowless E) (hb : G.bipartite col)
    (hc : card D ≤ 3) {l s : Fin n} (hl : G.leaf l) (ha : G.adj l s)
    (hsl : G.shadowed D l) (hss : G.shadowed D s) : False := by
  have hs : G.support s := ⟨l,hl,G.symm ha⟩
  have hlns := G.leaf_not_support hE hl
  obtain ⟨a,b,ha',hb',hab⟩ := G.support_lit hE s hs
  have hp : ∃ p, G.adj s p ∧ ¬ G.support p ∧ p ≠ l := by
    by_cases he : a = l
    · exact ⟨b,hb'.1,hb'.2,fun h => hab (he.trans h.symm)⟩
    · exact ⟨a,ha'.1,ha'.2,he⟩
  obtain ⟨p,hsp,hpns,hpl⟩ := hp
  have hpd := G.shadow_contains_neighbors hss hsp
  have hls : l ≠ s := fun h => G.loopless s (h ▸ ha)
  have hps : p ≠ s := fun h => G.loopless s (h ▸ hsp)
  have only := card_three_only hsl.1 hss.1 hpd hls hpl.symm hps.symm hc
  have hcp : col l = col p := bool_eq_of_ne_same (hb ha) (hb (G.symm hsp))
  have out_adj : ∀ x, ¬ D x → G.adj x p := by
    intro x hx
    obtain h | ⟨w,hw,haw⟩ := hD.1.1 x
    · exact False.elim (hx h)
    · rcases only w hw with he | he | he
      · subst w
        exact False.elim (hx (G.shadow_contains_neighbors hsl (G.symm haw)))
      · subst w
        exact False.elim (hx (G.shadow_contains_neighbors hss (G.symm haw)))
      · exact he ▸ haw
  have allD : ∀ x, D x := by
    intro x
    apply Classical.byContradiction
    intro hx
    have hxp := out_adj x hx
    have hxcol : col x = col s := bool_eq_of_ne_same (hb hxp) (hb hsp)
    have hleaf : G.leaf x := by
      refine ⟨p,hxp,?_⟩
      intro y hxy
      have hyD : D y := by
        apply Classical.byContradiction
        intro hy
        exact hb hxy (bool_eq_of_ne_same (hb hxp) (hb (out_adj y hy)))
      rcases only y hyD with he | he | he
      · subst y
        have hxs : x = s := G.leaf_unique hl (G.symm hxy) ha
        exact False.elim (hx (hxs.symm ▸ hss.1))
      · subst y
        exact False.elim (hb hxy hxcol)
      · exact he
    exact hpns ⟨x,hleaf,G.symm hxp⟩
  have Sdom : G.dominates G.support := by
    intro x
    rcases only x (allD x) with he | he | he
    · exact Or.inr ⟨s,hs,he.symm ▸ ha⟩
    · exact Or.inl (he.symm ▸ hs)
    · exact Or.inr ⟨s,hs,he.symm ▸ G.symm hsp⟩
  have Sshadow : G.shadowless G.support := ⟨Sdom,G.support_lit hE⟩
  have hmin := hD.2 _ (G.shadowless_cert Sshadow)
  have hdif := card_diff (G.supports_forced hD.1)
  have hpos := card_pos (P := fun x => D x ∧ ¬ G.support x) ⟨hsl.1,hlns⟩
  omega

-- Every minimum certified set of cardinality at most three is shadowless
-- in every bipartite graph that admits any shadowless set.
theorem bip_small_minimum_shadowless {D E : VSet n} {col : Fin n → Bool}
    (hD : G.minimalCert D) (hE : G.shadowless E) (hb : G.bipartite col)
    (hc : card D ≤ 3) : G.shadowless D := by
  apply Classical.byContradiction
  intro hn
  obtain ⟨v,w,ha,hv,hw⟩ := G.shadow_edge_of_minimal hD hE hn
  obtain hl | hl := G.small_shadow_edge_has_leaf hb ha hv hw hc
  · exact G.small_shadow_leaf_edge_impossible hD hE hb hc hl ha hv hw
  · exact G.small_shadow_leaf_edge_impossible hD hE hb hc hl (G.symm ha) hw hv

theorem bip_positive_gap_cost {D E : VSet n} {col : Fin n → Bool}
    (hD : G.minimalCert D) (hE : G.minimalShadowless E)
    (hb : G.bipartite col) (hgap : card D < card E) : 4 ≤ card D := by
  apply Classical.byContradiction
  intro hn
  have hs := G.bip_small_minimum_shadowless hD hE.1 hb (by omega)
  have hq := hE.2 D hs
  omega


-- The ordinary-domination equality case in a bipartite graph.
def minDom (D : VSet n) : Prop :=
  G.dominates D ∧ ∀ E, G.dominates E → card D ≤ card E
def side (col : Fin n → Bool) (b : Bool) : VSet n :=
  fun v => col v = b
def neighbors (T : VSet n) : VSet n :=
  fun w => ∃ v, T v ∧ G.adj v w

theorem side_dominates {col : Fin n → Bool} (hb : G.bipartite col)
    (hn : ∀ v, ∃ w, G.adj v w) (b : Bool) : G.dominates (side col b) := by
  intro v
  by_cases hv : col v = b
  · exact Or.inl hv
  · obtain ⟨w,hw⟩ := hn v
    exact Or.inr ⟨w,bool_eq_of_ne_same (Ne.symm (hb hw)) (Ne.symm hv),hw⟩

theorem side_partition (col : Fin n → Bool) :
    card (side col true) + card (side col false) = n := by
  have he : card (side col false) = card (fun x => ¬ side col true x) := by
    apply card_congr
    intro x
    unfold side
    cases col x <;> simp
  rw [he,card_partition]

-- If a minimum ordinary dominating set has half the vertices, both
-- color classes themselves are minimum and the graph is balanced.
theorem half_sides {D : VSet n} {col : Fin n → Bool}
    (hD : G.minDom D) (hh : 2 * card D = n) (hb : G.bipartite col)
    (hn : ∀ v, ∃ w, G.adj v w) :
    G.minDom (side col true) ∧ G.minDom (side col false) ∧
    card (side col true) = card (side col false) := by
  have ht := G.side_dominates hb hn true
  have hf := G.side_dominates hb hn false
  have hct := hD.2 _ ht
  have hcf := hD.2 _ hf
  have hp := side_partition col
  have et : card (side col true) = card D := by omega
  have ef : card (side col false) = card D := by omega
  exact ⟨⟨ht,fun E he => et.symm ▸ hD.2 E he⟩,
    ⟨hf,fun E he => ef.symm ▸ hD.2 E he⟩,et.trans ef.symm⟩

-- A direct Hall-condition proof: replace any subset of a minimum color
-- class by all its neighbors, still obtaining a dominating set.
theorem hall_of_min_side {col : Fin n → Bool} {T : VSet n}
    (hb : G.bipartite col) (hn : ∀ v, ∃ w, G.adj v w)
    (hm : G.minDom (side col true)) (ht : ∀ v, T v → side col true v) :
    card T ≤ card (G.neighbors T) := by
  let A := fun v => side col true v ∧ ¬ T v
  let U := fun v => A v ∨ G.neighbors T v
  have hdom : G.dominates U := by
    intro x
    by_cases hxt : side col true x
    · by_cases hx : T x
      · obtain ⟨y,hy⟩ := hn x
        exact Or.inr ⟨y,Or.inr ⟨x,hx,hy⟩,hy⟩
      · exact Or.inl (Or.inl ⟨hxt,hx⟩)
    · by_cases hx : G.neighbors T x
      · exact Or.inl (Or.inr hx)
      · obtain ⟨y,hy⟩ := hn x
        have hyt : side col true y :=
          bool_eq_of_ne_same (Ne.symm (hb hy)) (Ne.symm hxt)
        have hny : ¬ T y := fun h => hx ⟨y,h,G.symm hy⟩
        exact Or.inr ⟨y,Or.inl ⟨hyt,hny⟩,hy⟩
  have hd : ∀ v, ¬ (A v ∧ G.neighbors T v) := by
    rintro v ⟨ha,w,hwt,hwv⟩
    exact hb hwv ((ht w hwt).trans ha.1.symm)
  have he : card U = card A + card (G.neighbors T) := card_disjoint hd
  have hp : card (side col true) = card T + card A := card_diff ht
  have hle := hm.2 U hdom
  omega

-- A perfect matching is represented by a fixed-point-free involution
-- along actual graph edges. The involution and edge properties imply
-- every mate has the opposite color and all mate pairs are disjoint.
structure Pairing (G : Graph n) where
  mate : Fin n → Fin n
  invol : ∀ v, mate (mate v) = v
  edge : ∀ v, G.adj v (mate v)

theorem Pairing.inj {G : Graph n} (M : Pairing G) {v w} (h : M.mate v = M.mate w) :
    v = w := by
  have h' := congrArg M.mate h
  simpa only [M.invol] using h'

theorem mate_opposite {col : Fin n → Bool} (hb : G.bipartite col)
    (M : Pairing G) (v : Fin n) : col (M.mate v) ≠ col v :=
  Ne.symm (hb (M.edge v))

-- If pair i has outgoing cross edge to pair j and incoming cross edge
-- from a *different* pair k, omit pair i and choose b_j and a_k.
-- This constructs an ordinary dominating set smaller than the side.
theorem matched_cross_forbidden {col : Fin n → Bool} (hb : G.bipartite col)
    (hm : G.minDom (side col true)) (M : Pairing G)
    {i j k : Fin n} (hi : side col true i) (hj : side col true j)
    (hk : side col true k) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (hout : G.adj i (M.mate j)) (hin : G.adj k (M.mate i)) : False := by
  let A := side col true
  let B := erase (erase A i) j
  let C := fun v => B v ∨ v = M.mate j
  have hmi : ¬ A (M.mate j) := by
    intro h
    exact G.mate_opposite hb M j (h.trans hj.symm)
  have hdom : G.dominates C := by
    intro v
    by_cases hv : A v
    · by_cases hvi : v = i
      · exact Or.inr ⟨M.mate j,Or.inr rfl,hvi.symm ▸ hout⟩
      · by_cases hvj : v = j
        · exact Or.inr ⟨M.mate j,Or.inr rfl,hvj.symm ▸ M.edge j⟩
        · exact Or.inl (Or.inl ⟨⟨hv,hvi⟩,hvj⟩)
    · by_cases hvi : v = M.mate i
      · exact Or.inr ⟨k,Or.inl ⟨⟨hk,hik.symm⟩,hjk.symm⟩,hvi.symm ▸ G.symm hin⟩
      · by_cases hvj : v = M.mate j
        · exact Or.inl (Or.inr hvj)
        · have hvA : A (M.mate v) :=
            bool_eq_of_ne_same (G.mate_opposite hb M v) (Ne.symm hv)
          have hni : M.mate v ≠ i := fun h => hvi (by
            have hh := congrArg M.mate h
            simpa only [M.invol] using hh)
          have hnj : M.mate v ≠ j := fun h => hvj (by
            have hh := congrArg M.mate h
            simpa only [M.invol] using hh)
          exact Or.inr ⟨M.mate v,Or.inl ⟨⟨hvA,hni⟩,hnj⟩,M.edge v⟩
  have hd1 := card_drop (P := A) hi
  have hd2 := card_drop (P := erase A i) (x := j) ⟨hj,hij.symm⟩
  have hd3 : card C = card B + 1 := by
    unfold C
    rw [card_disjoint (P := B) (Q := fun v => v = M.mate j) (fun v hv => hmi (hv.2 ▸ hv.1.1.1)),card_singleton]
  have hle := hm.2 C hdom
  change card A ≤ card C at hle
  change card A = card (erase A i) + 1 at hd1
  change card (erase A i) = card B + 1 at hd2
  omega

-- Fix the A endpoint of one pair. If both pair endpoints have an external
-- neighbor, those neighbors must themselves be partners.
theorem matched_external_neighbors_paired {col : Fin n → Bool}
    (hb : G.bipartite col) (hm : G.minDom (side col true)) (M : Pairing G)
    {i y z : Fin n} (hi : side col true i)
    (hy : G.adj i y) (hyn : y ≠ M.mate i)
    (hz : G.adj (M.mate i) z) (hzn : z ≠ i) : y = M.mate z := by
  have hcy : col y ≠ true := fun h => hb hy (hi.trans h.symm)
  have hcmi : col (M.mate i) ≠ true := fun h => G.mate_opposite hb M i (h.trans hi.symm)
  have hj : side col true (M.mate y) :=
    bool_eq_of_ne_same (G.mate_opposite hb M y) (Ne.symm hcy)
  have hk : side col true z :=
    bool_eq_of_ne_same (Ne.symm (hb hz)) (Ne.symm hcmi)
  have hij : i ≠ M.mate y := fun h => hyn (by
    have hh := congrArg M.mate h
    simpa only [M.invol] using hh.symm)
  apply Classical.byContradiction
  intro hn
  have hjk : M.mate y ≠ z := fun h => hn (by
    have hh := congrArg M.mate h
    simpa only [M.invol] using hh)
  exact G.matched_cross_forbidden hb hm M hi hj hk hij hzn.symm hjk
    (by simpa only [M.invol] using hy) (G.symm hz)

-- Literal isolated C4 block, with two matching pairs i,j. The color and
-- pairing hypotheses imply the four vertices are distinct, and the four
-- iff statements list their complete neighborhoods, not just required edges.
def fourBlock (M : Pairing G) (i j : Fin n) : Prop :=
  i ≠ j ∧
  (∀ v, G.adj i v ↔ v = M.mate i ∨ v = M.mate j) ∧
  (∀ v, G.adj j v ↔ v = M.mate i ∨ v = M.mate j) ∧
  (∀ v, G.adj (M.mate i) v ↔ v = i ∨ v = j) ∧
  (∀ v, G.adj (M.mate j) v ↔ v = i ∨ v = j)

theorem matched_pair_fourBlock {col : Fin n → Bool} (hb : G.bipartite col)
    (hm : G.minDom (side col true)) (M : Pairing G)
    {i y j : Fin n} (hi : side col true i)
    (hy : G.adj i y) (hyn : y ≠ M.mate i)
    (hj : G.adj (M.mate i) j) (hjn : j ≠ i) :
    side col true j ∧ G.fourBlock M i j := by
  have eq := G.matched_external_neighbors_paired hb hm M hi hy hyn hj hjn
  subst y
  have hci : col (M.mate i) ≠ true :=
    fun h => G.mate_opposite hb M i (h.trans hi.symm)
  have hcj : side col true j := bool_eq_of_ne_same (Ne.symm (hb hj)) (Ne.symm hci)
  have hmi : M.mate i ≠ M.mate j := fun h => hjn (M.inj h).symm
  have h1 : ∀ v, G.adj i v ↔ v = M.mate i ∨ v = M.mate j := by
    intro v
    constructor
    · intro hv
      by_cases he : v = M.mate i
      · exact Or.inl he
      · exact Or.inr (G.matched_external_neighbors_paired hb hm M hi hv he hj hjn)
    · rintro (he | he)
      · exact he.symm ▸ M.edge i
      · exact he.symm ▸ hy
  have h2 : ∀ v, G.adj (M.mate i) v ↔ v = i ∨ v = j := by
    intro v
    constructor
    · intro hv
      by_cases he : v = i
      · exact Or.inl he
      · exact Or.inr (M.inj (G.matched_external_neighbors_paired hb hm M hi hy hmi.symm hv he)).symm
    · rintro (he | he)
      · exact he.symm ▸ G.symm (M.edge i)
      · exact he.symm ▸ hj
  have h3 : ∀ v, G.adj j v ↔ v = M.mate i ∨ v = M.mate j := by
    intro v
    constructor
    · intro hv
      by_cases he : v = M.mate j
      · exact Or.inr he
      · exact Or.inl (G.matched_external_neighbors_paired hb hm M hcj hv he (G.symm hy) hjn.symm)
    · rintro (he | he)
      · exact he.symm ▸ G.symm hj
      · exact he.symm ▸ M.edge j
  have h4 : ∀ v, G.adj (M.mate j) v ↔ v = i ∨ v = j := by
    intro v
    constructor
    · intro hv
      by_cases he : v = j
      · exact Or.inr he
      · exact Or.inl (M.inj (G.matched_external_neighbors_paired hb hm M hcj (G.symm hj) hmi hv he)).symm
    · rintro (he | he)
      · exact he.symm ▸ G.symm hy
      · exact he.symm ▸ G.symm (M.edge j)
  exact ⟨hcj,hjn.symm,h1,h3,h2,h4⟩

-- Every matched pair in a half-domination graph either contains a leaf
-- or belongs to an isolated four-cycle. Hall supplies the matching from
-- hall_of_min_side, and the component-level corona conclusion is immediate.
theorem matched_pair_dichotomy {col : Fin n → Bool}
    (hb : G.bipartite col) (hm : G.minDom (side col true)) (M : Pairing G)
    {i : Fin n} (hi : side col true i) :
    G.leaf i ∨ G.leaf (M.mate i) ∨
      ∃ j, side col true j ∧ G.fourBlock M i j := by
  by_cases hl : G.leaf i
  · exact Or.inl hl
  by_cases hm' : G.leaf (M.mate i)
  · exact Or.inr (Or.inl hm')
  have hex : ∃ y, G.adj i y ∧ y ≠ M.mate i := by
    apply Classical.byContradiction
    intro hn
    apply hl
    refine ⟨M.mate i,M.edge i,?_⟩
    intro y hy
    apply Classical.byContradiction
    intro h
    exact hn ⟨y,hy,h⟩
  have hez : ∃ z, G.adj (M.mate i) z ∧ z ≠ i := by
    apply Classical.byContradiction
    intro hn
    apply hm'
    refine ⟨i,G.symm (M.edge i),?_⟩
    intro z hz
    apply Classical.byContradiction
    intro h
    exact hn ⟨z,hz,h⟩
  obtain ⟨y,hy,hyn⟩ := hex
  obtain ⟨z,hz,hzn⟩ := hez
  exact Or.inr (Or.inr ⟨z,G.matched_pair_fourBlock hb hm M hi hy hyn hz hzn⟩)

#print axioms half_sides
#print axioms hall_of_min_side
#print axioms matched_cross_forbidden
#print axioms matched_pair_fourBlock
#print axioms matched_pair_dichotomy

#print axioms shadow_edge_of_minimal
#print axioms small_shadow_edge_has_leaf
#print axioms bip_small_minimum_shadowless
#print axioms bip_positive_gap_cost
end Graph
end
end ShadowGap59
