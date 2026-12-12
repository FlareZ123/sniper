import PowerDual54

set_option maxHeartbeats 0
set_option linter.unusedSectionVars false

namespace TightFort84
open PowerDual54
universe u
variable {V : Type u} [DecidableEq V]
variable (G : Graph V)

-- A K3,3 subgraph, not necessarily induced. Cross edges and looplessness
-- imply the two triples are disjoint automatically.
def NoK33 : Prop :=
  forall {p q y a b c : V}, p ≠ q -> p ≠ y -> q ≠ y ->
    a ≠ b -> a ≠ c -> b ≠ c ->
    G.adj p a -> G.adj p b -> G.adj p c ->
    G.adj q a -> G.adj q b -> G.adj q c ->
    G.adj y a -> G.adj y b -> G.adj y c -> False

-- Replacing a twin-pair seed by a common neighbor u of the pair and
-- omitted red y. If every potentially missing uncolored vertex is in
-- this block, it is adjacent to p,q,y. At most one remains, so y forces it.
theorem swapRecover {M U : V -> Prop} {p q y a : V}
    (hK : NoK33 G) (hpq : p ≠ q) (hpy : p ≠ y) (hqy : q ≠ y)
    (hpa : G.adj p a) (hqa : G.adj q a) (hya : G.adj y a)
    (ha : Obs G M a) (hy : Obs G M y)
    (hLost : forall v, U v -> Not (Obs G M v) ->
      G.adj p v /\ G.adj q v /\ G.adj y v)
    (hOutside : forall v, G.adj y v -> Not (U v) -> Obs G M v) :
    forall v, U v -> Obs G M v := by
  classical
  intro v hv
  by_cases ho : Obs G M v
  · exact ho
  have h := hLost v hv ho
  apply Obs.force hy h.2.2
  intro w hw hne
  by_cases hU : U w
  · by_cases how : Obs G M w
    · exact how
    have hw' := hLost w hU how
    have hav : a ≠ v := by intro e; subst v; exact ho ha
    have haw : a ≠ w := by intro e; subst w; exact how ha
    exact False.elim (hK hpq hpy hqy hav haw (Ne.symm hne)
      hpa h.1 hw'.1 hqa h.2.1 hw'.2.1 hya h.2.2 hw'.2.2)
  · exact hOutside w hw hU

-- All other neighbors of a common boundary vertex are observed; the
-- unobserved endpoint of the pair can be forced, independently of other blocks.
theorem finishPair {M : V -> Prop} {p q a : V}
    (ha : Obs G M a) (hp : Obs G M p) (e : G.adj a q)
    (h : forall v, G.adj a v -> v ≠ p -> v ≠ q -> Obs G M v) :
    Obs G M q := by
  apply Obs.force ha e
  intro v hv hvq
  by_cases hvp : v = p
  · subst v; exact hp
  · exact h v hv hvp hvq

-- A fort pair has identical external neighborhoods. The fort predicate
-- uses precisely the outside-vertex exclusion of exactly one neighbor.
def Fort (F : V -> Prop) : Prop := forall a x, Not (F a) -> F x -> G.adj a x ->
  Exists fun y => F y /\ y ≠ x /\ G.adj a y

theorem twinOfFort {p q a : V}
    (hF : Fort G (fun z => z = p \/ z = q)) (hap : a ≠ p) (haq : a ≠ q) :
    G.adj a p <-> G.adj a q := by
  constructor
  · intro hp
    obtain ⟨y,hy,hyne,he⟩ := hF a p (by simp [hap,haq]) (Or.inl rfl) hp
    rcases hy with heq | heq
    · exact False.elim (hyne heq)
    · subst y; exact he
  · intro hq
    obtain ⟨y,hy,hyne,he⟩ := hF a q (by simp [hap,haq]) (Or.inr rfl) hq
    rcases hy with heq | heq
    · exact False.elim (hyne heq)
    · subst y; exact he

-- Arithmetic of the repair budget. If an initial seed observes enough of
-- a residual fort, the elementary two-at-a-time augmentation saves a seed.
theorem evenTight (s k : Nat) (hs : s = 2*k) (t : Nat)
    (ht : 3 <= t) (hts : t <= s) : 1 + (s-t)/2 < k := by omega

theorem oddTight (s k : Nat) (hs : s = 2*k+1) (t : Nat)
    (ht : 4 <= t) (hts : t <= s) : 1 + (s-t)/2 < k := by omega

theorem oddTwoTriples (s k : Nat) (hs : s = 2*k+1) (h : 6 <= s) :
    2 + (s-6)/2 < k := by omega

theorem pairParity (e o : Nat) : (2*e+o)/2 = e + o/2 := by omega

theorem smallColor (r b : Nat) (h : r = 2 \/ (r = 3 /\ b % 2 = 1)) :
    r + b/2 - 1 = (r+b)/2 := by omega

-- Planar bipartite core: e >= 3w, e <= 2(r+3+w)-4.
-- At most two exclusive uncolored neighbors for one omitted red if r >= 3,
-- or if r=2 except the exact six-vertex 3+3 split.
theorem tripleCore (r w e : Nat) (he : 3*w <= e) (hp : e+4 <= 2*(r+3+w)) :
    w <= 2*r+2 := by omega

theorem hardSplit (x y z w : Nat) (hs : w=x+y+z) (hw : w<=6)
    (hx : 3<=x) (hy : 3<=y) : x=3 /\ y=3 /\ z=0 /\ w=6 := by omega

-- Contracting an extra U-U edge in the saturated bipartite core. If c
-- is the number of shared colored neighbors, the simple contracted graph
-- has 10 vertices and 18-c edges. Planarity forces c>=2.
theorem contractionCount (c : Nat) (h : 18-c <= 16) : 2 <= c := by omega

#print axioms swapRecover
#print axioms finishPair
#print axioms twinOfFort
#print axioms evenTight
#print axioms oddTight
#print axioms oddTwoTriples
#print axioms pairParity
#print axioms smallColor
#print axioms tripleCore
#print axioms hardSplit
#print axioms contractionCount

end TightFort84
