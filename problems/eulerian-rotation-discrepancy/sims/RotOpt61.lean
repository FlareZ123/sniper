import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace RotationOpt61

def good (a b c d : Bool) : Bool := (a == !b) && (a == c) && (a == !d)
def bit (b : Bool) : Nat := if b then 1 else 0
def bad (a b c d : Bool) : Nat := bit (!good a b c d)
def bal (a b c d : Bool) : Bool := (bit a + bit b + bit c + bit d == 2)
def diff (a b : Bool) : Nat := bit (a != b)
def same (a b : Bool) : Nat := bit (a == b)
def majority (a b c : Bool) : Bool := (a && b) || (a && c) || (b && c)

def triBad (a0 b0 a1 b1 a2 b2 t0 t1 t2 : Bool) : Nat :=
  bad a0 b0 t0 (!t2) + bad a1 b1 t1 (!t0) + bad a2 b2 t2 (!t1)

def wireBad (a b c d ab ac ad bc bd cd : Bool) : Nat :=
  bad (!a) ab ad ac + bad (!b) (!ab) bc bd +
  bad (!c) (!bc) cd (!ac) + bad (!d) (!ad) (!cd) (!bd)

theorem tri_majority : ∀ a b c : Bool,
    diff a (majority a b c) + diff b (majority a b c) + diff c (majority a b c) ≤ 1 := by decide

theorem tri_cost : ∀ a0 b0 a1 b1 a2 b2 t0 t1 t2 : Bool,
    diff a0 (majority a0 a1 a2) + diff a1 (majority a0 a1 a2) +
    diff a2 (majority a0 a1 a2) ≤ triBad a0 b0 a1 b1 a2 b2 t0 t1 t2 := by decide

theorem tri_build : ∀ a0 a1 a2 t : Bool,
    triBad a0 (!a0) a1 (!a1) a2 (!a2) t t t = diff a0 t + diff a1 t + diff a2 t ∧
    bal a0 (!a0) t (!t) = true ∧ bal a1 (!a1) t (!t) = true ∧ bal a2 (!a2) t (!t) = true := by decide

theorem wire_boundary : ∀ a b c d ab ac ad bc bd cd : Bool,
    wireBad a b c d ab ac ad bc bd cd = 0 → b = !a ∧ c = !a ∧ d = a := by decide

theorem wire_build : ∀ a : Bool,
    wireBad a (!a) (!a) a a a (!a) a (!a) a = 0 ∧
    bal (!a) a (!a) a = true ∧ bal a (!a) a (!a) = true := by decide

theorem edge_charge : ∀ (a b x y : Bool) (w : Nat),
    (w = 0 → b = !a) → same x y ≤ diff a x + diff b y + w := by
  intro a b x y w h
  cases a <;> cases b <;> cases x <;> cases y <;> simp_all [same,diff,bit] <;> omega

theorem build_edge_cost : ∀ a b : Bool, diff (!a) b = same a b := by decide


def capBad (a b e02 e03 e04 e12 e13 e14 e23 e24 e34 : Bool) : Nat :=
  bad (!a) e03 e02 e04 + bad (!b) e12 e14 e13 +
  bad (!e02) e23 (!e12) e24 + bad (!e03) (!e13) e34 (!e23) +
  bad (!e04) (!e24) (!e14) (!e34)

theorem cap_build : ∀ a : Bool,
    capBad a (!a) (!a) a a (!a) (!a) a (!a) (!a) (!a) = 0 := by decide

theorem good_bal : ∀ a b c d : Bool, good a b c d = true → bal a b c d = true := by decide

variable {V : Type}
abbrev Port (V : Type) := V × Fin 3
abbrev Edge (V : Type) := Port V × Port V

def cost {A : Type} (f : A → Nat) (l : List A) : Nat := (l.map f).sum

@[simp] theorem cost_nil {A : Type} (f : A → Nat) : cost f [] = 0 := rfl
@[simp] theorem cost_cons {A : Type} (f : A → Nat) (a : A) (l : List A) :
    cost f (a::l) = f a + cost f l := rfl

theorem cost_append {A : Type} (f : A → Nat) (l r : List A) :
    cost f (l ++ r) = cost f l + cost f r := by simp [cost]

theorem cost_perm {A : Type} (f : A → Nat) {l r : List A} (h : l.Perm r) :
    cost f l = cost f r := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp [ih]
  | swap a b l => simp; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem cost_le {A : Type} (f g : A → Nat) (l : List A)
    (h : ∀ a ∈ l, f a ≤ g a) : cost f l ≤ cost g l := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have h1 := h a (by simp)
    have h2 := ih (fun b hb => h b (by simp [hb]))
    simp; omega

theorem cost_eq {A : Type} (f g : A → Nat) (l : List A)
    (h : ∀ a ∈ l, f a = g a) : cost f l = cost g l := by
  exact Nat.le_antisymm (cost_le f g l (fun a ha => by simp [h a ha]))
    (cost_le g f l (fun a ha => by simp [h a ha]))

theorem cost_zero {A : Type} (l : List A) : cost (fun _ => 0) l = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [ih]

theorem cost_add {A : Type} (f g : A → Nat) (l : List A) :
    cost (fun a => f a + g a) l = cost f l + cost g l := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [ih]; omega

def edgePorts (es : List (Edge V)) : List (Port V) := es.flatMap (fun e => [e.1,e.2])
def allPorts (vs : List V) : List (Port V) := vs.flatMap (fun v => [(v,0),(v,1),(v,2)])

theorem edge_cost (f : Port V → Nat) (es : List (Edge V)) :
    cost f (edgePorts es) = cost (fun e => f e.1 + f e.2) es := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    change cost f (e.1::e.2::edgePorts es) = _
    simp [ih] <;> omega

theorem vertex_cost (f : Port V → Nat) (vs : List V) :
    cost f (allPorts vs) = cost (fun v => f (v,0) + f (v,1) + f (v,2)) vs := by
  induction vs with
  | nil => rfl
  | cons v vs ih =>
    change cost f ((v,0)::(v,1)::(v,2)::allPorts vs) = _
    simp [ih] <;> omega

def phaseColor (p : Port V → Bool) (v : V) : Bool := majority (p (v,0)) (p (v,1)) (p (v,2))
def triangleCost (p q t : Port V → Bool) (v : V) : Nat :=
    triBad (p (v,0)) (q (v,0)) (p (v,1)) (q (v,1)) (p (v,2)) (q (v,2))
      (t (v,0)) (t (v,1)) (t (v,2))
def uncut (c : V → Bool) (e : Edge V) : Nat := same (c e.1.1) (c e.2.1)
def mismatch (p : Port V → Bool) (c : V → Bool) (a : Port V) : Nat := diff (p a) (c a.1)

-- All-order lower bound: edge charging, port disjointness/coverage, triangle majority.
theorem global_lower (vs : List V) (es : List (Edge V)) (unused : List (Port V))
    (cover : (edgePorts es ++ unused).Perm (allPorts vs))
    (p q t : Port V → Bool) (w : Edge V → Nat)
    (wire : ∀ e ∈ es, w e = 0 → p e.2 = !(p e.1)) :
    cost (uncut (phaseColor p)) es ≤ cost (triangleCost p q t) vs + cost w es := by
  let f := mismatch p (phaseColor p)
  have he := cost_le (uncut (phaseColor p)) (fun e => (f e.1 + f e.2) + w e) es
    (fun e hm => edge_charge (p e.1) (p e.2) (phaseColor p e.1.1) (phaseColor p e.2.1) (w e) (wire e hm))
  rw [cost_add, ← edge_cost] at he
  have hp := cost_perm f cover
  rw [cost_append] at hp
  have ht := cost_le (fun v => f (v,0) + f (v,1) + f (v,2)) (triangleCost p q t) vs
    (fun v _ => tri_cost (p (v,0)) (q (v,0)) (p (v,1)) (q (v,1)) (p (v,2)) (q (v,2))
      (t (v,0)) (t (v,1)) (t (v,2)))
  rw [← vertex_cost] at ht
  omega

-- The actual per-port assignment for the constructive upper bound.
def assignments (c : V → Bool) (es : List (Edge V)) (unused : List (Port V)) : List (Port V × Bool) :=
  (es.flatMap (fun e => [(e.1,c e.1.1),(e.2,!(c e.1.1))])) ++ unused.map (fun a => (a,c a.1))

theorem assignment_keys (c : V → Bool) (es : List (Edge V)) (unused : List (Port V)) :
    (assignments c es unused).map Prod.fst = edgePorts es ++ unused := by
  simp [assignments,List.map_flatMap,edgePorts,List.map_map,Function.comp_def]

theorem unique_assignment {A : Type} (l : List (A × Bool))
    (hn : (l.map Prod.fst).Nodup) (a : A) (b c : Bool)
    (hb : (a,b) ∈ l) (hc : (a,c) ∈ l) : b = c := by
  induction l with
  | nil => simp at hb
  | cons x l ih =>
    have hn' := List.nodup_cons.mp (show (x.1 :: l.map Prod.fst).Nodup from hn)
    rcases List.mem_cons.mp hb with hb | hb <;> rcases List.mem_cons.mp hc with hc | hc
    · exact congrArg Prod.snd (hb.trans hc.symm)
    · exfalso; apply hn'.1; rw [← hb]; exact List.mem_map.mpr ⟨(a,c),hc,rfl⟩
    · exfalso; apply hn'.1; rw [← hc]; exact List.mem_map.mpr ⟨(a,b),hb,rfl⟩
    · exact ih hn'.2 hb hc

noncomputable def phaseFrom {A : Type} (l : List (A × Bool)) (a : A) : Bool := by
  classical
  exact if h : ∃ b, (a,b) ∈ l then Classical.choose h else false

theorem phaseFrom_spec {A : Type} (l : List (A × Bool)) (hn : (l.map Prod.fst).Nodup)
    (a : A) (b : Bool) (hb : (a,b) ∈ l) : phaseFrom l a = b := by
  unfold phaseFrom
  have h : ∃ c, (a,c) ∈ l := ⟨b,hb⟩
  rw [dite_eq_left h]
  exact unique_assignment l hn a _ b (Classical.choose_spec h) hb

theorem upper_assignment (c : V → Bool) (es : List (Edge V)) (unused : List (Port V))
    (nd : (edgePorts es ++ unused).Nodup) :
    ∃ p : Port V → Bool,
      (∀ e ∈ es, p e.1 = c e.1.1 ∧ p e.2 = !(c e.1.1)) ∧
      (∀ a ∈ unused, p a = c a.1) := by
  let l := assignments c es unused
  have hn : (l.map Prod.fst).Nodup := by simpa [l,assignment_keys] using nd
  refine ⟨phaseFrom l, ?_, ?_⟩
  · intro e he
    constructor <;> apply phaseFrom_spec l hn <;> simp only [l, assignments, List.mem_append, List.mem_flatMap]
    · exact Or.inl ⟨e,he,by simp⟩
    · exact Or.inl ⟨e,he,by simp⟩
  · intro a ha
    apply phaseFrom_spec l hn
    exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨a,ha,rfl⟩))

theorem global_upper (vs : List V) (es : List (Edge V)) (unused : List (Port V))
    (cover : (edgePorts es ++ unused).Perm (allPorts vs))
    (nd : (edgePorts es ++ unused).Nodup) (c : V → Bool) :
    ∃ p : Port V → Bool,
      (∀ e ∈ es, p e.1 = c e.1.1 ∧ p e.2 = !(c e.1.1)) ∧
      (∀ a ∈ unused, p a = c a.1) ∧
      cost (triangleCost p (fun a => !(p a)) (fun a => c a.1)) vs = cost (uncut c) es := by
  obtain ⟨p,he,hu⟩ := upper_assignment c es unused nd
  refine ⟨p,he,hu,?_⟩
  let f := mismatch p c
  have ht := cost_eq (triangleCost p (fun a => !(p a)) (fun a => c a.1))
    (fun v => f (v,0) + f (v,1) + f (v,2)) vs
    (fun v _ => (tri_build (p (v,0)) (p (v,1)) (p (v,2)) (c v)).1)
  rw [← vertex_cost, ← cost_perm f cover, cost_append, edge_cost] at ht
  have he' : cost (fun e => f e.1 + f e.2) es = cost (uncut c) es := by
    apply cost_eq; intro e hm
    rcases he e hm with ⟨h1,h2⟩
    simp only [f,mismatch,h1,h2,uncut,build_edge_cost]
    cases c e.1.1 <;> simp [diff,bit]
  have hu' : cost f unused = 0 := by
    have h := cost_eq f (fun _ => 0) unused (fun a ha => by simp [f,mismatch,hu a ha,diff,bit])
    rw [h, cost_zero]
  omega

-- An orientation of the six interior wire edges, in increasing endpoint order.
structure WireBits where
  ab : Bool
  ac : Bool
  ad : Bool
  bc : Bool
  bd : Bool
  cd : Bool

-- The nine interior edges of the K5-minus-edge cap, in increasing endpoint order.
structure CapBits where
  e02 : Bool
  e03 : Bool
  e04 : Bool
  e12 : Bool
  e13 : Bool
  e14 : Bool
  e23 : Bool
  e24 : Bool
  e34 : Bool

def wireValue (a b c d : Bool) (x : WireBits) : Nat :=
  wireBad a b c d x.ab x.ac x.ad x.bc x.bd x.cd

def capValue (a b : Bool) (x : CapBits) : Nat :=
  capBad a b x.e02 x.e03 x.e04 x.e12 x.e13 x.e14 x.e23 x.e24 x.e34

def buildWire (a : Bool) : WireBits := ⟨a,a,!a,a,!a,a⟩
def buildCap (a : Bool) : CapBits := ⟨!a,a,a,!a,!a,a,!a,!a,!a⟩

def wireBalanced (a b c d : Bool) (x : WireBits) : Prop :=
  bal (!a) x.ab x.ad x.ac = true ∧
  bal (!b) (!x.ab) x.bc x.bd = true ∧
  bal (!c) (!x.bc) x.cd (!x.ac) = true ∧
  bal (!d) (!x.ad) (!x.cd) (!x.bd) = true

def capBalanced (a b : Bool) (x : CapBits) : Prop :=
  bal (!a) x.e03 x.e02 x.e04 = true ∧
  bal (!b) x.e12 x.e14 x.e13 = true ∧
  bal (!x.e02) x.e23 (!x.e12) x.e24 = true ∧
  bal (!x.e03) (!x.e13) x.e34 (!x.e23) = true ∧
  bal (!x.e04) (!x.e24) (!x.e14) (!x.e34) = true

def triBalanced (p q t : Port V → Bool) (v : V) : Prop :=
  bal (p (v,0)) (q (v,0)) (t (v,0)) (!(t (v,2))) = true ∧
  bal (p (v,1)) (q (v,1)) (t (v,1)) (!(t (v,0))) = true ∧
  bal (p (v,2)) (q (v,2)) (t (v,2)) (!(t (v,1))) = true

theorem buildWire_full : ∀ a : Bool,
    wireValue a (!a) (!a) a (buildWire a) = 0 ∧
    wireBalanced a (!a) (!a) a (buildWire a) := by
  intro a; unfold wireBalanced; cases a <;> decide

theorem buildCap_full : ∀ a : Bool,
    capValue a (!a) (buildCap a) = 0 ∧ capBalanced a (!a) (buildCap a) := by
  intro a; unfold capBalanced; cases a <;> decide

-- All bits for the displayed rotated graph. Boundary dart signs at the wire/cap
-- vertices are complementary to the actual edge signs at the triangle ports.
structure Orientation (V : Type) where
  p : Port V → Bool
  q : Port V → Bool
  t : Port V → Bool
  wire : Edge V → WireBits
  cap : Port V → CapBits

def wireAt (o : Orientation V) (e : Edge V) : Nat :=
  wireValue (o.p e.1) (o.q e.1) (o.p e.2) (o.q e.2) (o.wire e)

def capAt (o : Orientation V) (a : Port V) : Nat := capValue (o.p a) (o.q a) (o.cap a)

def totalBad (vs : List V) (es : List (Edge V)) (unused : List (Port V))
    (o : Orientation V) : Nat :=
  cost (triangleCost o.p o.q o.t) vs + cost (wireAt o) es + cost (capAt o) unused

def balanced (vs : List V) (es : List (Edge V)) (unused : List (Port V))
    (o : Orientation V) : Prop :=
  (∀ v ∈ vs, triBalanced o.p o.q o.t v) ∧
  (∀ e ∈ es, wireBalanced (o.p e.1) (o.q e.1) (o.p e.2) (o.q e.2) (o.wire e)) ∧
  (∀ a ∈ unused, capBalanced (o.p a) (o.q a) (o.cap a))

-- The lower bound actually holds without needing balance. This is the entire
-- global charging argument for arbitrary finite lists and all orientation bits.
theorem full_lower (vs : List V) (es : List (Edge V)) (unused : List (Port V))
    (cover : (edgePorts es ++ unused).Perm (allPorts vs)) (o : Orientation V) :
    cost (uncut (phaseColor o.p)) es ≤ totalBad vs es unused o := by
  have h := global_lower vs es unused cover o.p o.q o.t (wireAt o) (by
    intro e _ hm
    exact (wire_boundary _ _ _ _ _ _ _ _ _ _ hm).2.1)
  unfold totalBad
  omega

-- Every input colouring really lifts to a balanced orientation with exactly its
-- number of uncut input edges as the number of nonalternating output vertices.
theorem full_upper (vs : List V) (es : List (Edge V)) (unused : List (Port V))
    (cover : (edgePorts es ++ unused).Perm (allPorts vs))
    (nd : (edgePorts es ++ unused).Nodup) (c : V → Bool) :
    ∃ o : Orientation V, balanced vs es unused o ∧
      totalBad vs es unused o = cost (uncut c) es := by
  obtain ⟨p,he,hu,ht⟩ := global_upper vs es unused cover nd c
  let o : Orientation V := ⟨p, fun a => !(p a), fun a => c a.1,
    fun e => buildWire (p e.1), fun a => buildCap (p a)⟩
  have ew : ∀ e ∈ es, wireAt o e = 0 ∧
      wireBalanced (o.p e.1) (o.q e.1) (o.p e.2) (o.q e.2) (o.wire e) := by
    intro e hm
    have hb : p e.2 = !(p e.1) := by rw [(he e hm).1,(he e hm).2]
    simpa [o,wireAt,hb] using buildWire_full (p e.1)
  have ec : ∀ a ∈ unused, capAt o a = 0 ∧ capBalanced (o.p a) (o.q a) (o.cap a) := by
    intro a _
    exact buildCap_full (p a)
  refine ⟨o, ⟨?_, fun e hm => (ew e hm).2, fun a hm => (ec a hm).2⟩, ?_⟩
  · intro v _
    exact (tri_build (p (v,0)) (p (v,1)) (p (v,2)) (c v)).2
  · have h1 := cost_eq (wireAt o) (fun _ => 0) es (fun e hm => (ew e hm).1)
    have h2 := cost_eq (capAt o) (fun _ => 0) unused (fun a hm => (ec a hm).1)
    rw [cost_zero] at h1 h2
    simp only [totalBad,h1,h2,Nat.add_zero,o]
    exact ht

-- Kernel statement of the threshold equivalence (all finite input sizes).
theorem threshold_equivalence (vs : List V) (es : List (Edge V)) (unused : List (Port V))
    (cover : (edgePorts es ++ unused).Perm (allPorts vs))
    (nd : (edgePorts es ++ unused).Nodup) (k : Nat) :
    (∃ o : Orientation V, balanced vs es unused o ∧ totalBad vs es unused o ≤ k) ↔
    (∃ c : V → Bool, cost (uncut c) es ≤ k) := by
  constructor
  · rintro ⟨o,_,ho⟩
    exact ⟨phaseColor o.p, Nat.le_trans (full_lower vs es unused cover o) ho⟩
  · rintro ⟨c,hc⟩
    obtain ⟨o,hb,ho⟩ := full_upper vs es unused cover nd c
    exact ⟨o,hb,by rw [ho]; exact hc⟩

#print axioms tri_majority
#print axioms tri_cost
#print axioms tri_build
#print axioms wire_boundary
#print axioms wire_build
#print axioms edge_charge
#print axioms build_edge_cost
#print axioms cap_build
#print axioms good_bal
#print axioms global_lower
#print axioms upper_assignment
#print axioms global_upper
#print axioms buildWire_full
#print axioms buildCap_full
#print axioms full_lower
#print axioms full_upper
#print axioms threshold_equivalence
end RotationOpt61
