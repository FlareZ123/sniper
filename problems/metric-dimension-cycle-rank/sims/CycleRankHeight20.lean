import Std

/-! Independent graph-theoretic core of A116's cycle-rank proof.
The topological balancing lemma and construction of the balanced height
are not assumed as axioms: they are explicit hypotheses of the theorem
below, to be supplied by the separate analytic proof.  The edge lengths
are positive integers here (including unit graph distance).  The same
inequalities in the analytic proof hold for strictly positive real lengths.
-/
namespace CycleRankHeight20

inductive Walk {V : Type} (adj : V → V → Prop) (len : V → V → Nat) : V → V → Nat → Prop
  | nil (u : V) : Walk adj len u u 0
  | cons {u v w : V} {n : Nat} : adj u v → Walk adj len v w n → Walk adj len u w (len u v + n)

structure Shortest {V : Type} (adj : V → V → Prop) (len : V → V → Nat) (dist : V → V → Nat) : Prop where
  attained : ∀ u v, Walk adj len u v (dist u v)
  minimal : ∀ {u v n}, Walk adj len u v n → dist u v ≤ n

structure LinearForest {V : Type} (F : V → V → Prop) where
  pathId : V → Nat
  pos : V → Nat
  injective : ∀ {u v}, pathId u = pathId v → pos u = pos v → u = v
  samePath : ∀ {u v}, F u v → pathId u = pathId v
  step : ∀ {u v}, F u v → pos u + 1 = pos v ∨ pos v + 1 = pos u

structure HeightData {V : Type} (adj F : V → V → Prop) (len : V → V → Nat) (h : V → Int) : Prop where
  positive : ∀ {u v}, adj u v → 0 < len u v
  forestAdj : ∀ {u v}, F u v → adj u v
  lip : ∀ {u v}, adj u v → h v ≤ h u + (len u v : Int)
  flat : ∀ {u v}, adj u v → ¬ F u v → h v = h u

def Rising {V : Type} (F : V → V → Prop) (len : V → V → Nat) (h : V → Int) (u v : V) : Prop :=
  F u v ∧ h v = h u + (len u v : Int)

theorem walkLip {V : Type} {adj : V → V → Prop} {len : V → V → Nat} {h : V → Int}
    (lip : ∀ {u v}, adj u v → h v ≤ h u + (len u v : Int))
    {u v : V} {n : Nat} (p : Walk adj len u v n) : h v ≤ h u + (n : Int) := by
  induction p with
  | nil u => omega
  | @cons u v w n edge rest ih =>
    have he := lip edge
    omega

theorem riseOfEquality {V : Type} {adj F : V → V → Prop} {len : V → V → Nat} {h : V → Int}
    (H : HeightData adj F len h) {u v : V} {n : Nat}
    (p : Walk adj len u v n) (eq : h v = h u + (n : Int)) : Walk (Rising F len h) len u v n := by
  induction p with
  | nil u => exact Walk.nil u
  | @cons u v w n edge rest ih =>
    have headLip := H.lip edge
    have tailLip := walkLip (adj := adj) (len := len) (h := h) H.lip rest
    have headEq : h v = h u + (len u v : Int) := by omega
    have tailEq : h w = h v + (n : Int) := by omega
    have fe : F u v := by
      by_cases f : F u v
      · exact f
      · have hf := H.flat edge f
        have hp := H.positive edge
        omega
    exact Walk.cons ⟨fe, headEq⟩ (ih tailEq)

theorem risingHeight {V : Type} {F : V → V → Prop} {len : V → V → Nat} {h : V → Int}
    {u v : V} {n : Nat} (p : Walk (Rising F len h) len u v n) : h v = h u + (n : Int) := by
  induction p with
  | nil u => omega
  | @cons u v w n edge rest ih =>
    have he := edge.2
    omega

theorem risingAdj {V : Type} {adj F : V → V → Prop} {len : V → V → Nat} {h : V → Int}
    (H : HeightData adj F len h) {u v : V} {n : Nat}
    (p : Walk (Rising F len h) len u v n) : Walk adj len u v n := by
  induction p with
  | nil u => exact Walk.nil u
  | @cons u v w n edge rest ih => exact Walk.cons (H.forestAdj edge.1) ih

theorem risingSamePath {V : Type} {F : V → V → Prop} {len : V → V → Nat} {h : V → Int}
    (L : LinearForest F) {u v : V} {n : Nat} (p : Walk (Rising F len h) len u v n) :
    L.pathId u = L.pathId v := by
  induction p with
  | nil u => rfl
  | @cons u v w n edge rest ih => exact (L.samePath edge.1).trans ih

theorem crossUp {V : Type} {F : V → V → Prop} {len : V → V → Nat} {h : V → Int}
    (L : LinearForest F) {u v : V} {n : Nat} (p : Walk (Rising F len h) len u v n)
    (k : Nat) (a : L.pos u ≤ k) (b : k < L.pos v) :
    ∃ x y, Rising F len h x y ∧ L.pos x = k ∧ L.pos y = k + 1 ∧ L.pathId x = L.pathId u := by
  induction p with
  | nil u => omega
  | @cons u v w n edge rest ih =>
    by_cases c : L.pos v ≤ k
    · obtain ⟨x, y, e, px, py, pid⟩ := ih c b
      exact ⟨x, y, e, px, py, pid.trans (L.samePath edge.1).symm⟩
    · have step := L.step edge.1
      refine ⟨u, v, edge, ?_, ?_, rfl⟩ <;> omega

theorem crossDown {V : Type} {F : V → V → Prop} {len : V → V → Nat} {h : V → Int}
    (L : LinearForest F) {u v : V} {n : Nat} (p : Walk (Rising F len h) len u v n)
    (k : Nat) (a : k < L.pos u) (b : L.pos v ≤ k) :
    ∃ x y, Rising F len h x y ∧ L.pos x = k + 1 ∧ L.pos y = k ∧ L.pathId x = L.pathId u := by
  induction p with
  | nil u => omega
  | @cons u v w n edge rest ih =>
    by_cases c : k < L.pos v
    · obtain ⟨x, y, e, px, py, pid⟩ := ih c b
      exact ⟨x, y, e, px, py, pid.trans (L.samePath edge.1).symm⟩
    · have step := L.step edge.1
      refine ⟨u, v, edge, ?_, ?_, rfl⟩ <;> omega

/-- The two traversals need not avoid cut edges.  They are forbidden only
    by opposite saturation across one cut of the *original* path. -/
theorem noOppositeCrossings {V : Type} {adj F : V → V → Prop} {len : V → V → Nat} {h : V → Int}
    (L : LinearForest F) (H : HeightData adj F len h)
    {a b c d : V} {n m k : Nat}
    (p : Walk (Rising F len h) len a b n) (q : Walk (Rising F len h) len c d m)
    (same : L.pathId a = L.pathId c)
    (pa : L.pos a ≤ k) (pb : k < L.pos b) (pc : k < L.pos c) (pd : L.pos d ≤ k) : False := by
  obtain ⟨x, y, xy, px, py, ix⟩ := crossUp L p k pa pb
  obtain ⟨z, w, zw, pz, pw, iz⟩ := crossDown L q k pc pd
  have xw : x = w := L.injective (ix.trans (same.trans (iz.symm.trans (L.samePath zw.1)))) (px.trans pw.symm)
  have yz : y = z := L.injective ((L.samePath xy.1).symm.trans (ix.trans (same.trans iz.symm))) (py.trans pz.symm)
  subst w
  subst z
  have hxy := xy.2
  have hyx := zw.2
  have posxy := H.positive (H.forestAdj xy.1)
  have posyx := H.positive (H.forestAdj zw.1)
  omega

/-- A refined partition into disjoint contiguous rising components.
The interval and strictness hypotheses express precisely what cutting the
original paths gives; they do not assert metric resolution. -/
structure RisingPartition {V : Type} {F : V → V → Prop} (L : LinearForest F)
    (len : V → V → Nat) (h : V → Int) where
  block : V → Nat
  start : V → V
  startBlock : ∀ x, block (start x) = block x
  sameStart : ∀ {x y}, block x = block y → start x = start y
  startPath : ∀ x, L.pathId (start x) = L.pathId x
  walk : ∀ x, ∃ n, Walk (Rising F len h) len (start x) x n
  strict : ∀ {x y}, block x = block y → h x = h y → x = y
  separated : ∀ {x y}, block x ≠ block y → L.pathId x = L.pathId y →
    ∃ k, (L.pos (start x) ≤ k ∧ L.pos x ≤ k ∧ k < L.pos (start y) ∧ k < L.pos y) ∨
      (L.pos (start y) ≤ k ∧ L.pos y ≤ k ∧ k < L.pos (start x) ∧ k < L.pos x)

theorem ownStartEquality {V : Type} {adj F : V → V → Prop} {len : V → V → Nat} {h : V → Int}
    {dist : V → V → Nat} (L : LinearForest F) (H : HeightData adj F len h)
    (S : Shortest adj len dist) (P : RisingPartition L len h) (x : V) :
    h x = h (P.start x) + (dist (P.start x) x : Int) := by
  obtain ⟨n, w⟩ := P.walk x
  have nEq := risingHeight w
  have upper := S.minimal (risingAdj H w)
  have lower := walkLip (adj := adj) (len := len) (h := h) H.lip (S.attained (P.start x) x)
  omega

/-- Full resolving implication for the abstract weighted graph.  Distances
    are exactly shortest walk costs, not arbitrary assumed metric codes. -/
theorem startsResolve {V : Type} {adj F : V → V → Prop} {len : V → V → Nat} {h : V → Int}
    {dist : V → V → Nat} (L : LinearForest F) (H : HeightData adj F len h)
    (S : Shortest adj len dist) (P : RisingPartition L len h) {x y : V}
    (codes : ∀ z, dist (P.start z) x = dist (P.start z) y) : x = y := by
  have ownX := ownStartEquality L H S P x
  have ownY := ownStartEquality L H S P y
  have dx := walkLip (adj := adj) (len := len) (h := h) H.lip (S.attained (P.start x) y)
  have dy := walkLip (adj := adj) (len := len) (h := h) H.lip (S.attained (P.start y) x)
  have cx := codes x
  have cy := codes y
  have heq : h x = h y := by omega
  by_cases sameBlock : P.block x = P.block y
  · exact P.strict sameBlock heq
  · exfalso
    have crossX : h y = h (P.start x) + (dist (P.start x) y : Int) := by omega
    have crossY : h x = h (P.start y) + (dist (P.start y) x : Int) := by omega
    have p := riseOfEquality H (S.attained (P.start x) y) crossX
    have q := riseOfEquality H (S.attained (P.start y) x) crossY
    have samePath : L.pathId x = L.pathId y := (P.startPath x).symm.trans (risingSamePath L p)
    have sameStartPath : L.pathId (P.start x) = L.pathId (P.start y) :=
      (P.startPath x).trans (samePath.trans (P.startPath y).symm)
    obtain ⟨k, sep⟩ := P.separated sameBlock samePath
    rcases sep with ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩
    · exact noOppositeCrossings L H p q sameStartPath a d c b
    · exact noOppositeCrossings L H q p sameStartPath.symm a d c b

#print axioms walkLip
#print axioms riseOfEquality
#print axioms risingHeight
#print axioms risingSamePath
#print axioms crossUp
#print axioms crossDown
#print axioms noOppositeCrossings
#print axioms ownStartEquality
#print axioms startsResolve

end CycleRankHeight20
