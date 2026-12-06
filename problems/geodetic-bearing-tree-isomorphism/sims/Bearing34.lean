import Std

/-! Agent 14: fully finite, kernel-checkable bearing-tree collision at order 34.
    Vertices 0..30 are PG(2,5) points in the displayed order; 31..33 are leaves.
    The arithmetic tables are certificates, NOT trusted premises. -/
namespace Bearing34
abbrev V := Fin 34
abbrev Graph := V → V → Bool
abbrev Dist := V → V → Nat
abbrev Parents := V → V → V

def allV : List V := List.finRange 34

def pt (u : Nat) : Nat × Nat × Nat :=
  if u < 25 then (1,u/5,u%5) else if u < 30 then (0,1,u-25) else (0,0,1)
def dot (u v : Nat) : Nat :=
  let (a,b,c) := pt u
  let (d,e,f) := pt v
  (a*d+b*e+c*f)%5

def base (k : Nat) (u : V) : Nat :=
  if u.val < 31 then u.val else if u.val == 31 then 0 else if u.val == 32 then 1 else k

def adj (k : Nat) (u v : V) : Bool :=
  !(u == v) &&
  (if u.val < 31 then
     if v.val < 31 then dot u.val v.val == 0 else u.val == base k v
   else if v.val < 31 then base k u == v.val else false)

def cd (u v : Nat) : Nat := if u==v then 0 else if dot u v==0 then 1 else 2

def dist (k : Nat) (u v : V) : Nat :=
  if u==v then 0 else (if u.val<31 then 0 else 1)+(if v.val<31 then 0 else 1)+cd (base k u) (base k v)

-- Walk lists omit the starting vertex, include the ending vertex for nonempty walks.
inductive Walk (g : Graph) : V → List V → V → Prop where
| nil (u : V) : Walk g u [] u
| cons {u v r : V} {t : List V} : g u v = true → Walk g v t r → Walk g u (v::t) r

def Shortest (g : Graph) (u r : V) (p : List V) : Prop :=
  Walk g u p r ∧ ∀ q, Walk g u q r → p.length ≤ q.length

def Geodetic (g : Graph) : Prop := ∀ u r, ∃ p, Shortest g u r p ∧ ∀ q, Shortest g u r q → q = p

def Pred (g : Graph) (d : Dist) (r v w : V) : Bool :=
  g v w && decide (d r w + 1 = d r v)

structure Certified (g : Graph) (d : Dist) (p : Parents) : Prop where
  zero : ∀ r, d r r = 0
  nonzero : ∀ r v, v ≠ r → d r v ≠ 0
  lip : ∀ r v w, g v w = true → d r v ≤ d r w + 1
  parent : ∀ r v w, Pred g d r v w = (decide (v ≠ r) && (w == p r v))

theorem walk_lower {g : Graph} {d : Dist} {p : Parents} (C : Certified g d p)
    {u r : V} {t : List V} (h : Walk g u t r) : d r u ≤ t.length := by
  induction h with
  | nil u => simp [C.zero]
  | @cons u v r t he hw ih =>
    have h := C.lip r u v he
    simp only [List.length_cons]
    omega

theorem certified_geodetic {g : Graph} {d : Dist} {p : Parents} (C : Certified g d p) : Geodetic g := by
  intro u r
  have aux (n : Nat) : ∀ v, d r v = n →
      ∃ t, Walk g v t r ∧ t.length = n ∧ ∀ q, Walk g v q r → q.length = n → q = t := by
    induction n with
    | zero =>
      intro v hv
      have e : v = r := by
        by_cases h : v = r
        · exact h
        · exact False.elim (C.nonzero r v h hv)
      subst v
      refine ⟨[], Walk.nil r, rfl, ?_⟩
      intro q hq hlen
      exact List.length_eq_zero_iff.mp hlen
    | succ n ih =>
      intro v hv
      have hne : v ≠ r := by
        intro e
        subst v
        rw [C.zero] at hv
        omega
      let w := p r v
      have hp : Pred g d r v w = true := by
        rw [C.parent]
        simp [hne,w]
      have hp' : g v w = true ∧ d r w + 1 = d r v := by
        simpa [Pred] using hp
      have hw : d r w = n := by omega
      obtain ⟨t, ht, hlen, hu⟩ := ih w hw
      refine ⟨w::t, Walk.cons hp'.1 ht, by simp [hlen], ?_⟩
      intro q hq hqLen
      cases hq with
      | nil v => simp at hqLen
      | @cons v z r q he htail =>
        simp only [List.length_cons] at hqLen
        have qlen : q.length = n := by omega
        have hl := walk_lower C htail
        have hL := C.lip r v z he
        have hz : d r z = n := by omega
        have hpr : Pred g d r v z = true := by
          simp [Pred,he,hz,hv]
        rw [C.parent] at hpr
        have hzw : z = w := by simpa [hne,w] using hpr
        subst z
        rw [hu q htail qlen]
  obtain ⟨t,ht,hlen,hu⟩ := aux (d r u) u rfl
  refine ⟨t,⟨ht,?_⟩,?_⟩
  · intro q hq
    rw [hlen]
    exact walk_lower C hq
  · intro q hq
    have hl := walk_lower C hq.1
    have hm := hq.2 t ht
    exact hu q hq.1 (by omega)

-- Every proposed distance is the length of an actual walk, and every shortest
-- walk has exactly that length. This connects the certificate to the source definition.
theorem exact_walk {g : Graph} {d : Dist} {p : Parents} (C : Certified g d p) (r u : V) :
    ∃ t, Walk g u t r ∧ t.length = d r u := by
  have aux (n : Nat) : ∀ v, d r v = n → ∃ t, Walk g v t r ∧ t.length = n := by
    induction n with
    | zero =>
      intro v hv
      have e : v = r := by
        by_cases h : v = r
        · exact h
        · exact False.elim (C.nonzero r v h hv)
      subst v
      exact ⟨[],Walk.nil r,rfl⟩
    | succ n ih =>
      intro v hv
      have hne : v ≠ r := by
        intro e
        subst v
        rw [C.zero] at hv
        omega
      let w := p r v
      have hp : Pred g d r v w = true := by
        rw [C.parent]
        simp [hne,w]
      have hp' : g v w = true ∧ d r w + 1 = d r v := by simpa [Pred] using hp
      have hw : d r w = n := by omega
      obtain ⟨t,ht,hlen⟩ := ih w hw
      exact ⟨w::t,Walk.cons hp'.1 ht,by simp [hlen]⟩
  exact aux (d r u) u rfl

theorem shortest_length {g : Graph} {d : Dist} {p : Parents} (C : Certified g d p)
    {r u : V} {t : List V} (h : Shortest g u r t) : t.length = d r u := by
  have lo := walk_lower C h.1
  obtain ⟨q,hq,hlen⟩ := exact_walk C r u
  have hi := h.2 q hq
  omega

theorem pred_shortest_iff {g : Graph} {d : Dist} {p : Parents} (C : Certified g d p) (r v w : V) :
    Pred g d r v w = true ↔ ∃ t, Shortest g v r (w::t) := by
  constructor
  · intro h
    have hp : g v w = true ∧ d r w + 1 = d r v := by simpa [Pred] using h
    obtain ⟨t,ht,hlen⟩ := exact_walk C r w
    refine ⟨t,Walk.cons hp.1 ht,?_⟩
    intro q hq
    have hl := walk_lower C hq
    simp only [List.length_cons]
    omega
  · rintro ⟨t,h⟩
    have len := shortest_length C h
    cases h.1 with
    | cons he ht =>
      have lo := walk_lower C ht
      have hi := C.lip r v w he
      simp only [List.length_cons] at len
      have eq : d r w + 1 = d r v := by omega
      simp [Pred,he,eq]

-- Explicit bijections and isomorphisms; no abstract axiom of finite cardinality.
structure Bij where
  f : V → V
  inv : V → V
  left : ∀ x, inv (f x) = x
  right : ∀ x, f (inv x) = x

theorem Bij.inj (b : Bij) {x y : V} (h : b.f x = b.f y) : x=y := by
  rw [← b.left x, ← b.left y, h]

theorem Bij.perm (b : Bij) : (allV.map b.f).Perm allV := by
  have nd : (allV.map b.f).Nodup := by
    rw [List.nodup_iff_pairwise_ne, List.pairwise_map]
    exact List.Pairwise.imp (fun h e => h (b.inj e)) (List.nodup_finRange 34)
  apply (List.perm_ext_iff_of_nodup nd (List.nodup_finRange 34)).2
  intro a
  constructor
  · intro _
    exact List.mem_finRange a
  · intro _
    apply List.mem_map.mpr
    exact ⟨b.inv a,List.mem_finRange _,b.right a⟩

structure GraphIso (g h : Graph) extends Bij where
  preserves : ∀ u v, g u v = h (f u) (f v)

def countV (P : V → Bool) : Nat := allV.countP P

theorem count_transfer (b : Bij) (P Q : V → Bool) (h : ∀ u, P u = Q (b.f u)) :
    countV P = countV Q := by
  have z := b.perm.countP_eq Q
  rw [List.countP_map] at z
  have hh : countV P = allV.countP (Q ∘ b.f) := by
    apply List.countP_congr
    intro x _
    simp [h x]
  exact hh.trans z

def deg (g : Graph) (u : V) : Nat := countV (g u)
def adjCount (g : Graph) (P : V → Bool) (u : V) : Nat := countV (fun v => g u v && P v)

theorem adjCount_iso {g h : Graph} (I : GraphIso g h) (P Q : V → Bool)
    (H : ∀ u, P u = Q (I.f u)) (u : V) :
    adjCount g P u = adjCount h Q (I.f u) := by
  apply count_transfer I.toBij
  intro v
  rw [I.preserves u v,H v]

theorem deg_iso {g h : Graph} (I : GraphIso g h) (u : V) : deg g u = deg h (I.f u) := by
  apply count_transfer I.toBij
  exact I.preserves u

abbrev Color := Nat × Nat × Nat × Nat × Nat

def color (g : Graph) (u : V) : Color :=
  (deg g u, adjCount g (fun v => deg g v == 1) u,
   adjCount g (fun v => deg g v == 5) u,
   adjCount g (fun v => deg g v == 6) u,
   adjCount g (fun v => deg g v == 7) u)

theorem color_iso {g h : Graph} (I : GraphIso g h) (u : V) : color g u = color h (I.f u) := by
  have eq (k : Nat) : adjCount g (fun v => deg g v == k) u = adjCount h (fun v => deg h v == k) (I.f u) := by
    apply adjCount_iso I
    intro v
    rw [deg_iso I v]
  simp only [color,deg_iso I u,eq]

def witness (g : Graph) (u : V) : Bool :=
  (color g u == (6,0,1,5,0)) && (adjCount g (fun v => color g v == (6,0,0,5,1)) u == 0)

theorem witness_iso {g h : Graph} (I : GraphIso g h) (u : V) : witness g u = witness h (I.f u) := by
  unfold witness
  rw [color_iso I u]
  have he : adjCount g (fun v => color g v == (6,0,0,5,1)) u = adjCount h (fun v => color h v == (6,0,0,5,1)) (I.f u) := by
    apply adjCount_iso I
    intro v
    rw [color_iso I v]
  rw [he]

-- The rooted bearing tree uses exactly the edges to the unique predecessor.
def tree (g : Graph) (d : Dist) (r : V) : Graph :=
  fun v w => Pred g d r v w || Pred g d r w v

def BearingEquivalent (g h : Graph) (d e : Dist) : Prop :=
  ∃ b : Bij, ∀ r, ∃ I : GraphIso (tree g d r) (tree h e (b.f r)), I.f r = b.f r

-- A parent-preserving bijection taking root to root is a tree isomorphism.
theorem tree_iso {g h : Graph} {d e : Dist} {p q : Parents}
    (C : Certified g d p) (D : Certified h e q) (r s : V) (b : Bij)
    (hr : b.f r=s) (hp : ∀ v, b.f (p r v) = q s (b.f v)) :
    ∃ I : GraphIso (tree g d r) (tree h e s), I.f r=s := by
  have eq (v w : V) : Pred g d r v w = Pred h e s (b.f v) (b.f w) := by
    rw [C.parent,D.parent,← hp v,← hr]
    have hne : v ≠ r ↔ b.f v ≠ b.f r := ⟨fun h k => h (b.inj k),fun h k => h (congrArg b.f k)⟩
    have heq : w = p r v ↔ b.f w = b.f (p r v) := ⟨congrArg b.f, b.inj⟩
    apply Bool.eq_iff_iff.mpr
    simp [hne,heq]
  refine ⟨{ toBij := b, preserves := ?_ },hr⟩
  intro v w
  simp only [tree,eq]

-- Source-level bearing-tree relation: union of first edges of shortest walks
-- from all vertices to the root. No externally supplied distance in this definition.
def BearingEdge (g : Graph) (r v w : V) : Prop :=
  (∃ t, Shortest g v r (w::t)) ∨ (∃ t, Shortest g w r (v::t))

def LiteralBearingEquivalent (g h : Graph) : Prop :=
  ∃ b : Bij, ∀ r, ∃ c : Bij, c.f r = b.f r ∧
    ∀ v w, BearingEdge g r v w ↔ BearingEdge h (b.f r) (c.f v) (c.f w)

theorem tree_literal {g : Graph} {d : Dist} {p : Parents} (C : Certified g d p) (r v w : V) :
    tree g d r v w = true ↔ BearingEdge g r v w := by
  simp only [tree,Bool.or_eq_true,BearingEdge,pred_shortest_iff C]

theorem literal_bearing {g h : Graph} {d e : Dist} {p q : Parents}
    (C : Certified g d p) (D : Certified h e q) (H : BearingEquivalent g h d e) :
    LiteralBearingEquivalent g h := by
  obtain ⟨b,hb⟩ := H
  refine ⟨b,?_⟩
  intro r
  obtain ⟨I,hI⟩ := hb r
  refine ⟨I.toBij,hI,?_⟩
  intro v w
  rw [← tree_literal C,← tree_literal D,I.preserves]

def pA : Array (Array Nat) := #[
  #[0, 25, 25, 25, 25, 30, 29, 27, 28, 26, 30, 28, 29, 26, 27, 30, 27, 26, 29, 28, 30, 26, 28, 27, 29, 0, 0, 0, 0, 0, 0, 0, 1, 2],
  #[25, 1, 25, 25, 1, 24, 4, 9, 14, 1, 14, 4, 19, 9, 1, 19, 4, 14, 24, 1, 9, 4, 24, 19, 1, 1, 9, 14, 19, 24, 25, 0, 1, 2],
  #[25, 25, 2, 25, 25, 22, 12, 2, 17, 7, 12, 7, 2, 22, 17, 17, 22, 2, 7, 12, 7, 17, 2, 12, 22, 2, 17, 7, 22, 12, 25, 0, 1, 2],
  #[25, 25, 25, 3, 25, 23, 8, 18, 3, 13, 13, 18, 23, 3, 8, 18, 13, 8, 3, 23, 8, 23, 13, 3, 18, 3, 13, 23, 8, 18, 25, 0, 1, 2],
  #[25, 4, 25, 25, 4, 21, 4, 11, 6, 1, 11, 4, 6, 16, 1, 16, 4, 21, 11, 1, 6, 4, 16, 21, 1, 4, 21, 16, 11, 6, 25, 0, 1, 2],
  #[30, 24, 22, 23, 21, 5, 20, 20, 20, 20, 30, 21, 23, 22, 24, 30, 22, 21, 24, 23, 5, 5, 5, 5, 5, 30, 21, 23, 22, 24, 5, 0, 1, 2],
  #[29, 4, 12, 8, 6, 20, 6, 20, 6, 20, 12, 4, 6, 16, 8, 16, 6, 8, 29, 12, 6, 4, 16, 12, 29, 4, 29, 16, 8, 6, 20, 0, 1, 2],
  #[27, 9, 7, 18, 11, 20, 20, 7, 20, 7, 11, 7, 2, 9, 27, 18, 27, 2, 7, 9, 7, 11, 2, 27, 18, 2, 9, 7, 11, 18, 20, 0, 1, 2],
  #[28, 14, 17, 8, 6, 20, 8, 20, 8, 20, 14, 28, 6, 3, 8, 17, 6, 8, 3, 28, 8, 17, 28, 3, 14, 3, 17, 14, 8, 6, 20, 0, 1, 2],
  #[26, 9, 7, 13, 1, 20, 20, 9, 20, 9, 13, 7, 19, 9, 1, 19, 13, 26, 7, 9, 9, 26, 13, 19, 1, 1, 9, 7, 19, 26, 20, 0, 1, 2],
  #[30, 14, 12, 13, 11, 30, 12, 11, 14, 13, 10, 10, 10, 10, 10, 30, 13, 14, 11, 12, 30, 11, 13, 12, 14, 30, 13, 14, 11, 12, 10, 0, 1, 2],
  #[28, 4, 7, 18, 11, 21, 4, 11, 28, 7, 11, 11, 10, 10, 10, 18, 4, 21, 11, 28, 7, 11, 28, 21, 18, 4, 21, 7, 11, 18, 10, 0, 1, 2],
  #[29, 19, 12, 23, 6, 23, 12, 2, 6, 19, 12, 10, 12, 10, 10, 19, 6, 2, 29, 12, 6, 23, 2, 12, 29, 2, 29, 23, 19, 12, 10, 0, 1, 2],
  #[26, 9, 22, 13, 16, 22, 16, 9, 3, 13, 13, 10, 10, 13, 10, 16, 13, 26, 3, 9, 9, 26, 13, 3, 22, 3, 13, 16, 22, 26, 10, 0, 1, 2],
  #[27, 14, 17, 8, 1, 24, 8, 27, 14, 1, 14, 10, 10, 10, 14, 17, 27, 14, 24, 1, 8, 17, 24, 27, 14, 1, 17, 14, 8, 24, 10, 0, 1, 2],
  #[30, 19, 17, 18, 16, 30, 16, 18, 17, 19, 30, 18, 19, 16, 17, 15, 15, 15, 15, 15, 30, 17, 16, 19, 18, 30, 17, 16, 19, 18, 15, 0, 1, 2],
  #[27, 4, 22, 13, 16, 22, 16, 27, 6, 13, 13, 4, 6, 16, 27, 16, 16, 15, 15, 15, 6, 4, 16, 27, 22, 4, 13, 16, 22, 6, 15, 0, 1, 2],
  #[26, 14, 17, 8, 21, 21, 8, 2, 17, 26, 14, 21, 2, 26, 17, 17, 15, 17, 15, 15, 8, 17, 2, 21, 14, 2, 17, 14, 8, 26, 15, 0, 1, 2],
  #[29, 24, 7, 18, 11, 24, 29, 18, 3, 7, 11, 18, 29, 3, 24, 18, 15, 15, 18, 15, 7, 11, 24, 3, 18, 3, 29, 7, 11, 18, 15, 0, 1, 2],
  #[28, 19, 12, 23, 1, 23, 12, 9, 28, 19, 12, 28, 19, 9, 1, 19, 15, 15, 15, 19, 9, 23, 28, 19, 1, 1, 9, 23, 19, 12, 15, 0, 1, 2],
  #[30, 9, 7, 8, 6, 20, 20, 20, 20, 20, 30, 7, 6, 9, 8, 30, 6, 8, 7, 9, 20, 5, 5, 5, 5, 30, 9, 7, 8, 6, 20, 0, 1, 2],
  #[26, 4, 17, 23, 21, 21, 4, 11, 17, 26, 11, 21, 23, 26, 17, 17, 4, 21, 11, 23, 5, 21, 5, 21, 5, 4, 21, 23, 11, 26, 5, 0, 1, 2],
  #[28, 24, 22, 13, 16, 22, 16, 2, 28, 13, 13, 28, 2, 22, 24, 16, 22, 2, 24, 28, 5, 5, 22, 5, 22, 2, 13, 16, 22, 24, 5, 0, 1, 2],
  #[27, 19, 12, 23, 21, 23, 12, 27, 3, 19, 12, 21, 23, 3, 27, 19, 27, 21, 3, 23, 5, 23, 5, 23, 5, 3, 21, 23, 19, 12, 5, 0, 1, 2],
  #[29, 24, 22, 18, 1, 24, 29, 18, 14, 1, 14, 18, 29, 22, 24, 18, 22, 14, 24, 1, 5, 5, 24, 5, 24, 1, 29, 14, 22, 24, 5, 0, 1, 2],
  #[25, 25, 25, 25, 25, 30, 4, 2, 3, 1, 30, 4, 2, 3, 1, 30, 4, 2, 3, 1, 30, 4, 2, 3, 1, 25, 0, 0, 0, 0, 25, 0, 1, 2],
  #[26, 9, 17, 13, 21, 21, 29, 9, 17, 26, 13, 21, 29, 26, 17, 17, 13, 26, 29, 9, 9, 26, 13, 21, 29, 0, 26, 0, 0, 26, 0, 0, 1, 2],
  #[27, 14, 7, 23, 16, 23, 16, 27, 14, 7, 14, 7, 23, 16, 27, 16, 27, 14, 7, 23, 7, 23, 16, 27, 14, 0, 0, 27, 0, 0, 0, 0, 1, 2],
  #[28, 19, 22, 8, 11, 22, 8, 11, 28, 19, 11, 28, 19, 22, 8, 19, 22, 8, 11, 28, 8, 11, 28, 19, 22, 0, 0, 0, 28, 0, 0, 0, 1, 2],
  #[29, 24, 12, 18, 6, 24, 29, 18, 6, 26, 12, 18, 29, 26, 24, 18, 6, 26, 29, 12, 6, 26, 24, 12, 29, 0, 29, 0, 0, 29, 0, 0, 1, 2],
  #[30, 25, 25, 25, 25, 30, 20, 20, 20, 20, 30, 10, 10, 10, 10, 30, 15, 15, 15, 15, 30, 5, 5, 5, 5, 30, 0, 0, 0, 0, 30, 0, 1, 2],
  #[31, 25, 25, 25, 25, 30, 29, 27, 28, 26, 30, 28, 29, 26, 27, 30, 27, 26, 29, 28, 30, 26, 28, 27, 29, 0, 0, 0, 0, 0, 0, 31, 1, 2],
  #[25, 32, 25, 25, 1, 24, 4, 9, 14, 1, 14, 4, 19, 9, 1, 19, 4, 14, 24, 1, 9, 4, 24, 19, 1, 1, 9, 14, 19, 24, 25, 0, 32, 2],
  #[25, 25, 33, 25, 25, 22, 12, 2, 17, 7, 12, 7, 2, 22, 17, 17, 22, 2, 7, 12, 7, 17, 2, 12, 22, 2, 17, 7, 22, 12, 25, 0, 1, 33]
]
def pB : Array (Array Nat) := #[
  #[0, 25, 25, 25, 25, 30, 29, 27, 28, 26, 30, 28, 29, 26, 27, 30, 27, 26, 29, 28, 30, 26, 28, 27, 29, 0, 0, 0, 0, 0, 0, 0, 1, 3],
  #[25, 1, 25, 25, 1, 24, 4, 9, 14, 1, 14, 4, 19, 9, 1, 19, 4, 14, 24, 1, 9, 4, 24, 19, 1, 1, 9, 14, 19, 24, 25, 0, 1, 3],
  #[25, 25, 2, 25, 25, 22, 12, 2, 17, 7, 12, 7, 2, 22, 17, 17, 22, 2, 7, 12, 7, 17, 2, 12, 22, 2, 17, 7, 22, 12, 25, 0, 1, 3],
  #[25, 25, 25, 3, 25, 23, 8, 18, 3, 13, 13, 18, 23, 3, 8, 18, 13, 8, 3, 23, 8, 23, 13, 3, 18, 3, 13, 23, 8, 18, 25, 0, 1, 3],
  #[25, 4, 25, 25, 4, 21, 4, 11, 6, 1, 11, 4, 6, 16, 1, 16, 4, 21, 11, 1, 6, 4, 16, 21, 1, 4, 21, 16, 11, 6, 25, 0, 1, 3],
  #[30, 24, 22, 23, 21, 5, 20, 20, 20, 20, 30, 21, 23, 22, 24, 30, 22, 21, 24, 23, 5, 5, 5, 5, 5, 30, 21, 23, 22, 24, 5, 0, 1, 3],
  #[29, 4, 12, 8, 6, 20, 6, 20, 6, 20, 12, 4, 6, 16, 8, 16, 6, 8, 29, 12, 6, 4, 16, 12, 29, 4, 29, 16, 8, 6, 20, 0, 1, 3],
  #[27, 9, 7, 18, 11, 20, 20, 7, 20, 7, 11, 7, 2, 9, 27, 18, 27, 2, 7, 9, 7, 11, 2, 27, 18, 2, 9, 7, 11, 18, 20, 0, 1, 3],
  #[28, 14, 17, 8, 6, 20, 8, 20, 8, 20, 14, 28, 6, 3, 8, 17, 6, 8, 3, 28, 8, 17, 28, 3, 14, 3, 17, 14, 8, 6, 20, 0, 1, 3],
  #[26, 9, 7, 13, 1, 20, 20, 9, 20, 9, 13, 7, 19, 9, 1, 19, 13, 26, 7, 9, 9, 26, 13, 19, 1, 1, 9, 7, 19, 26, 20, 0, 1, 3],
  #[30, 14, 12, 13, 11, 30, 12, 11, 14, 13, 10, 10, 10, 10, 10, 30, 13, 14, 11, 12, 30, 11, 13, 12, 14, 30, 13, 14, 11, 12, 10, 0, 1, 3],
  #[28, 4, 7, 18, 11, 21, 4, 11, 28, 7, 11, 11, 10, 10, 10, 18, 4, 21, 11, 28, 7, 11, 28, 21, 18, 4, 21, 7, 11, 18, 10, 0, 1, 3],
  #[29, 19, 12, 23, 6, 23, 12, 2, 6, 19, 12, 10, 12, 10, 10, 19, 6, 2, 29, 12, 6, 23, 2, 12, 29, 2, 29, 23, 19, 12, 10, 0, 1, 3],
  #[26, 9, 22, 13, 16, 22, 16, 9, 3, 13, 13, 10, 10, 13, 10, 16, 13, 26, 3, 9, 9, 26, 13, 3, 22, 3, 13, 16, 22, 26, 10, 0, 1, 3],
  #[27, 14, 17, 8, 1, 24, 8, 27, 14, 1, 14, 10, 10, 10, 14, 17, 27, 14, 24, 1, 8, 17, 24, 27, 14, 1, 17, 14, 8, 24, 10, 0, 1, 3],
  #[30, 19, 17, 18, 16, 30, 16, 18, 17, 19, 30, 18, 19, 16, 17, 15, 15, 15, 15, 15, 30, 17, 16, 19, 18, 30, 17, 16, 19, 18, 15, 0, 1, 3],
  #[27, 4, 22, 13, 16, 22, 16, 27, 6, 13, 13, 4, 6, 16, 27, 16, 16, 15, 15, 15, 6, 4, 16, 27, 22, 4, 13, 16, 22, 6, 15, 0, 1, 3],
  #[26, 14, 17, 8, 21, 21, 8, 2, 17, 26, 14, 21, 2, 26, 17, 17, 15, 17, 15, 15, 8, 17, 2, 21, 14, 2, 17, 14, 8, 26, 15, 0, 1, 3],
  #[29, 24, 7, 18, 11, 24, 29, 18, 3, 7, 11, 18, 29, 3, 24, 18, 15, 15, 18, 15, 7, 11, 24, 3, 18, 3, 29, 7, 11, 18, 15, 0, 1, 3],
  #[28, 19, 12, 23, 1, 23, 12, 9, 28, 19, 12, 28, 19, 9, 1, 19, 15, 15, 15, 19, 9, 23, 28, 19, 1, 1, 9, 23, 19, 12, 15, 0, 1, 3],
  #[30, 9, 7, 8, 6, 20, 20, 20, 20, 20, 30, 7, 6, 9, 8, 30, 6, 8, 7, 9, 20, 5, 5, 5, 5, 30, 9, 7, 8, 6, 20, 0, 1, 3],
  #[26, 4, 17, 23, 21, 21, 4, 11, 17, 26, 11, 21, 23, 26, 17, 17, 4, 21, 11, 23, 5, 21, 5, 21, 5, 4, 21, 23, 11, 26, 5, 0, 1, 3],
  #[28, 24, 22, 13, 16, 22, 16, 2, 28, 13, 13, 28, 2, 22, 24, 16, 22, 2, 24, 28, 5, 5, 22, 5, 22, 2, 13, 16, 22, 24, 5, 0, 1, 3],
  #[27, 19, 12, 23, 21, 23, 12, 27, 3, 19, 12, 21, 23, 3, 27, 19, 27, 21, 3, 23, 5, 23, 5, 23, 5, 3, 21, 23, 19, 12, 5, 0, 1, 3],
  #[29, 24, 22, 18, 1, 24, 29, 18, 14, 1, 14, 18, 29, 22, 24, 18, 22, 14, 24, 1, 5, 5, 24, 5, 24, 1, 29, 14, 22, 24, 5, 0, 1, 3],
  #[25, 25, 25, 25, 25, 30, 4, 2, 3, 1, 30, 4, 2, 3, 1, 30, 4, 2, 3, 1, 30, 4, 2, 3, 1, 25, 0, 0, 0, 0, 25, 0, 1, 3],
  #[26, 9, 17, 13, 21, 21, 29, 9, 17, 26, 13, 21, 29, 26, 17, 17, 13, 26, 29, 9, 9, 26, 13, 21, 29, 0, 26, 0, 0, 26, 0, 0, 1, 3],
  #[27, 14, 7, 23, 16, 23, 16, 27, 14, 7, 14, 7, 23, 16, 27, 16, 27, 14, 7, 23, 7, 23, 16, 27, 14, 0, 0, 27, 0, 0, 0, 0, 1, 3],
  #[28, 19, 22, 8, 11, 22, 8, 11, 28, 19, 11, 28, 19, 22, 8, 19, 22, 8, 11, 28, 8, 11, 28, 19, 22, 0, 0, 0, 28, 0, 0, 0, 1, 3],
  #[29, 24, 12, 18, 6, 24, 29, 18, 6, 26, 12, 18, 29, 26, 24, 18, 6, 26, 29, 12, 6, 26, 24, 12, 29, 0, 29, 0, 0, 29, 0, 0, 1, 3],
  #[30, 25, 25, 25, 25, 30, 20, 20, 20, 20, 30, 10, 10, 10, 10, 30, 15, 15, 15, 15, 30, 5, 5, 5, 5, 30, 0, 0, 0, 0, 30, 0, 1, 3],
  #[31, 25, 25, 25, 25, 30, 29, 27, 28, 26, 30, 28, 29, 26, 27, 30, 27, 26, 29, 28, 30, 26, 28, 27, 29, 0, 0, 0, 0, 0, 0, 31, 1, 3],
  #[25, 32, 25, 25, 1, 24, 4, 9, 14, 1, 14, 4, 19, 9, 1, 19, 4, 14, 24, 1, 9, 4, 24, 19, 1, 1, 9, 14, 19, 24, 25, 0, 32, 3],
  #[25, 25, 25, 33, 25, 23, 8, 18, 3, 13, 13, 18, 23, 3, 8, 18, 13, 8, 3, 23, 8, 23, 13, 3, 18, 3, 13, 23, 8, 18, 25, 0, 1, 33]
]
def treeMaps : Array (Array Nat) := #[
  #[0, 1, 3, 2, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33],
  #[0, 1, 3, 2, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33],
  #[0, 1, 3, 2, 4, 5, 9, 8, 7, 6, 10, 14, 13, 12, 11, 15, 19, 18, 17, 16, 20, 24, 23, 22, 21, 25, 29, 28, 27, 26, 30, 31, 32, 33],
  #[0, 1, 3, 2, 4, 5, 9, 8, 7, 6, 10, 14, 13, 12, 11, 15, 19, 18, 17, 16, 20, 24, 23, 22, 21, 25, 29, 28, 27, 26, 30, 31, 32, 33],
  #[0, 1, 3, 2, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33],
  #[0, 1, 3, 2, 4, 5, 6, 7, 8, 9, 10, 11, 13, 12, 14, 15, 19, 17, 18, 16, 20, 21, 23, 22, 24, 25, 26, 28, 27, 29, 30, 31, 32, 33],
  #[0, 1, 3, 2, 4, 5, 6, 7, 12, 9, 14, 11, 8, 13, 10, 15, 16, 19, 18, 17, 20, 21, 22, 28, 24, 25, 26, 27, 23, 29, 30, 31, 32, 33],
  #[0, 1, 3, 2, 4, 5, 7, 8, 9, 14, 12, 6, 13, 10, 11, 15, 19, 18, 17, 24, 20, 16, 23, 22, 21, 25, 27, 28, 29, 26, 30, 31, 32, 33],
  #[0, 1, 3, 2, 4, 5, 11, 6, 7, 8, 13, 14, 10, 12, 9, 15, 21, 18, 17, 16, 20, 24, 23, 22, 19, 25, 29, 26, 27, 28, 30, 31, 32, 33],
  #[0, 1, 3, 2, 4, 5, 6, 13, 8, 9, 11, 10, 12, 7, 14, 15, 18, 17, 16, 19, 20, 21, 27, 23, 24, 25, 26, 22, 28, 29, 30, 31, 32, 33],
  #[0, 1, 3, 2, 4, 5, 9, 7, 8, 6, 10, 11, 13, 12, 14, 15, 19, 17, 18, 16, 20, 21, 23, 22, 24, 25, 29, 27, 28, 26, 30, 31, 32, 33],
  #[0, 1, 3, 12, 4, 5, 6, 18, 8, 15, 7, 11, 2, 9, 20, 13, 16, 17, 10, 19, 24, 21, 22, 23, 14, 25, 26, 29, 28, 30, 27, 31, 32, 33],
  #[0, 1, 3, 2, 11, 5, 10, 8, 12, 7, 16, 4, 13, 6, 15, 19, 14, 18, 17, 9, 30, 24, 23, 22, 21, 25, 29, 28, 20, 26, 27, 31, 32, 33],
  #[0, 1, 3, 2, 11, 5, 13, 9, 7, 19, 6, 4, 8, 12, 16, 14, 10, 18, 17, 15, 28, 24, 23, 22, 21, 25, 29, 30, 27, 26, 20, 31, 32, 33],
  #[0, 1, 3, 11, 4, 5, 12, 7, 10, 9, 17, 2, 15, 21, 14, 6, 16, 8, 18, 19, 13, 20, 22, 23, 24, 25, 28, 27, 30, 29, 26, 31, 32, 33],
  #[0, 1, 3, 2, 4, 5, 6, 8, 7, 9, 10, 14, 12, 13, 11, 15, 16, 18, 17, 19, 20, 24, 22, 23, 21, 25, 29, 27, 28, 26, 30, 31, 32, 33],
  #[0, 1, 3, 17, 4, 9, 6, 7, 8, 18, 19, 11, 12, 15, 14, 22, 16, 2, 5, 24, 20, 21, 13, 23, 10, 25, 30, 27, 26, 29, 28, 31, 32, 33],
  #[0, 1, 3, 2, 16, 17, 9, 8, 7, 6, 5, 19, 13, 12, 24, 11, 4, 18, 10, 21, 20, 15, 23, 30, 14, 25, 29, 22, 27, 26, 28, 31, 32, 33],
  #[0, 1, 3, 2, 16, 10, 9, 8, 7, 6, 18, 15, 13, 12, 24, 21, 4, 5, 17, 11, 20, 19, 27, 22, 14, 25, 29, 28, 30, 26, 23, 31, 32, 33],
  #[0, 1, 3, 16, 4, 17, 5, 7, 8, 9, 21, 11, 23, 13, 14, 12, 2, 6, 10, 19, 20, 18, 22, 15, 24, 25, 26, 30, 28, 27, 29, 31, 32, 33],
  #[0, 1, 3, 2, 4, 5, 6, 8, 7, 9, 10, 14, 12, 13, 11, 15, 16, 18, 17, 19, 20, 21, 22, 23, 24, 25, 26, 28, 27, 29, 30, 31, 32, 33],
  #[0, 1, 3, 2, 4, 5, 6, 7, 12, 9, 10, 11, 8, 13, 19, 27, 16, 23, 18, 14, 20, 21, 22, 17, 24, 25, 26, 15, 28, 29, 30, 31, 32, 33],
  #[0, 1, 3, 2, 4, 5, 11, 8, 7, 6, 10, 14, 13, 12, 9, 17, 21, 18, 15, 16, 20, 22, 23, 24, 19, 25, 29, 26, 27, 28, 30, 31, 32, 33],
  #[0, 1, 3, 2, 4, 5, 9, 8, 7, 14, 10, 6, 13, 12, 11, 18, 19, 15, 17, 24, 20, 16, 21, 22, 23, 25, 27, 28, 29, 26, 30, 31, 32, 33],
  #[0, 1, 3, 2, 4, 5, 6, 13, 8, 9, 10, 16, 12, 7, 14, 28, 11, 17, 22, 19, 20, 21, 18, 23, 24, 25, 26, 27, 15, 29, 30, 31, 32, 33],
  #[0, 1, 3, 2, 4, 5, 6, 8, 7, 9, 10, 11, 13, 12, 14, 15, 16, 18, 17, 19, 20, 21, 23, 22, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33],
  #[0, 1, 3, 2, 4, 5, 6, 7, 10, 9, 8, 11, 12, 17, 16, 22, 14, 13, 18, 19, 20, 21, 15, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33],
  #[0, 3, 1, 4, 2, 6, 9, 14, 5, 8, 12, 10, 13, 11, 23, 18, 7, 19, 17, 15, 24, 22, 20, 16, 21, 25, 26, 27, 28, 29, 30, 31, 33, 32],
  #[0, 3, 1, 4, 2, 9, 7, 5, 11, 6, 13, 22, 14, 12, 10, 17, 15, 18, 16, 8, 21, 24, 19, 20, 23, 25, 26, 27, 28, 29, 30, 31, 33, 32],
  #[0, 1, 3, 2, 4, 5, 6, 10, 8, 9, 7, 19, 18, 13, 14, 23, 16, 17, 12, 11, 20, 21, 22, 15, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33],
  #[0, 1, 3, 2, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33],
  #[0, 1, 3, 2, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33],
  #[0, 1, 3, 2, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33],
  #[0, 1, 3, 2, 4, 5, 9, 8, 7, 6, 10, 14, 13, 12, 11, 15, 19, 18, 17, 16, 20, 24, 23, 22, 21, 25, 29, 28, 27, 26, 30, 31, 32, 33]
]
def roots : Array Nat := #[0, 1, 3, 2, 4, 5, 6, 8, 7, 9, 10, 11, 13, 12, 14, 15, 16, 18, 17, 19, 20, 21, 23, 22, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33]

def readTable (m : Array (Array Nat)) (r v : V) : V := Fin.ofNat 34 ((m[r.val]!).getD v.val 0)
def parentA : Parents := readTable pA
def parentB : Parents := readTable pB

def rootMap (r : V) : V := Fin.ofNat 34 (roots.getD r.val 0)
def vertexMap (r : V) : V → V := readTable treeMaps r

def invOf (f : V → V) (w : V) : V := (allV.find? (fun v => f v == w)).getD 0

set_option maxRecDepth 1000000
set_option maxHeartbeats 0
-- Every certificate is checked by reduction in the kernel; no native_decide.
theorem adj_A_simple : (∀ u, adj 2 u u = false) ∧ (∀ u v, adj 2 u v = adj 2 v u) := by decide
theorem adj_B_simple : (∀ u, adj 3 u u = false) ∧ (∀ u v, adj 3 u v = adj 3 v u) := by decide

theorem zeroA : ∀ r, dist 2 r r = 0 := by decide
theorem zeroB : ∀ r, dist 3 r r = 0 := by decide
theorem nzA : ∀ r v, v ≠ r → dist 2 r v ≠ 0 := by decide
theorem nzB : ∀ r v, v ≠ r → dist 3 r v ≠ 0 := by decide
theorem lipA : ∀ r v w, adj 2 v w = true → dist 2 r v ≤ dist 2 r w + 1 := by decide
theorem lipB : ∀ r v w, adj 3 v w = true → dist 3 r v ≤ dist 3 r w + 1 := by decide
theorem predA : ∀ r v w, Pred (adj 2) (dist 2) r v w = (decide (v ≠ r) && (w == parentA r v)) := by decide
theorem predB : ∀ r v w, Pred (adj 3) (dist 3) r v w = (decide (v ≠ r) && (w == parentB r v)) := by decide

theorem certA : Certified (adj 2) (dist 2) parentA := ⟨zeroA,nzA,lipA,predA⟩
theorem certB : Certified (adj 3) (dist 3) parentB := ⟨zeroB,nzB,lipB,predB⟩
theorem geoA : Geodetic (adj 2) := certified_geodetic certA
theorem geoB : Geodetic (adj 3) := certified_geodetic certB

theorem root_left : ∀ r, invOf rootMap (rootMap r) = r := by decide
theorem root_right : ∀ r, rootMap (invOf rootMap r) = r := by decide
theorem vertex_left : ∀ r v, invOf (vertexMap r) (vertexMap r v) = v := by decide
theorem vertex_right : ∀ r v, vertexMap r (invOf (vertexMap r) v) = v := by decide
theorem map_root : ∀ r, vertexMap r r = rootMap r := by decide
theorem map_parent : ∀ r v, vertexMap r (parentA r v) = parentB (rootMap r) (vertexMap r v) := by decide

def rootBij : Bij := ⟨rootMap,invOf rootMap,root_left,root_right⟩
def vertexBij (r : V) : Bij := ⟨vertexMap r,invOf (vertexMap r),vertex_left r,vertex_right r⟩

theorem bearing_equal : BearingEquivalent (adj 2) (adj 3) (dist 2) (dist 3) := by
  refine ⟨rootBij,?_⟩
  intro r
  exact tree_iso certA certB r (rootMap r) (vertexBij r) (map_root r) (map_parent r)

theorem witnessA : ∀ u, witness (adj 2) u = false := by decide
theorem witnessB : witness (adj 3) (8 : V) = true := by decide

theorem noniso : ¬ Nonempty (GraphIso (adj 2) (adj 3)) := by
  rintro ⟨I⟩
  have he := witness_iso I (I.inv 8)
  rw [I.right,witnessA,witnessB] at he
  contradiction

theorem bearing_literal : LiteralBearingEquivalent (adj 2) (adj 3) := literal_bearing certA certB bearing_equal

-- Literal final theorem: two finite loopless undirected connected geodetic graphs
-- on 34 vertices, with isomorphic rooted bearing trees under a root bijection,
-- but no isomorphism of the graphs.
theorem counterexample :
    ((∀ u, adj 2 u u = false) ∧ (∀ u v, adj 2 u v = adj 2 v u)) ∧
    ((∀ u, adj 3 u u = false) ∧ (∀ u v, adj 3 u v = adj 3 v u)) ∧
    Geodetic (adj 2) ∧ Geodetic (adj 3) ∧
    LiteralBearingEquivalent (adj 2) (adj 3) ∧
    ¬ Nonempty (GraphIso (adj 2) (adj 3)) :=
  ⟨adj_A_simple,adj_B_simple,geoA,geoB,bearing_literal,noniso⟩

#print axioms certified_geodetic
#print axioms tree_iso
#print axioms witness_iso
#print axioms certA
#print axioms certB
#print axioms bearing_equal
#print axioms pred_shortest_iff
#print axioms bearing_literal
#print axioms noniso
#print axioms counterexample
end Bearing34
