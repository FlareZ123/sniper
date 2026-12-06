import Std
namespace BearingDoubleBouquet
abbrev V := Fin 10
abbrev Graph := V → V → Bool

def hub (v : V) : V := if v.val < 2 then v else if v.val < 6 then 0 else 1
def coreEdge (u v : V) : Bool :=
  decide (u ≠ v ∧ ((u.val < 2 ∧ v.val < 2) ∨ (u.val < 2 ∧ hub v = u) ∨ (v.val < 2 ∧ hub u = v)))
def pairEdge (u v a b : V) : Bool := decide ((u = a ∧ v = b) ∨ (u = b ∧ v = a))
def A : Graph := fun u v => coreEdge u v || pairEdge u v 2 3 || pairEdge u v 4 5
def B : Graph := fun u v => coreEdge u v || pairEdge u v 2 3 || pairEdge u v 6 7
def dist (g : Graph) (r v : V) : Nat :=
  if r = v then 0 else if g r v then 1 else if hub r = hub v ∨ r.val < 2 ∨ v.val < 2 then 2 else 3

-- A walk lists the vertices AFTER its start, including the endpoint.
def walk {X : Type} (g : X → X → Bool) : X → List X → X → Prop
  | u, [], v => u = v
  | u, x::xs, v => g u x = true ∧ walk g x xs v

def Geodetic {X : Type} (g : X → X → Bool) : Prop :=
  ∀ r v, ∃ p : List X, walk g r p v ∧
    ∀ q : List X, walk g r q v → p.length ≤ q.length ∧ (q.length = p.length → q = p)

structure Labels {X : Type} (g : X → X → Bool) (d : X → X → Nat) : Prop where
  sym : ∀ u v, g u v = g v u
  zero : ∀ r v, d r v = 0 ↔ r = v
  lip : ∀ r u v, g u v = true → d r v ≤ d r u + 1
  pred : ∀ r v, r ≠ v → ∃ u, g v u = true ∧ d r v = d r u + 1 ∧
    ∀ w, g v w = true → d r v = d r w + 1 → w = u

-- Any literal walk toward r is at least the labeled distance long.
theorem lower {X : Type} {g : X → X → Bool} {d : X → X → Nat}
    (L : Labels g d) (r : X) (p : List X) (v : X) : walk g v p r → d r v ≤ p.length := by
  induction p generalizing v with
  | nil => intro h; change v = r at h; subst v; simp [(L.zero r r).mpr rfl]
  | cons u us ih =>
    intro h
    obtain ⟨he,ht⟩ := h
    have h1 := ih u ht
    have h2 := L.lip r u v (by rw [L.sym u v]; exact he)
    simp only [List.length_cons]; omega

-- Exact length and unique walk at that length, by descent from the endpoint.
theorem exactWalk {X : Type} {g : X → X → Bool} {d : X → X → Nat}
    (L : Labels g d) (r : X) (k : Nat) : ∀ v, d r v = k → ∃ p : List X,
      walk g v p r ∧ p.length = k ∧ ∀ q : List X, walk g v q r → q.length = k → q = p := by
  induction k with
  | zero =>
    intro v hv
    have eq := (L.zero r v).mp hv
    subst v
    refine ⟨[], rfl, rfl, ?_⟩
    intro q _ hq
    exact List.length_eq_zero_iff.mp hq
  | succ k ih =>
    intro v hv
    have ne : r ≠ v := by intro h; subst v; have hz := (L.zero r r).mpr rfl; omega
    obtain ⟨u, heu, hdu, uniq⟩ := L.pred r v ne
    have hu : d r u = k := by omega
    obtain ⟨p,hp,hlen,huniq⟩ := ih u hu
    refine ⟨u::p, ⟨heu,hp⟩, by simp [hlen], ?_⟩
    intro q hq hqk
    cases q with
    | nil => simp at hqk
    | cons w ws =>
      obtain ⟨hew, hws⟩ := hq
      have hlenws : ws.length = k := by simpa using hqk
      have hw := lower L r ws w hws
      have hl := L.lip r w v (by rw [L.sym w v]; exact hew)
      have hdw : d r v = d r w + 1 := by omega
      have eq := uniq w hew hdw
      subst w
      rw [huniq ws hws hlenws]

theorem geodeticOfLabels {X : Type} {g : X → X → Bool} {d : X → X → Nat}
    (L : Labels g d) : Geodetic g := by
  intro r v
  obtain ⟨p,hp,hplen,huniq⟩ := exactWalk L v (d v r) r rfl
  refine ⟨p,hp,?_⟩
  intro q hq
  exact ⟨by rw [hplen]; exact lower L v q r hq, fun he => huniq q hq (he.trans hplen)⟩

-- A bearing edge is literally the first edge of the shortest walk from child
-- v toward root r. The edge relation is directed from parent u to child v.
def BearingEdge (g : Graph) (r u v : V) : Prop :=
  ∃ p : List V, walk g v (u::p) r ∧
    ∀ q : List V, walk g v q r → (u::p).length ≤ q.length
abbrev Parent (g : Graph) (r u v : V) : Prop := g u v = true ∧ dist g r v = dist g r u + 1

theorem bearing_iff (g : Graph) (L : Labels g (dist g)) (r u v : V) :
    Parent g r u v ↔ BearingEdge g r u v := by
  constructor
  · rintro ⟨he,hd⟩
    obtain ⟨p,hp,hl,_⟩ := exactWalk L r (dist g r u) u rfl
    refine ⟨p,⟨by rw [L.sym v u]; exact he,hp⟩,?_⟩
    intro q hq
    have hb := lower L r q v hq
    simp only [List.length_cons]; omega
  · rintro ⟨p,hp,hmin⟩
    obtain ⟨he,ht⟩ := hp
    have he' : g u v = true := by rw [L.sym u v]; exact he
    obtain ⟨q,hq,hl,_⟩ := exactWalk L r (dist g r v) v rfl
    have h1 := hmin q hq
    have h2 := lower L r (u::p) v ⟨he,ht⟩
    have h3 := lower L r p u ht
    have h4 := L.lip r u v he'
    simp only [List.length_cons] at h1 h2
    exact ⟨he',by omega⟩

set_option maxRecDepth 10000
set_option maxHeartbeats 0
set_option synthInstance.maxHeartbeats 0

-- Finite hypotheses of the generic proof are checked by kernel decide.
theorem LA : Labels A (dist A) := by constructor <;> decide
theorem LB : Labels B (dist B) := by constructor <;> decide
theorem A_simple : ∀ u, A u u = false := by decide
theorem B_simple : ∀ u, B u u = false := by decide

def rootMap (r : V) : V := ([0,1,2,3,6,7,4,5,8,9] : List V).getD r.val 0
def maps : List (List V) := [
 [0,1,2,3,4,5,6,7,8,9],
 [0,1,2,3,4,5,6,7,8,9],
 [0,1,2,3,4,5,6,7,8,9],
 [0,1,2,3,4,5,6,7,8,9],
 [1,0,8,9,6,7,2,3,4,5],
 [1,0,8,9,6,7,2,3,4,5],
 [1,0,6,7,8,9,4,2,3,5],
 [1,0,6,7,8,9,2,5,3,4],
 [0,1,2,3,4,5,6,7,8,9],
 [0,1,2,3,4,5,6,7,8,9]]
def treeMap (r u : V) : V := (maps.getD r.val []).getD u.val 0
abbrev Bijection (f : V → V) : Prop := (∀ u v, f u = f v → u = v) ∧ (∀ v, ∃ u, f u = v)
theorem root_bij : Bijection rootMap := by decide
theorem tree_bij : ∀ r, Bijection (treeMap r) := by decide
theorem maps_root : ∀ r, treeMap r r = rootMap r := by decide
theorem maps_parent : ∀ r u v, Parent A r u v ↔ Parent B (rootMap r) (treeMap r u) (treeMap r v) := by decide

-- Nonisomorphism: two triangles through 0 in A, but any two triangles
-- through the same vertex in B have the same other two vertices.
abbrev Triangle (g : Graph) (a b c : V) : Prop := g a b = true ∧ g a c = true ∧ g b c = true
theorem B_triangles : ∀ a b c, Triangle B a b c →
    ((a = 0 ∨ a = 2 ∨ a = 3) ∧ (b = 0 ∨ b = 2 ∨ b = 3) ∧ (c = 0 ∨ c = 2 ∨ c = 3)) ∨
    ((a = 1 ∨ a = 6 ∨ a = 7) ∧ (b = 1 ∨ b = 6 ∨ b = 7) ∧ (c = 1 ∨ c = 6 ∨ c = 7)) := by decide
theorem B_tri_meet : ∀ a b c d e, Triangle B a b c → Triangle B a d e →
    d = b ∨ d = c := by
  intro a b c d e h1 h2
  have h := B_triangles a b c h1
  have h' := B_triangles a d e h2
  have hneq1 : a ≠ b := by intro he; subst b; exact Bool.noConfusion (h1.1.symm.trans (B_simple a))
  have hneq2 : a ≠ c := by intro he; subst c; exact Bool.noConfusion (h1.2.1.symm.trans (B_simple a))
  have hneq3 : b ≠ c := by intro he; subst c; exact Bool.noConfusion (h1.2.2.symm.trans (B_simple b))
  have hneq4 : a ≠ d := by intro he; subst d; exact Bool.noConfusion (h2.1.symm.trans (B_simple a))
  rcases h with ⟨ha,hb,hc⟩ | ⟨ha,hb,hc⟩ <;>
    rcases h' with ⟨ha',hd,he⟩ | ⟨ha',hd,he⟩ <;>
    rcases ha with rfl|rfl|rfl <;> rcases hb with rfl|rfl|rfl <;>
    rcases hc with rfl|rfl|rfl <;> rcases hd with rfl|rfl|rfl <;>
    simp_all

theorem noniso : ¬ ∃ f : V → V, Bijection f ∧ (∀ u v, A u v = B (f u) (f v)) := by
  rintro ⟨f,⟨inj,surj⟩,hf⟩
  have h1 : Triangle B (f 0) (f 2) (f 3) := by
    unfold Triangle; rw [←hf,←hf,←hf]; decide
  have h2 : Triangle B (f 0) (f 4) (f 5) := by
    unfold Triangle; rw [←hf,←hf,←hf]; decide
  rcases B_tri_meet (f 0) (f 2) (f 3) (f 4) (f 5) h1 h2 with h|h
  · have := inj 4 2 h; contradiction
  · have := inj 4 3 h; contradiction

-- Closed literal counterexample, including every walk length, simplicity,
-- symmetry, nonisomorphism, and rooted-tree bijections over actual geodesics.
theorem counterexample : Geodetic A ∧ Geodetic B ∧
    (∀ u, A u u = false ∧ B u u = false) ∧
    (∀ u v, A u v = A v u ∧ B u v = B v u) ∧
    (¬ ∃ f : V → V, Bijection f ∧ (∀ u v, A u v = B (f u) (f v))) ∧
    (∃ roots : V → V, Bijection roots ∧ ∀ r, ∃ f : V → V,
       Bijection f ∧ f r = roots r ∧
       ∀ u v, BearingEdge A r u v ↔ BearingEdge B (roots r) (f u) (f v)) := by
  refine ⟨geodeticOfLabels LA,geodeticOfLabels LB,fun u => ⟨A_simple u,B_simple u⟩,
     fun u v => ⟨LA.sym u v,LB.sym u v⟩,noniso,
     rootMap,root_bij,fun r => ⟨treeMap r,tree_bij r,maps_root r,?_⟩⟩
  intro u v
  exact (bearing_iff A LA r u v).symm.trans
    ((maps_parent r u v).trans (bearing_iff B LB (rootMap r) (treeMap r u) (treeMap r v)))

#print axioms exactWalk
#print axioms bearing_iff
#print axioms counterexample
end BearingDoubleBouquet
