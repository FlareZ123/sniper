import Std

namespace ConvexObstructionsCritic

-- Graph distance laws for a connected simple bipartite graph.
-- Adjacency is exactly distance one. Parity is the ordinary bipartite
-- distance-parity law, not a median or convexity hypothesis.
structure Metric (V : Type) where
  d : V -> V -> Nat
  diag : forall x, d x x = 0
  sep : forall x y, d x y = 0 -> x = y
  sym : forall x y, d x y = d y x
  tri : forall x y z, d x z <= d x y + d y z
  parity : forall o x y, d x y % 2 = (d o x + d o y) % 2

namespace Metric

variable {V : Type} (g : Metric V)

def Adj (x y : V) : Prop := g.d x y = 1

def Med (o x y z : V) : Prop :=
  g.d o z + g.d z x = g.d o x /\
  g.d o z + g.d z y = g.d o y /\
  g.d x z + g.d z y = g.d x y

def Medico (o : V) : Prop :=
  forall x y, exists z, g.Med o x y z /\ forall w, g.Med o x y w -> w = z

def TwoCommon : Prop :=
  forall x y a b c, Ne x y -> Ne a b ->
  g.Adj x a -> g.Adj y a -> g.Adj x b -> g.Adj y b ->
  g.Adj x c -> g.Adj y c -> c = a \/ c = b

def TwoConvex (S : V -> Prop) : Prop :=
  forall x y z, S x -> S y -> g.d x y = 2 -> g.Adj x z -> g.Adj z y -> S z

theorem adj_sym {x y : V} (h : g.Adj x y) : g.Adj y x := by
  unfold Adj at *
  rw [g.sym y x]
  exact h

theorem adj_ne {x y : V} (h : g.Adj x y) : Ne x y := by
  intro e; subst y
  unfold Adj at h
  rw [g.diag] at h
  omega

theorem edge_height (o : V) {x y : V} (h : g.Adj x y) :
    g.d o x + 1 = g.d o y \/ g.d o y + 1 = g.d o x := by
  have p := g.parity o x y
  have t1 := g.tri o x y
  have t2 := g.tri o y x
  have h' := g.adj_sym h
  unfold Adj at h h'
  omega

theorem dist_two (o : V) {x y z : V} (ne : Ne x y)
    (hx : g.Adj x z) (hy : g.Adj y z) : g.d x y = 2 := by
  have t := g.tri x z y
  have hy' := g.adj_sym hy
  have p := g.parity z x y
  have hx' := g.adj_sym hx
  have nz : Ne (g.d x y) 0 := fun h => ne (g.sep x y h)
  unfold Adj at hx hy hy' hx'
  omega

theorem dist_three (o : V) {x a b y : V}
    (h1 : g.Adj x a) (h2 : g.Adj a b) (h3 : g.Adj b y)
    (ne : Not (g.Adj x y)) : g.d x y = 3 := by
  have t1 := g.tri x a b
  have t2 := g.tri x b y
  have p1 := g.parity x a b
  have p2 := g.parity x b y
  unfold Adj at *
  omega

theorem med_unique {o x y a b : V} (hm : g.Medico o)
    (ha : g.Med o x y a) (hb : g.Med o x y b) : a = b := by
  obtain ⟨z, _, h⟩ := hm x y
  exact (h a ha).trans (h b hb).symm

theorem common_lower {o x y w : V} (hm : g.Medico o)
    (ne : Ne x y) (hx : g.Adj x w) (hy : g.Adj y w)
    (eq : g.d o x = g.d o y) :
    exists u, g.Adj x u /\ g.Adj y u /\ g.d o u + 1 = g.d o x := by
  have d2 := g.dist_two o ne hx hy
  obtain ⟨u, h, _⟩ := hm x y
  unfold Med at h
  obtain ⟨h1,h2,h3⟩ := h
  have s1 := g.sym x u
  have s2 := g.sym y u
  exact ⟨u, by unfold Adj; omega, by unfold Adj; omega, by omega⟩

theorem lower_unique {o x y a b : V} (hm : g.Medico o)
    (ne : Ne x y) (eq : g.d o x = g.d o y)
    (hxa : g.Adj x a) (hya : g.Adj y a)
    (hxb : g.Adj x b) (hyb : g.Adj y b)
    (ha : g.d o a + 1 = g.d o x) (hb : g.d o b + 1 = g.d o x) : a = b := by
  have d2 := g.dist_two o ne hxa hya
  have s1 := g.adj_sym hxa
  have s2 := g.adj_sym hya
  have s3 := g.adj_sym hxb
  have s4 := g.adj_sym hyb
  unfold Adj at *
  apply g.med_unique (x:=x) (y:=y) hm
  . unfold Med; omega
  . unfold Med; omega

-- A length-three geodesic whose first edge goes downward and next two
-- go upward passes through the unique rooted median.
theorem valley_med {o x m z y : V}
    (h1 : g.Adj x m) (h2 : g.Adj m z) (h3 : g.Adj z y)
    (d3 : g.d x y = 3) (hm : g.d o m + 1 = g.d o x)
    (hy : g.d o x + 1 = g.d o y) : g.Med o x y m := by
  have h1' := g.adj_sym h1
  have t1 := g.tri m z y
  have t2 := g.tri o m y
  unfold Adj at *
  unfold Med
  omega

-- Every three-edge geodesic between endpoints differing by one in height
-- stays in a two-convex set when its unique rooted median is in that set.
-- This is the precise local peak-flip bridge used for the punctured cube.
theorem three_path_convex {o x y m : V} (hm : g.Medico o)
    (S : V -> Prop) (hS : g.TwoConvex S)
    (sx : S x) (sy : S y) (sm : S m) (mm : g.Med o x y m)
    (d3 : g.d x y = 3) (hy : g.d o x + 1 = g.d o y)
    (p q : V) (hxp : g.Adj x p) (hpq : g.Adj p q) (hqy : g.Adj q y) : S p /\ S q := by
  have ne_xq : Ne x q := by
    intro h; subst q; unfold Adj at hqy; omega
  have ne_py : Ne p y := by
    intro h; subst p; unfold Adj at hxp; omega
  have dxq := g.dist_two o ne_xq hxp (g.adj_sym hpq)
  have dpy := g.dist_two o ne_py hpq (g.adj_sym hqy)
  have e1 := g.edge_height o hxp
  have e2 := g.edge_height o hpq
  have e3 := g.edge_height o hqy
  -- First solve the downward-upward-upward case.
  have valley : forall a b, g.Adj x a -> g.Adj a b -> g.Adj b y ->
      g.d o a + 1 = g.d o x -> S a /\ S b := by
    intro a b ha hab hby hdown
    have ma := g.valley_med ha hab hby d3 hdown hy
    have eq := g.med_unique hm ma mm
    have sa : S a := eq.symm ▸ sm
    have ne_ay : Ne a y := by
      intro h
      have hh : g.Adj x y := h ▸ ha
      unfold Adj at hh
      omega
    have day := g.dist_two o ne_ay hab (g.adj_sym hby)
    exact ⟨sa, hS a y b sa sy day hab hby⟩
  -- Next solve upward-downward-upward using one square replacement.
  have middle : forall a b, g.Adj x a -> g.Adj a b -> g.Adj b y ->
      g.d o b = g.d o x -> S a /\ S b := by
    intro a b ha hab hby hb
    have ne : Ne x b := by
      intro h; subst b; unfold Adj at hby; omega
    obtain ⟨c,hxc,hbc,hc⟩ := g.common_lower hm ne ha (g.adj_sym hab) hb.symm
    have v := valley c b hxc (g.adj_sym hbc) hby hc
    have dd := g.dist_two o ne ha (g.adj_sym hab)
    exact ⟨hS x b a sx v.2 dd ha hab, v.2⟩
  by_cases hd : g.d o p + 1 = g.d o x
  . exact valley p q hxp hpq hqy hd
  . by_cases hb : g.d o q = g.d o x
    . exact middle p q hxp hpq hqy hb
    . have heq : g.d o p = g.d o y := by omega
      obtain ⟨c,hpc,hyc,hc⟩ := g.common_lower hm ne_py hpq (g.adj_sym hqy) heq
      have hc' : g.d o c = g.d o x := by omega
      have v := middle p c hxp hpc (g.adj_sym hyc) hc'
      exact ⟨v.1, hS p y q v.1 sy dpy hpq hqy⟩

-- The special all-up orientation: two upper pair-vertices with an
-- additional common neighbor force completion of the missing corner.
theorem outward_completion {o a b c ab ac bc u : V} (hm : g.Medico o)
    (ne_pairs : Ne ab ac) (ne_ab_bc : Ne ab bc) (ne_ac_bc : Ne ac bc)
    (ha : g.Adj ab a) (ha' : g.Adj ac a)
    (hb : g.Adj ab b) (hb' : g.Adj bc b)
    (hc : g.Adj ac c) (hc' : g.Adj bc c)
    (nbc : Ne b c)
    (h1 : g.d o a = g.d o b) (h2 : g.d o a = g.d o c)
    (h3 : g.d o a + 1 = g.d o ab)
    (h4 : g.d o a + 1 = g.d o ac)
    (h5 : g.d o a + 1 = g.d o bc)
    (hu1 : g.Adj ab u) (hu2 : g.Adj ac u) (neu : Ne u a) : g.Adj u bc := by
  have eu := g.edge_height o hu1
  have up : g.d o u = g.d o a + 2 := by
    by_cases hn : g.d o u = g.d o a + 2
    . exact hn
    . exfalso
      have down : g.d o u + 1 = g.d o ab := by omega
      have e := g.lower_unique hm ne_pairs (by omega) ha ha' hu1 hu2 h3 down
      exact neu e.symm
  by_cases hn : g.Adj u bc
  . exact hn
  . exfalso
    have hub := g.adj_sym hu1
    have huc := g.adj_sym hu2
    have hbb := g.adj_sym hb'
    have hcc := g.adj_sym hc'
    have d3 := g.dist_three o hub hb hbb hn
    have t1 := g.tri u ab b
    have t2 := g.tri o b u
    have t3 := g.tri u ac c
    have t4 := g.tri o c u
    have s1 := g.sym u b
    have s2 := g.sym u c
    unfold Adj at *
    have mb : g.Med o u bc b := by unfold Med; omega
    have mc : g.Med o u bc c := by unfold Med; omega
    exact nbc (g.med_unique hm mb mc)

#print axioms edge_height
#print axioms dist_two
#print axioms dist_three
#print axioms med_unique
#print axioms common_lower
#print axioms lower_unique
#print axioms valley_med
#print axioms three_path_convex
#print axioms outward_completion

end Metric
end ConvexObstructionsCritic
