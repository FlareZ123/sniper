import Std

/-!  Agent45: exact geometric and rectangle-partition core.
    Integer endpoints suffice for finite real inputs by order-preserving
    coordinate compression (separately on each axis). -/
namespace GeoPartition45

def Between (a b t : Int) : Prop :=
  (a ≤ t ∧ t ≤ b) ∨ (b ≤ t ∧ t ≤ a)

theorem between_left (a b : Int) : Between a b a := by
  unfold Between
  omega

theorem between_right (a b : Int) : Between a b b := by
  unfold Between
  omega

def Overlap (a b c d : Int) : Prop :=
  ∃ t, Between a b t ∧ Between c d t

structure LShape where
  x : Int
  y : Int
  hx : Int
  vy : Int
  deriving DecidableEq, Repr

def OnH (s : LShape) (u v : Int) : Prop :=
  v = s.y ∧ Between s.x s.hx u

def OnV (s : LShape) (u v : Int) : Prop :=
  u = s.x ∧ Between s.y s.vy v

def OnL (s : LShape) (u v : Int) : Prop :=
  OnH s u v ∨ OnV s u v

def Meet (s t : LShape) : Prop :=
  ∃ u v, OnL s u v ∧ OnL t u v

def HH (s t : LShape) : Prop :=
  s.y = t.y ∧ Overlap s.x s.hx t.x t.hx

def VV (s t : LShape) : Prop :=
  s.x = t.x ∧ Overlap s.y s.vy t.y t.vy

def HV (s t : LShape) : Prop :=
  Between s.x s.hx t.x ∧ Between t.y t.vy s.y

def StrictHV (s t : LShape) : Prop :=
  HV s t ∧ s.x ≠ t.x ∧ s.y ≠ t.y

theorem meet_iff (s t : LShape) :
    Meet s t ↔ HH s t ∨ VV s t ∨ HV s t ∨ HV t s := by
  constructor
  · intro hm
    obtain ⟨u,v,hs,ht⟩ := hm
    rcases hs with hs | hs <;> rcases ht with ht | ht
    · exact Or.inl ⟨hs.1.symm.trans ht.1, u, hs.2, ht.2⟩
    · exact Or.inr (Or.inr (Or.inl
        ⟨ht.1 ▸ hs.2, hs.1 ▸ ht.2⟩))
    · exact Or.inr (Or.inr (Or.inr
        ⟨hs.1 ▸ ht.2, ht.1 ▸ hs.2⟩))
    · exact Or.inr (Or.inl ⟨hs.1.symm.trans ht.1,v,hs.2,ht.2⟩)
  · intro hm
    rcases hm with h | h | h | h
    · obtain ⟨hy,u,hs,ht⟩ := h
      exact ⟨u,s.y,Or.inl ⟨rfl,hs⟩,Or.inl ⟨hy,ht⟩⟩
    · obtain ⟨hx,v,hs,ht⟩ := h
      exact ⟨s.x,v,Or.inr ⟨rfl,hs⟩,Or.inr ⟨hx,ht⟩⟩
    · exact ⟨t.x,s.y,Or.inl ⟨rfl,h.1⟩,Or.inr ⟨rfl,h.2⟩⟩
    · exact ⟨s.x,t.y,Or.inr ⟨rfl,h.2⟩,Or.inl ⟨rfl,h.1⟩⟩

theorem meet_symm (s t : LShape) : Meet s t ↔ Meet t s := by
  constructor <;> intro h <;> obtain ⟨u,v,h1,h2⟩ := h <;>
    exact ⟨u,v,h2,h1⟩

-- On a common vertical anchor every contact is already a vertical overlap.
theorem meet_same_x (s t : LShape) (hx : s.x = t.x) :
    Meet s t ↔ VV s t := by
  constructor
  · intro h
    rcases (meet_iff s t).1 h with h | h | h | h
    · exact ⟨hx,s.y,between_left _ _,h.1.symm ▸ between_left _ _⟩
    · exact h
    · exact ⟨hx,s.y,between_left _ _,h.2⟩
    · exact ⟨hx,t.y,h.2,between_left _ _⟩
  · intro h
    exact (meet_iff s t).2 (Or.inr (Or.inl h))

-- On a common horizontal anchor every contact is already a horizontal overlap.
theorem meet_same_y (s t : LShape) (hy : s.y = t.y) :
    Meet s t ↔ HH s t := by
  constructor
  · intro h
    rcases (meet_iff s t).1 h with h | h | h | h
    · exact h
    · exact ⟨hy,s.x,between_left _ _,h.1.symm ▸ between_left _ _⟩
    · exact ⟨hy,t.x,h.1,between_left _ _⟩
    · exact ⟨hy,s.x,between_left _ _,h.1⟩
  · intro h
    exact (meet_iff s t).2 (Or.inl h)

theorem meet_distinct (s t : LShape) (hx : s.x ≠ t.x) (hy : s.y ≠ t.y) :
    Meet s t ↔ StrictHV s t ∨ StrictHV t s := by
  constructor
  · intro h
    rcases (meet_iff s t).1 h with h | h | h | h
    · exact False.elim (hy h.1)
    · exact False.elim (hx h.1)
    · exact Or.inl ⟨h,hx,hy⟩
    · exact Or.inr ⟨h,Ne.symm hx,Ne.symm hy⟩
  · intro h
    rcases h with h | h
    · exact (meet_iff s t).2 (Or.inr (Or.inr (Or.inl h.1)))
    · exact (meet_iff s t).2 (Or.inr (Or.inr (Or.inr h.1)))

-- Partition classification: mutually exclusive anchor-tie and perpendicular cases.
theorem meet_partition_cases (s t : LShape) :
    Meet s t ↔ VV s t ∨
      (s.x ≠ t.x ∧ HH s t) ∨ StrictHV s t ∨
      (¬ StrictHV s t ∧ StrictHV t s) := by
  constructor
  · intro h
    by_cases hx : s.x = t.x
    · exact Or.inl ((meet_same_x s t hx).1 h)
    by_cases hy : s.y = t.y
    · exact Or.inr (Or.inl ⟨hx,(meet_same_y s t hy).1 h⟩)
    rcases (meet_distinct s t hx hy).1 h with h | h
    · exact Or.inr (Or.inr (Or.inl h))
    · by_cases hf : StrictHV s t
      · exact Or.inr (Or.inr (Or.inl hf))
      · exact Or.inr (Or.inr (Or.inr ⟨hf,h⟩))
  · intro h
    rcases h with h | h | h | h
    · exact (meet_iff s t).2 (Or.inr (Or.inl h))
    · exact (meet_iff s t).2 (Or.inl h.2)
    · exact (meet_iff s t).2 (Or.inr (Or.inr (Or.inl h.1)))
    · exact (meet_iff s t).2 (Or.inr (Or.inr (Or.inr h.2.1)))

theorem common_horizontal_no_double (s t : LShape)
    (h : (s.x ≤ s.hx ∧ t.x ≤ t.hx) ∨
         (s.hx ≤ s.x ∧ t.hx ≤ t.x)) :
    ¬ (StrictHV s t ∧ StrictHV t s) := by
  intro hh
  have h1 := hh.1.1.1
  have h2 := hh.2.1.1
  have h3 := hh.1.2.1
  unfold Between at h1 h2
  omega

theorem common_vertical_no_double (s t : LShape)
    (h : (s.y ≤ s.vy ∧ t.y ≤ t.vy) ∨
         (s.vy ≤ s.y ∧ t.vy ≤ t.y)) :
    ¬ (StrictHV s t ∧ StrictHV t s) := by
  intro hh
  have h1 := hh.1.1.2
  have h2 := hh.2.1.2
  have h3 := hh.1.2.2
  unfold Between at h1 h2
  omega

-- Literal four-independent-comparison realization for the partition lower bound.
structure Quad where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

def InGrid (m : Int) (q : Quad) : Prop :=
  (1 ≤ q.a ∧ q.a ≤ m) ∧ (1 ≤ q.b ∧ q.b ≤ m) ∧
  (1 ≤ q.c ∧ q.c ≤ m) ∧ (1 ≤ q.d ∧ q.d ≤ m)

def SW (m : Int) (q : Quad) : LShape :=
  ⟨q.c,q.b,2*m+q.a,2*m+q.d⟩

def NE (m : Int) (q : Quad) : LShape :=
  ⟨2*m+q.a,2*m+q.d,q.c,q.b⟩

theorem sw_orientation (m : Int) (q : Quad) (hq : InGrid m q) :
    (SW m q).x < (SW m q).hx ∧ (SW m q).y < (SW m q).vy := by
  rcases hq with ⟨⟨ha,ha'⟩,⟨hb,hb'⟩,⟨hc,hc'⟩,⟨hd,hd'⟩⟩
  simp [SW]
  omega

theorem ne_orientation (m : Int) (q : Quad) (hq : InGrid m q) :
    (NE m q).hx < (NE m q).x ∧ (NE m q).vy < (NE m q).y := by
  rcases hq with ⟨⟨ha,ha'⟩,⟨hb,hb'⟩,⟨hc,hc'⟩,⟨hd,hd'⟩⟩
  simp [NE]
  omega

theorem cross_or_product (m : Int) (p q : Quad)
    (hp : InGrid m p) (hq : InGrid m q) :
    Meet (SW m p) (NE m q) ↔
      (q.a ≤ p.a ∧ q.b ≤ p.b) ∨ (q.c ≤ p.c ∧ q.d ≤ p.d) := by
  rcases hp with ⟨⟨ha,ha'⟩,⟨hb,hb'⟩,⟨hc,hc'⟩,⟨hd,hd'⟩⟩
  rcases hq with ⟨⟨qa,qa'⟩,⟨qb,qb'⟩,⟨qc,qc'⟩,⟨qd,qd'⟩⟩
  have hx : (SW m p).x ≠ (NE m q).x := by simp [SW,NE]; omega
  have hy : (SW m p).y ≠ (NE m q).y := by simp [SW,NE]; omega
  rw [meet_distinct _ _ hx hy]
  simp only [StrictHV,HV,SW,NE,Between]
  omega

theorem sw_injective (m : Int) {p q : Quad} (h : SW m p = SW m q) :
    p = q := by
  cases p with
  | mk a b c d =>
    cases q with
    | mk A B C D =>
      have h1 := congrArg LShape.x h
      have h2 := congrArg LShape.y h
      have h3 := congrArg LShape.hx h
      have h4 := congrArg LShape.vy h
      simp [SW] at h1 h2 h3 h4
      have ha : a = A := by omega
      have hd : d = D := by omega
      simp [ha,h1,h2,hd]

theorem ne_injective (m : Int) {p q : Quad} (h : NE m p = NE m q) :
    p = q := by
  cases p with
  | mk a b c d =>
    cases q with
    | mk A B C D =>
      have h1 := congrArg LShape.x h
      have h2 := congrArg LShape.y h
      have h3 := congrArg LShape.hx h
      have h4 := congrArg LShape.vy h
      simp [NE] at h1 h2 h3 h4
      have ha : a = A := by omega
      have hd : d = D := by omega
      simp [ha,h3,h4,hd]

-- OR identity for exact (unambiguous) binary matrix decompositions.
def ibit (a : Bool) : Int := if a then 1 else 0

theorem or_indicator (a b : Bool) :
    ibit (a || b) = ibit a + ibit b - ibit a * ibit b := by
  cases a <;> cases b <;> decide

theorem and_indicator (a b : Bool) :
    ibit (a && b) = ibit a * ibit b := by
  cases a <;> cases b <;> decide

-- Canonical product and disjoint union of exact rectangle partitions.
structure Rectangle (α β : Type) where
  left : α → Prop
  right : β → Prop

def Hit {α β : Type} (R : Rectangle α β) (a : α) (b : β) : Prop :=
  R.left a ∧ R.right b

def Exact {α β ι : Type} (R : α → β → Prop)
    (F : ι → Rectangle α β) : Prop :=
  (∀ a b, R a b ↔ ∃ k, Hit (F k) a b) ∧
  ∀ a b k l, Hit (F k) a b → Hit (F l) a b → k = l

def RectProduct {α β : Type} (R S : Rectangle α β) : Rectangle α β :=
  ⟨fun a => R.left a ∧ S.left a, fun b => R.right b ∧ S.right b⟩

theorem rect_product_hit {α β : Type} (R S : Rectangle α β) (a : α) (b : β) :
    Hit (RectProduct R S) a b ↔ Hit R a b ∧ Hit S a b := by
  constructor
  · intro h
    exact ⟨⟨h.1.1,h.2.1⟩,⟨h.1.2,h.2.2⟩⟩
  · intro h
    exact ⟨⟨h.1.1,h.2.1⟩,⟨h.1.2,h.2.2⟩⟩

theorem exact_product {α β ι κ : Type}
    {R S : α → β → Prop} {F : ι → Rectangle α β} {G : κ → Rectangle α β}
    (hF : Exact R F) (hG : Exact S G) :
    Exact (fun a b => R a b ∧ S a b)
      (fun p : ι × κ => RectProduct (F p.1) (G p.2)) := by
  constructor
  · intro a b
    constructor
    · intro h
      obtain ⟨i,hi⟩ := (hF.1 a b).1 h.1
      obtain ⟨j,hj⟩ := (hG.1 a b).1 h.2
      exact ⟨(i,j),(rect_product_hit _ _ _ _).2 ⟨hi,hj⟩⟩
    · intro h
      obtain ⟨⟨i,j⟩,h⟩ := h
      have hh := (rect_product_hit _ _ _ _).1 h
      exact ⟨(hF.1 a b).2 ⟨i,hh.1⟩,(hG.1 a b).2 ⟨j,hh.2⟩⟩
  · intro a b k l hk hl
    have hk' := (rect_product_hit _ _ _ _).1 hk
    have hl' := (rect_product_hit _ _ _ _).1 hl
    exact Prod.ext (hF.2 a b _ _ hk'.1 hl'.1) (hG.2 a b _ _ hk'.2 hl'.2)

def RectUnion {α β ι κ : Type} (F : ι → Rectangle α β) (G : κ → Rectangle α β) :
    ι ⊕ κ → Rectangle α β
  | Sum.inl k => F k
  | Sum.inr k => G k

theorem exact_disjoint_union {α β ι κ : Type}
    {R S : α → β → Prop} {F : ι → Rectangle α β} {G : κ → Rectangle α β}
    (hF : Exact R F) (hG : Exact S G)
    (hd : ∀ a b, ¬ (R a b ∧ S a b)) :
    Exact (fun a b => R a b ∨ S a b) (RectUnion F G) := by
  constructor
  · intro a b
    constructor
    · intro h
      rcases h with h | h
      · obtain ⟨k,hk⟩ := (hF.1 a b).1 h
        exact ⟨Sum.inl k,hk⟩
      · obtain ⟨k,hk⟩ := (hG.1 a b).1 h
        exact ⟨Sum.inr k,hk⟩
    · intro h
      obtain ⟨k,hk⟩ := h
      cases k with
      | inl k => exact Or.inl ((hF.1 a b).2 ⟨k,hk⟩)
      | inr k => exact Or.inr ((hG.1 a b).2 ⟨k,hk⟩)
  · intro a b k l hk hl
    cases k with
    | inl i =>
      cases l with
      | inl j => exact congrArg Sum.inl (hF.2 a b i j hk hl)
      | inr j => exact False.elim (hd a b ⟨(hF.1 a b).2 ⟨i,hk⟩,
                                              (hG.1 a b).2 ⟨j,hl⟩⟩)
    | inr i =>
      cases l with
      | inl j => exact False.elim (hd a b ⟨(hF.1 a b).2 ⟨j,hl⟩,
                                              (hG.1 a b).2 ⟨i,hk⟩⟩)
      | inr j => exact congrArg Sum.inr (hG.2 a b i j hk hl)

-- De-duplicate an OR by taking the second relation only outside the first.
theorem exact_or_priority {α β ι κ η : Type}
    {R S : α → β → Prop} {F : ι → Rectangle α β} {G : κ → Rectangle α β}
    {C : η → Rectangle α β}
    (hF : Exact R F) (hG : Exact S G) (hC : Exact (fun a b => ¬ R a b) C) :
    Exact (fun a b => R a b ∨ S a b)
      (RectUnion F (fun p : η × κ => RectProduct (C p.1) (G p.2))) := by
  have h := exact_disjoint_union hF (exact_product hC hG)
    (fun a b hh => hh.2.1 hh.1)
  constructor
  · intro a b
    rw [← h.1 a b]
    constructor
    · intro hh
      rcases hh with hr | hs
      · exact Or.inl hr
      · by_cases hr : R a b
        · exact Or.inl hr
        · exact Or.inr ⟨hr,hs⟩
    · intro hh
      rcases hh with hr | hs
      · exact Or.inl hr
      · exact Or.inr hs.2
  · exact h.2

-- When the first factor is irreflexive, product rectangles have disjoint sides.
theorem exact_irreflexive_disjoint {α ι : Type}
    {R : α → α → Prop} {F : ι → Rectangle α α}
    (hF : Exact R F) (hi : ∀ a, ¬ R a a) :
    ∀ k a, ¬ (F k).left a ∨ ¬ (F k).right a := by
  intro k a
  by_cases hl : (F k).left a
  · right
    intro hr
    exact hi a ((hF.1 a a).2 ⟨k,hl,hr⟩)
  · exact Or.inl hl

-- Independently checked grounded dominance-grid realization.
structure GridPair where
  a : Int
  b : Int
  deriving DecidableEq, Repr

def InSquare (m : Int) (p : GridPair) : Prop :=
  (1 ≤ p.a ∧ p.a ≤ m) ∧ (1 ≤ p.b ∧ p.b ≤ m)

def K (m : Int) : Int := 2*m+2

def AH (m : Int) (p : GridPair) : Int :=
  2*(K m * p.b + p.a)

def AE (m : Int) (p : GridPair) : Int :=
  2*(K m * (m-p.a) + m + 1)

def BX (m : Int) (p : GridPair) : Int :=
  2*(K m * (m-p.a) + p.b)

def BH (m : Int) (p : GridPair) : Int :=
  2*(K m * p.b + m + p.a)

theorem band_le_iff {k u v s t : Int}
    (hk : 0 < k) (hst : s ≤ t) (hgap : t-s < k) :
    k*u+s ≤ k*v+t ↔ u ≤ v := by
  constructor
  · intro h
    by_cases hn : u ≤ v
    · exact hn
    · have huv : v+1 ≤ u := by omega
      have hm := Int.mul_le_mul_of_nonneg_left huv (show 0 ≤ k by omega)
      rw [Int.mul_add,Int.mul_one] at hm
      omega
  · intro h
    have hm := Int.mul_le_mul_of_nonneg_left h (show 0 ≤ k by omega)
    omega

theorem band_eq_iff {k u v s t : Int}
    (hk : 0 < k) (h1 : s-t < k) (h2 : t-s < k) :
    k*u+s = k*v+t ↔ u=v ∧ s=t := by
  constructor
  · intro he
    have huv : u = v := by
      by_cases hn : u = v
      · exact hn
      · by_cases h : u < v
        · have hm := Int.mul_le_mul_of_nonneg_left (show u+1 ≤ v by omega)
            (show 0 ≤ k by omega)
          rw [Int.mul_add,Int.mul_one] at hm
          omega
        · have hm := Int.mul_le_mul_of_nonneg_left (show v+1 ≤ u by omega)
            (show 0 ≤ k by omega)
          rw [Int.mul_add,Int.mul_one] at hm
          omega
    subst v
    exact ⟨rfl,by omega⟩
  · intro h
    rcases h with ⟨rfl,rfl⟩
    rfl

theorem ah_pos {m : Int} {p : GridPair} (hp : InSquare m p) : 0 < AH m p := by
  rcases hp with ⟨⟨ha,ha'⟩,⟨hb,hb'⟩⟩
  have hm : 0 ≤ K m := by unfold K; omega
  have h := Int.mul_nonneg hm (show 0 ≤ p.b by omega)
  unfold AH
  omega

theorem ae_pos {m : Int} {p : GridPair} (hp : InSquare m p) : 0 < AE m p := by
  rcases hp with ⟨⟨ha,ha'⟩,⟨hb,hb'⟩⟩
  have hm : 0 ≤ K m := by unfold K; omega
  have h := Int.mul_nonneg hm (show 0 ≤ m-p.a by omega)
  unfold AE
  omega

theorem bx_pos {m : Int} {p : GridPair} (hp : InSquare m p) : 0 < BX m p := by
  rcases hp with ⟨⟨ha,ha'⟩,⟨hb,hb'⟩⟩
  have hm : 0 ≤ K m := by unfold K; omega
  have h := Int.mul_nonneg hm (show 0 ≤ m-p.a by omega)
  unfold BX
  omega

theorem bh_pos {m : Int} {p : GridPair} (hp : InSquare m p) : 0 < BH m p := by
  rcases hp with ⟨⟨ha,ha'⟩,⟨hb,hb'⟩⟩
  have hm : 0 ≤ K m := by unfold K; omega
  have h := Int.mul_nonneg hm (show 0 ≤ p.b by omega)
  unfold BH
  omega

theorem bx_le_ae_iff {m : Int} {p q : GridPair}
    (hp : InSquare m p) (hq : InSquare m q) :
    BX m q ≤ AE m p ↔ p.a ≤ q.a := by
  rcases hp with ⟨⟨ha,ha'⟩,⟨hb,hb'⟩⟩
  rcases hq with ⟨⟨qa,qa'⟩,⟨qb,qb'⟩⟩
  have h := band_le_iff (k := K m) (u := m-q.a) (v := m-p.a)
    (s := q.b) (t := m+1) (by unfold K; omega) (by omega) (by unfold K; omega)
  unfold BX AE
  omega

theorem ah_le_bh_iff {m : Int} {p q : GridPair}
    (hp : InSquare m p) (hq : InSquare m q) :
    AH m p ≤ BH m q ↔ p.b ≤ q.b := by
  rcases hp with ⟨⟨ha,ha'⟩,⟨hb,hb'⟩⟩
  rcases hq with ⟨⟨qa,qa'⟩,⟨qb,qb'⟩⟩
  have h := band_le_iff (k := K m) (u := p.b) (v := q.b)
    (s := p.a) (t := m+q.a) (by unfold K; omega) (by omega) (by unfold K; omega)
  unfold AH BH
  omega

theorem ah_ne_bh {m : Int} {p q : GridPair}
    (hp : InSquare m p) (hq : InSquare m q) :
    AH m p ≠ BH m q := by
  rcases hp with ⟨⟨ha,ha'⟩,⟨hb,hb'⟩⟩
  rcases hq with ⟨⟨qa,qa'⟩,⟨qb,qb'⟩⟩
  have h := band_eq_iff (k := K m) (u := p.b) (v := q.b)
    (s := p.a) (t := m+q.a) (by unfold K; omega)
    (by unfold K; omega) (by unfold K; omega)
  unfold AH BH
  omega

theorem ah_inj {m : Int} {p q : GridPair} (hp : InSquare m p)
    (hq : InSquare m q) (he : AH m p = AH m q) : p = q := by
  rcases hp with ⟨⟨ha,ha'⟩,⟨hb,hb'⟩⟩
  rcases hq with ⟨⟨qa,qa'⟩,⟨qb,qb'⟩⟩
  have h := band_eq_iff (k := K m) (u := p.b) (v := q.b)
    (s := p.a) (t := q.a) (by unfold K; omega)
    (by unfold K; omega) (by unfold K; omega)
  unfold AH at he
  have hab : p.a = q.a ∧ p.b = q.b := by omega
  cases p; cases q
  simp_all

theorem bx_inj {m : Int} {p q : GridPair} (hp : InSquare m p)
    (hq : InSquare m q) (he : BX m p = BX m q) : p = q := by
  rcases hp with ⟨⟨ha,ha'⟩,⟨hb,hb'⟩⟩
  rcases hq with ⟨⟨qa,qa'⟩,⟨qb,qb'⟩⟩
  have h := band_eq_iff (k := K m) (u := m-p.a) (v := m-q.a)
    (s := p.b) (t := q.b) (by unfold K; omega)
    (by unfold K; omega) (by unfold K; omega)
  unfold BX at he
  have hab : p.a = q.a ∧ p.b = q.b := by omega
  cases p; cases q
  simp_all

theorem bh_inj {m : Int} {p q : GridPair} (hp : InSquare m p)
    (hq : InSquare m q) (he : BH m p = BH m q) : p = q := by
  rcases hp with ⟨⟨ha,ha'⟩,⟨hb,hb'⟩⟩
  rcases hq with ⟨⟨qa,qa'⟩,⟨qb,qb'⟩⟩
  have h := band_eq_iff (k := K m) (u := p.b) (v := q.b)
    (s := m+p.a) (t := m+q.a) (by unfold K; omega)
    (by unfold K; omega) (by unfold K; omega)
  unfold BH at he
  have hab : p.a = q.a ∧ p.b = q.b := by omega
  cases p; cases q
  simp_all

def CornerA (m : Int) (p : GridPair) : LShape :=
  ⟨-AH m p,AH m p,AE m p,AH m p+1⟩
def CornerB (m : Int) (p : GridPair) : LShape :=
  ⟨BX m p,-BX m p,BX m p+1,BH m p⟩
def AxisA (m : Int) (p : GridPair) : LShape :=
  ⟨-AH m p,AH m p,AE m p,0⟩
def AxisB (m : Int) (p : GridPair) : LShape :=
  ⟨BX m p,BH m p,BX m p+1,0⟩
def GridA (m : Int) (p : GridPair) : LShape :=
  ⟨-AH m p,AH m p,AE m p,AH m p⟩
def GridB (m : Int) (p : GridPair) : LShape :=
  ⟨BX m p,BH m p,BX m p,0⟩

theorem cornerA_ground {m : Int} {p : GridPair} (hp : InSquare m p) :
    (CornerA m p).x + (CornerA m p).y = 0 ∧
    (CornerA m p).x < (CornerA m p).hx ∧
    (CornerA m p).y < (CornerA m p).vy := by
  have h1 := ah_pos hp
  have h2 := ae_pos hp
  simp [CornerA]
  omega

theorem cornerB_ground {m : Int} {p : GridPair} (hp : InSquare m p) :
    (CornerB m p).x + (CornerB m p).y = 0 ∧
    (CornerB m p).x < (CornerB m p).hx ∧
    (CornerB m p).y < (CornerB m p).vy := by
  have h1 := bx_pos hp
  have h2 := bh_pos hp
  simp [CornerB]
  omega

theorem axisA_ground {m : Int} {p : GridPair} (hp : InSquare m p) :
    (AxisA m p).vy = 0 ∧
    (AxisA m p).x < (AxisA m p).hx ∧
    (AxisA m p).vy < (AxisA m p).y := by
  have h1 := ah_pos hp
  have h2 := ae_pos hp
  simp [AxisA]
  omega

theorem axisB_ground {m : Int} {p : GridPair} (hp : InSquare m p) :
    (AxisB m p).vy = 0 ∧
    (AxisB m p).x < (AxisB m p).hx ∧
    (AxisB m p).vy < (AxisB m p).y := by
  have h1 := bx_pos hp
  have h2 := bh_pos hp
  simp [AxisB]
  omega

theorem corner_cross {m : Int} {p q : GridPair}
    (hp : InSquare m p) (hq : InSquare m q) :
    Meet (CornerA m p) (CornerB m q) ↔ p.a ≤ q.a ∧ p.b ≤ q.b := by
  have h1 := ah_pos hp
  have h2 := ae_pos hp
  have h3 := bx_pos hq
  have h4 := bh_pos hq
  have h5 := bx_le_ae_iff hp hq
  have h6 := ah_le_bh_iff hp hq
  have hx : (CornerA m p).x ≠ (CornerB m q).x := by simp [CornerA,CornerB]; omega
  have hy : (CornerA m p).y ≠ (CornerB m q).y := by simp [CornerA,CornerB]; omega
  rw [meet_distinct _ _ hx hy]
  simp only [StrictHV,HV,CornerA,CornerB,Between]
  omega

theorem axis_cross {m : Int} {p q : GridPair}
    (hp : InSquare m p) (hq : InSquare m q) :
    Meet (AxisA m p) (AxisB m q) ↔ p.a ≤ q.a ∧ p.b ≤ q.b := by
  have h1 := ah_pos hp
  have h2 := ae_pos hp
  have h3 := bx_pos hq
  have h4 := bh_pos hq
  have h5 := bx_le_ae_iff hp hq
  have h6 := ah_le_bh_iff hp hq
  have h7 := ah_ne_bh hp hq
  have hx : (AxisA m p).x ≠ (AxisB m q).x := by simp [AxisA,AxisB]; omega
  have hy : (AxisA m p).y ≠ (AxisB m q).y := by exact h7
  rw [meet_distinct _ _ hx hy]
  simp only [StrictHV,HV,AxisA,AxisB,Between]
  omega

theorem grid_cross {m : Int} {p q : GridPair}
    (hp : InSquare m p) (hq : InSquare m q) :
    Meet (GridA m p) (GridB m q) ↔ p.a ≤ q.a ∧ p.b ≤ q.b := by
  have h1 := ah_pos hp
  have h2 := ae_pos hp
  have h3 := bx_pos hq
  have h4 := bh_pos hq
  have h5 := bx_le_ae_iff hp hq
  have h6 := ah_le_bh_iff hp hq
  have h7 := ah_ne_bh hp hq
  have hx : (GridA m p).x ≠ (GridB m q).x := by simp [GridA,GridB]; omega
  have hy : (GridA m p).y ≠ (GridB m q).y := by exact h7
  rw [meet_distinct _ _ hx hy]
  simp only [StrictHV,HV,GridA,GridB,Between]
  omega

theorem cornerA_independent {m : Int} {p q : GridPair}
    (hp : InSquare m p) (hq : InSquare m q) (hne : p ≠ q) :
    ¬ Meet (CornerA m p) (CornerA m q) := by
  have h1 := ah_pos hp
  have h2 := ah_pos hq
  have h3 := ae_pos hp
  have h4 := ae_pos hq
  have hd : AH m p ≠ AH m q := fun he => hne (ah_inj hp hq he)
  have hg : AH m p+1 < AH m q ∨ AH m q+1 < AH m p := by
    unfold AH at hd ⊢
    omega
  have hx : (CornerA m p).x ≠ (CornerA m q).x := by simp [CornerA]; omega
  have hy : (CornerA m p).y ≠ (CornerA m q).y := hd
  rw [meet_distinct _ _ hx hy]
  simp only [StrictHV,HV,CornerA,Between]
  omega

theorem cornerB_independent {m : Int} {p q : GridPair}
    (hp : InSquare m p) (hq : InSquare m q) (hne : p ≠ q) :
    ¬ Meet (CornerB m p) (CornerB m q) := by
  have hd : BX m p ≠ BX m q := fun he => hne (bx_inj hp hq he)
  have hg : BX m p+1 < BX m q ∨ BX m q+1 < BX m p := by
    unfold BX at hd ⊢
    omega
  have hx : (CornerB m p).x ≠ (CornerB m q).x := hd
  have hy : (CornerB m p).y ≠ (CornerB m q).y := by simp [CornerB]; omega
  rw [meet_distinct _ _ hx hy]
  simp only [StrictHV,HV,CornerB,Between]
  omega

theorem axisA_independent {m : Int} {p q : GridPair}
    (hp : InSquare m p) (hq : InSquare m q) (hne : p ≠ q) :
    ¬ Meet (AxisA m p) (AxisA m q) := by
  have h1 := ah_pos hp
  have h2 := ah_pos hq
  have h3 := ae_pos hp
  have h4 := ae_pos hq
  have hd : AH m p ≠ AH m q := fun he => hne (ah_inj hp hq he)
  have hx : (AxisA m p).x ≠ (AxisA m q).x := by simp [AxisA]; omega
  have hy : (AxisA m p).y ≠ (AxisA m q).y := hd
  rw [meet_distinct _ _ hx hy]
  simp only [StrictHV,HV,AxisA,Between]
  omega

theorem axisB_independent {m : Int} {p q : GridPair}
    (hp : InSquare m p) (hq : InSquare m q) (hne : p ≠ q) :
    ¬ Meet (AxisB m p) (AxisB m q) := by
  have hd : BX m p ≠ BX m q := fun he => hne (bx_inj hp hq he)
  have hg : BX m p+1 < BX m q ∨ BX m q+1 < BX m p := by
    unfold BX at hd ⊢
    omega
  have hx : (AxisB m p).x ≠ (AxisB m q).x := hd
  have hy : (AxisB m p).y ≠ (AxisB m q).y := fun he => hne (bh_inj hp hq he)
  rw [meet_distinct _ _ hx hy]
  simp only [StrictHV,HV,AxisB,Between]
  omega

theorem gridA_independent {m : Int} {p q : GridPair}
    (hp : InSquare m p) (hq : InSquare m q) (hne : p ≠ q) :
    ¬ Meet (GridA m p) (GridA m q) := by
  have hd : AH m p ≠ AH m q := fun he => hne (ah_inj hp hq he)
  have hx : (GridA m p).x ≠ (GridA m q).x := by simp [GridA]; omega
  have hy : (GridA m p).y ≠ (GridA m q).y := hd
  rw [meet_distinct _ _ hx hy]
  simp only [StrictHV,HV,GridA,Between]
  omega

theorem gridB_independent {m : Int} {p q : GridPair}
    (hp : InSquare m p) (hq : InSquare m q) (hne : p ≠ q) :
    ¬ Meet (GridB m p) (GridB m q) := by
  have hd : BX m p ≠ BX m q := fun he => hne (bx_inj hp hq he)
  have hx : (GridB m p).x ≠ (GridB m q).x := hd
  have hy : (GridB m p).y ≠ (GridB m q).y := fun he => hne (bh_inj hp hq he)
  rw [meet_distinct _ _ hx hy]
  simp only [StrictHV,HV,GridB,Between]
  omega

#print axioms band_le_iff
#print axioms band_eq_iff
#print axioms bx_le_ae_iff
#print axioms ah_le_bh_iff
#print axioms ah_ne_bh
#print axioms ah_inj
#print axioms bx_inj
#print axioms bh_inj
#print axioms cornerA_ground
#print axioms cornerB_ground
#print axioms axisA_ground
#print axioms axisB_ground
#print axioms corner_cross
#print axioms axis_cross
#print axioms grid_cross
#print axioms cornerA_independent
#print axioms cornerB_independent
#print axioms axisA_independent
#print axioms axisB_independent
#print axioms gridA_independent
#print axioms gridB_independent

#print axioms meet_iff
#print axioms meet_same_x
#print axioms meet_same_y
#print axioms meet_distinct
#print axioms meet_partition_cases
#print axioms common_horizontal_no_double
#print axioms common_vertical_no_double
#print axioms sw_orientation
#print axioms ne_orientation
#print axioms cross_or_product
#print axioms sw_injective
#print axioms ne_injective
#print axioms or_indicator
#print axioms and_indicator
#print axioms exact_product
#print axioms exact_disjoint_union
#print axioms exact_or_priority
#print axioms exact_irreflexive_disjoint

end GeoPartition45
