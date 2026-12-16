import Std
namespace BearingNonblock16
abbrev V := Fin 16
abbrev Graph := V → V → Bool

def base (u v : V) : Bool := (([22,69,259,672,8225,1048,130,72,516,264,6176,1024,1024,49168,8192,8192] : List Nat).getD u.val 0).testBit v.val
def pairEdge (u v a b : V) : Bool := decide ((u = a ∧ v = b) ∨ (u = b ∧ v = a))
def A : Graph := fun u v => base u v || pairEdge u v 14 15
def B : Graph := fun u v => base u v || pairEdge u v 11 12
def d0 (r v : V) : Nat := (([[0,1,1,3,1,2,2,3,2,3,3,4,4,2,3,3],[1,0,1,3,2,3,1,2,2,3,4,5,5,3,4,4],[1,1,0,3,2,3,2,3,1,2,4,5,5,3,4,4],[3,3,3,0,2,1,2,1,2,1,2,3,3,3,4,4],[1,2,2,2,0,1,3,3,3,3,2,3,3,1,2,2],[2,3,3,1,1,0,3,2,3,2,1,2,2,2,3,3],[2,1,2,2,3,3,0,1,3,3,4,5,5,4,5,5],[3,2,3,1,3,2,1,0,3,2,3,4,4,4,5,5],[2,2,1,2,3,3,3,3,0,1,4,5,5,4,5,5],[3,3,2,1,3,2,3,2,1,0,3,4,4,4,5,5],[3,4,4,2,2,1,4,3,4,3,0,1,1,3,4,4],[4,5,5,3,3,2,5,4,5,4,1,0,2,4,5,5],[4,5,5,3,3,2,5,4,5,4,1,2,0,4,5,5],[2,3,3,3,1,2,4,4,4,4,3,4,4,0,1,1],[3,4,4,4,2,3,5,5,5,5,4,5,5,1,0,2],[3,4,4,4,2,3,5,5,5,5,4,5,5,1,2,0]] : List (List Nat)).getD r.val []).getD v.val 0
def dA (r v : V) : Nat := if pairEdge r v 14 15 then 1 else d0 r v
def dB (r v : V) : Nat := if pairEdge r v 11 12 then 1 else d0 r v

-- Generic unique-shortest-walk interface adapted from SubcubicBearingDirector.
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

def BearingEdge (g : Graph) (r u v : V) : Prop :=
  ∃ p : List V, walk g v (u::p) r ∧
    ∀ q : List V, walk g v q r → (u::p).length ≤ q.length
abbrev Parent (g : Graph) (d : V → V → Nat) (r u v : V) : Prop := g u v = true ∧ d r v = d r u + 1

theorem bearing_iff (g : Graph) (d : V → V → Nat) (L : Labels g d) (r u v : V) :
    Parent g d r u v ↔ BearingEdge g r u v := by
  constructor
  · rintro ⟨he,hd⟩
    obtain ⟨p,hp,hl,_⟩ := exactWalk L r (d r u) u rfl
    refine ⟨p,⟨by rw [L.sym v u]; exact he,hp⟩,?_⟩
    intro q hq
    have hb := lower L r q v hq
    simp only [List.length_cons]; omega
  · rintro ⟨p,hp,hmin⟩
    obtain ⟨he,ht⟩ := hp
    have he' : g u v = true := by rw [L.sym u v]; exact he
    obtain ⟨q,hq,hl,_⟩ := exactWalk L r (d r v) v rfl
    have h1 := hmin q hq
    have h2 := lower L r (u::p) v ⟨he,ht⟩
    have h3 := lower L r p u ht
    have h4 := L.lip r u v he'
    simp only [List.length_cons] at h1 h2
    exact ⟨he',by omega⟩

set_option maxRecDepth 10000
set_option maxHeartbeats 0
set_option synthInstance.maxHeartbeats 0

theorem LA : Labels A dA := by constructor <;> decide
theorem LB : Labels B dB := by constructor <;> decide
theorem A_simple : ∀ u, A u u = false := by decide
theorem B_simple : ∀ u, B u u = false := by decide
def Subcubic (g : Graph) : Prop := ∀ u, ((List.finRange 16).filter (g u)).length ≤ 3
theorem A_subcubic : Subcubic A := by unfold Subcubic; decide
theorem B_subcubic : Subcubic B := by unfold Subcubic; decide

def rootMap (r : V) : V := ([0,1,2,3,4,5,6,7,8,9,10,14,15,13,11,12] : List V).getD r.val 0
def treeMap (r u : V) : V :=
  if r = 11 ∨ r = 12 ∨ r = 14 ∨ r = 15 then ([3,7,9,0,5,4,6,1,8,2,13,14,15,10,11,12] : List V).getD u.val 0 else u
abbrev Bijection (f : V → V) : Prop := (∀ u v, f u = f v → u = v) ∧ (∀ v, ∃ u, f u = v)
theorem root_bij : Bijection rootMap := by decide
theorem tree_bij : ∀ r, Bijection (treeMap r) := by decide
theorem maps_root : ∀ r, treeMap r r = rootMap r := by decide
theorem maps_parent : ∀ r u v, Parent A dA r u v ↔ Parent B dB (rootMap r) (treeMap r u) (treeMap r v) := by decide

abbrev Triangle (g : Graph) (a b c : V) : Prop := g a b = true ∧ g a c = true ∧ g b c = true
abbrev TriV (g : Graph) (a : V) : Prop := ∃ b c, Triangle g a b c
abbrev InBTri (a : V) : Prop := a=0 ∨ a=1 ∨ a=2 ∨ a=10 ∨ a=11 ∨ a=12
theorem B_tri_v : ∀ a, TriV B a → InBTri a := by decide
theorem B_no_near : ∀ a b c, InBTri a → InBTri b → a ≠ b → B a b = false →
    ¬ (B a c = true ∧ B c b = true) := by decide

theorem noniso : ¬ ∃ f : V → V, Bijection f ∧ (∀ u v, A u v = B (f u) (f v)) := by
  rintro ⟨f,⟨inj,_⟩,hf⟩
  have t0 : TriV B (f 0) := by
    refine ⟨f 1,f 2,?_⟩
    unfold Triangle; rw [←hf,←hf,←hf]; decide
  have t13 : TriV B (f 13) := by
    refine ⟨f 14,f 15,?_⟩
    unfold Triangle; rw [←hf,←hf,←hf]; decide
  have ne : f 0 ≠ f 13 := by intro h; have h' := inj 0 13 h; contradiction
  have noedge : B (f 0) (f 13) = false := by rw [←hf]; decide
  have near : B (f 0) (f 4) = true ∧ B (f 4) (f 13) = true := by rw [←hf,←hf]; decide
  exact B_no_near (f 0) (f 13) (f 4) (B_tri_v _ t0) (B_tri_v _ t13) ne noedge near

def cycleV (i : Fin 7) : V := ([0,4,5,3,7,6,1] : List V).getD i.val 0
def next (i j : Fin 7) : Prop := (i.val+1)%7=j.val ∨ (j.val+1)%7=i.val
def Induced7 (g : Graph) : Prop := (∀ i j, cycleV i = cycleV j → i=j) ∧
  (∀ i j, g (cycleV i) (cycleV j) = true ↔ next i j)
theorem A_induced7 : Induced7 A := by unfold Induced7 next; decide
theorem B_induced7 : Induced7 B := by unfold Induced7 next; decide

theorem counterexample : Geodetic A ∧ Geodetic B ∧ Subcubic A ∧ Subcubic B ∧
    (∀ u, A u u = false ∧ B u u = false) ∧
    (∀ u v, A u v = A v u ∧ B u v = B v u) ∧ Induced7 A ∧ Induced7 B ∧
    (¬ ∃ f : V → V, Bijection f ∧ (∀ u v, A u v = B (f u) (f v))) ∧
    (∃ roots : V → V, Bijection roots ∧ ∀ r, ∃ f : V → V,
       Bijection f ∧ f r = roots r ∧
       ∀ u v, BearingEdge A r u v ↔ BearingEdge B (roots r) (f u) (f v)) := by
  refine ⟨geodeticOfLabels LA,geodeticOfLabels LB,A_subcubic,B_subcubic,fun u => ⟨A_simple u,B_simple u⟩,
     fun u v => ⟨LA.sym u v,LB.sym u v⟩,A_induced7,B_induced7,noniso,
     rootMap,root_bij,fun r => ⟨treeMap r,tree_bij r,maps_root r,?_⟩⟩
  intro u v
  exact (bearing_iff A dA LA r u v).symm.trans
    ((maps_parent r u v).trans (bearing_iff B dB LB (rootMap r) (treeMap r u) (treeMap r v)))

#print axioms exactWalk
#print axioms bearing_iff
#print axioms counterexample
end BearingNonblock16
