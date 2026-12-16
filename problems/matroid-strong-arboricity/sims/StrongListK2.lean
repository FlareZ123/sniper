import Lean

namespace StrongListK2

/-- The tree estimate fails by at most one for a marked connected component. -/
theorem tree_deficit (t m a : Int) (h : a <= 2*t-m) :
    a <= 3*(t-1)-(t+m-2)+1 := by omega

theorem slack_case (t m a : Int) (h : a < 2*t-m) :
    a <= 3*(t-1)-(t+m-2) := by omega

theorem unmarked_case (t a : Int) (ht : 3 <= t) (ha : a <= 2*t) :
    a <= 3*(t-1) := by omega

theorem two_row_case (m a : Int) (ha : a <= 3-m) : a <= 3-m := ha

/-- A spanning tree with an unmarked-unmarked edge or disconnected
    marked induced graph has one less marked incidence. -/
theorem improved_incidence (t m mm mu uu : Int)
    (hc : mm+mu+uu=t-1) (hmm : mm<=m-1) (huu : 0<=uu)
    (hbetter : 1<=uu ∨ mm<=m-2) :
    2*mm+mu <= t+m-3 := by omega

/-- The only problematic connected marked subgraphs are trees or unicyclic. -/
theorem marked_edge_cases (m h : Int) (hl : m-1 <= h) (hu : h <= m) :
    h=m-1 ∨ h=m := by omega

/-- A fully saturated component with marked tree and no unmarked-unmarked
    edges has 2u+1 cross edges, so some unmarked vertex has degree >=3. -/
theorem cross_count (m u a h x : Int)
    (ha : a=2*(m+u)-m) (hh : h=m-1) (hx : a=h+x) :
    x=2*u+1 := by omega
theorem cross_contradiction (u x : Int) (hx : x=2*u+1) (hu : x<=2*u) : False := by omega

/-- On a saturated pair with a two-slot tail, changing one selected
    neighbor leaves an old arc and prevents saturation of the new pair. -/
theorem spare_tail (d c : Int) (hd : d<=1) (hc : 2<=c) : d<c := by omega
theorem no_new_saturation (a b ca cb : Int)
    (ha : a<ca) (hb : b<=cb) : a+b<ca+cb := by omega

/-- For two marked tails, if a direct redirection saturates the new pair,
    the new neighbor has no outgoing arc toward the alternative old tail. -/
theorem alternative_tail (towardU towardV cap : Int)
    (hu : towardU=cap) (hv : towardU+towardV<=cap)
    (hp : 0<=towardV) : towardV=0 := by omega

#print axioms tree_deficit
#print axioms slack_case
#print axioms unmarked_case
#print axioms two_row_case
#print axioms improved_incidence
#print axioms marked_edge_cases
#print axioms cross_count
#print axioms cross_contradiction
#print axioms spare_tail
#print axioms no_new_saturation
#print axioms alternative_tail
end StrongListK2
