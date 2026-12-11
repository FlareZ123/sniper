import Std

namespace P4SetMaps3

-- The exact weighted-cover equality in a triangle-free minimum-degree
-- core gives this local interface. All vertices of an edge have an alternate
-- neighbor. The path hypothesis is restricted to *four distinct* vertices.
structure Core (V : Type) where
  adj : V → V → Prop
  sym : ∀ u v, adj u v → adj v u
  irr : ∀ u, ¬ adj u u
  triangleFree : ∀ u v w, adj u v → adj v w → ¬ adj u w
  alternate : ∀ u v, adj u v → ∃ w, adj u w ∧ w ≠ v
  sel : V → V → V → Bool
  selSym : ∀ u v w, sel u v w = sel u w v
  exactPath : ∀ x u v y, adj u x → adj u v → adj v y →
    x ≠ v → y ≠ u → x ≠ y → sel u v x ≠ sel v u y

namespace Core

variable {V : Type} (G : Core V)

-- A triangle-free central edge makes arbitrary opposite extensions a P4.
theorem opposite_distinct {u v x y : V} (huv : G.adj u v)
    (hux : G.adj u x) (hvy : G.adj v y) : x ≠ y := by
  intro h; subst y
  exact G.triangleFree u v x huv hvy hux

theorem pair_same_first {u v x x' : V} (huv : G.adj u v)
    (hux : G.adj u x) (hux' : G.adj u x') (hx : x ≠ v) (hx' : x' ≠ v) :
    G.sel u v x = G.sel u v x' := by
  obtain ⟨y,hy,hyu⟩ := G.alternate v u (G.sym u v huv)
  have h1 := G.exactPath x u v y hux huv hy hx hyu (G.opposite_distinct huv hux hy)
  have h2 := G.exactPath x' u v y hux' huv hy hx' hyu (G.opposite_distinct huv hux' hy)
  cases h : G.sel v u y <;> cases a : G.sel u v x <;> cases b : G.sel u v x' <;> simp_all

-- Every pair of incident edges has the same selected status at a vertex.
theorem all_pairs_same {u a b c d : V} (ha : G.adj u a) (hb : G.adj u b)
    (hc : G.adj u c) (hd : G.adj u d) (hab : a ≠ b) (hcd : c ≠ d) :
    G.sel u a b = G.sel u c d := by
  classical
  by_cases h : a = c
  · subst c; exact G.pair_same_first ha hb hd hab.symm hcd.symm
  · calc
      G.sel u a b = G.sel u a c := G.pair_same_first ha hb hc hab.symm (fun e => h e.symm)
      _ = G.sel u c a := G.selSym u a c
      _ = G.sel u c d := G.pair_same_first hc ha hd h hcd.symm

def Active (u : V) : Prop := ∃ a b, G.adj u a ∧ G.adj u b ∧ a ≠ b ∧ G.sel u a b = true

theorem selected_iff_active {u a b : V} (ha : G.adj u a) (hb : G.adj u b)
    (hab : a ≠ b) : G.sel u a b = true ↔ G.Active u := by
  constructor
  · intro h; exact ⟨a,b,ha,hb,hab,h⟩
  · intro h; obtain ⟨c,d,hc,hd,hcd,hs⟩ := h
    rw [G.all_pairs_same ha hb hc hd hab hcd,hs]

-- The bipartition is forced, not merely an available construction.
theorem active_opposite {u v : V} (huv : G.adj u v) : G.Active u ↔ ¬ G.Active v := by
  obtain ⟨x,hx,hxv⟩ := G.alternate u v huv
  obtain ⟨y,hy,hyu⟩ := G.alternate v u (G.sym u v huv)
  have h := G.exactPath x u v y hx huv hy hxv hyu (G.opposite_distinct huv hx hy)
  rw [← G.selected_iff_active huv hx hxv.symm, ← G.selected_iff_active (G.sym u v huv) hy hyu.symm]
  cases a : G.sel u v x <;> cases b : G.sel v u y <;> simp_all

-- If pair selection is the unoriented support of map arcs, no arc starts
-- or ends in the inactive star; every pair at an active star is selected.
theorem active_arc_orientation (arc : V → V → V → Bool)
    (hsel : ∀ u v w, G.sel u v w = (arc u v w || arc u w v))
    (hnoDouble : ∀ u v w, G.adj u v → G.adj u w → v ≠ w →
      ¬ (arc u v w = true ∧ arc u w v = true))
    {u v w : V} (huv : G.adj u v) (huw : G.adj u w) (hvw : v ≠ w) :
    (G.Active u → arc u v w ≠ arc u w v) ∧
    (¬ G.Active u → arc u v w = false ∧ arc u w v = false) := by
  have h := G.selected_iff_active huv huw hvw
  rw [hsel] at h
  have hn := hnoDouble u v w huv huw hvw
  cases a : arc u v w <;> cases b : arc u w v <;> simp_all

end Core

-- Degree and load arithmetic, with the denominators cleared.
theorem middle_bound (d a b c : Nat) (_hd : 1 ≤ d)
    (ha : d ≤ a) (_hb : d ≤ b) (_hca : c ≤ a) (hcb : c ≤ b) :
    d*c ≤ a*b := Nat.le_trans (Nat.mul_le_mul_right c ha) (Nat.mul_le_mul_left a hcb)

theorem middle_equality (d a b c : Nat) (hd : 1 ≤ d)
    (ha : d ≤ a) (hb : d ≤ b) (hca : c ≤ a) (hcb : c ≤ b)
    (h : d*c = a*b) : a=d ∧ b=d ∧ c=d := by
  have hap : 0 < a := by omega
  have hbp : 0 < b := by omega
  have hdpos : 0 < d := by omega
  have hab : a*b ≤ d*b := by rw [← h]; exact Nat.mul_le_mul_left d hcb
  have hba : b*a ≤ d*a := by rw [Nat.mul_comm b a,← h]; exact Nat.mul_le_mul_left d hca
  have ha' := Nat.le_of_mul_le_mul_right hab hbp
  have hb' := Nat.le_of_mul_le_mul_right hba hap
  have ea : a=d := by omega
  have eb : b=d := by omega
  subst a; subst b
  exact ⟨rfl,rfl,Nat.eq_of_mul_eq_mul_left hdpos h⟩

-- At general minimum degree 2r+2, equality forces a clique of degree
-- 2r+2, whose adjacent-pair load numerator is only 4r, not 4r+2.
theorem general_clique_strict (r : Nat) (hr : 1 ≤ r) :
    4 < 2*(2*r+1) ∧ 4*r < 2*(2*r+1) := by omega

-- At triangle-free minimum degree 2r+1, the cross edges of two disjoint
-- edges are a matching, hence at most two; their load is strictly smaller.
theorem triangle_free_disjoint_strict (r : Nat) (hr : 1 ≤ r) :
    2 < 2*(2*r) := by omega

-- Cyclic orientation of all pairs of 2r+1 incident edges: use a directed
-- distance without modular arithmetic. A restriction to any smaller star
-- preserves the at-most-r outgoing target bound.
def dist (d i j : Nat) : Nat := if i ≤ j then j-i else d-(i-j)
def pointsTo (r i j : Nat) : Prop := 0 < dist (2*r+1) i j ∧ dist (2*r+1) i j ≤ r

theorem dist_bounds (d i j : Nat) (hi : i<d) (hj : j<d) (hne : i≠j) :
    0 < dist d i j ∧ dist d i j < d ∧ dist d i j + dist d j i = d := by
  unfold dist; split <;> split <;> omega

theorem cyclic_tournament (r i j : Nat) (hi : i<2*r+1) (hj : j<2*r+1) (hne : i≠j) :
    pointsTo r i j ↔ ¬ pointsTo r j i := by
  have h := dist_bounds (2*r+1) i j hi hj hne
  have h' := dist_bounds (2*r+1) j i hj hi hne.symm
  unfold pointsTo; omega

theorem outgoing_distance_injective (d i j k : Nat) (hi : i<d) (hj : j<d) (hk : k<d)
    (h : dist d i j = dist d i k) : j=k := by
  unfold dist at h; split at h <;> split at h <;> omega

theorem no_loop (r i : Nat) : ¬ pointsTo r i i := by simp [pointsTo,dist]

-- Component and peeling budgets for the exact triangle-free extremal
-- formula. mC counts core edges, nC core vertices, nc components.
theorem core_peel_bound (d n nC nc mC m : Nat) (hd : 1≤d)
    (hnc : 1≤nc) (_hsize : d*nc ≤ nC) (hle : nC≤n)
    (hcore : mC+d*(d*nc) ≤ d*nC)
    (hpeel : m ≤ mC+(d-1)*(n-nC)) :
    m+d*d+(n-nC) ≤ d*n := by
  have hdn : d ≤ d*nc := by simpa using Nat.mul_le_mul_left d hnc
  have hdc : d*d ≤ d*(d*nc) := Nat.mul_le_mul_left d hdn
  have hsub : n-nC+nC=n := by omega
  have h1 : (d-1)*(n-nC)+(n-nC)=d*(n-nC) := by
    have he : d-1+1=d := by omega
    calc (d-1)*(n-nC)+(n-nC) = (d-1+1)*(n-nC) := by rw [Nat.add_mul,Nat.one_mul]
         _ = _ := by rw [he]
  have h2 : d*(n-nC)+d*nC=d*n := by rw [← Nat.mul_add,hsub]
  omega

-- Empty core: peel to 4r vertices and use Mantel there. The bound is
-- 2r n-4r^2, strictly below (2r+1)(n-2r-1) when n>4r+1.
theorem empty_core_strict (r n m : Nat) (hn : 4*r+1<n)
    (hm : m+4*r*r ≤ 2*r*n) :
    m+(2*r+1)*(2*r+1)<(2*r+1)*n := by
  have hsq : (2*r+1)*(2*r+1)=4*r*r+4*r+1 := by
    simp [Nat.mul_add, Nat.mul_comm, Nat.mul_left_comm]; omega
  have hn' : (2*r+1)*n=2*r*n+n := by rw [Nat.add_mul,Nat.one_mul]
  rw [hsq,hn']; omega

#print axioms Core.opposite_distinct
#print axioms Core.pair_same_first
#print axioms Core.all_pairs_same
#print axioms Core.selected_iff_active
#print axioms Core.active_opposite
#print axioms Core.active_arc_orientation
#print axioms middle_bound
#print axioms middle_equality
#print axioms general_clique_strict
#print axioms triangle_free_disjoint_strict
#print axioms dist_bounds
#print axioms cyclic_tournament
#print axioms outgoing_distance_injective
#print axioms no_loop
#print axioms core_peel_bound
#print axioms empty_core_strict

end P4SetMaps3
