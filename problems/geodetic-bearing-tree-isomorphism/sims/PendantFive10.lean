import Std

/-
Literal 22-vertex counterexample with only pendant pentagons.
The generic shortest-walk label certificate is adapted from the Director's
SubcubicBearingDirector.lean (same repository); the graph, root maps,
distance labels and nonisomorphism invariant below are new.
-/
namespace PendantFive10
abbrev V := Fin 22
abbrev Graph := V -> V -> Bool

def site (v : V) : Nat := if v.val < 6 then v.val else (v.val-6)/4+2
def off (v : V) : Nat := (v.val-6)%4
def depth (v : V) : Nat := if v.val < 6 then 0 else off v % 2 + 1
def hub (v : Nat) : Nat := if v < 2 then v else if v < 4 then 0 else 1
def pairEdge (u v a b : V) : Bool := decide ((u = a /\ v = b) \/ (u = b /\ v = a))
def base (u v : V) : Bool := decide (u ≠ v /\
  ((u.val < 2 /\ v.val < 2) \/
   (u.val < 2 /\ 2 <= v.val /\ v.val < 6 /\ hub v.val = u.val) \/
   (v.val < 2 /\ 2 <= u.val /\ u.val < 6 /\ hub u.val = v.val) \/
   (u.val < 6 /\ 6 <= v.val /\ site v = u.val /\ depth v = 1) \/
   (v.val < 6 /\ 6 <= u.val /\ site u = v.val /\ depth u = 1) \/
   (6 <= u.val /\ 6 <= v.val /\ site u = site v /\ off u / 2 = off v / 2 /\ depth u ≠ depth v)))
def A : Graph := fun u v => base u v || pairEdge u v 7 9 || pairEdge u v 11 13
def B : Graph := fun u v => base u v || pairEdge u v 7 9 || pairEdge u v 15 17

def coreDist (a b : Nat) : Nat :=
  if a = b then 0 else if a < 2 /\ b < 2 then 1
  else if a < 2 \/ b < 2 then (if hub a = hub b then 1 else 2)
  else if hub a = hub b then 2 else 3

def chosen (g : Graph) (s : Nat) : Bool := g (Fin.ofNat 22 (6+4*(s-2)+1)) (Fin.ofNat 22 (6+4*(s-2)+3))
def dist (g : Graph) (r v : V) : Nat :=
  if r = v then 0
  else if site r = site v then
    if r.val < 6 \/ v.val < 6 then depth r + depth v
    else if off r / 2 = off v / 2 then (depth r - depth v) + (depth v - depth r)
    else if chosen g (site r) then min (depth r + depth v) (5 - depth r - depth v)
    else depth r + depth v
  else depth r + coreDist (site r) (site v) + depth v

-- A walk lists vertices AFTER its start, including the endpoint.
def walk {X : Type} (g : X -> X -> Bool) : X -> List X -> X -> Prop
  | u, [], v => u = v
  | u, x::xs, v => g u x = true /\ walk g x xs v

def Geodetic {X : Type} (g : X -> X -> Bool) : Prop :=
  forall r v, Exists fun p : List X => walk g r p v /\
    forall q : List X, walk g r q v -> p.length <= q.length /\ (q.length = p.length -> q = p)

structure Labels {X : Type} (g : X -> X -> Bool) (d : X -> X -> Nat) : Prop where
  sym : forall u v, g u v = g v u
  zero : forall r v, d r v = 0 <-> r = v
  lip : forall r u v, g u v = true -> d r v <= d r u + 1
  pred : forall r v, r ≠ v -> Exists fun u => g v u = true /\ d r v = d r u + 1 /\
    forall w, g v w = true -> d r v = d r w + 1 -> w = u

-- Literal walks of arbitrary length, not a bounded-walk surrogate.
theorem lower {X : Type} {g : X -> X -> Bool} {d : X -> X -> Nat}
    (L : Labels g d) (r : X) (p : List X) (v : X) : walk g v p r -> d r v <= p.length := by
  induction p generalizing v with
  | nil => intro h; change v = r at h; subst v; simp [(L.zero r r).mpr rfl]
  | cons u us ih =>
    intro h
    obtain ⟨he,ht⟩ := h
    have h1 := ih u ht
    have h2 := L.lip r u v (by rw [L.sym u v]; exact he)
    simp only [List.length_cons]; omega

theorem exactWalk {X : Type} {g : X -> X -> Bool} {d : X -> X -> Nat}
    (L : Labels g d) (r : X) (k : Nat) : forall v, d r v = k -> Exists fun p : List X =>
      walk g v p r /\ p.length = k /\ forall q : List X, walk g v q r -> q.length = k -> q = p := by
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

theorem geodeticOfLabels {X : Type} {g : X -> X -> Bool} {d : X -> X -> Nat}
    (L : Labels g d) : Geodetic g := by
  intro r v
  obtain ⟨p,hp,hplen,huniq⟩ := exactWalk L v (d v r) r rfl
  refine ⟨p,hp,?_⟩
  intro q hq
  exact ⟨by rw [hplen]; exact lower L v q r hq, fun he => huniq q hq (he.trans hplen)⟩

def BearingEdge (g : Graph) (r u v : V) : Prop :=
  Exists fun p : List V => walk g v (u::p) r /\
    forall q : List V, walk g v q r -> (u::p).length <= q.length
abbrev Parent (g : Graph) (r u v : V) : Prop := g u v = true /\ dist g r v = dist g r u + 1

theorem bearing_iff (g : Graph) (L : Labels g (dist g)) (r u v : V) :
    Parent g r u v <-> BearingEdge g r u v := by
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

theorem LA : Labels A (dist A) := by constructor <;> decide
theorem LB : Labels B (dist B) := by constructor <;> decide
theorem A_simple : forall u, A u u = false := by decide
theorem B_simple : forall u, B u u = false := by decide
def Subcubic (g : Graph) : Prop := forall u, ((List.finRange 22).filter (g u)).length <= 3
theorem A_subcubic : Subcubic A := by unfold Subcubic; decide
theorem B_subcubic : Subcubic B := by unfold Subcubic; decide

def rootMap (r : V) : V := ([0,1,2,3,4,5,6,7,8,9,14,15,16,17,10,11,12,13,18,19,20,21] : List V).getD r.val 0
def treeMap (r u : V) : V :=
  if 10 <= r.val /\ r.val < 18 then
    ([1,0,5,4,3,2,18,19,20,21,14,15,16,17,10,11,12,13,6,7,8,9] : List V).getD u.val 0
  else u
abbrev Bijection (f : V -> V) : Prop := (forall u v, f u = f v -> u = v) /\ (forall v, Exists fun u => f u = v)
theorem root_bij : Bijection rootMap := by decide
theorem tree_bij : forall r, Bijection (treeMap r) := by decide
theorem maps_root : forall r, treeMap r r = rootMap r := by decide
theorem maps_parent : forall r u v, Parent A r u v <-> Parent B (rootMap r) (treeMap r u) (treeMap r v) := by decide

-- A closed walk of five edges (no distinctness needed for this invariant).
abbrev Closed5 (g : Graph) (a : V) : Prop :=
  Exists fun b => g a b = true /\ Exists fun c => g b c = true /\
  Exists fun d => g c d = true /\ Exists fun e => g d e = true /\ g e a = true

abbrev Has3 (g : Graph) (a : V) : Prop :=
  Exists fun b => g a b = true /\ Exists fun c => g a c = true /\ b ≠ c /\
  Exists fun d => g a d = true /\ d ≠ b /\ d ≠ c

theorem A_site2 : Closed5 A 2 /\ Has3 A 2 := by decide
theorem A_site3 : Closed5 A 3 /\ Has3 A 3 := by decide
theorem B_sites : forall a, Closed5 B a -> Has3 B a -> a = 2 \/ a = 4 := by decide
theorem B_no_common : forall a b c, (a = 2 \/ a = 4) -> (b = 2 \/ b = 4) -> a ≠ b ->
    Not (B a c = true /\ B c b = true) := by decide

theorem preservesClosed5 {f : V -> V} (hf : forall u v, A u v = B (f u) (f v))
    (a : V) : Closed5 A a -> Closed5 B (f a) := by
  rintro ⟨b,hab,c,hbc,d,hcd,e,hde,hea⟩
  exact ⟨f b,by rw [←hf]; exact hab,f c,by rw [←hf]; exact hbc,
    f d,by rw [←hf]; exact hcd,f e,by rw [←hf]; exact hde,by rw [←hf]; exact hea⟩

theorem preservesHas3 {f : V -> V} (inj : forall u v, f u = f v -> u = v)
    (hf : forall u v, A u v = B (f u) (f v)) (a : V) : Has3 A a -> Has3 B (f a) := by
  rintro ⟨b,hab,c,hac,hbc,d,had,hdb,hdc⟩
  exact ⟨f b,by rw [←hf]; exact hab,f c,by rw [←hf]; exact hac,
    fun e => hbc (inj _ _ e),f d,by rw [←hf]; exact had,
    fun e => hdb (inj _ _ e),fun e => hdc (inj _ _ e)⟩

theorem noniso : Not (Exists fun f : V -> V => Bijection f /\ (forall u v, A u v = B (f u) (f v))) := by
  rintro ⟨f,⟨inj,_⟩,hf⟩
  have t2 := B_sites (f 2) (preservesClosed5 hf 2 A_site2.1) (preservesHas3 inj hf 2 A_site2.2)
  have t3 := B_sites (f 3) (preservesClosed5 hf 3 A_site3.1) (preservesHas3 inj hf 3 A_site3.2)
  have ne : f 2 ≠ f 3 := by intro e; have he := inj 2 3 e; contradiction
  have near : B (f 2) (f 0) = true /\ B (f 0) (f 3) = true := by rw [←hf,←hf]; decide
  exact B_no_common (f 2) (f 3) (f 0) t2 t3 ne near

theorem counterexample : Geodetic A /\ Geodetic B /\ Subcubic A /\ Subcubic B /\
    (forall u, A u u = false /\ B u u = false) /\
    (forall u v, A u v = A v u /\ B u v = B v u) /\
    (Not (Exists fun f : V -> V => Bijection f /\ (forall u v, A u v = B (f u) (f v)))) /\
    (Exists fun roots : V -> V => Bijection roots /\ forall r, Exists fun f : V -> V =>
       Bijection f /\ f r = roots r /\
       forall u v, BearingEdge A r u v <-> BearingEdge B (roots r) (f u) (f v)) := by
  refine ⟨geodeticOfLabels LA,geodeticOfLabels LB,A_subcubic,B_subcubic,fun u => ⟨A_simple u,B_simple u⟩,
     fun u v => ⟨LA.sym u v,LB.sym u v⟩,noniso,
     rootMap,root_bij,fun r => ⟨treeMap r,tree_bij r,maps_root r,?_⟩⟩
  intro u v
  exact (bearing_iff A LA r u v).symm.trans
    ((maps_parent r u v).trans (bearing_iff B LB (rootMap r) (treeMap r u) (treeMap r v)))

#print axioms exactWalk
#print axioms bearing_iff
#print axioms B_sites
#print axioms counterexample
end PendantFive10
