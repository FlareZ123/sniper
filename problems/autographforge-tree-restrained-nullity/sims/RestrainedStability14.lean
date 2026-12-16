import Std

set_option autoImplicit false
set_option warningAsError true

namespace RestrainedStability14

variable {V K : Type}

/-- The survivor set after removing the cover vertices except one chosen
    center per outside component, and the exceptional inside noncover vertices. -/
def survives (outside cover center high : V → Prop) (x : V) : Prop :=
  center x ∨ (¬ cover x ∧ (outside x ∨ ¬ high x))

/-- A literal star-forest certificate: every edge meets a center; each
    noncenter has at most one neighbor, and the centers are independent. -/
def StarCertificate (adj : V → V → Prop) (keep center : V → Prop) : Prop :=
  (∀ x y, keep x → keep y → adj x y → center x ∨ center y) ∧
  (∀ x y z, keep x → ¬ center x → keep y → keep z →
    adj x y → adj x z → y = z) ∧
  (∀ x y, center x → center y → adj x y → False)

/-- Only graph-local facts are used here; the tree edge/component census
    supplies the hypotheses in the mathematical proof. -/
theorem residual_stars
    (adj : V → V → Prop) (outside cover center high : V → Prop)
    (comp : V → K)
    (cover_edges : ∀ x y, adj x y → cover x ∨ cover y)
    (center_in_cover : ∀ x, center x → outside x ∧ cover x)
    (one_center : ∀ x y, center x → center y → comp x = comp y → x = y)
    (outside_edges : ∀ x y, adj x y → outside x → outside y → comp x = comp y)
    (no_loop : ∀ x, ¬ adj x x)
    (low_degree : ∀ x y z, ¬ outside x → ¬ high x → adj x y → adj x z → y = z) :
    StarCertificate adj (survives outside cover center high) center := by
  have edge_center : ∀ x y, survives outside cover center high x →
      survives outside cover center high y → adj x y → center x ∨ center y := by
    intro x y hx hy hxy
    rcases hx with hx | hx
    · exact Or.inl hx
    rcases hy with hy | hy
    · exact Or.inr hy
    rcases cover_edges x y hxy with hc | hc
    · exact False.elim (hx.1 hc)
    · exact False.elim (hy.1 hc)
  refine ⟨edge_center, ?_, ?_⟩
  · intro x y z hx hnc hy hz hxy hxz
    have cy : center y := (edge_center x y hx hy hxy).resolve_left hnc
    have cz : center z := (edge_center x z hx hz hxz).resolve_left hnc
    rcases hx.resolve_left hnc with ⟨_, hx⟩
    by_cases ho : outside x
    · have h1 := outside_edges x y hxy ho (center_in_cover y cy).1
      have h2 := outside_edges x z hxz ho (center_in_cover z cz).1
      exact one_center y z cy cz (h1.symm.trans h2)
    · exact low_degree x y z ho (hx.resolve_left ho) hxy hxz
  · intro x y cx cy hxy
    have h := outside_edges x y hxy (center_in_cover x cx).1 (center_in_cover y cy).1
    have he := one_center x y cx cy h
    subst y
    exact no_loop x hxy

/-- From a concrete star certificate, a survivor cannot have two distinct
    adjacent internal vertices in a simple path of length three. -/
theorem no_four_vertex_path
    (adj : V → V → Prop) (keep center : V → Prop)
    (symm : ∀ x y, adj x y → adj y x)
    (h : StarCertificate adj keep center)
    (a b c d : V) (ka : keep a) (kb : keep b) (kc : keep c) (kd : keep d)
    (hab : adj a b) (hbc : adj b c) (hcd : adj c d)
    (hac : a ≠ c) (hbd : b ≠ d) : False := by
  have cb : center b := by
    by_cases hn : center b
    · exact hn
    · exact False.elim (hac (h.2.1 b a c kb hn ka kc (symm a b hab) hbc))
  have cc : center c := by
    by_cases hn : center c
    · exact hn
    · exact False.elim (hbd (h.2.1 c b d kc hn kb kd (symm b c hbc) hcd))
  exact h.2.2 b c cb cc hbc

/-- The exact edge census of the auxiliary forest H gives this identity.
    Here o = outside cardinality, c = its component count, m = cover size,
    q = auxiliary forest component count, delta = gamma_r - eta. -/
theorem defect_identity (o c m q delta : Nat)
    (hpair : 2*c ≤ o) (hforest : q + o = c + m)
    (hdelta : delta + o = 2*m) :
    delta = (o-2*c) + 2*q := by omega

/-- Each noncover D vertex of degree at least two uses one unit of the
    excess edge budget after contracting H. -/
theorem high_degree_budget (q x edges excess high : Nat)
    (hcount : edges + 1 = q + x) (hdegree : x + excess ≤ edges)
    (hhigh : high ≤ excess) : high + 1 ≤ q := by omega

/-- Deletion count is cover size minus one center per outside component,
    plus the exceptional noncover D vertices. -/
theorem deletion_budget (o c m q delta high : Nat)
    (hc : c ≤ m) (hforest : q+o=c+m) (hdelta : delta+o=2*m)
    (hhigh : high+1≤q) : (m-c)+high+1≤delta := by omega

/-- The equality case permits at most one deletion. -/
theorem equality_budget (o c m q high : Nat)
    (hc : c ≤ m) (hforest : q+o=c+m) (hdelta : 2+o=2*m)
    (hhigh : high+1≤q) : (m-c)+high≤1 := by omega

#print axioms residual_stars
#print axioms no_four_vertex_path
#print axioms defect_identity
#print axioms high_degree_budget
#print axioms deletion_budget
#print axioms equality_budget

end RestrainedStability14
