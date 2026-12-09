import Std
namespace SubcubicBearingDirector
abbrev V := Fin 14
abbrev Graph := V → V → Bool

def site (v : V) : Nat := if v.val < 6 then v.val else (v.val-6)/2+2
def hub (v : Nat) : Nat := if v < 2 then v else if v < 4 then 0 else 1
def pairEdge (u v a b : V) : Bool := decide ((u = a ∧ v = b) ∨ (u = b ∧ v = a))
def base (u v : V) : Bool :=
  decide (u ≠ v ∧ ((u.val < 2 ∧ v.val < 2) ∨
    (u.val < 2 ∧ 2 ≤ v.val ∧ v.val < 6 ∧ hub v.val = u.val) ∨
    (v.val < 2 ∧ 2 ≤ u.val ∧ u.val < 6 ∧ hub u.val = v.val) ∨
    (u.val < 6 ∧ 6 ≤ v.val ∧ site v = u.val) ∨
    (v.val < 6 ∧ 6 ≤ u.val ∧ site u = v.val)))
def A : Graph := fun u v => base u v || pairEdge u v 6 7 || pairEdge u v 8 9
def B : Graph := fun u v => base u v || pairEdge u v 6 7 || pairEdge u v 10 11
def coreDist (a b : Nat) : Nat :=
  if a = b then 0 else if a < 2 ∧ b < 2 then 1
  else if a < 2 ∨ b < 2 then (if hub a = hub b then 1 else 2)
  else if hub a = hub b then 2 else 3
def dist (g : Graph) (r v : V) : Nat :=
  if r = v then 0 else if g r v then 1 else
  (if r.val < 6 then 0 else 1) + coreDist (site r) (site v) + (if v.val < 6 then 0 else 1)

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
def Subcubic (g : Graph) : Prop := ∀ u, ((List.finRange 14).filter (g u)).length ≤ 3
theorem A_subcubic : Subcubic A := by unfold Subcubic; decide
theorem B_subcubic : Subcubic B := by unfold Subcubic; decide

def rootMap (r : V) : V := ([0,1,2,3,4,5,6,7,10,11,8,9,12,13] : List V).getD r.val 0
def treeMap (r u : V) : V :=
  if r = 8 ∨ r = 9 then ([1,0,5,4,2,3,12,13,10,11,6,7,8,9] : List V).getD u.val 0
  else if r = 10 ∨ r = 11 then ([1,0,4,5,3,2,10,11,12,13,8,9,6,7] : List V).getD u.val 0
  else u
abbrev Bijection (f : V → V) : Prop := (∀ u v, f u = f v → u = v) ∧ (∀ v, ∃ u, f u = v)
theorem root_bij : Bijection rootMap := by decide
theorem tree_bij : ∀ r, Bijection (treeMap r) := by decide
theorem maps_root : ∀ r, treeMap r r = rootMap r := by decide
theorem maps_parent : ∀ r u v, Parent A r u v ↔ Parent B (rootMap r) (treeMap r u) (treeMap r v) := by decide

abbrev Triangle (g : Graph) (a b c : V) : Prop := g a b = true ∧ g a c = true ∧ g b c = true
abbrev TriV (g : Graph) (a : V) : Prop := ∃ b c, Triangle g a b c
abbrev InBTri (a : V) : Prop := a=2 ∨ a=6 ∨ a=7 ∨ a=4 ∨ a=10 ∨ a=11
theorem B_tri_v : ∀ a, TriV B a → InBTri a := by decide
theorem B_no_near : ∀ a b c, InBTri a → InBTri b → a ≠ b → B a b = false →
    ¬ (B a c = true ∧ B c b = true) := by decide

theorem noniso : ¬ ∃ f : V → V, Bijection f ∧ (∀ u v, A u v = B (f u) (f v)) := by
  rintro ⟨f,⟨inj,_⟩,hf⟩
  have t2 : TriV B (f 2) := by
    refine ⟨f 6,f 7,?_⟩
    unfold Triangle; rw [←hf,←hf,←hf]; decide
  have t3 : TriV B (f 3) := by
    refine ⟨f 8,f 9,?_⟩
    unfold Triangle; rw [←hf,←hf,←hf]; decide
  have ne : f 2 ≠ f 3 := by intro h; have h' := inj 2 3 h; contradiction
  have noedge : B (f 2) (f 3) = false := by rw [←hf]; decide
  have near : B (f 2) (f 0) = true ∧ B (f 0) (f 3) = true := by rw [←hf,←hf]; decide
  exact B_no_near (f 2) (f 3) (f 0) (B_tri_v _ t2) (B_tri_v _ t3) ne noedge near

theorem counterexample : Geodetic A ∧ Geodetic B ∧ Subcubic A ∧ Subcubic B ∧
    (∀ u, A u u = false ∧ B u u = false) ∧
    (∀ u v, A u v = A v u ∧ B u v = B v u) ∧
    (¬ ∃ f : V → V, Bijection f ∧ (∀ u v, A u v = B (f u) (f v))) ∧
    (∃ roots : V → V, Bijection roots ∧ ∀ r, ∃ f : V → V,
       Bijection f ∧ f r = roots r ∧
       ∀ u v, BearingEdge A r u v ↔ BearingEdge B (roots r) (f u) (f v)) := by
  refine ⟨geodeticOfLabels LA,geodeticOfLabels LB,A_subcubic,B_subcubic,fun u => ⟨A_simple u,B_simple u⟩,
     fun u v => ⟨LA.sym u v,LB.sym u v⟩,noniso,
     rootMap,root_bij,fun r => ⟨treeMap r,tree_bij r,maps_root r,?_⟩⟩
  intro u v
  exact (bearing_iff A LA r u v).symm.trans
    ((maps_parent r u v).trans (bearing_iff B LB (rootMap r) (treeMap r u) (treeMap r v)))

#print axioms exactWalk
#print axioms bearing_iff
#print axioms counterexample
end SubcubicBearingDirector
