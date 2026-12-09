import Std

/-! Independent review of the novel girth-eight part of Agent107's proof.
This module checks the local blocker classification, an efficient-exchange
rigidity lemma, and the rotated-triangle contradiction over arbitrary vertex
types. The finite graph counting/efficiency/existence bridges are stated in the
accompanying review, not claimed to be formalized here. -/
namespace GirthEight38

structure Graph (V : Type) where
  adj : V → V → Prop
  center : V → Prop
  owner : V → V
  symm : ∀ {x y}, adj x y → adj y x
  loopless : ∀ x, ¬ adj x x
  noTriangle : ∀ {x y z}, adj x y → adj y z → adj z x → False
  ownerCenter : ∀ x, center (owner x)
  centerFixed : ∀ {x}, center x → owner x = x
  leafAdj : ∀ {x}, ¬ center x → adj x (owner x)
  centerAdj : ∀ {c x}, center c → adj c x → ¬ center x ∧ owner x = c

def Leaf {V} (G : Graph V) (c x : V) : Prop :=
  ¬ G.center x ∧ G.owner x = c

def Two {V} (G : Graph V) (c a b : V) : Prop :=
  Leaf G c a ∧ Leaf G c b ∧ a ≠ b ∧ ∀ x, Leaf G c x → x = a ∨ x = b

def DegTwo {V} (G : Graph V) (z a b : V) : Prop :=
  G.adj z a ∧ G.adj z b ∧ a ≠ b ∧ ∀ x, G.adj z x → x = a ∨ x = b

theorem leaf_center {V} {G : Graph V} {c x} (h : Leaf G c x) : G.center c := by
  rw [← h.2]; exact G.ownerCenter x

theorem leaf_edge {V} {G : Graph V} {c x} (h : Leaf G c x) : G.adj x c := by
  simpa [h.2] using G.leafAdj h.1

theorem center_leaf {V} {G : Graph V} {c x} (hc : G.center c) (h : G.adj c x) : Leaf G c x :=
  G.centerAdj hc h

theorem different_blocks {V} {G : Graph V} {c d x y} (hx : Leaf G c x)
    (hy : Leaf G d y) (hcd : c ≠ d) : x ≠ y := by
  intro h; apply hcd; rw [← hx.2, ← hy.2, h]

theorem leaf_ne_center {V} {G : Graph V} {c x y} (hx : Leaf G c x) (hy : G.center y) : x ≠ y := by
  intro h; exact hx.1 (h ▸ hy)

theorem two_swap {V} {G : Graph V} {c a b} (h : Two G c a b) : Two G c b a := by
  refine ⟨h.2.1,h.1,Ne.symm h.2.2.1,?_⟩
  intro x hx; exact (h.2.2.2 x hx).symm

-- Exactly the independent-block contact pattern in Section 3: contact labels
-- a,b,p,t are numbered 0,1,2,3, respectively. The four forbidden pairs are
-- (a,b), (a,p), (b,t), (p,t). A single selected vertex contacts at most one leaf.
def Allowed (i j : Fin 4) : Prop :=
  (i = 0 ∧ j = 3) ∨ (i = 3 ∧ j = 0) ∨ (i = 1 ∧ j = 2) ∨ (i = 2 ∧ j = 1)

theorem contact_two_patterns {V : Type} (L : V → Prop) (C : Fin 4 → V → Prop)
    (unique : ∀ i x y, C i x → C i y → x = y)
    (compatible : ∀ i j x y, C i x → C j y → i ≠ j → Allowed i j)
    (covers : ∀ x, L x → ∃ i, C i x)
    (two : ∃ x y, L x ∧ L y ∧ x ≠ y) :
    ∃ x y, L x ∧ L y ∧ x ≠ y ∧ (∀ z, L z → z = x ∨ z = y) ∧
      ((C 0 x ∧ C 3 y) ∨ (C 1 x ∧ C 2 y)) := by
  obtain ⟨x,y,hx,hy,hxy⟩ := two
  obtain ⟨i,hi⟩ := covers x hx
  obtain ⟨j,hj⟩ := covers y hy
  have hij : i ≠ j := by intro e; subst j; exact hxy (unique i x y hi hj)
  have both : Allowed i j := compatible i j x y hi hj hij
  have exhaust : ∀ z, L z → z = x ∨ z = y := by
    intro z hz
    obtain ⟨k,hk⟩ := covers z hz
    by_cases hki : k = i
    · left; subst k; exact unique i z x hk hi
    by_cases hkj : k = j
    · right; subst k; exact unique j z y hk hj
    have h1 := compatible k i z x hk hi hki
    have h2 := compatible k j z y hk hj hkj
    unfold Allowed at *
    rcases both with hh|hh|hh|hh <;> obtain ⟨rfl,rfl⟩ := hh <;> simp at h1 h2 <;> grind
  unfold Allowed at both
  rcases both with hh|hh|hh|hh <;> obtain ⟨rfl,rfl⟩ := hh
  · exact ⟨x,y,hx,hy,hxy,exhaust,Or.inl ⟨hi,hj⟩⟩
  · exact ⟨y,x,hy,hx,Ne.symm hxy,fun z hz => (exhaust z hz).symm,Or.inl ⟨hj,hi⟩⟩
  · exact ⟨x,y,hx,hy,hxy,exhaust,Or.inr ⟨hi,hj⟩⟩
  · exact ⟨y,x,hy,hx,Ne.symm hxy,fun z hz => (exhaust z hz).symm,Or.inr ⟨hj,hi⟩⟩

-- A genuine quotient triangle, with cycle d-a-x-e-p-q-f-y-b-d.
structure Triangle {V} (G : Graph V) (d e f a b x p q y : V) : Prop where
  de : d ≠ e
  df : d ≠ f
  ef : e ≠ f
  aLeaf : Leaf G d a
  bLeaf : Leaf G d b
  xLeaf : Leaf G e x
  pLeaf : Leaf G e p
  qLeaf : Leaf G f q
  yLeaf : Leaf G f y
  ab : a ≠ b
  xp : x ≠ p
  qy : q ≠ y
  ax : G.adj a x
  byEdge : G.adj b y
  pq : G.adj p q

structure Blocker {V} (G : Graph V) (d e f a t h u v : V) : Prop where
  hd : h ≠ d
  he : h ≠ e
  hf : h ≠ f
  leaves : Two G h u v
  au : G.adj a u
  tv : G.adj t v

def Extra {V} (G : Graph V) (f q y t : V) : Prop := Leaf G f t ∧ t ≠ q ∧ t ≠ y

-- If the general four-leaf exchange yields one of the two allowed patterns,
-- the second pattern is impossible on a two-degree-two-center triangle in a
-- non-C9 graph. This is the precise new girth-eight reduction.
def NoTriple {V} (G : Graph V) : Prop :=
  ∀ d e f a b x p q y, Triangle G d e f a b x p q y →
    Two G d a b → Two G e x p → Two G f q y → False

def FourLeaf {V} (G : Graph V) : Prop :=
  ∀ d e f a b x p q y t, Triangle G d e f a b x p q y → Two G d a b →
    Extra G f q y t →
      (∃ h u v, Blocker G d e f a t h u v) ∨
      (∃ h u v, Blocker G d e f b p h u v)

def ForceAT {V} (G : Graph V) : Prop :=
  ∀ d e f a b x p q y t, Triangle G d e f a b x p q y → Two G d a b →
    Two G e x p → Extra G f q y t → ∃ h u v, Blocker G d e f a t h u v

theorem forceAT {V} {G : Graph V} (no3 : NoTriple G) (four : FourLeaf G) : ForceAT G := by
  intro d e f a b x p q y t tri td te ext
  rcases four d e f a b x p q y t tri td ext with h|⟨h,u,v,H⟩
  · exact h
  · have tr : Triangle G d e h a b x p v u := by
      exact ⟨tri.de,Ne.symm H.hd,Ne.symm H.he,tri.aLeaf,tri.bLeaf,tri.xLeaf,tri.pLeaf,
        H.leaves.2.1,H.leaves.1,tri.ab,tri.xp,Ne.symm H.leaves.2.2.1,tri.ax,H.au,H.tv⟩
    exact False.elim (no3 d e h a b x p v u tr td te (two_swap H.leaves))


-- Fans enumerate all leaves of f except y, including q, with a different
-- degree-two center for each. The independent, equal-cardinality dominating
-- exchange in the analytic proof produces this exact selected set.
def Index {V} (G : Graph V) (f y : V) := {t : V // Leaf G f t ∧ t ≠ y}

structure Fan {V} (G : Graph V) (d f a y : V) where
  h : Index G f y → V
  u : Index G f y → V
  v : Index G f y → V
  hd : ∀ i, h i ≠ d
  hf : ∀ i, h i ≠ f
  two : ∀ i, Two G (h i) (u i) (v i)
  au : ∀ i, G.adj a (u i)
  tv : ∀ i, G.adj i.val (v i)

def Retained {V} {G : Graph V} {d f a y} (F : Fan G d f a y) (z : V) : Prop :=
  G.center z ∧ z ≠ d ∧ z ≠ f ∧ ∀ i, z ≠ F.h i

def Selected {V} {G : Graph V} {d f a y} (F : Fan G d f a y) (z : V) : Prop :=
  z = a ∨ z = y ∨ (∃ i, z = F.v i) ∨ Retained F z

def Closed {V} (G : Graph V) (c z : V) : Prop := c = z ∨ G.adj c z

def UniqueCover {V} (G : Graph V) (S : V → Prop) : Prop :=
  ∀ z c e, S c → S e → Closed G c z → Closed G e z → c = e

theorem fan_other_cover {V} {G : Graph V} {d f a b y}
    (td : Two G d a b) (ly : Leaf G f y) (hdf : d ≠ f)
    (F : Fan G d f a y) {z : V} (hzy : z ≠ y) (hzf : z ≠ f) (hzb : z ≠ b) :
    ∃ c, Selected F c ∧ c ≠ y ∧ Closed G c z := by
  classical
  have cd : G.center d := leaf_center td.1
  have cf : G.center f := leaf_center ly
  have hay : a ≠ y := different_blocks td.1 ly hdf
  have hvy : ∀ i, F.v i ≠ y := fun i => different_blocks (F.two i).2.1 ly (F.hf i)
  have cv : ∀ i, G.center (F.h i) := fun i => leaf_center (F.two i).1
  by_cases cz : G.center z
  · by_cases hzd : z = d
    · subst z; exact ⟨a,Or.inl rfl,hay,Or.inr (leaf_edge td.1)⟩
    by_cases hzH : ∃ i, z = F.h i
    · obtain ⟨i,rfl⟩ := hzH
      exact ⟨F.v i,Or.inr (Or.inr (Or.inl ⟨i,rfl⟩)),hvy i,Or.inr (leaf_edge (F.two i).2.1)⟩
    · exact ⟨z,Or.inr (Or.inr (Or.inr ⟨cz,hzd,hzf,fun i h => hzH ⟨i,h⟩⟩)),hzy,Or.inl rfl⟩
  · have lz : Leaf G (G.owner z) z := ⟨cz,rfl⟩
    by_cases hcd : G.owner z = d
    · have lzd : Leaf G d z := ⟨cz,hcd⟩
      rcases td.2.2.2 z lzd with h|h
      · subst z; exact ⟨a,Or.inl rfl,hay,Or.inl rfl⟩
      · exact False.elim (hzb h)
    by_cases hcf : G.owner z = f
    · let i : Index G f y := ⟨z,⟨cz,hcf⟩,hzy⟩
      exact ⟨F.v i,Or.inr (Or.inr (Or.inl ⟨i,rfl⟩)),hvy i,Or.inr (G.symm (F.tv i))⟩
    by_cases hcH : ∃ i, G.owner z = F.h i
    · obtain ⟨i,hi⟩ := hcH
      have lzh : Leaf G (F.h i) z := ⟨cz,hi⟩
      rcases (F.two i).2.2.2 z lzh with h|h
      · subst z; exact ⟨a,Or.inl rfl,hay,Or.inr (F.au i)⟩
      · subst z; exact ⟨F.v i,Or.inr (Or.inr (Or.inl ⟨i,rfl⟩)),hvy i,Or.inl rfl⟩
    · exact ⟨G.owner z,Or.inr (Or.inr (Or.inr ⟨G.ownerCenter z,hcd,hcf,fun i h => hcH ⟨i,h⟩⟩)),
        fun h => ly.1 (h ▸ G.ownerCenter z),Or.inr (G.symm (leaf_edge lz))⟩

-- A stronger, cardinal-arithmetic-free version of the degree-sum step:
-- once the explicit exchanged set is efficient, y has no other neighbor.
theorem fan_rigidity {V} {G : Graph V} {d f a b y}
    (td : Two G d a b) (ly : Leaf G f y) (hdf : d ≠ f)
    (byEdge : G.adj b y) (F : Fan G d f a y)
    (eff : UniqueCover G (Selected F)) : DegTwo G y f b := by
  refine ⟨leaf_edge ly,G.symm byEdge,Ne.symm (leaf_ne_center td.2.1 (leaf_center ly)),?_⟩
  intro z hyz
  by_cases hzf : z = f
  · exact Or.inl hzf
  by_cases hzb : z = b
  · exact Or.inr hzb
  have hzy : z ≠ y := by intro h; subst z; exact G.loopless y hyz
  obtain ⟨c,cs,cy,cz⟩ := fan_other_cover td ly hdf F hzy hzf hzb
  have eq := eff z c y cs (Or.inr (Or.inl rfl)) cz (Or.inr hyz)
  exact False.elim (cy eq)

-- We express the analytic exchange-efficiency bridge directly on the fan,
-- not by assuming the desired degree-two conclusion. The selected predicate
-- above is literally the set in Agent107 Section 4.
def FanEfficiency {V} (G : Graph V) : Prop :=
  ∀ d e f a b x p q y, Triangle G d e f a b x p q y → Two G d a b →
    Two G e x p → ∀ F : Fan G d f a y, UniqueCover G (Selected F)

-- At most one interblock edge, a consequence of girth >=7 and efficient D.
def CrossUnique {V} (G : Graph V) : Prop :=
  ∀ c d a b x y, c ≠ d → Leaf G c a → Leaf G d b → Leaf G c x → Leaf G d y →
    G.adj a b → G.adj x y → a = x ∧ b = y

-- Build a fan from every additional leaf's forced blocker. For q the
-- existing center e is the blocker; this is the exact universal choice.
noncomputable def buildFan {V} {G : Graph V} (force : ForceAT G)
    {d e f a b x p q y} (tri : Triangle G d e f a b x p q y)
    (td : Two G d a b) (te : Two G e x p) : Fan G d f a y := by
  classical
  have all : ∀ i : Index G f y, ∃ h u v, h ≠ d ∧ h ≠ f ∧ Two G h u v ∧ G.adj a u ∧ G.adj i.val v := by
    intro i
    by_cases iq : i.val = q
    · exact ⟨e,x,p,Ne.symm tri.de,tri.ef,te,tri.ax,iq ▸ G.symm tri.pq⟩
    · obtain ⟨h,u,v,H⟩ := force d e f a b x p q y i.val tri td te ⟨i.property.1,iq,i.property.2⟩
      exact ⟨h,u,v,H.hd,H.hf,H.leaves,H.au,H.tv⟩
  let h := fun i => Classical.choose (all i)
  let u := fun i => Classical.choose (Classical.choose_spec (all i))
  let v := fun i => Classical.choose (Classical.choose_spec (Classical.choose_spec (all i)))
  have props : ∀ i, h i ≠ d ∧ h i ≠ f ∧ Two G (h i) (u i) (v i) ∧ G.adj a (u i) ∧ G.adj i.val (v i) :=
    fun i => Classical.choose_spec (Classical.choose_spec (Classical.choose_spec (all i)))
  exact ⟨h,u,v,fun i => (props i).1,fun i => (props i).2.1,fun i => (props i).2.2.1,
    fun i => (props i).2.2.2.1,fun i => (props i).2.2.2.2⟩

theorem fan_injective {V} {G : Graph V} {d f a y} (cu : CrossUnique G)
    (F : Fan G d f a y) {i j : Index G f y} (eq : F.h i = F.h j) : i = j := by
  have lj : Leaf G (F.h i) (F.v j) := by simpa [eq] using (F.two j).2.1
  have pair := cu f (F.h i) i.val (F.v i) j.val (F.v j) (Ne.symm (F.hf i))
    i.property.1 (F.two i).2.1 j.property.1 lj (F.tv i) (F.tv j)
  exact Subtype.ext pair.1

theorem swapped_triangle {V} {G : Graph V} {d e f a b x p q y}
    (tri : Triangle G d e f a b x p q y) : Triangle G e d f x p a b y q :=
  ⟨Ne.symm tri.de,tri.ef,tri.df,tri.xLeaf,tri.pLeaf,tri.aLeaf,tri.bLeaf,
    tri.yLeaf,tri.qLeaf,tri.xp,tri.ab,Ne.symm tri.qy,G.symm tri.ax,tri.pq,tri.byEdge⟩

-- End of Section 4: force a blocker at t, rotate the resulting triangle
-- to force N(t)={f,v}, then reverse the original triangle. Uniqueness of
-- the original center and the two leaves forces the same u and a 3-cycle.
theorem two_center_triangle_excluded {V} {G : Graph V}
    (force : ForceAT G) (eff : FanEfficiency G)
    {d e f a b x p q y t} (tri : Triangle G d e f a b x p q y)
    (td : Two G d a b) (te : Two G e x p) (extra : Extra G f q y t) : False := by
  obtain ⟨h,u,v,H⟩ := force d e f a b x p q y t tri td te extra
  have rot : Triangle G h d f u v a b y t :=
    ⟨H.hd,H.hf,tri.df,H.leaves.1,H.leaves.2.1,tri.aLeaf,tri.bLeaf,tri.yLeaf,extra.1,
      H.leaves.2.2.1,tri.ab,Ne.symm extra.2.2,G.symm H.au,G.symm H.tv,tri.byEdge⟩
  let F := buildFan force rot H.leaves td
  have dt : DegTwo G t f v := fan_rigidity H.leaves extra.1 H.hf (G.symm H.tv) F
    (eff h d f u v a b y t rot H.leaves td F)
  have rev := swapped_triangle tri
  obtain ⟨h',u',v',H'⟩ := force e d f x p a b y q t rev te td ⟨extra.1,extra.2.2,extra.2.1⟩
  have vv : v' = v := by
    rcases dt.2.2.2 v' H'.tv with eq|eq
    · exact False.elim (leaf_ne_center H'.leaves.2.1 (leaf_center extra.1) eq)
    · exact eq
  have hh : h' = h := by
    rw [← H'.leaves.2.1.2, vv, H.leaves.2.1.2]
  have lu' : Leaf G h u' := by simpa [hh] using H'.leaves.1
  have uu : u' = u := by
    rcases H.leaves.2.2.2 u' lu' with eq|eq
    · exact eq
    · exact False.elim (H'.leaves.2.2.1 (eq.trans vv.symm))
  exact G.noTriangle tri.ax (uu ▸ H'.au) (G.symm H.au)

-- Starting from an arbitrary degree-two-center quotient triangle and one
-- extra leaf, the four-leaf exchange necessarily produces a two-center
-- triangle. Either its third center is degree two (NoTriple), or it has
-- an extra leaf and the preceding theorem applies.
theorem triangle_with_degree_two_excluded {V} {G : Graph V}
    (no3 : NoTriple G) (four : FourLeaf G) (eff : FanEfficiency G)
    {d e f a b x p q y t} (tri : Triangle G d e f a b x p q y)
    (td : Two G d a b) (extra : Extra G f q y t) : False := by
  classical
  have force := forceAT no3 four
  rcases four d e f a b x p q y t tri td extra with ⟨h,u,v,H⟩|⟨h,u,v,H⟩
  · -- d-h-f triangle, with f still having the extra q
    have tr : Triangle G d h f a b u v t y :=
      ⟨Ne.symm H.hd,tri.df,H.hf,tri.aLeaf,tri.bLeaf,H.leaves.1,H.leaves.2.1,
        extra.1,tri.yLeaf,tri.ab,H.leaves.2.2.1,extra.2.2,H.au,tri.byEdge,G.symm H.tv⟩
    exact two_center_triangle_excluded force eff tr td H.leaves ⟨tri.qLeaf,Ne.symm extra.2.1,tri.qy⟩
  · -- d-h-e triangle, e either degree two or has an extra leaf.
    have tr : Triangle G d h e b a u v p x :=
      ⟨Ne.symm H.hd,tri.de,H.he,tri.bLeaf,tri.aLeaf,H.leaves.1,H.leaves.2.1,
        tri.pLeaf,tri.xLeaf,Ne.symm tri.ab,H.leaves.2.2.1,Ne.symm tri.xp,H.au,tri.ax,G.symm H.tv⟩
    by_cases ex : ∃ w, Extra G e p x w
    · obtain ⟨w,hw⟩ := ex
      exact two_center_triangle_excluded force eff tr (two_swap td) H.leaves hw
    · have te : Two G e p x := by
        refine ⟨tri.pLeaf,tri.xLeaf,Ne.symm tri.xp,?_⟩
        intro z hz
        by_cases zp : z = p
        · exact Or.inl zp
        by_cases zx : z = x
        · exact Or.inr zx
        · exact False.elim (ex ⟨z,hz,zp,zx⟩)
      exact no3 d h e b a u v p x tr (two_swap td) H.leaves te


-- Swapping e and f leaves d fixed and reverses the nine-cycle.
theorem flipped_triangle {V} {G : Graph V} {d e f a b x p q y}
    (tri : Triangle G d e f a b x p q y) : Triangle G d f e b a y q p x :=
  ⟨tri.df,tri.de,Ne.symm tri.ef,tri.bLeaf,tri.aLeaf,tri.yLeaf,tri.qLeaf,
    tri.pLeaf,tri.xLeaf,Ne.symm tri.ab,Ne.symm tri.qy,Ne.symm tri.xp,
    tri.byEdge,tri.ax,G.symm tri.pq⟩

theorem two_or_extra {V} {G : Graph V} {c x y}
    (lx : Leaf G c x) (ly : Leaf G c y) (xy : x ≠ y) :
    Two G c x y ∨ ∃ t, Extra G c x y t := by
  classical
  by_cases h : ∃ t, Extra G c x y t
  · exact Or.inr h
  · left; refine ⟨lx,ly,xy,?_⟩
    intro z lz
    by_cases zx : z = x
    · exact Or.inl zx
    by_cases zy : z = y
    · exact Or.inr zy
    · exact False.elim (h ⟨z,lz,zx,zy⟩)

theorem degree_two_triangle_excluded {V} {G : Graph V}
    (no3 : NoTriple G) (four : FourLeaf G) (eff : FanEfficiency G)
    {d e f a b x p q y} (tri : Triangle G d e f a b x p q y) (td : Two G d a b) : False := by
  rcases two_or_extra tri.qLeaf tri.yLeaf tri.qy with tf|⟨t,xt⟩
  · rcases two_or_extra tri.xLeaf tri.pLeaf tri.xp with te|⟨t,xt⟩
    · exact no3 d e f a b x p q y tri td te tf
    · exact triangle_with_degree_two_excluded no3 four eff (flipped_triangle tri) (two_swap td)
        ⟨xt.1,xt.2.2,xt.2.1⟩
  · exact triangle_with_degree_two_excluded no3 four eff tri td xt

-- The exact final quotient implication: no non-C9 graph can satisfy all
-- the explicitly named graph bridges and contain the forced triangle.
-- The source supplies a degree-two center; Section 5 forces its triangle.
theorem quotient_contradiction {V} {G : Graph V}
    (no3 : NoTriple G) (four : FourLeaf G) (eff : FanEfficiency G)
    (existsTriangle : ∃ d e f a b x p q y, Triangle G d e f a b x p q y ∧ Two G d a b) : False := by
  obtain ⟨d,e,f,a,b,x,p,q,y,tri,td⟩ := existsTriangle
  exact degree_two_triangle_excluded no3 four eff tri td

#print axioms contact_two_patterns
#print axioms forceAT
#print axioms fan_other_cover
#print axioms fan_rigidity
#print axioms fan_injective
#print axioms two_center_triangle_excluded
#print axioms triangle_with_degree_two_excluded
#print axioms degree_two_triangle_excluded
#print axioms quotient_contradiction

end GirthEight38
