import Std

namespace OneGroupPropagation58

-- Literal local semantics: hits of a source edge against other leaves.
def Conflict {V : Type} (hit : V -> V -> V -> Prop) (a x y : V) : Prop :=
  hit a x y ∨ hit a y x

def ExclusivePair {V : Type} (adj : V -> V -> Prop)
    (hit : V -> V -> V -> Prop) (a x y : V) : Prop :=
  adj a x ∧ adj a y ∧ x ≠ y ∧ ¬ hit a x y ∧ ¬ hit a y x

def OneGroup {V : Type} (adj : V -> V -> Prop)
    (hit : V -> V -> V -> Prop) (a : V) : Prop :=
  ∀ x y, adj a x -> adj a y -> x ≠ y -> Conflict hit a x y

theorem oneGroup_iff_noExclusivePair {V : Type} {adj : V -> V -> Prop}
    {hit : V -> V -> V -> Prop} {a : V} :
    OneGroup adj hit a ↔ ¬ ∃ x y, ExclusivePair adj hit a x y := by
  classical
  constructor
  · intro h hex
    obtain ⟨x, y, hx, hy, hxy, h1, h2⟩ := hex
    rcases h x y hx hy hxy with hh | hh
    · exact h1 hh
    · exact h2 hh
  · intro h x y hx hy hxy
    by_cases h1 : hit a x y
    · exact Or.inl h1
    · by_cases h2 : hit a y x
      · exact Or.inr h2
      · exact False.elim (h ⟨x, y, hx, hy, hxy, h1, h2⟩)

-- A forest-source edge to the boundary has both image endpoints among
-- neighbors of its source (the root or its typed clean child).
def Incoming {V : Type} (adj : V -> V -> Prop)
    (hit : V -> V -> V -> Prop) (a x : V) : Prop :=
  adj a x ∧ ∀ z, hit a x z -> adj x z

theorem incoming_pair_adjacent {V : Type} {adj : V -> V -> Prop}
    {hit : V -> V -> V -> Prop} {a x y : V}
    (hsym : ∀ u v, adj u v -> adj v u)
    (hclique : OneGroup adj hit a) (hx : Incoming adj hit a x)
    (hy : Incoming adj hit a y) (hne : x ≠ y) : adj x y := by
  rcases hclique x y hx.1 hy.1 hne with h | h
  · exact hx.2 y h
  · exact hsym y x (hy.2 x h)

theorem no_three_incoming {V : Type} {adj : V -> V -> Prop}
    {hit : V -> V -> V -> Prop} {a x y z : V}
    (hsym : ∀ u v, adj u v -> adj v u)
    (hclique : OneGroup adj hit a)
    (hx : Incoming adj hit a x) (hy : Incoming adj hit a y)
    (hz : Incoming adj hit a z)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (htriangleFree : ¬ (adj x y ∧ adj x z ∧ adj y z)) : False := by
  exact htriangleFree ⟨incoming_pair_adjacent hsym hclique hx hy hxy,
    incoming_pair_adjacent hsym hclique hx hz hxz,
    incoming_pair_adjacent hsym hclique hy hz hyz⟩

-- Fully second-kind tagged slots of source ae can hit another neighbor
-- only reciprocally. Thus an incoming edge with images in U excludes e.
theorem boundary_requires_untagged {V : Type} {adj : V -> V -> Prop}
    {hit : V -> V -> V -> Prop} {U : V -> Prop} {a x e : V}
    (hclique : OneGroup adj hit a) (hx : adj a x) (he : adj a e)
    (hxU : U x) (heU : ¬ U e)
    (hgood : ∀ z, hit a x z -> U z)
    (hfully : hit a e x -> hit a x e) : False := by
  have hne : x ≠ e := fun h => heU (h ▸ hxU)
  have hhit : hit a x e := by
    rcases hclique x e hx he hne with hh | hh
    · exact hh
    · exact hfully hh
  exact heU (hgood e hhit)

-- Arithmetic ledger: p and s are paired and single degree-five roots,
-- f reached clean degree-four vertices, r root-even incidences, L low loss,
-- E even deficit, V untagged slots, X bad incoming root edges, B boundary
-- incidences and B2 the number of boundary vertices with two sources.
-- C is sum choose(r_g,2) of internal even-neighbor pairs at roots.
theorem propagation_first (p s f r L E V X B C : Nat)
    (hforest : 5 * (p+s) + 2*f ≤ 3*L+p+r+B)
    (hboundary : B ≤ 2*V+X)
    (hbad : X+C+2*p ≤ 2*r)
    (htags : V+2*r ≤ 8*E) :
    6*p+5*s+2*f+r+C ≤ 3*L+16*E := by omega

theorem propagation_second (p s f r L E V X B B2 C : Nat)
    (hforest : 5*(p+s)+2*f ≤ 3*L+p+r+B)
    (hboundary : B ≤ V+X+B2)
    (hbad : X+C+2*p ≤ 2*r)
    (htags : V+2*r ≤ 8*E)
    (hdouble : B2 ≤ 3*f+p) :
    5*(p+s)+C ≤ 3*L+8*E+r+f := by omega

theorem root_budget (p s f r L E C : Nat)
    (hfirst : 6*p+5*s+2*f+r+C ≤ 3*L+16*E)
    (hsecond : 5*(p+s)+C ≤ 3*L+8*E+r+f)
    (hconvex : r ≤ p+s+C) (hpaired : p ≤ C) :
    14*(p+s)+3*p ≤ 9*L+32*E := by omega

theorem one_even_deficit_exact (p s H L E K O : Nat)
    (hK : K = H+L+E) (hO : O = H+p+s)
    (hpar : K % 2 = O % 2)
    (hE : E ≤ 1) (hbudget : 14*(p+s)+3*p ≤ 9*L+32*E) :
    O ≤ K := by omega

-- Prior A3's exact one-group tag inequality, plus new propagation.
-- The certificate is a nonnegative linear combination; no LP oracle.
theorem improved_mixture (p s h0 h1 h2 low L E K O r f C : Nat)
    (hK : K = h0+h1+h2+low+L+E)
    (hO : O = p+s+h0+h1+h2+low)
    (ht : 8*p+10*s+3*h0+h1+4*low ≤ 5*K)
    (_hlow : low ≤ L) (hh2 : h2 ≤ p)
    (hfirst : 6*p+5*s+2*f+r+C ≤ 3*L+16*E)
    (hsecond : 5*(p+s)+C ≤ 3*L+8*E+r+f)
    (hr : 2*p ≤ r) (hc : p ≤ C) :
    335*O ≤ 427*K := by omega

#print axioms oneGroup_iff_noExclusivePair
#print axioms incoming_pair_adjacent
#print axioms no_three_incoming
#print axioms boundary_requires_untagged
#print axioms propagation_first
#print axioms propagation_second
#print axioms root_budget
#print axioms one_even_deficit_exact
#print axioms improved_mixture

end OneGroupPropagation58
